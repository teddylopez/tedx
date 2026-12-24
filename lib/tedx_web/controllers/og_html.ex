defmodule TedxWeb.OgHTML do
  @moduledoc "Templates for the link-preview cards. See `TedxWeb.OgController`."
  use TedxWeb, :html

  embed_templates "og_html/*"

  # Shrink long project titles so they fit in two lines.
  def title_size(title) when byte_size(title) > 14, do: 76
  def title_size(_title), do: 92
end
