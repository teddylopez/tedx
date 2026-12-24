defmodule Tedx.HateMail do
  @moduledoc """
  The contact form, a.k.a. hate mail: validates a submission and emails it
  to the site owner.

  Submissions are plain maps of string params (`"name"`, `"email"`,
  `"message"`). Validation matches the legacy Ecto changeset: all fields
  required, the email must contain an @, and the message must be at least
  2 characters.

  The form also has a hidden `"website"` field (a honeypot). People never
  see it; bots that fill in every field do, and those submissions are
  dropped without sending.
  """
  import Swoosh.Email

  alias Tedx.Mailer

  require Logger

  @fields ~w(name email message)

  @type params :: %{optional(String.t()) => term()}
  @type errors :: [{atom(), {String.t(), keyword()}}]

  @doc """
  Validates and sends a submission.

  Returns `:ok` when the mail was sent (or silently dropped as spam),
  `{:error, :invalid, errors}` when validation fails, and
  `{:error, :delivery_failed}` when the mail server rejects it.
  """
  @spec submit(params()) :: :ok | {:error, :invalid, errors()} | {:error, :delivery_failed}
  def submit(params) do
    cond do
      spam?(params) ->
        Logger.info("Dropped a contact form submission that filled in the honeypot field")
        :ok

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
          name: blank(name),
          email: blank(email) || (not String.contains?(email, "@") && "has invalid format"),
          message:
            blank(message) ||
              (String.length(message) < 2 && "should be at least 2 character(s)")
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

  defp spam?(params), do: params |> Map.get("website", "") |> to_string() |> String.trim() != ""

  defp normalize(params) do
    Map.new(@fields, fn field ->
      {field, params |> Map.get(field, "") |> to_string() |> String.trim()}
    end)
  end

  defp blank(""), do: "can't be blank"
  defp blank(_value), do: nil

  defp escape(text), do: text |> Phoenix.HTML.html_escape() |> Phoenix.HTML.safe_to_string()
end
