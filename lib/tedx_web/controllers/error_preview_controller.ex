defmodule TedxWeb.ErrorPreviewController do
  @moduledoc """
  Development-only previews of the styled error pages (`/dev/errors/:status`).
  In development, real errors show Phoenix's debug page instead.
  """
  use TedxWeb, :controller

  def show(conn, %{"status" => status}) when status in ["404", "500"] do
    conn
    |> put_root_layout(false)
    |> put_layout(false)
    |> put_view(TedxWeb.ErrorHTML)
    |> put_status(String.to_integer(status))
    |> render(:"#{status}")
  end
end
