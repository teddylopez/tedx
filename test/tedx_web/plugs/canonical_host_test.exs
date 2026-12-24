defmodule TedxWeb.Plugs.CanonicalHostTest do
  # Not async: changes application env.
  use ExUnit.Case, async: false

  import Plug.Test

  alias TedxWeb.Plugs.CanonicalHost

  setup do
    Application.put_env(:tedx, CanonicalHost,
      host: "www.example.com",
      redirect_from: ["example.com"]
    )

    on_exit(fn -> Application.delete_env(:tedx, CanonicalHost) end)
  end

  test "redirects an alternate host to the canonical one, keeping path and query" do
    conn = conn(:get, "http://example.com/portfolio/scouted?x=1") |> CanonicalHost.call([])

    assert conn.halted
    assert conn.status == 301

    assert Plug.Conn.get_resp_header(conn, "location") == [
             "https://www.example.com/portfolio/scouted?x=1"
           ]
  end

  test "leaves the canonical host and unknown hosts alone" do
    for url <- ["http://www.example.com/", "http://tedx.fly.dev/", "http://10.0.0.1/"] do
      refute (conn(:get, url) |> CanonicalHost.call([])).halted
    end
  end

  test "does nothing when not configured" do
    Application.delete_env(:tedx, CanonicalHost)
    refute (conn(:get, "http://example.com/") |> CanonicalHost.call([])).halted
  end
end
