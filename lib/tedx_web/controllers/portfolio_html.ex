defmodule TedxWeb.PortfolioHTML do
  @moduledoc """
  Pages rendered by `TedxWeb.PortfolioController`.

  See the `portfolio_html` directory for the templates.
  """
  use TedxWeb, :html

  embed_templates "portfolio_html/*"

  attr :project, :map, required: true
  attr :eager, :boolean, default: false, doc: "load the thumbnail right away (first row)"

  def project_preview(assigns) do
    ~H"""
    <li class="work-card">
      <.link
        href={~p"/portfolio/#{@project.name}"}
        class="work-link"
        data-umami-event="open-project"
        data-umami-event-project={@project.name}
      >
        <span class="work-thumb">
          <img
            src={~p"/images/thumbnails/#{@project.name <> "_thumb.webp"}"}
            alt=""
            loading={if @eager, do: "eager", else: "lazy"}
          />
        </span>
        <h2 class="work-title">{@project.title}</h2>
        <p class="work-subtitle">{@project.subtitle}</p>
      </.link>
    </li>
    """
  end
end
