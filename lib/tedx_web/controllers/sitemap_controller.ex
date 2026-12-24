defmodule TedxWeb.SitemapController do
  @moduledoc "Serves /sitemap.xml: every public page, for search engines."
  use TedxWeb, :controller

  alias Tedx.PortfolioProjects

  def index(conn, _params) do
    urls =
      [url(~p"/"), url(~p"/portfolio")] ++
        for project <- PortfolioProjects.all(), do: url(~p"/portfolio/#{project.name}")

    body = [
      ~s(<?xml version="1.0" encoding="UTF-8"?>\n),
      ~s(<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n),
      for(url <- urls, do: ["  <url><loc>", url, "</loc></url>\n"]),
      "</urlset>\n"
    ]

    conn
    |> put_resp_content_type("application/xml")
    |> send_resp(200, body)
  end
end
