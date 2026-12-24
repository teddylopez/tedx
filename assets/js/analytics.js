// Lets the site owner opt a browser out of Umami analytics: open any page
// with ?analytics=off (or ?analytics=on to opt back in). Umami's script
// skips tracking while localStorage "umami.disabled" is set.
//
// app.js loads before Umami's script, so even the ?analytics=off visit
// itself isn't counted.
const KEY = "umami.disabled"

export function initAnalyticsOptOut() {
  const url = new URL(window.location.href)
  const setting = url.searchParams.get("analytics")
  if (setting !== "off" && setting !== "on") return

  try {
    if (setting === "off") localStorage.setItem(KEY, "1")
    else localStorage.removeItem(KEY)
  } catch {
    return // storage blocked (e.g. some private modes)
  }

  url.searchParams.delete("analytics")
  window.history.replaceState(null, "", url)

  showNotice(
    setting === "off"
      ? "Analytics is off in this browser."
      : "Analytics is back on in this browser."
  )
}

// A dismissible notice in the same style as flash messages.
function showNotice(text) {
  const notice = document.createElement("p")
  notice.className = "alert alert-info"
  notice.setAttribute("role", "status")
  notice.textContent = text
  notice.addEventListener("click", () => notice.remove())
  document.body.append(notice)
  window.setTimeout(() => notice.remove(), 5000)
}
