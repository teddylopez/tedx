defmodule TedxWeb.Layouts do
  @moduledoc """
  Layouts for the site.

  The root layout (`layouts/root.html.heex`) is the HTML skeleton set by the
  router. Page templates wrap their content in `app/1`, which adds the nav,
  mobile sidebar, flash messages, and footer.
  """
  use TedxWeb, :html

  embed_templates "layouts/*"

  @doc """
  Renders the site chrome around a page.

      <Layouts.app flash={@flash}>
        <h1>Content</h1>
      </Layouts.app>
  """
  attr :flash, :map, required: true, doc: "the map of flash messages"
  slot :inner_block, required: true

  def app(assigns) do
    ~H"""
    <header>
      <.nav />
      <.sidebar />
    </header>
    <main>
      <.flash_group flash={@flash} />
      {render_slot(@inner_block)}
    </main>
    <.footer />
    """
  end
end
