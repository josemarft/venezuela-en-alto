# AGENT.md — Technical Specification for AI Coding Agents

This file documents the architecture, data contracts, design system, and constraints of **Venezuela en Alto** so any LLM or coding agent can safely modify or extend the project.

## 1. Architecture Overview
- **Type:** Zero-build static Jamstack storefront hosted on **Netlify**.
- **CMS:** **Decap CMS v3** (`/admin/index.html`, `/admin/config.yml`) backed by `git-gateway` on branch `main`.
- **State / Persistence:** No custom backend or database. Product catalog and site settings live in static JSON files (`data/productos.json`, `data/config.json`) committed to Git by Decap CMS. Shopping cart state lives client-side in `localStorage` under key `vea_cart`.
- **Media Storage:** Uploaded product images are stored in `assets/uploads/` and referenced via `/assets/uploads/<filename>`. Brand logo is at `assets/logo.png`.

## 2. File Structure
- `index.html`: Self-contained storefront (HTML + CSS + vanilla JS). Fetches `data/config.json` and `data/productos.json` on load (with `FALLBACK_CONFIG` and `FALLBACK_PRODUCTS` for `file://` local previews). Includes Netlify Identity redirect script for `/admin/` login handoff.
- `admin/index.html`: Loads `netlify-identity-widget.js` and `decap-cms@^3.0.0`.
- `admin/config.yml`: Defines two Decap CMS file collections under `tienda`:
  1. `productos` -> `data/productos.json` (array `productos` with fields: `id`, `nombre`, `categoria`, `precio`, `descripcion`, `variantes`, `imagen`, `disponible`).
  2. `config` -> `data/config.json` (fields: `marca`, `slogan`, `whatsapp`, `instagram`, `tiktok`, `metodos_pago`, `envios`, `autoria`).
- `netlify.toml`: Sets `publish = "."` and `Cache-Control: no-cache` on `/data/*` so CMS updates appear immediately after deploy.
- `DESIGN.md`: Visual tokens and layout rules.

## 3. Design System & Layout Invariants
- **Palette CSS Variables (`:root` in `index.html`):**
  - `--beige`: `#E2D5CA`
  - `--beige-light`: `#FAF6F2`
  - `--vinotinto`: `#6F1D2B` (FVF wine accent)
  - `--vinotinto-dark`: `#4A111B`
  - `--dorado`: `#C59B38`
  - `--mist`: `#C8D1DB`
  - `--ink`: `#2A1E1B`
- **Typography:** `Cormorant Garamond` (headings/serif) + `Plus Jakarta Sans` (UI/body).
- **Section Rhythm (Color-Blocked Full-Bleed Bands):**
  1. Split Hero (`--beige`)
  2. Nuestra Esencia (`--vinotinto`)
  3. Pilares con estrella `✦` (`--beige`)
  4. Nuestros Rinconcitos 3-card gallery (`--mist`)
  5. Catálogo filtrable + carrito (`--vinotinto`)
  6. Cómo Comprar + Footer (`--beige`)

## 4. Modification Rules for Agents
1. **Keep zero-build compatibility:** Do not introduce bundlers (Vite/Webpack) or Node dependencies unless explicitly requested; Netlify publishes `.` directly.
2. **Preserve JSON schema parity:** If adding a field to `data/productos.json` or `data/config.json`, add the matching widget in `admin/config.yml` and update `renderProducts()` / `applyConfig()` in `index.html`.
3. **Preserve WhatsApp checkout format:** `directWhatsApp(id)` and `checkoutWhatsApp()` must read `siteConfig.whatsapp` (digits only, country code included, no `+`) and encode messages via `encodeURIComponent` to `https://wa.me/<number>?text=...`.
4. **Category sync:** Product categories in `admin/config.yml` (`options`) must match the `data-cat` buttons in `#filtros` inside `index.html`.
