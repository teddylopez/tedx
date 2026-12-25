defmodule Tedx.HateMail do
  # Faster than any person can fill in the form.
  @min_form_age_ms 3_000

  @moduledoc """
  The contact form, a.k.a. hate mail: validates a submission and emails it
  to the site owner.

  Submissions are plain maps of string params (`"name"`, `"email"`,
  `"message"`). All fields are required, the email must contain an @, and
  the message must be at least 2 characters.

  Spam defenses:

    * No links in the name or message. Nearly all contact-form spam exists
      to deliver a link, so this is a validation error: a real person sees
      it and can rewrite the message, a spam bot gets nothing out of it.
    * A hidden `"website"` field (a honeypot). People never see it; bots
      that fill in every field do.
    * A minimum time on the page: the form carries a signed timestamp (see
      `TedxWeb.Home.Contact`), and anything sent within #{@min_form_age_ms} ms of
      the page loading came from a script.

  Honeypot and too-fast submissions are dropped without sending, but
  report success, so bots don't learn that they were caught.
  """
  import Swoosh.Email

  alias Tedx.Mailer

  require Logger

  @fields ~w(name email message)

  @type params :: %{optional(String.t()) => term()}
  @type errors :: [{atom(), {String.t(), keyword()}}]

  @doc """
  Validates and sends a submission.

  Options:

    * `:form_age` - milliseconds between the form being rendered and
      submitted. Submissions faster than #{@min_form_age_ms} ms are dropped as spam.
      Without it, the time isn't checked.

  Returns `:ok` when the mail was sent (or silently dropped as spam),
  `{:error, :invalid, errors}` when validation fails, and
  `{:error, :delivery_failed}` when the mail server rejects it.
  """
  @spec submit(params(), keyword()) ::
          :ok | {:error, :invalid, errors()} | {:error, :delivery_failed}
  def submit(params, opts \\ []) do
    cond do
      honeypot?(params) ->
        drop("filled in the honeypot field")

      (age = opts[:form_age]) && age < @min_form_age_ms ->
        drop("was sent #{age} ms after the page loaded")

      errors = validation_errors(params) ->
        {:error, :invalid, errors}

      true ->
        deliver(params |> normalize() |> email())
    end
  end

  @doc """
  Returns the validation errors for `params`, or `nil` if they are valid.
  Errors are keyed by field, in the shape `Phoenix.Component.to_form/2` takes.
  """
  @spec validation_errors(params()) :: errors() | nil
  def validation_errors(params) do
    %{"name" => name, "email" => email, "message" => message} = normalize(params)

    errors =
      Enum.reject(
        [
          name: blank(name) || no_links(name),
          email: blank(email) || (not String.contains?(email, "@") && "invalid format"),
          message:
            blank(message) ||
              (String.length(message) < 2 && "should be at least 2 character(s)") ||
              no_links(message)
        ],
        fn {_field, error} -> !error end
      )

    if errors != [], do: Enum.map(errors, fn {field, msg} -> {field, {msg, []}} end)
  end

  @doc "Builds the email sent to the site owner."
  @spec email(params()) :: Swoosh.Email.t()
  def email(%{"name" => name, "email" => sender_email, "message" => message}) do
    config = Application.fetch_env!(:tedx, __MODULE__)

    new()
    |> to(Keyword.fetch!(config, :to))
    |> from({"tedlopez.us", Keyword.fetch!(config, :from)})
    |> reply_to({name, sender_email})
    |> subject("Hate Mail")
    |> text_body("""
    You received some hatemail from tedspace!

    Sender Name: #{String.capitalize(name)}
    Sender email: #{sender_email}

    #{message}
    """)
    |> html_body("""
    You received some hatemail from tedspace!
    <br>
    <br>
    Sender Name: <i>#{escape(String.capitalize(name))}</i>
    <br>
    Sender email: <i>#{escape(sender_email)}</i>
    <br>
    <br>
    #{escape(message)}
    """)
  end

  defp deliver(email) do
    case Mailer.deliver(email) do
      {:ok, _} ->
        :ok

      {:error, reason} ->
        Logger.error("Contact form email failed to send: #{inspect(reason)}")
        {:error, :delivery_failed}
    end
  end

  defp honeypot?(params),
    do: params |> Map.get("website", "") |> to_string() |> String.trim() != ""

  defp drop(reason) do
    Logger.info("Dropped a contact form submission that #{reason}")
    :ok
  end

  # A URL, a bare www. address, or HTML/BBCode link markup.
  @link ~r{https?://|www\.|<a[\s>]|\[url}i
  defp no_links(text), do: Regex.match?(@link, text) && "can't contain links (spam filter)"

  defp normalize(params) do
    Map.new(@fields, fn field ->
      {field, params |> Map.get(field, "") |> to_string() |> String.trim()}
    end)
  end

  defp blank(""), do: "can't be blank"
  defp blank(_value), do: nil

  defp escape(text), do: text |> Phoenix.HTML.html_escape() |> Phoenix.HTML.safe_to_string()
end
