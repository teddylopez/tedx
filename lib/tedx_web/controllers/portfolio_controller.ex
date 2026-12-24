defmodule TedxWeb.PortfolioController do
  use TedxWeb, :controller

  alias Tedx.PortfolioProjects
  alias TedxWeb.SEO

  defmodule NotFoundError do
    @moduledoc "Raised for an unknown project; rendered as a 404."
    defexception message: "project not found", plug_status: 404
  end

  def index(conn, _params) do
    projects = PortfolioProjects.all()

    render(conn, :index,
      projects: projects,
      page_title: SEO.title("My Work"),
      meta_description:
        "#{length(projects)} projects by Ted López: baseball analytics tools, data " <>
          "visualizations, and web apps built with Elixir, Phoenix, Ruby on Rails, React, and Vue.",
      og_image: "portfolio"
    )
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
          page_title: SEO.title(project.title),
          meta_description: SEO.truncate(project.desc),
          og_image: project.name
        )
    end
  end
end
