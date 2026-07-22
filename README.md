# Canada Macro Dashboard

One offline dashboard that brings together Canada's **house-price indices** and the
**Bank of Canada Business Outlook Survey (BoS)** under a single top-level switcher.

Open **`index.html`** directly (double-click it, run `./open.command`, or `open index.html`) —
everything is bundled and runs from `file://`, no server needed.

## Layout

- **🏠 Housing Prices** — the full *Canada Housing Price Indices* dashboard (Teranet–NB,
  CREA MLS HPI, StatCan assessment): Overview, Explore, Compare national, and the Map view.
- **🏢 Business Outlook** — the full *Bank of Canada Business Outlook Survey* dashboard:
  14 indicators broken down by sector / region / firm size, the regional indicator, and a
  Canada-vs-U.S. small-business-sentiment comparison.

Switch with the tabs (top-right), the number keys **1** / **2**, or a deep link
(`index.html#housing`, `index.html#bos`). The last tab you used is remembered.

## How it's built

`index.html` is a thin shell (shared header + tab switcher) that hosts each dashboard in its
own `<iframe>`:

```
canada-macro-dashboard/
  index.html      ← shell (this file's app)
  housing/        ← copy of ~/housing-dashboard
  bos/            ← copy of ~/bos-dashboard
```

Each sub-dashboard keeps 100% of its own functionality and still works if opened on its own
(`housing/index.html`, `bos/index.html`). The two apps were built from the same template and
share element IDs / CSS class names, so hosting them in separate iframes keeps them isolated —
a shared-DOM merge would collide.

## Refreshing the data

`housing/` and `bos/` are **copies** of the source dashboards. After you rebuild either source
(`build_dashboard_data.py` in ~/housing-dashboard, `build_bos_data.py` in ~/bos-dashboard),
re-copy them in with:

```
./sync.command        # mirrors ~/housing-dashboard → housing/ and ~/bos-dashboard → bos/
```

## Notes

- **Open via `file://`** (this device's HTTP / localhost path doesn't work). The `start.command`
  files bundled inside `housing/` and `bos/` are unused here — always open the top-level `index.html`.
- The folder is self-contained, so it can be pushed as-is to publish (e.g. GitHub Pages).
