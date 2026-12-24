defmodule TedxWeb.Home.Hero do
  use TedxWeb, :html

  alias Tedx.VideoLinks

  def hero(assigns) do
    assigns = assign(assigns, :video, Enum.random(VideoLinks.all()))

    ~H"""
    <div id="hero-container">
      <div id="video-container"></div>
      <video autoplay loop muted playsinline src={@video} type="video/mp4"></video>
      <div id="banner">
        <p>Full Stack Developer</p>
        <small>☀️ St. Petersburg, Florida 🐊</small>
      </div>
    </div>
    """
  end
end
