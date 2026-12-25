defmodule TedxWeb.IconController do
  @moduledoc """
  Renders the site icon (a cream marker "ó" on red) at 512x512, the source
  for every favicon and home-screen icon in `priv/static`. Only routed in
  development (`/dev/icon`); `scripts/icons.mjs` screenshots and resizes it.

  Variants (`?variant=`):

    * `rounded` (default) - rounded square, for browser tabs and Android
    * `square` - full-bleed, for iOS, which rounds icons itself and shows
      transparent corners as black
    * `maskable` - full-bleed with the letter inside Android's safe zone, so
      it survives being cropped to a circle or other shape
  """
  use TedxWeb, :controller

  @variants ~w(rounded square maskable)

  def show(conn, params) do
    variant = if params["variant"] in @variants, do: params["variant"], else: "rounded"

    conn
    |> put_root_layout(false)
    |> put_layout(false)
    |> render(:icon, variant: variant)
  end
end
