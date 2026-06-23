# Atlas Chain — experimental implementation

An experimental implementation of [Arkiv](https://arkiv.network) — a universal data layer
for Ethereum that treats data as a first-class citizen.

A developer sandbox for prototyping a different architecture, kept separate from the main
Arkiv codebase while the ideas take shape. Pre-alpha; expect breaking changes.

## What's here

- `index.html` — a single static landing page. Inline CSS and an inline animated SVG mascot.
  Fonts (Inter, IBM Plex Mono) load from Google Fonts; everything else is self-contained.

## Run locally

```
start index.html      # Windows
open index.html       # macOS
```

Or serve the folder with any static server (e.g. `python -m http.server`).

## Docker

The page ships as an nginx image.

```
docker compose up --build        # serves on http://localhost:8080
```

## Published image

On every push to `main` and every `v*` tag, CI builds and publishes the image to the GitHub
Container Registry:

```
ghcr.io/atlas-chain/atlas-welcome-page
```

Images are tagged by branch, tag, and commit SHA; version tags (`v1.2.3`) also move `latest`.

```
docker run --rm -p 8080:80 ghcr.io/atlas-chain/atlas-welcome-page:latest
```

