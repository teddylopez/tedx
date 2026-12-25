defmodule TedxWeb.ErrorHTML do
  @moduledoc """
  Error pages for HTML requests (see `render_errors` in config/config.exs).

  404 and 500 get styled pages (`error_html/*.html.heex`). They render
  without the site layout on purpose, so an error page can't fail because of
  whatever caused the error. Other statuses fall back to plain text. Preview
  them in development at `/dev/errors/404` and `/dev/errors/500`.
  """
  use TedxWeb, :html

  embed_templates "error_html/*"

  def render(template, _assigns) do
    Phoenix.Controller.status_message_from_template(template)
  end

  attr :status, :integer, required: true
  attr :title, :string, required: true, doc: "for the browser tab"
  attr :heading, :string, required: true
  attr :screen, :atom, values: [:static, :bars], required: true, doc: "what the TV shows"
  attr :screen_label, :string, required: true, doc: "the caption on the TV, e.g. NO SIGNAL"
  slot :inner_block, required: true, doc: "the explanation under the heading"

  def error_page(assigns) do
    ~H"""
    <!DOCTYPE html>
    <html lang="en">
      <head>
        <meta charset="utf-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <meta name="robots" content="noindex" />
        <title>{@title} · Ted López</title>
        <link rel="icon" href={~p"/favicon.ico"} sizes="16x16 32x32 48x48" />
        <link
          href="https://fonts.googleapis.com/css2?family=Roboto+Mono:wght@400;700&family=Permanent+Marker&display=swap"
          rel="stylesheet"
        />
        <link rel="stylesheet" href={~p"/assets/app.css"} />
      </head>
      <body>
        <div class="error-page">
          <a href={~p"/"} class="error-brand">tedlopez</a>
          <main class="error-card">
            <p class="error-tag">Error {@status}</p>
            <%!-- An old TV: animated static or color bars, drawn in CSS (error.css). --%>
            <div class={["tv-screen", "tv-#{@screen}"]} role="img" aria-label={@screen_label}>
              <div class="tv-picture"></div>
              <p class="tv-label" aria-hidden="true">{@screen_label}</p>
            </div>
            <h1 class="error-heading">{@heading}</h1>
            <p class="error-text">{render_slot(@inner_block)}</p>
            <div class="error-actions">
              <a href={~p"/"} class="pill pill-primary">Back home</a>
              <a href={~p"/portfolio"} class="pill pill-dark">See my work</a>
            </div>
          </main>
        </div>
      </body>
    </html>
    """
  end
end
