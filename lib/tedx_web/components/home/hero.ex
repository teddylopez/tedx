defmodule TedxWeb.Home.Hero do
  use TedxWeb, :html

  alias Tedx.VideoLinks

  def hero(assigns) do
    assigns = assign(assigns, :video, Enum.random(VideoLinks.all()))

    ~H"""
    <div id="hero-container">
      <div id="video-container"></div>
      <%!-- No src: assets/js/hero.js sets it on screens wide enough to show the
           video, so phones (where hero.css hides it) don't download it. --%>
      <video autoplay loop muted playsinline data-src={@video}></video>
      <div id="banner">
        <p>Full Stack Developer</p>
        <small>☀️ St. Petersburg, Florida 🐊</small>
      </div>
    </div>
    """
  end
end
