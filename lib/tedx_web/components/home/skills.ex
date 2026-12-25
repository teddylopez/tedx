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
            <dl class="details skills-list">
              <div>
                <dt>Languages &amp; frameworks</dt>
                <dd>
                  Elixir, Phoenix and LiveView, Ruby, Ruby on Rails, JavaScript, React, Angular, Vue, Python, Swift, SQL
                </dd>
              </div>
              <div>
                <dt>Also</dt>
                <dd>
                  Data visualization, responsive design, functional and object-oriented programming
                </dd>
              </div>
            </dl>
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
