defmodule TedxWeb.PageController do
  use TedxWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
