defmodule TedxWeb.FontPreview do
  @moduledoc """
  Development-only font switcher, for trying display/body font pairings on
  the real pages.

  When the dev routes are enabled (dev.exs only), the root layout loads
  the candidate fonts and renders `panel/1`: a small picker that sets the
  `--font-display`, `--font-body`, `--display-weight`, and `--display-style`
  CSS variables (see assets/css/site/base.css). The choice is kept in
  localStorage, and `?font=<key>` in any URL selects a pairing (`?tilt=on`
  tilts the headlines). `/dev/fonts` shows them side by side.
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

  @doc "The floating picker. Rendered by the root layout when enabled."
  def panel(assigns) do
    assigns =
      assign(assigns,
        options: Enum.map(@pairings, &{&1.label, &1.key}),
        data:
          Jason.encode!(
            Enum.map(@pairings, &Map.take(&1, [:key, :display, :body, :weight, :style]))
          )
      )

    ~H"""
    <div
      id="font-preview"
      data-pairings={@data}
      style="position:fixed;left:16px;bottom:16px;z-index:1000;padding:10px 12px;background:#010606;color:#fff;font:12px/1.4 -apple-system,Helvetica,sans-serif;border:2px solid #ff1744;border-radius:10px;box-shadow:4px 4px 0 #ff1744"
    >
      <label style="display:block;margin-bottom:6px;font-weight:700;letter-spacing:1px">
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
        const pairings = JSON.parse(panel.dataset.pairings)
        const KEY = "font-preview"

        // ?font=<key> picks a pairing, then is removed from the address bar.
        const url = new URL(window.location.href)
        if (url.searchParams.has("font")) {
          localStorage.setItem(KEY, url.searchParams.get("font"))
          url.searchParams.delete("font")
          history.replaceState(null, "", url)
        }

        const vars = { "--font-display": "display", "--font-body": "body",
                       "--display-weight": "weight", "--display-style": "style" }
        const apply = (key) => {
          const pairing = pairings.find((p) => p.key === key) || pairings[0]
          const root = document.documentElement.style
          for (const [name, field] of Object.entries(vars)) {
            pairing[field] ? root.setProperty(name, pairing[field]) : root.removeProperty(name)
          }
          select.value = pairing.key
          localStorage.setItem(KEY, pairing.key)
        }

        select.addEventListener("change", () => apply(select.value))
        apply(localStorage.getItem(KEY))

        // Headline tilt: checked sets --headline-tilt to 1 (the site default is straight).
        const tilt = document.getElementById("font-preview-tilt")
        const applyTilt = (on) => {
          on ? document.documentElement.style.setProperty("--headline-tilt", "1")
             : document.documentElement.style.removeProperty("--headline-tilt")
          tilt.checked = on
          localStorage.setItem(KEY + "-tilt", on ? "on" : "off")
        }
        if (url.searchParams.has("tilt")) {
          localStorage.setItem(KEY + "-tilt", url.searchParams.get("tilt"))
          url.searchParams.delete("tilt")
          history.replaceState(null, "", url)
        }
        tilt.addEventListener("change", () => applyTilt(tilt.checked))
        applyTilt(localStorage.getItem(KEY + "-tilt") === "on")
      })()
    </script>
    """
  end
end
