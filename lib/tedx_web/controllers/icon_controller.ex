defmodule TedxWeb.IconController do
  @moduledoc """
  Renders the site icon (a cream "ó" on red) at 512x512, the source
  for every favicon and home-screen icon in `priv/static`. Only routed in
  development (`/dev/icon`); `scripts/icons.mjs` screenshots and resizes it.

  Variants (`?variant=`):

    * `rounded` (default) - rounded square, for browser tabs and Android
    * `square` - full-bleed, for iOS, which rounds icons itself and shows
      transparent corners as black
    * `maskable` - full-bleed with the letter inside Android's safe zone, so
      it survives being cropped to a circle or other shape

  Letter style (`?font=`): `marker` (default, the live icon: a tilted
  Permanent Marker "ó") or `bungee` (a straight "ó" in the headline font).
  """
  use TedxWeb, :controller

  @variants ~w(rounded square maskable)
  @fonts ~w(marker bungee)

  def show(conn, params) do
    variant = if params["variant"] in @variants, do: params["variant"], else: "rounded"
    font = if params["font"] in @fonts, do: params["font"], else: "marker"

    conn
    |> put_root_layout(false)
    |> put_layout(false)
    |> render(:icon, variant: variant, font: font)
  end
end
