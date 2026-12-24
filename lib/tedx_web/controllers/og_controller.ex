defmodule TedxWeb.OgController do
  @moduledoc """
  Renders the 1200x630 link-preview cards that get screenshotted into
  `priv/static/images/og/<id>.jpg`. Only routed in development
  (`/dev/og/:id`); see the README for regenerating the images.
  """
  use TedxWeb, :controller

  alias Tedx.PortfolioProjects

  def show(conn, %{"id" => id}) do
    conn
    |> put_root_layout(false)
    |> put_layout(false)
    |> render(:card, card(id))
  end

  defp card("home"), do: [kind: :home]
  defp card("portfolio"), do: [kind: :portfolio, projects: PortfolioProjects.all()]

  defp card(name) do
    case PortfolioProjects.get(name) do
      nil ->
        raise TedxWeb.PortfolioController.NotFoundError

      project ->
        {number, total} = PortfolioProjects.position(project)
        [kind: :project, project: project, number: number, total: total]
    end
  end
end
