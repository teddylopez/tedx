defmodule TedxWeb.Home.Contact do
  use TedxWeb, :html

  @doc "Builds the contact form from submitted params and validation errors."
  def build_form(params \\ %{}, errors \\ []) do
    to_form(Map.take(params, ~w(name email message)), as: :hate_mail, errors: errors)
  end

  @token_salt "contact form"
  # Long enough for a tab left open over a weekend.
  @token_max_age 7 * 24 * 60 * 60

  @doc "A signed timestamp of when the form was rendered (its hidden `started` field)."
  def started_token do
    Phoenix.Token.sign(TedxWeb.Endpoint, @token_salt, System.system_time(:millisecond))
  end

  @doc """
  How many milliseconds the form was open, from its `started` token; `nil` if
  the token is missing, tampered with, or more than a week old.
  """
  def form_age(token) when is_binary(token) do
    case Phoenix.Token.verify(TedxWeb.Endpoint, @token_salt, token, max_age: @token_max_age) do
      {:ok, started} when is_integer(started) -> System.system_time(:millisecond) - started
      _ -> nil
    end
  end

  def form_age(_token), do: nil

  attr :form, Phoenix.HTML.Form, required: true

  def contact(assigns) do
    ~H"""
    <div id="contact" class="section light">
      <div class="form-container">
        <h2 class="header">Contact Me</h2>
        <.form for={@form} id="contact-form" action={~p"/contact" <> "#contact"} method="post">
          <input
            type="text"
            name={@form[:name].name}
            id={@form[:name].id}
            value={@form[:name].value}
            class="text"
            placeholder="name"
            aria-label="Name"
            required
          />
          <.field_errors field={@form[:name]} />

          <input
            type="email"
            name={@form[:email].name}
            id={@form[:email].id}
            value={@form[:email].value}
            class="text"
            placeholder="email"
            aria-label="Email"
            required
          />
          <.field_errors field={@form[:email]} />

          <textarea
            name={@form[:message].name}
            id={@form[:message].id}
            class="textarea"
            placeholder="message..."
            aria-label="Message"
            minlength="2"
            required
          >{Phoenix.HTML.Form.normalize_value("textarea", @form[:message].value)}</textarea>
          <.field_errors field={@form[:message]} />

          <%!-- Honeypot: hidden from people, filled in by bots. See Tedx.HateMail. --%>
          <div class="hp-field" aria-hidden="true">
            <label>
              Leave this empty
              <input type="text" name="hate_mail[website]" tabindex="-1" autocomplete="off" />
            </label>
          </div>

          <%!-- When the form was rendered: see Tedx.HateMail's minimum time on the page. --%>
          <input type="hidden" name="hate_mail[started]" value={started_token()} />

          <div class="button-container">
            <button type="submit" class="submit" data-umami-event="contact-submit">
              Send Complaint
            </button>
          </div>
        </.form>
      </div>
    </div>
    """
  end

  attr :field, Phoenix.HTML.FormField, required: true

  defp field_errors(assigns) do
    ~H"""
    <span :for={{msg, _opts} <- @field.errors} class="invalid-feedback">{msg}</span>
    """
  end
end
