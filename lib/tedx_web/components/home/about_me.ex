defmodule TedxWeb.Home.AboutMe do
  use TedxWeb, :html

  def about_me(assigns) do
    ~H"""
    <div id="about-me" class="section dark">
      <div class="container">
        <div class="inner-content">
          <div class="text-box">
            <p class="caption">About me</p>
            <h1 class="header">TED LÓPEZ</h1>
            <p class="details">
              Software engineer and web developer supporting baseball research &amp; development, healthcare, defense, technology, and venture capital industries.
            </p>
          </div>
          <div class="image-box">
            <div class="image-wrapper">
              <img
                src={~p"/images/trophy.webp"}
                width="800"
                height="803"
                alt="Ted López with the Washington Nationals' 2019 World Series trophy"
              />
            </div>
          </div>
        </div>
      </div>
    </div>
    """
  end
end
