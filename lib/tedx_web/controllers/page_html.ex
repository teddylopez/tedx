defmodule TedxWeb.PageHTML do
  @moduledoc """
  Pages rendered by `TedxWeb.PageController`.

  See the `page_html` directory for the templates.
  """
  use TedxWeb, :html

  import TedxWeb.Home.{Hero, AboutMe, Skills, Experience, Carousel, Interests, Contact}

  embed_templates "page_html/*"

  @doc "schema.org Person data, so search engines know who the site is about."
  def person_json_ld do
    Jason.encode!(
      %{
        "@context" => "https://schema.org",
        "@type" => "Person",
        "name" => "Ted López",
        "jobTitle" => "Software Developer",
        "url" => TedxWeb.Endpoint.url(),
        "image" => url(~p"/images/trophy.webp"),
        "address" => %{
          "@type" => "PostalAddress",
          "addressLocality" => "St. Petersburg",
          "addressRegion" => "FL",
          "addressCountry" => "US"
        },
        "sameAs" => ["https://github.com/teddylopez", "https://www.linkedin.com/in/tedmlopez/"]
      },
      escape: :html_safe
    )
  end
end
