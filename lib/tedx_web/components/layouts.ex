defmodule TedxWeb.Layouts do
  @moduledoc """
  Layouts and site chrome.

  The root layout (`layouts/root.html.heex`) is the HTML skeleton set by the
  router. Page templates wrap their content in `app/1`, which adds the nav,
  mobile sidebar, flash messages, and footer.

  Markup and class names are ported from the legacy site's shared templates
  so the styles in `assets/css/site` apply unchanged.
  """
  use TedxWeb, :html

  embed_templates "layouts/*"

  @doc """
  Renders the site chrome around a page.

      <Layouts.app flash={@flash}>
        <h1>Content</h1>
      </Layouts.app>

  Pass `home` on the home page to show the in-page section links.
  """
  attr :flash, :map, required: true, doc: "the map of flash messages"
  attr :home, :boolean, default: false, doc: "show the home page section links in the nav"
  slot :inner_block, required: true

  def app(assigns) do
    ~H"""
    <header>
      <section class="container">
        <.nav home={@home} />
        <.sidebar />
      </section>
    </header>
    <main class="container">
      <.flash_group flash={@flash} />
      {render_slot(@inner_block)}
    </main>
    <.footer />
    """
  end

  @doc """
  Description, canonical URL, and link-preview (Open Graph / Twitter card)
  tags for the page. See `TedxWeb.SEO`.
  """
  attr :title, :string, required: true
  attr :description, :string, required: true
  attr :image, :string, required: true, doc: "base name of a card in priv/static/images/og/"
  attr :path, :string, required: true, doc: "the request path, for the canonical URL"

  def seo_meta(assigns) do
    assigns =
      assign(assigns,
        canonical: TedxWeb.Endpoint.url() <> assigns.path,
        image_url: url(~p"/images/og/#{assigns.image <> ".jpg"}")
      )

    ~H"""
    <meta name="description" content={@description} />
    <link rel="canonical" href={@canonical} />
    <meta property="og:site_name" content="Ted López" />
    <meta property="og:type" content="website" />
    <meta property="og:locale" content="en_US" />
    <meta property="og:title" content={@title} />
    <meta property="og:description" content={@description} />
    <meta property="og:url" content={@canonical} />
    <meta property="og:image" content={@image_url} />
    <meta property="og:image:width" content="1200" />
    <meta property="og:image:height" content="630" />
    <meta property="og:image:alt" content={@title} />
    <meta name="twitter:card" content="summary_large_image" />
    <meta name="twitter:title" content={@title} />
    <meta name="twitter:description" content={@description} />
    <meta name="twitter:image" content={@image_url} />
    """
  end

  @doc """
  The Umami website ID, or nil when analytics is off (it is only set in
  production, from UMAMI_WEBSITE_ID; see config/runtime.exs).
  """
  def umami_website_id, do: Application.get_env(:tedx, :umami_website_id)

  attr :home, :boolean, default: false

  defp nav(assigns) do
    ~H"""
    <nav id="nav">
      <div class="inner-content">
        <.link href={~p"/"} class="brand">tedlopez</.link>

        <button
          type="button"
          id="mobile-icon"
          data-menu-toggle
          aria-controls="sidebar"
          aria-expanded="false"
          aria-label="Open menu"
        >
          <svg
            stroke="currentColor"
            fill="currentColor"
            stroke-width="0"
            viewBox="0 0 512 512"
            height="1em"
            width="1em"
            xmlns="http://www.w3.org/2000/svg"
            aria-hidden="true"
          >
            <path d="M294.396 52.127c-17.944.066-35.777 1.834-52.886 4.746-86.727 14.76-135.612 53.467-161.99 107.824 31.215-2.434 62.002-5.024 91.966-4.838 24.114.15 47.696 2.097 70.54 7.37 15.15 3.5 24.652 16.647 27.607 31.735 2.954 15.088.858 32.92-5.055 51.553l-.287.904-.468.826c-7.762 13.64-24.263 24.498-45.295 35.994-21.032 11.497-46.695 22.693-72.27 32.428-25.574 9.735-51.012 17.98-71.575 23.437-7.254 1.925-13.85 3.48-19.735 4.657 2.275 31.13 6.562 63.38 12.008 95.98 140.118-38.25 273.5-79.888 403.51-123.254 25.935-44.457 29.927-86.448 16.967-126.734-22.393-69.605-60.9-107.048-105.215-126.168-27.696-11.95-57.913-16.57-87.82-16.46zM130.184 179.205c-9.06.51-18.265 1.156-27.532 1.836L59.31 329.386c3.384-.79 6.936-1.663 10.754-2.676 4.004-1.063 8.27-2.27 12.66-3.554 10.022-31.07 43.3-131.415 47.46-143.95zm-46.7 3.262c-10.868.826-21.824 1.654-32.908 2.37-.32.445-.714.947-1.318 2.267-1.58 3.45-3.375 9.418-4.912 16.724-3.075 14.612-5.37 34.727-6.705 54.877-1.333 20.15-1.73 40.438-1.193 55.582.268 7.572.79 13.905 1.442 17.96.048.306.078.312.13.59.46-.01 1.033-.044 1.546-.064l43.918-150.306zM224 183c-15.596 0-28.66 12.582-28.66 28.152s13.064 28.155 28.66 28.155 28.66-12.584 28.66-28.155c0-15.57-13.064-28.152-28.66-28.152zm0 18c6.12 0 10.66 4.567 10.66 10.152 0 5.586-4.54 10.155-10.66 10.155s-10.66-4.57-10.66-10.155c0-5.585 4.54-10.152 10.66-10.152zm230.19 144.865C330.383 386.852 203.285 426.23 70.054 462.56c.413 2.317.81 4.63 1.232 6.948 147.607-26.65 255.974-68.965 371.36-109.164 4.118-4.857 7.947-9.68 11.546-14.48z">
            </path>
          </svg>
        </button>

        <ul :if={@home} class="nav-menu" id="nav-menu">
          <li class="about-me"><a href="#about-me">About Me</a></li>
          <li class="skills"><a href="#skills">Skills</a></li>
          <li class="experience"><a href="#experience">Experience</a></li>
          <li class="contact"><a href="#contact">Contact</a></li>
        </ul>

        <div class="nav-button button">
          <.link href={~p"/portfolio"} data-umami-event="nav-portfolio">Portfolio</.link>
        </div>
      </div>
    </nav>
    """
  end

  # Full-screen mobile menu. Opened and closed by assets/js/navbar.js, which
  # swaps the open/closed classes and the inert attribute.
  defp sidebar(assigns) do
    ~H"""
    <div id="sidebar" class="closed" inert>
      <div class="frown">
        <button type="button" data-menu-toggle aria-label="Close menu">
          <svg
            stroke="currentColor"
            fill="none"
            stroke-width="0"
            viewBox="0 0 24 24"
            height="1em"
            width="1em"
            xmlns="http://www.w3.org/2000/svg"
            aria-hidden="true"
          >
            <path
              d="M9 11C9.55228 11 10 10.5523 10 10C10 9.44772 9.55228 9 9 9C8.44772 9 8 9.44772 8 10C8 10.5523 8.44772 11 9 11Z"
              fill="currentColor"
            >
            </path>
            <path
              d="M14 17C14 15.8954 13.1046 15 12 15C10.8954 15 10 15.8954 10 17H8C8 14.7909 9.79086 13 12 13C14.2091 13 16 14.7909 16 17H14Z"
              fill="currentColor"
            >
            </path>
            <path
              d="M16 10C16 10.5523 15.5523 11 15 11C14.4477 11 14 10.5523 14 10C14 9.44772 14.4477 9 15 9C15.5523 9 16 9.44772 16 10Z"
              fill="currentColor"
            >
            </path>
            <path
              fill-rule="evenodd"
              clip-rule="evenodd"
              d="M22 12C22 17.5228 17.5228 22 12 22C6.47715 22 2 17.5228 2 12C2 6.47715 6.47715 2 12 2C17.5228 2 22 6.47715 22 12ZM20 12C20 16.4183 16.4183 20 12 20C7.58172 20 4 16.4183 4 12C4 7.58172 7.58172 4 12 4C16.4183 4 20 7.58172 20 12Z"
              fill="currentColor"
            >
            </path>
          </svg>
        </button>
      </div>
      <div class="flex">
        <div>
          <ul>
            <li><.link href={~p"/"} data-menu-close>tedlopez</.link></li>
            <li>
              <.link href={~p"/portfolio"} data-menu-close data-umami-event="nav-portfolio">
                Portfolio
              </.link>
            </li>
            <li>
              <a
                href="https://github.com/teddylopez"
                target="_blank"
                rel="noopener"
                data-umami-event="github"
              >
                Github
              </a>
            </li>
            <li>
              <a
                href="https://www.linkedin.com/in/tedmlopez/"
                target="_blank"
                rel="noopener"
                data-umami-event="linkedin"
              >
                LinkedIn
              </a>
            </li>
          </ul>
        </div>
      </div>
    </div>
    """
  end

  defp footer(assigns) do
    ~H"""
    <footer>
      <div class="container">
        <section>
          <div class="inner-content">
            <.link href={~p"/"} class="brand">tedlopez</.link>
            <div class="details">
              <small class="contact">
                <a href="tel:+12402717135" class="contact-link">240-271-7135</a>
                <span class="contact-sep" aria-hidden="true">·</span>
                <a href="mailto:tedmlopez@gmail.com" class="contact-link">tedmlopez@gmail.com</a>
              </small>
              <small>tedlopez © {Date.utc_today().year} All Rights Reserved</small>
            </div>
            <div class="icons">
              <a
                href="https://www.linkedin.com/in/tedmlopez/"
                target="_blank"
                rel="noopener"
                aria-label="LinkedIn"
                data-umami-event="linkedin"
              >
                <svg
                  stroke="currentColor"
                  fill="currentColor"
                  stroke-width="0"
                  viewBox="0 0 448 512"
                  height="1.5rem"
                  width="1.5rem"
                  xmlns="http://www.w3.org/2000/svg"
                  aria-hidden="true"
                >
                  <path d="M416 32H31.9C14.3 32 0 46.5 0 64.3v383.4C0 465.5 14.3 480 31.9 480H416c17.6 0 32-14.5 32-32.3V64.3c0-17.8-14.4-32.3-32-32.3zM135.4 416H69V202.2h66.5V416zm-33.2-243c-21.3 0-38.5-17.3-38.5-38.5S80.9 96 102.2 96c21.2 0 38.5 17.3 38.5 38.5 0 21.3-17.2 38.5-38.5 38.5zm282.1 243h-66.4V312c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9V416h-66.4V202.2h63.7v29.2h.9c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9V416z">
                  </path>
                </svg>
              </a>
              <a
                href="https://github.com/teddylopez"
                target="_blank"
                rel="noopener"
                aria-label="GitHub"
                data-umami-event="github"
              >
                <svg
                  stroke="currentColor"
                  fill="currentColor"
                  stroke-width="0"
                  version="1.1"
                  viewBox="0 0 32 32"
                  height="2rem"
                  width="2rem"
                  xmlns="http://www.w3.org/2000/svg"
                  aria-hidden="true"
                >
                  <path d="M16 5.343c-6.196 0-11.219 5.023-11.219 11.219 0 4.957 3.214 9.162 7.673 10.645 0.561 0.103 0.766-0.244 0.766-0.54 0-0.267-0.010-1.152-0.016-2.088-3.12 0.678-3.779-1.323-3.779-1.323-0.511-1.296-1.246-1.641-1.246-1.641-1.020-0.696 0.077-0.682 0.077-0.682 1.126 0.078 1.72 1.156 1.72 1.156 1.001 1.715 2.627 1.219 3.265 0.931 0.102-0.723 0.392-1.219 0.712-1.498-2.49-0.283-5.11-1.246-5.11-5.545 0-1.226 0.438-2.225 1.154-3.011-0.114-0.285-0.501-1.426 0.111-2.97 0 0 0.941-0.301 3.085 1.15 0.894-0.25 1.854-0.373 2.807-0.377 0.953 0.004 1.913 0.129 2.809 0.379 2.14-1.453 3.083-1.15 3.083-1.15 0.613 1.545 0.227 2.685 0.112 2.969 0.719 0.785 1.153 1.785 1.153 3.011 0 4.31-2.624 5.259-5.123 5.537 0.404 0.348 0.761 1.030 0.761 2.076 0 1.5-0.015 2.709-0.015 3.079 0 0.299 0.204 0.648 0.772 0.538 4.455-1.486 7.666-5.69 7.666-10.645 0-6.195-5.023-11.219-11.219-11.219z">
                  </path>
                </svg>
              </a>
            </div>
          </div>
        </section>
      </div>
    </footer>
    """
  end
end
