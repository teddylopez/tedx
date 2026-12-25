defmodule TedxWeb.ContactController do
  use TedxWeb, :controller

  alias Tedx.HateMail
  alias TedxWeb.Home.Contact

  # The form posts to /contact#contact, so re-rendered pages scroll back to
  # the form; successful sends redirect to the same spot.
  def create(conn, %{"hate_mail" => params}) do
    case Contact.form_age(params["started"]) do
      # No valid timestamp: a page left open for over a week (or a script).
      # Ask again rather than dropping it, in case it's a person.
      nil ->
        conn
        |> put_status(:unprocessable_entity)
        |> put_flash(:error, "Sorry, that form expired. Please send it again.")
        |> render_home(params, [])

      form_age ->
        submit(conn, params, form_age)
    end
  end

  defp submit(conn, params, form_age) do
    case HateMail.submit(params, form_age: form_age) do
      :ok ->
        conn
        |> put_flash(:info, "Hate mail sent!")
        |> redirect(to: ~p"/" <> "#contact")

      {:error, :invalid, errors} ->
        conn
        |> put_status(:unprocessable_entity)
        |> render_home(params, errors)

      {:error, :delivery_failed} ->
        conn
        |> put_status(:service_unavailable)
        |> put_flash(:error, "Sorry, your hate mail couldn't be sent. Please try again later.")
        |> render_home(params, [])
    end
  end

  # Re-render the home page with what the visitor typed, so nothing is lost.
  defp render_home(conn, params, errors) do
    conn
    |> put_view(TedxWeb.PageHTML)
    |> render(:home, form: TedxWeb.Home.Contact.build_form(params, errors))
  end
end
