defmodule TedxWeb.Home.Carousel do
  use TedxWeb, :html

  # The first image is repeated at the end so the slide animation
  # (@keyframes Slider) loops back to the start seamlessly.
  @images ~w(carousel_one carousel_two carousel_three carousel_four carousel_one)

  def carousel(assigns) do
    assigns = assign(assigns, :images, @images)

    ~H"""
    <div id="carousel">
      <div>
        <div class="overlay-link">
          <.link href={~p"/portfolio"} class="brand" data-umami-event="view-my-work">
            View My Work
          </.link>
        </div>
        <div id="slider">
          <figure>
            <img :for={image <- @images} src={~p"/images/carousel/#{image <> ".webp"}"} alt="" />
          </figure>
        </div>
      </div>
    </div>
    """
  end
end
