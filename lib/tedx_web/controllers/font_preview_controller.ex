defmodule TedxWeb.FontPreviewController do
  @moduledoc "Development-only `/dev/fonts`: every font pairing side by side. See `TedxWeb.FontPreview`."
  use TedxWeb, :controller

  def index(conn, _params) do
    conn
    |> put_root_layout(false)
    |> put_layout(false)
    |> render(:index, pairings: TedxWeb.FontPreview.pairings())
  end
end
