defmodule TedxWeb.PortfolioControllerTest do
  use TedxWeb.ConnCase, async: true

  alias Tedx.PortfolioProjects

  test "GET /portfolio lists every project", %{conn: conn} do
    html = conn |> get(~p"/portfolio") |> html_response(200)

    for project <- PortfolioProjects.all() do
      assert html =~ ~s(href="/portfolio/#{project.name}")
    end
  end

  test "GET /portfolio/:id shows a project", %{conn: conn} do
    html = conn |> get(~p"/portfolio/scouted") |> html_response(200)

    assert html =~ "Not another baseball project!"
    assert html =~ "https://github.com/teddylopez/scouted"
    assert html =~ ~r{<title[^>]*>tedlopez \| scouted</title>}
  end

  test "GET /portfolio/:id returns 404 for an unknown project", %{conn: conn} do
    assert_error_sent 404, fn -> get(conn, ~p"/portfolio/not-a-project") end
  end

  test "every project has its images" do
    for %{name: name} <- PortfolioProjects.all() do
      assert File.exists?("priv/static/images/thumbnails/#{name}_thumb.png"), "#{name} thumbnail"
      assert File.exists?("priv/static/images/portfolio/#{name}.png"), "#{name} image"
    end
  end
end
