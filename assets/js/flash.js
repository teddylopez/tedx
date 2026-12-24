// Flash messages (rendered by CoreComponents.flash/1) are dismissed on click.
export function initFlash() {
  document.querySelectorAll("[data-flash]").forEach((el) => {
    el.addEventListener("click", () => el.remove())
  })
}
