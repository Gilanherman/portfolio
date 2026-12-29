# Portfolio (public site)

The public page. **Never edit `index.html` by hand** — it is regenerated on every build.

```
portfolio/
├── data/portfolio.json     ← source of truth: name, contact, works, approach, about
├── index.template.html     ← the design (HTML/CSS). Touch this only to change the look
├── index.html              ← generated. Do not edit.
├── deploy.sh               ← publishes to GitHub Pages
├── preview.sh              ← build + local preview
└── .nojekyll               ← required by GitHub Pages (without it, underscore files break)
```

## Updating the page

```bash
cd ~/Screenplay
python3 tools/portfolio.py build     # data/portfolio.json -> index.html
python3 tools/portfolio.py check     # what still needs a real value before publishing
python3 tools/portfolio.py ls        # which work comes from which folder
```

`build` deliberately fails if unrendered `{{ }}` tags or empty elements remain, and prints the
list of `TODO` values that have not been filled in yet. Publishing is blocked while placeholders
remain.

## Adding a work

Add one object to the `works` array in `data/portfolio.json`:

```json
{
  "title": "שם בעברית",
  "title_latin": "Latin Title",
  "type": "סרט קצר",
  "year": "2027",
  "facts": ["14 עמודים", "טיוטה שלישית"],
  "status": "ready",
  "status_text": "מוכן",
  "logline": "משפט אחד: דמות, רצון, מכשול.",
  "logline_source": "canon",
  "project": "02_drafts/שם-התיקייה"
}
```

`status` is `ready` (highlighted in gold), `draft` or `idea`.
`logline_source`: `canon` = approved by Gilan, `proposal` = written by an agent and awaiting his
sign-off. `build` prints every `proposal` so no invented line goes live silently.
`facts` and the on-page labels are Hebrew because the page itself is Hebrew — that is content,
not documentation.

## Publishing

```bash
cd ~/Screenplay/portfolio
./deploy.sh          # build, check, push to Gilanherman/portfolio, and confirm Pages is serving
```

The script pushes over SSH (the key on this machine is authorised), then checks whether the site
is live and prints the remaining manual steps if it is not. **The repository must be public** —
free GitHub Pages does not serve a private repo.

Live at **https://gilanherman.github.io/portfolio/** — from here on, every update is one
`./deploy.sh`. `gh` is not logged in on this machine; anything that needs the GitHub API (pages
settings, visibility) needs one `gh auth login`, but the push itself does not.

## Local preview

```bash
./preview.sh         # http://127.0.0.1:8123
open index.html      # file:// works too — the page is self-contained, no fetch, no client build
```

## What holds for this page

- **Fully static content** — no network-dependent JS, no fetch. Works without JavaScript, prints
  to a clean PDF (Ctrl/Cmd-P), and screenshots well in any browser.
- **Full RTL**: `dir="rtl"` on `<html>`, Hebrew webfonts (Frank Ruhl Libre + Heebo) with system
  fallbacks.
- **Animation is an enhancement only**: the `anim` class is added by JS, so without JS everything
  shows.
- **No full scripts are published** — the page is a summary; pages are sent on request.
