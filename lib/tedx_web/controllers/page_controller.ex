defmodule TedxWeb.PageController do
  use TedxWeb, :controller

  def home(conn, _params) do
    render(conn, :home, form: TedxWeb.Home.Contact.build_form())
  end
end
