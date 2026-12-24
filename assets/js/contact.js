// Like the legacy LiveView form, keep the contact form's submit button
// disabled until the browser's built-in validation (required, type=email,
// minlength) passes. Without JavaScript the button simply stays enabled.
export function initContactForm() {
  const form = document.getElementById("contact-form")
  if (!form) return

  const button = form.querySelector('button[type="submit"]')
  const update = () => {
    button.disabled = !form.checkValidity()
  }

  form.addEventListener("input", update)
  update()
}
