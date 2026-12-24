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
      nil -> raise NotFoundError
      project -> render(conn, :show, project: project, page_title: "tedlopez | #{project.title}")
    end
  end
end
