# Nekyll

A minimal [Jekyll](https://jekyllrb.com) theme inspired by the colors of Nepal.

Nekyll keeps things simple: one clean layout, readable typography, and a palette taken from the Nepali flag.

| Color | Hex       | Used for                      |
|-------|-----------|-------------------------------|
| Blue  | `#003893` | Header, footer, headings, links |
| Red   | `#DC143C` | Borders, accents, link hover  |
| White | `#FFFFFF` | Page background               |

## Features

- Lightweight: no JavaScript and no build tools beyond Jekyll
- Works on phones and desktops
- One stylesheet with CSS variables, easy to recolor
- Page title and description handled automatically

## Getting started

### Requirements

- [Ruby](https://www.ruby-lang.org/en/documentation/installation/) 3.0 or newer
- [Bundler](https://bundler.io): `gem install bundler`

### Run locally

```bash
git clone https://github.com/Prarambha369/Nekyll.git
cd Nekyll
bundle install
bundle exec jekyll serve
```

Then open <http://localhost:4000>.

### Run with Docker (no Ruby needed)

```bash
docker run --rm -it -p 4000:4000 -v "$PWD":/srv/jekyll -w /srv/jekyll ruby:3.3-slim \
  bash -c "apt-get update && apt-get install -y git build-essential && bundle install && bundle exec jekyll serve --host 0.0.0.0"
```

## Project structure

```
.
├── _config.yml            # Site title, description and settings
├── _includes/head.html    # <head> contents: meta tags, title, stylesheet
├── _layouts/default.html  # Page layout: header, content, footer
├── assets/css/style.css   # Theme styles and color variables
├── index.md               # Home page
└── nekyll.gemspec         # Gem definition for packaging the theme
```

## Customizing

**Site title and description**: edit `_config.yml`:

```yaml
title: NEKYLL
description: A modern and minimalistic static site generator inspired by the colors of Nepal.
```

**Colors**: change the variables at the top of `assets/css/style.css`:

```css
:root {
  --blue: #003893;
  --red: #dc143c;
}
```

**New pages**: create a Markdown file with front matter:

```markdown
---
title: About
layout: default
---

Write your content here.
```

## Building for production

```bash
bundle exec jekyll build
```

The finished site is written to `_site/`, ready to upload to GitHub Pages, Netlify, Vercel or any static host.

## Contributing

Issues and pull requests are welcome. Please describe the change and check that `bundle exec jekyll build` still works.

## Credits

Started from the [Tonic](https://github.com/hackclub/tonic) starter template by Hack Club.
