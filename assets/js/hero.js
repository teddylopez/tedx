// The hero video only shows on screens wider than 768px (hero.css hides it
// below that), but browsers download an autoplay video even when it's hidden.
// So the template leaves out its src, and this sets it only when the video
// will actually be seen, including if a narrow window is widened later.
const WIDE_ENOUGH = window.matchMedia("(min-width: 769px)")

export function initHeroVideo() {
  const video = document.querySelector("#hero-container video[data-src]")
  if (!video) return

  const load = () => {
    if (!WIDE_ENOUGH.matches || video.getAttribute("src")) return
    video.src = video.dataset.src
    video.play().catch(() => {}) // autoplay can be refused; the dark hero is fine
  }

  load()
  WIDE_ENOUGH.addEventListener("change", load)
}
