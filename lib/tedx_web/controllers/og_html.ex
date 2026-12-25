defmodule TedxWeb.OgHTML do
  @moduledoc "Templates for the link-preview cards. See `TedxWeb.OgController`."
  use TedxWeb, :html

  embed_templates "og_html/*"

  # Shrink long project titles so they fit in two lines (Bungee is wide).
  def title_size(title) when byte_size(title) > 14, do: 54
  def title_size(title) when byte_size(title) > 9, do: 62
  def title_size(_title), do: 72
end
