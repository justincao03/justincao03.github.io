# justincao03.github.io

Personal homepage, built with [minimal-light](https://github.com/yaoyao-liu/minimal-light)
(MIT) and served by GitHub Pages from the `main` branch.

## Editing

| File | Contents |
| --- | --- |
| `_config.yml` | name, position, affiliation, email, social links, SEO |

Setting a social link (`cv_link`, `linkedin`, ...) to the literal value `disabled`
keeps its icon in the sidebar but renders it greyed out and unclickable. Replace it
with a real URL to switch the icon back on.

| `index.md` | About Me / Research Interests / News |
| `_data/publications.yml` | publication list |
| `_includes/services.md` | reviewing and service record (currently not shown) |

The Services section is written but left out of the page: there is nothing to list
yet. To bring it back, add `{% include_relative _includes/services.md %}` to the end
of `index.md`.
| `assets/img/avatar.png` | profile picture (256x256, rendered as a circle) |
| `assets/files/Zhezhen_Cao_CV.pdf` | CV linked from the sidebar (`cv_link` in `_config.yml`) |

The CV is deliberately kept out of search results: `_config.yml` excludes it from the
sitemap and `robots.txt` disallows `/assets/files/`. It stays reachable from the sidebar
for anyone who wants it — only crawlers are held back.


There is no favicon: `favicon` / `favicon_dark` are commented out in `_config.yml`, so the
layout emits no `<link rel="icon">` and browsers fall back to their own default tab icon.
Uncomment those two keys (and add the 32x32 PNGs) to switch one back on.

## Analytics

GoatCounter, configured by the `goatcounter` key in `_config.yml`. The tag is emitted
only when `jekyll.environment == "production"` — GitHub Pages builds that way, `jekyll
serve` does not, so local previews never reach the stats. Dashboard:
https://justincao03.goatcounter.com/

| `assets/files/curriculum_vitae.pdf` | CV linked from the sidebar |

## Local preview

Ruby lives in the `jekyll` conda env (not on the system Ruby, which does not exist here):

```bash
./serve.sh          # http://localhost:4000, live-reloads on save
```

First-time setup on a new machine:

```bash
conda create -y -n jekyll -c conda-forge ruby=3.2 gcc_linux-64 gxx_linux-64 make
conda activate jekyll
bundle config set --local path vendor/bundle
bundle install
```

`Gemfile` pins Jekyll 3.10 to match what GitHub Pages actually builds with, and adds
`kramdown-parser-gfm`, which Pages bundles but a local Jekyll does not.
