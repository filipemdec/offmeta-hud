# 🌿 OFFMETA HUD (offmeta-hud)

A clean, modern **top-right HUD** for **QBCore** with optional **pma-voice** integration.  
Lightweight, safezone-aware, and easy to customize. ✨

![Preview](./preview.png)

## ✨ Features
- 🕒 Clock (in-game time)
- 💼 Job label + grade
- 👤 Player name + server ID
- 💶 Cash & Bank display (toggleable)
- 📡 Ping display (toggleable)
- 🎙️ Voice mode indicator (optional **pma-voice**)
- 🖼️ Custom branding: logo + animated RGB brand text
- 🧩 NUI-based (HTML/CSS/JS) — easy to reskin

## ✅ Requirements
- **QBCore** (`qb-core`) — required
- **pma-voice** — optional (voice mode display)

## 📦 Installation
1. Download and place the folder **`offmeta-hud`** in your `resources/` directory.
2. Add to `server.cfg`:
   ```cfg
   ensure offmeta-hud
   ```
3. Restart the server (or `refresh` + `ensure offmeta-hud`).

## 🎛️ Configuration
Open **`config.lua`** and customize:
- HUD position offsets (top-right)
- Currency symbol + what money/metrics are shown
- Branding (logo + animated RGB brand)
- Update rates

> Tip: you can replace `html/logo.svg` (vector) or `html/offmeta_logo.png` (raster) to match your server branding.

## ⌨️ Controls
- **Toggle HUD:** `/hud`
- **Default keybind:** **F10** (players can rebind in FiveM settings → *Key Bindings → FiveM*)

## 🧾 Credits
- Script created by **OFFMETA (Filipe)**

## 🪪 License
MIT — see [LICENSE](./LICENSE).

---
If you want extra widgets (seatbelt, hunger/thirst, street name, compass, etc.), open an issue and I can extend the HUD. 🚀
