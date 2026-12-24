defmodule TedxWeb.PortfolioControllerTest do
  use TedxWeb.ConnCase, async: true

  alias Tedx.PortfolioProjects

  test "GET /portfolio lists every project", %{conn: conn} do
    html = conn |> get(~p"/portfolio") |> html_response(200)

    for project <- PortfolioProjects.all() do
      assert html =~ ~s(href="/portfolio/#{project.name}")
    end

    assert html =~ ~s(<h1 class="work-heading">My Work</h1>)
    assert html =~ "#{length(PortfolioProjects.all())} projects"
  end

  test "GET /portfolio/:id shows a project", %{conn: conn} do
    html = conn |> get(~p"/portfolio/stat_lines") |> html_response(200)

    assert html =~ "Good day at the plate"
    assert html =~ ~s(href="https://github.com/teddylopez/stat-lines")
    assert html =~ ~s(<li>React</li>)
    assert html =~ ~r{<title[^>]*>tedlopez \| Stat Lines</title>}
    refute html =~ "Unfortunately the service"
  end

  describe "demo and source links" do
    test "a live demo gets a Live demo button and no offline note", %{conn: conn} do
      html = conn |> get(~p"/portfolio/covid") |> html_response(200)

      assert html =~ ~s(href="https://covid-tracker-4acd6.web.app/")
      assert html =~ "Live demo"
    end

    test "an offline demo gets no button and no explanation", %{conn: conn} do
      html = conn |> get(~p"/portfolio/pitcher_trends") |> html_response(200)

      refute html =~ "Live demo"
      refute html =~ "herokuapp.com"
      refute html =~ "Heroku"
      assert html =~ "Source code"
    end

    test "a private repo isn't linked", %{conn: conn} do
      html = conn |> get(~p"/portfolio/scouted") |> html_response(200)

      refute html =~ "github.com/teddylopez/scouted"
      refute html =~ "Source code"
    end

    test "a project that never had a demo gets neither button nor note", %{conn: conn} do
      html = conn |> get(~p"/portfolio/tedtracker") |> html_response(200)

      refute html =~ "Live demo"
      assert html =~ ~s(href="https://github.com/teddylopez/tedtracker")
    end
  end

  test "shows the project's number in the list", %{conn: conn} do
    total = length(PortfolioProjects.all())

    assert conn |> get(~p"/portfolio/scouted") |> html_response(200) =~
             ~r{Project 01\s*/\s*#{total}}

    assert conn |> get(~p"/portfolio/stat_lines") |> html_response(200) =~
             ~r{Project 02\s*/\s*#{total}}
  end

  test "previous and next links wrap around the project list", %{conn: conn} do
    [first, second | _] = PortfolioProjects.all()
    last = List.last(PortfolioProjects.all())

    html = conn |> get(~p"/portfolio/#{first.name}") |> html_response(200)

    assert html =~ ~s(href="/portfolio/#{last.name}" class="pager-link pager-prev")
    assert html =~ ~s(href="/portfolio/#{second.name}" class="pager-link pager-next")
  end

  test "projects are shown by title; the slug is only used in URLs", %{conn: conn} do
    grid = conn |> get(~p"/portfolio") |> html_response(200)
    assert grid =~ ~s(<h2 class="work-title">Pitcher Trends</h2>)
    refute grid =~ ">pitcher_trends<"

    page = conn |> get(~p"/portfolio/pitcher_trends") |> html_response(200)
    assert page =~ ~s(<h1 class="project-title">Pitcher Trends</h1>)
    assert page =~ ~r{<title[^>]*>tedlopez \| Pitcher Trends</title>}
  end

  test "GET /portfolio/:id returns 404 for an unknown project", %{conn: conn} do
    assert_error_sent 404, fn -> get(conn, ~p"/portfolio/not-a-project") end
  end

  test "no description tells visitors to log in to a demo" do
    for %{name: name, desc: desc} <- PortfolioProjects.all() do
      refute desc =~ ~r/password/i, "#{name} still mentions a demo login"
    end
  end

  test "every project has its images" do
    for %{name: name} <- PortfolioProjects.all() do
      assert File.exists?("priv/static/images/thumbnails/#{name}_thumb.webp"), "#{name} thumbnail"
      assert File.exists?("priv/static/images/portfolio/#{name}.webp"), "#{name} image"
      assert File.exists?("priv/static/images/portfolio/#{name}-860.webp"), "#{name} small image"
    end
  end
end
