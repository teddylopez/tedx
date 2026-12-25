// Site behaviour, in plain JavaScript. Pages are rendered by Phoenix
// controllers, so there is no LiveView socket to connect.
//
// This script is loaded with `defer`, so the DOM is parsed before it runs.

import { initNavbar, initMobileMenu, initHashScroll } from "./navbar"
import { initFlash } from "./flash"
import { initContactForm } from "./contact"
import { initAnalyticsOptOut } from "./analytics"
import { initHeroVideo } from "./hero"

initAnalyticsOptOut()
initNavbar()
initMobileMenu()
initHashScroll()
initFlash()
initContactForm()
initHeroVideo()
