defmodule TedxWeb.Router do
  use TedxWeb, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_flash
    plug :put_root_layout, html: {TedxWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  scope "/", TedxWeb do
    pipe_through :browser

    get "/", PageController, :home
    get "/portfolio", PortfolioController, :index
    get "/portfolio/:id", PortfolioController, :show
    post "/contact", ContactController, :create
  end

  # Preview emails sent with the Local adapter at /dev/mailbox in development.
  if Application.compile_env(:tedx, :dev_routes) do
    scope "/dev" do
      pipe_through :browser

      forward "/mailbox", Plug.Swoosh.MailboxPreview
    end
  end
end
