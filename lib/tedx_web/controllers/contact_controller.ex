defmodule TedxWeb.ContactController do
  use TedxWeb, :controller

  alias Tedx.HateMail

  # The form posts to /contact#contact, so re-rendered pages scroll back to
  # the form; successful sends redirect to the same spot.
  def create(conn, %{"hate_mail" => params}) do
    case HateMail.submit(params) do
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
