defmodule TedxWeb.PortfolioController do
  use TedxWeb, :controller

  alias Tedx.PortfolioProjects

  defmodule NotFoundError do
    @moduledoc "Raised for an unknown project; rendered as a 404."
    defexception message: "project not found", plug_status: 404
  end

  def index(conn, _params) do
    render(conn, :index, projects: PortfolioProjects.all(), page_title: "tedlopez | portfolio")
  end

  def show(conn, %{"id" => id}) do
    case PortfolioProjects.get(id) do
      nil ->
        raise NotFoundError

      project ->
        {previous, next} = PortfolioProjects.neighbors(project)
        {number, total} = PortfolioProjects.position(project)

        render(conn, :show,
          project: project,
          previous: previous,
          next: next,
          number: number,
          total: total,
          page_title: "tedlopez | #{project.title}"
        )
    end
  end
end
