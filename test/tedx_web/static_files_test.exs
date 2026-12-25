defmodule TedxWeb.StaticFilesTest do
  use TedxWeb.ConnCase, async: true

  # Everything linked from the root layout's <head> must actually be served.
  @files ~w(/favicon.ico /favicon-16x16.png /favicon-32x32.png /apple-touch-icon.png
            /android-chrome-192x192.png /android-chrome-512x512.png
            /icon-maskable-512x512.png /manifest.json /robots.txt /images/trophy.webp)

  for path <- @files do
    test "serves #{path}", %{conn: conn} do
      assert conn |> get(unquote(path)) |> response(200)
    end
  end

  test "favicon.ico holds 16, 32, and 48px icons" do
    <<0::little-16, 1::little-16, count::little-16, entries::binary-size(count * 16), _::binary>> =
      File.read!("priv/static/favicon.ico")

    sizes = for <<size, _::binary-size(15) <- entries>>, do: size
    assert sizes == [16, 32, 48]
  end

  test "the manifest lists regular and maskable icons, and they exist" do
    icons = "priv/static/manifest.json" |> File.read!() |> Jason.decode!() |> Map.fetch!("icons")

    assert Enum.any?(icons, &(&1["purpose"] == "maskable"))

    for %{"src" => src} <- icons do
      assert File.exists?("priv/static" <> src), src
    end
  end
end
