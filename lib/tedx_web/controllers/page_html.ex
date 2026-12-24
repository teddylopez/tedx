defmodule TedxWeb.PageHTML do
  @moduledoc """
  Pages rendered by `TedxWeb.PageController`.

  See the `page_html` directory for the templates.
  """
  use TedxWeb, :html

  import TedxWeb.Home.{Hero, AboutMe, Skills, Experience, Carousel, Interests, Contact}

  embed_templates "page_html/*"
end
