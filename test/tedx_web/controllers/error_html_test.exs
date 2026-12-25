defmodule TedxWeb.ErrorHTMLTest do
  use TedxWeb.ConnCase, async: true

  import Phoenix.Template

  test "404 is a styled page with a way back" do
    html = render_to_string(TedxWeb.ErrorHTML, "404", "html", [])

    assert html =~ "Nothing to see\u00a0here."
    assert html =~ "Error 404"
    assert html =~ ~s(href="/")
    assert html =~ ~s(href="/portfolio")
    assert html =~ ~s(<meta name="robots" content="noindex">)
    assert html =~ "tv-static"
    assert html =~ "NO SIGNAL"
    refute html =~ "Swing and a"
  end

  test "500 is a styled page" do
    html = render_to_string(TedxWeb.ErrorHTML, "500", "html", [])

    assert html =~ "Technical difficulties."
    assert html =~ "Error 500"
    assert html =~ "tv-bars"
    assert html =~ "PLEASE STAND BY"
  end

  test "other statuses fall back to plain text" do
    assert render_to_string(TedxWeb.ErrorHTML, "403", "html", []) == "Forbidden"
  end

  test "a request for a missing page gets the styled 404", %{conn: conn} do
    assert conn |> get("/no-such-page") |> html_response(404) =~ "Nothing to see\u00a0here."
  end

  test "an unknown project gets the styled 404", %{conn: conn} do
    {404, _headers, body} = assert_error_sent(404, fn -> get(conn, "/portfolio/nope") end)
    assert body =~ "Nothing to see\u00a0here."
  end
end
