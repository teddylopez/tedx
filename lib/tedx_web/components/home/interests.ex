defmodule TedxWeb.Home.Interests do
  use TedxWeb, :html

  def interests(assigns) do
    ~H"""
    <div id="interests" class="section light">
      <div class="container">
        <div class="inner-content">
          <div class="text-box">
            <p class="caption">What Else</p>
            <h2 class="header">INTERESTS</h2>
            <p class="details">
              Florida transplant that enjoys sports and live music.
              Musician, surfer, member of the Washingtonian Pizza Society.
            </p>
          </div>
          <div class="image-box">
            <div class="image-wrapper">
              <%!-- Decorative: empty alt so screen readers skip it. --%>
              <img src={~p"/images/surfer.svg"} alt="" />
            </div>
          </div>
        </div>
      </div>
    </div>
    """
  end
end
