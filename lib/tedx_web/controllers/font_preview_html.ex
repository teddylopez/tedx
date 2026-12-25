defmodule TedxWeb.FontPreviewHTML do
  use TedxWeb, :html

  def index(assigns) do
    ~H"""
    <!DOCTYPE html>
    <html lang="en">
      <head>
        <meta charset="utf-8" />
        <title>Font preview · dev</title>
        <link href={TedxWeb.FontPreview.google_fonts_url()} rel="stylesheet" />
        <%!-- For the self-hosted site fonts (@font-face in base.css). --%>
        <link rel="stylesheet" href={~p"/assets/app.css"} />
        <style>
          body { margin: 0; padding: 32px; background: #1b1b1f; color: #eee; font: 14px -apple-system, Helvetica, sans-serif; }
          h1 { margin: 0 0 6px; font-size: 22px; }
          .intro { margin: 0 0 28px; color: #aaa; }
          .grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(520px, 1fr)); gap: 24px; }
          .card { overflow: hidden; border-radius: 12px; background: #fffdf6; color: #101522; }
          .hero { padding: 26px 28px; color: #fff; background: linear-gradient(226deg, #0d47a1, #ff1744); }
          .label { display: inline-block; margin-bottom: 14px; padding: 3px 8px; font: 700 11px -apple-system, sans-serif; letter-spacing: 1px; color: #fff; background: #000; }
          .display { line-height: 1.05; transform: rotate(-3deg); transform-origin: left;
                     text-shadow: #000 3px 3px 0, #000 -1px -1px 0, #000 1px -1px 0, #000 -1px 1px 0, #000 5px 5px 0; }
          .body { padding: 20px 28px 24px; }
          .links { display: flex; gap: 14px; margin-top: 14px; font: 600 13px -apple-system, sans-serif; }
          .links a { color: #c2185b; }
        </style>
      </head>
      <body>
        <h1>Font pairings</h1>
        <p class="intro">
          Pick one to preview it across the real site; the dev-only panel in the corner of every page switches between them too.
        </p>
        <div class="grid">
          <div :for={p <- @pairings} class="card">
            <div class="hero">
              <span class="label">{String.upcase(p.label)}</span>
              <div
                class="display"
                style={"font-family:#{p.display || "Bungee"};font-weight:#{p.weight || 400};font-style:#{p.style || "normal"};font-size:54px"}
              >
                Full Stack Developer
              </div>
            </div>
            <div class="body" style={"font-family:#{p.body || "'IBM Plex Mono', monospace"}"}>
              <div style={"font-family:#{p.display || "Bungee"};font-weight:#{p.weight || 400};font-style:#{p.style || "normal"};font-size:34px;margin-bottom:8px"}>
                Technical Skills
              </div>
              <div style="line-height:1.6">
                Elixir, Phoenix and LiveView, Ruby on Rails, JavaScript, React, Python, SQL.
                I think his arm's about to fall off!
              </div>
              <div class="links">
                <a href={"/?font=#{p.key}"}>Preview home page →</a>
                <a href={"/portfolio?font=#{p.key}"}>Portfolio →</a>
                <a href={"/portfolio/covid?font=#{p.key}"}>Project page →</a>
              </div>
            </div>
          </div>
        </div>
      </body>
    </html>
    """
  end
end
