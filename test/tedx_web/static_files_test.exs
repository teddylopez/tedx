defmodule TedxWeb.StaticFilesTest do
  use TedxWeb.ConnCase, async: true

  # Everything linked from the root layout's <head> must actually be served.
  @files ~w(/favicon.ico /favicon.png /favicon-16x16.png /favicon-32x32.png
            /apple-touch-icon.png /manifest.json /safari-pinned-tab.svg
            /robots.txt /images/trophy.webp)

  for path <- @files do
    test "serves #{path}", %{conn: conn} do
      assert conn |> get(unquote(path)) |> response(200)
    end
  end
end
