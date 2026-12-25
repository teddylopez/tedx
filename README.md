# tedlopez.us

Personal portfolio site, served at <https://www.tedlopez.us>. A small
Phoenix 1.8 app: pages are rendered by plain controllers (no LiveView, no
websocket), styles are plain CSS, and the little interactivity there is
(mobile menu, nav highlighting, contact form validation) is vanilla JS.

## Development

```sh
mix setup        # deps, Tailwind and esbuild binaries, asset build
mix phx.server   # http://localhost:4000
mix test
```

Emails sent through the contact form in development are captured at
<http://localhost:4000/dev/mailbox> instead of being delivered.

## Layout

- `lib/tedx_web/controllers/` – `PageController` (home), `PortfolioController`
  (`/portfolio`, `/portfolio/:id`), `ContactController` (`POST /contact`)
- `lib/tedx_web/components/home/` – home page sections
- `lib/tedx_web/components/layouts.ex` – nav, mobile sidebar, footer
- `lib/tedx/` – content and logic: `Experience`, `PortfolioProjects`,
  `VideoLinks`, and `HateMail` (the contact form)
- `assets/css/site/` – the site's styles, ported from the original SCSS.
  Tailwind is loaded without its Preflight reset; see `assets/css/app.css`
- `assets/js/` – nav, mobile menu, flash messages, contact form

Portfolio images live in `priv/static/images/thumbnails/<name>_thumb.png`
and `priv/static/images/portfolio/<name>.png`, where `<name>` is the
project's `name` in `Tedx.PortfolioProjects`.

## Fonts

Headlines use Bungee and body text IBM Plex Mono, self-hosted from
`priv/static/fonts` (latin subset, SIL Open Font License). Both are set once,
as `--font-display` and `--font-body` in `assets/css/site/base.css`.

To try other pairings, run the dev server and add `?fonts=on` to any URL: a
font panel then switches the whole site between candidates
(`TedxWeb.FontPreview`) until you close it, and `/dev/fonts` shows them side
by side. To adopt one, self-host its files and
update the two variables; then regenerate the share cards.

## Contact form

Submissions are emailed through Gmail SMTP (`config/runtime.exs`). Gmail
requires an [App Password](https://myaccount.google.com/apppasswords), not
the account password. To try real delivery locally, put the credentials in
`.env` (git-ignored and docker-ignored):

```
EMAIL_USERNAME=you@gmail.com
EMAIL_PASSWORD=abcd efgh ijkl mnop
```

## Analytics

Production loads [Umami Cloud](https://umami.is) (cookie-free) when
`UMAMI_WEBSITE_ID` is set; see `fly.toml`. Key clicks carry
`data-umami-event` attributes and show up under Events in the dashboard.

To stop counting your own visits, open any page with `?analytics=off` in
each browser you use (`?analytics=on` undoes it). This sets Umami's
`umami.disabled` flag in that browser's local storage.

## Search and link previews

Every page gets a description, canonical URL, and Open Graph / Twitter card
tags (`TedxWeb.SEO`, rendered in the root layout). `/sitemap.xml` lists all
pages and `priv/static/robots.txt` points to it.

Share cards live in `priv/static/images/og/<id>.jpg` (1200x630): `home`,
`portfolio`, and one per project. They're HTML pages served in development at
`/dev/og/<id>` (see `TedxWeb.OgController`). After adding or changing a
project, regenerate them with the dev server running:

```sh
npm install --no-save playwright   # once
npx playwright install chromium    # once
node scripts/og_images.mjs
```

## Icons

The favicon and home-screen icons in `priv/static` (a cream marker "ó" on
red) come from the dev-only page `/dev/icon` (`TedxWeb.IconController`, with
`rounded`, `square`, and `maskable` variants). To change them, edit
`lib/tedx_web/controllers/icon_html/icon.html.heex` and, with the dev server
running, run `node scripts/icons.mjs` (same setup as the share cards above).
A straight Bungee "ó" is also designed: `ICON_FONT=bungee node scripts/icons.mjs`.

## Deployment (fly.io)

The app runs on [fly.io](https://fly.io) as app `tedx` in region `iad`;
see `fly.toml`. `fly deploy` builds the `Dockerfile` on fly's builders.

Production environment:

| Variable | Where | Purpose |
|---|---|---|
| `SECRET_KEY_BASE` | `fly secrets` | Signs cookies. Generate with `mix phx.gen.secret` |
| `EMAIL_USERNAME` | `fly secrets` | Gmail address the contact form sends from |
| `EMAIL_PASSWORD` | `fly secrets` | Gmail App Password for that address |
| `PHX_HOST` | `fly.toml` | Canonical host, `www.tedlopez.us` |
| `PHX_REDIRECT_HOSTS` | `fly.toml` | Hosts that 301 to `PHX_HOST` (bare `tedlopez.us`) |

```sh
fly deploy             # build and release
fly logs               # tail logs
fly secrets list       # names only
```
