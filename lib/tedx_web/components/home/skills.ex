defmodule TedxWeb.Home.Skills do
  use TedxWeb, :html

  def skills(assigns) do
    ~H"""
    <div id="skills" class="section light">
      <div class="container">
        <div class="inner-content">
          <div class="text-box">
            <p class="caption">Skills</p>
            <h1 class="header">TECHNICAL SKILLS</h1>
            <p class="details">
              Elixir, Phoenix, LiveView, Ecto, Ruby on Rails, JavaScript, Angular/React/Vue frameworks/libraries, Node.js, Alpine.js, Swift, Python, data visualization, object-oriented programming, functional programming, SQL, Postgresql and relational databases, responsive design
            </p>
          </div>
          <div class="image-box">
            <div class="image-wrapper">
              <%!-- Decorative: empty alt so screen readers skip it. --%>
              <img src={~p"/images/mission_impossible.svg"} alt="" />
            </div>
          </div>
        </div>
      </div>
    </div>
    """
  end
end
