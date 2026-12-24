defmodule TedxWeb do
  @moduledoc """
  The entrypoint for defining your web interface, such
  as controllers and components.

  Pages are rendered by plain controllers; there are no LiveViews and no
  websocket. `phoenix_live_view` is still a dependency because it provides
  `Phoenix.Component` and HEEx.

  This can be used in your application as:

      use TedxWeb, :controller
      use TedxWeb, :html

  The definitions below will be executed for every controller,
  component, etc, so keep them short and clean, focused
  on imports, uses and aliases.

  Do NOT define functions inside the quoted expressions
  below. Instead, define additional modules and import
  those modules here.
  """

  # Top-level entries in priv/static that Plug.Static may serve. Anything not
  # listed here falls through to the router and 404s.
  def static_paths do
    ~w(assets fonts images robots.txt manifest.json browserconfig.xml
       favicon.ico favicon.png favicon-16x16.png favicon-32x32.png
       apple-touch-icon.png android-chrome-192x192.png android-chrome-512x512.png
       mstile-150x150.png safari-pinned-tab.svg)
  end

  def router do
    quote do
      use Phoenix.Router, helpers: false

      # Import common connection and controller functions to use in pipelines
      import Plug.Conn
      import Phoenix.Controller
    end
  end

  def controller do
    quote do
      use Phoenix.Controller, formats: [:html, :json]

      import Plug.Conn
      use Gettext, backend: TedxWeb.Gettext

      unquote(verified_routes())
    end
  end

  def html do
    quote do
      use Phoenix.Component

      # Import convenience functions from controllers
      import Phoenix.Controller,
        only: [get_csrf_token: 0, view_module: 1, view_template: 1]

      # Include general helpers for rendering HTML
      unquote(html_helpers())
    end
  end

  defp html_helpers do
    quote do
      # HTML escaping functionality
      import Phoenix.HTML
      # Core UI components and translation
      import TedxWeb.CoreComponents
      use Gettext, backend: TedxWeb.Gettext

      alias TedxWeb.Layouts

      # Routes generation with the ~p sigil
      unquote(verified_routes())
    end
  end

  def verified_routes do
    quote do
      use Phoenix.VerifiedRoutes,
        endpoint: TedxWeb.Endpoint,
        router: TedxWeb.Router,
        statics: TedxWeb.static_paths()
    end
  end

  @doc """
  When used, dispatch to the appropriate controller/live_view/etc.
  """
  defmacro __using__(which) when is_atom(which) do
    apply(__MODULE__, which, [])
  end
end
