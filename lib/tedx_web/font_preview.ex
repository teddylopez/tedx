defmodule TedxWeb.FontPreview do
  @moduledoc """
  Development-only font switcher, for trying display/body font pairings on
  the real pages.

  When the dev routes are enabled (dev.exs only), the root layout loads
  the candidate fonts and renders `panel/1`: a small picker that sets the
  `--font-display`, `--font-body`, `--display-weight`, and `--display-style`
  CSS variables (see assets/css/site/base.css). The choice is kept in
  localStorage, and `?font=<key>` in any URL selects a pairing (`?tilt=on`
  tilts the headlines). The picker stays hidden until `?fonts=on`.
  `/dev/fonts` shows the pairings side by side.
  """
  use Phoenix.Component

  @pairings [
    # Whatever base.css sets (--font-display / --font-body): no overrides.
    %{
      key: "default",
      label: "Site default (Bungee + IBM Plex Mono)",
      display: nil,
      body: nil,
      weight: nil,
      style: nil,
      families: []
    },
    %{
      key: "marker",
      label: "Permanent Marker + Roboto Mono (the old look)",
      display: "'Permanent Marker', cursive",
      body: "'Roboto Mono', monospace",
      weight: "600",
      style: "normal",
      families: ["Permanent+Marker", "Roboto+Mono:wght@400;700"]
    },
    %{
      key: "bricolage",
      label: "Bricolage Grotesque + Space Mono",
      display: "'Bricolage Grotesque', sans-serif",
      body: "'Space Mono', monospace",
      weight: "800",
      style: "normal",
      families: ["Bricolage+Grotesque:wght@800", "Space+Mono:wght@400;700"]
    },
    %{
      key: "shrikhand",
      label: "Shrikhand + DM Mono",
      display: "'Shrikhand', cursive",
      body: "'DM Mono', monospace",
      weight: "400",
      style: "normal",
      families: ["Shrikhand", "DM+Mono:wght@400;500"]
    },
    %{
      key: "bungee",
      label: "Bungee + IBM Plex Mono",
      display: "'Bungee', sans-serif",
      body: "'IBM Plex Mono', monospace",
      weight: "400",
      style: "normal",
      families: ["Bungee", "IBM+Plex+Mono:wght@400;700"]
    },
    %{
      key: "syne",
      label: "Syne + JetBrains Mono",
      display: "'Syne', sans-serif",
      body: "'JetBrains Mono', monospace",
      weight: "800",
      style: "normal",
      families: ["Syne:wght@800", "JetBrains+Mono:wght@400;700"]
    },
    %{
      key: "fraunces",
      label: "Fraunces + Martian Mono",
      display: "'Fraunces', serif",
      body: "'Martian Mono', monospace",
      weight: "900",
      style: "italic",
      families: [
        "Fraunces:ital,opsz,wght,SOFT,WONK@1,9..144,900,100,1",
        "Martian+Mono:wght@400;700"
      ]
    },
    %{
      key: "unbounded",
      label: "Unbounded + Geist Mono",
      display: "'Unbounded', sans-serif",
      body: "'Geist Mono', monospace",
      weight: "900",
      style: "normal",
      families: ["Unbounded:wght@900", "Geist+Mono:wght@400;700"]
    },
    %{
      key: "anton",
      label: "Anton + Roboto Mono",
      display: "'Anton', sans-serif",
      body: "'Roboto Mono', monospace",
      weight: "400",
      style: "normal",
      families: ["Anton", "Roboto+Mono:wght@400;700"]
    }
  ]

  # On wherever the other /dev tools are (dev_routes, set in dev.exs only).
  def enabled?, do: Application.get_env(:tedx, :dev_routes, false)
  def pairings, do: @pairings

  @doc "One Google Fonts stylesheet with every candidate font (dev only)."
  def google_fonts_url do
    families = @pairings |> Enum.flat_map(& &1.families) |> Enum.uniq()

    "https://fonts.googleapis.com/css2?" <>
      Enum.map_join(families, "&", &"family=#{&1}") <> "&display=swap"
  end

  @doc """
  The floating picker. Rendered by the root layout when enabled, but hidden
  until turned on with `?fonts=on` (or `?font=<key>` / `?tilt=on`); its ×
  button (or `?fonts=off`) hides it again. While hidden, the site shows its
  real fonts and the candidate fonts aren't downloaded.
  """
  def panel(assigns) do
    assigns =
      assign(assigns,
        options: Enum.map(@pairings, &{&1.label, &1.key}),
        fonts_url: google_fonts_url(),
        data:
          Jason.encode!(
            Enum.map(@pairings, &Map.take(&1, [:key, :display, :body, :weight, :style]))
          )
      )

    ~H"""
    <div
      id="font-preview"
      hidden
      data-pairings={@data}
      data-fonts-url={@fonts_url}
      style="position:fixed;left:16px;bottom:16px;z-index:1000;padding:10px 12px;background:#010606;color:#fff;font:12px/1.4 -apple-system,Helvetica,sans-serif;border:2px solid #ff1744;border-radius:10px;box-shadow:4px 4px 0 #ff1744"
    >
      <button
        type="button"
        id="font-preview-close"
        title="Hide (bring it back with ?fonts=on)"
        aria-label="Hide font preview"
        style="position:absolute;top:4px;right:6px;padding:0 4px;background:none;border:0;color:#fff;font:16px/1 -apple-system,Helvetica,sans-serif;cursor:pointer"
      >
        ×
      </button>
      <label style="display:block;margin-bottom:6px;padding-right:20px;font-weight:700;letter-spacing:1px">
        FONT PREVIEW <span style="opacity:.6;font-weight:400">(dev only)</span>
      </label>
      <select
        id="font-preview-select"
        style="font:13px -apple-system,Helvetica,sans-serif;max-width:250px"
      >
        <option :for={{label, key} <- @options} value={key}>{label}</option>
      </select>
      <a href="/dev/fonts" style="margin-left:8px;color:#ffc9d2">compare all</a>
      <label style="display:block;margin-top:6px">
        <input type="checkbox" id="font-preview-tilt" /> tilted headlines
      </label>
    </div>
    <script>
      (() => {
        const panel = document.getElementById("font-preview")
        const select = document.getElementById("font-preview-select")
        const tilt = document.getElementById("font-preview-tilt")
        const root = document.documentElement.style
        const pairings = JSON.parse(panel.dataset.pairings)
        const KEY = "font-preview"

        // ?fonts=on|off, ?font=<key> and ?tilt=on|off are saved, then removed
        // from the address bar. Choosing a font or tilt also turns the panel on.
        const url = new URL(window.location.href)
        const params = { fonts: KEY + "-on", font: KEY, tilt: KEY + "-tilt" }
        for (const [param, storageKey] of Object.entries(params)) {
          if (!url.searchParams.has(param)) continue
          localStorage.setItem(storageKey, url.searchParams.get(param))
          if (param !== "fonts") localStorage.setItem(KEY + "-on", "on")
          url.searchParams.delete(param)
        }
        history.replaceState(null, "", url)

        const vars = { "--font-display": "display", "--font-body": "body",
                       "--display-weight": "weight", "--display-style": "style" }
        const reset = () => [...Object.keys(vars), "--headline-tilt"].forEach((n) => root.removeProperty(n))

        panel.querySelector("#font-preview-close").addEventListener("click", () => {
          localStorage.setItem(KEY + "-on", "off")
          panel.hidden = true
          reset()
        })

        // Hidden (the default): leave the site's own fonts alone.
        if (localStorage.getItem(KEY + "-on") !== "on") return

        const link = document.createElement("link")
        link.rel = "stylesheet"
        link.href = panel.dataset.fontsUrl
        document.head.append(link)
        panel.hidden = false

        const apply = (key) => {
          const pairing = pairings.find((p) => p.key === key) || pairings[0]
          for (const [name, field] of Object.entries(vars)) {
            pairing[field] ? root.setProperty(name, pairing[field]) : root.removeProperty(name)
          }
          select.value = pairing.key
          localStorage.setItem(KEY, pairing.key)
        }
        select.addEventListener("change", () => apply(select.value))
        apply(localStorage.getItem(KEY))

        // Headline tilt: checked sets --headline-tilt to 1 (the site default is straight).
        const applyTilt = (on) => {
          on ? root.setProperty("--headline-tilt", "1") : root.removeProperty("--headline-tilt")
          tilt.checked = on
          localStorage.setItem(KEY + "-tilt", on ? "on" : "off")
        }
        tilt.addEventListener("change", () => applyTilt(tilt.checked))
        applyTilt(localStorage.getItem(KEY + "-tilt") === "on")
      })()
    </script>
    """
  end
end
