defmodule TedxWeb.Endpoint do
  use Phoenix.Endpoint, otp_app: :tedx

  # The session will be stored in the cookie and signed,
  # this means its contents can be read but not tampered with.
  # Set :encryption_salt if you would also like to encrypt it.
  @session_options [
    store: :cookie,
    key: "_tedx_key",
    signing_salt: "jGUKaaR2",
    same_site: "Lax"
  ]

  # Redirect alternate hostnames (e.g. bare tedlopez.us) to the canonical one.
  plug TedxWeb.Plugs.CanonicalHost

  # Serve at "/" the static files from "priv/static" directory.
  #
  # gzip is enabled outside dev so the .gz files produced by
  # `mix phx.digest` are served to browsers that accept them.
  #
  # only_matching also lets through the fingerprinted copies phx.digest makes
  # of the top-level icons and manifest (e.g. favicon-<hash>.png), which ~p
  # links to in production.
  plug Plug.Static,
    at: "/",
    from: :tedx,
    gzip: not code_reloading?,
    only: TedxWeb.static_paths(),
    only_matching: ~w(favicon apple-touch-icon android-chrome mstile safari-pinned-tab
                      manifest browserconfig),
    raise_on_missing_only: code_reloading?

  # Code reloading can be explicitly enabled under the
  # :code_reloader configuration of your endpoint.
  if code_reloading? do
    socket "/phoenix/live_reload/socket", Phoenix.LiveReloader.Socket
    plug Phoenix.LiveReloader
    plug Phoenix.CodeReloader
  end

  plug Plug.RequestId
  plug Plug.Telemetry, event_prefix: [:phoenix, :endpoint]

  plug Plug.Parsers,
    parsers: [:urlencoded, :multipart, :json],
    pass: ["*/*"],
    json_decoder: Phoenix.json_library()

  plug Plug.MethodOverride
  plug Plug.Head
  plug Plug.Session, @session_options
  plug TedxWeb.Router
end
