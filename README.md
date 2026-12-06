# luissimaoaf.github.io

Source of <https://luissimaoaf.github.io>, a research portfolio. Plain Jekyll, built by GitHub Pages
from `main`; no plugins, no analytics.

## Edit

- Projects (cards and their order): `_data/projects.yml`; one page per project in `projects/<slug>.md`.
- Earlier publications: `_data/publications.yml`.
- Name, tagline and header links (CV, GitHub, LinkedIn, email): `_config.yml`. An empty value hides the button.
- Style: `assets/css/main.css` (accent colour in `--accent`).

## Thumbnails

Card images are generated, not hand-made: `make thumbs` converts each project's own figure (made by
that repository's `make figures`) with macOS `sips`, expecting the project repositories as siblings
(`SRC=..` by default). `assets/img/thumbs/MANIFEST.txt` records the source file and commit of each.

## Preview locally

Needs Ruby ≥ 3 (for example from Homebrew): `bundle install && make serve`, then open
<http://localhost:4000>.

## Licence

Code (layouts, CSS, scripts): MIT, see `LICENSE`. Text and figures © Luís Simão Ferreira.
