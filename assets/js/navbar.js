const NAV_HEIGHT = 80

// Darkens the fixed nav once the page scrolls, and underlines the nav link
// for the section currently in view. Links whose target section isn't on
// the page are skipped.
export function initNavbar() {
  const nav = document.getElementById("nav")
  if (!nav) return

  const sections = [...nav.querySelectorAll('#nav-menu a[href^="#"]')]
    .map((link) => ({
      item: link.closest("li"),
      target: document.getElementById(link.getAttribute("href").slice(1)),
    }))
    .filter(({ item, target }) => item && target)

  let ticking = false

  const update = () => {
    ticking = false
    nav.classList.toggle("scrolled-nav", window.scrollY >= 50)

    let current = null
    for (const section of sections) {
      if (window.scrollY > section.target.offsetTop - NAV_HEIGHT) current = section
    }
    for (const { item } of sections) item.classList.toggle("active", item === current?.item)
  }

  window.addEventListener(
    "scroll",
    () => {
      if (!ticking) {
        ticking = true
        window.requestAnimationFrame(update)
      }
    },
    { passive: true }
  )

  update()
}

// Opens and closes the full-screen mobile menu (#sidebar). Any element with
// data-menu-toggle toggles it; links with data-menu-close and the Escape key
// close it.
export function initMobileMenu() {
  const sidebar = document.getElementById("sidebar")
  if (!sidebar) return

  const toggles = document.querySelectorAll("[data-menu-toggle]")

  // The closed sidebar sits off-screen; `inert` also keeps its links out of
  // the tab order and away from screen readers.
  const setOpen = (open) => {
    sidebar.classList.toggle("open", open)
    sidebar.classList.toggle("closed", !open)
    sidebar.inert = !open
    toggles.forEach((el) => el.setAttribute("aria-expanded", String(open)))
  }

  toggles.forEach((el) =>
    el.addEventListener("click", () => setOpen(!sidebar.classList.contains("open")))
  )
  sidebar
    .querySelectorAll("[data-menu-close]")
    .forEach((el) => el.addEventListener("click", () => setOpen(false)))
  document.addEventListener("keydown", (event) => {
    if (event.key === "Escape") setOpen(false)
  })
}

// When a page loads with a #fragment (e.g. /#contact after sending the
// contact form), the browser scrolls before images above the target have
// loaded; they then push the target down. Re-scroll, without animation,
// once everything has loaded.
export function initHashScroll() {
  if (!window.location.hash) return

  window.addEventListener("load", () => {
    const target = document.getElementById(decodeURIComponent(window.location.hash.slice(1)))
    target?.scrollIntoView({ behavior: "instant", block: "start" })
  })
}
