defmodule TedxWeb.Plugs.CanonicalHost do
  @moduledoc """
  Permanently redirects requests for alternate hostnames (e.g. the bare
  `tedlopez.us`) to the canonical host (`www.tedlopez.us`), keeping the
  path and query string.

  Configured at runtime (see config/runtime.exs):

      config :tedx, TedxWeb.Plugs.CanonicalHost,
        host: "www.tedlopez.us",
        redirect_from: ["tedlopez.us"]

  Requests for any other host pass through untouched, so health checks and
  the *.fly.dev address keep working.
  """
  @behaviour Plug

  import Plug.Conn

  @impl true
  def init(opts), do: opts

  @impl true
  def call(conn, _opts) do
    config = Application.get_env(:tedx, __MODULE__, [])
    host = config[:host]

    if host && conn.host in Keyword.get(config, :redirect_from, []) do
      location =
        "https://#{host}#{conn.request_path}" <>
          if(conn.query_string == "", do: "", else: "?#{conn.query_string}")

      conn
      |> put_resp_header("location", location)
      |> send_resp(:moved_permanently, "")
      |> halt()
    else
      conn
    end
  end
end
