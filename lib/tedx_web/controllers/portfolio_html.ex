defmodule TedxWeb.PortfolioHTML do
  @moduledoc """
  Pages rendered by `TedxWeb.PortfolioController`.

  See the `portfolio_html` directory for the templates.
  """
  use TedxWeb, :html

  embed_templates "portfolio_html/*"

  attr :project, :map, required: true

  def project_preview(assigns) do
    ~H"""
    <div class="project-container">
      <.link
        href={~p"/portfolio/#{@project.name}"}
        data-umami-event="open-project"
        data-umami-event-project={@project.name}
      >
        <img src={~p"/images/thumbnails/#{@project.name <> "_thumb.png"}"} alt="" />
        <h3>{@project.title}</h3>
        <h4>{@project.subtitle}</h4>
      </.link>
    </div>
    """
  end
end
