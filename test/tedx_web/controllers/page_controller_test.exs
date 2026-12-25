defmodule TedxWeb.PageControllerTest do
  use TedxWeb.ConnCase, async: true

  describe "GET /" do
    test "renders the home page", %{conn: conn} do
      html = conn |> get(~p"/") |> html_response(200)

      assert html =~ ~r{<title[^>]*>Ted López · Full Stack Developer</title>}

      # Sections in this order.
      positions =
        for section <- ~w(hero-container about-me skills experience carousel interests contact) do
          {pos, _} = :binary.match(html, ~s(id="#{section}"))
          pos
        end

      assert positions == Enum.sort(positions)
    end

    test "the footer has the email but no phone number", %{conn: conn} do
      html = conn |> get(~p"/") |> html_response(200)

      assert html =~ ~s(href="mailto:tedmlopez@gmail.com")
      refute html =~ "240-271-7135"
      refute html =~ "tel:"
    end

    test "is a plain page with no LiveView", %{conn: conn} do
      html = conn |> get(~p"/") |> html_response(200)

      refute html =~ "data-phx-main"
      refute html =~ "data-phx-session"
      refute html =~ "alpinejs"
    end
  end

  test "images have meaningful alt text, and decorative ones are skipped", %{conn: conn} do
    html = conn |> get(~p"/") |> html_response(200)

    assert html =~ ~s(alt="Ted López with the Washington Nationals' 2019 World Series trophy")
    assert html =~ ~r{src="/images/mission_impossible[^"]*\.svg"[^>]*alt=""}
    assert html =~ ~r{src="/images/surfer[^"]*\.svg"[^>]*alt=""}
  end

  test "the résumé is a timeline of every job and school", %{conn: conn} do
    html = conn |> get(~p"/") |> html_response(200)
    entries = length(Tedx.Experience.jobs()) + length(Tedx.Experience.education())

    assert length(Regex.scan(~r/class="timeline-entry"/, html)) == entries
    assert html =~ ~s(<p class="timeline-years">2021 – Present</p>)
    assert html =~ ~s(<h3 class="timeline-title">Web Developer</h3>)
  end

  test "the home page has one h1, with the sections as h2s", %{conn: conn} do
    html = conn |> get(~p"/") |> html_response(200)

    assert Regex.scan(~r/<h1[ >]/, html) |> length() == 1
    assert html =~ ~s(<h1 class="header">TED LÓPEZ</h1>)
    assert html =~ ~s(<h2 class="header">TECHNICAL SKILLS</h2>)
    assert html =~ ~s(<h2 class="header">Contact Me</h2>)
  end

  test "the hero video has no src, so phones don't download it", %{conn: conn} do
    html = conn |> get(~p"/") |> html_response(200)
    [video] = Regex.run(~r{<video[^>]*>}, html)

    assert video =~ ~r{data-src="https://[^"]+"}
    refute video =~ ~r{\ssrc=}
  end

  test "the dev-only font preview isn't rendered outside development", %{conn: conn} do
    html = conn |> get(~p"/") |> html_response(200)

    refute html =~ "font-preview"
  end

  test "the footer shows the current year", %{conn: conn} do
    html = conn |> get(~p"/") |> html_response(200)

    assert html =~ "#{Date.utc_today().year} All Rights Reserved"
    refute html =~ "2021 All Rights Reserved"
  end

  test "unknown routes return 404", %{conn: conn} do
    assert conn |> get("/nope") |> html_response(404)
  end
end
