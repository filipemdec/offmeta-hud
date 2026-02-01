--[[
    🌿 OFFMETA HUD — Config
    ----------------------------------------
    ✅ Quick setup:
      1) Put `offmeta-hud` inside your resources folder
      2) Add to server.cfg:  ensure offmeta-hud
      3) Restart the server (or `refresh` + `ensure offmeta-hud`)

    ℹ️ Requirements:
      • qb-core (required)
      • pma-voice (optional) — enables voice mode display

    🎛️ Tips:
      • Default toggle command: /hud
      • Default keybind: F10 (players can rebind in FiveM settings)
      • Safezone is auto-detected and the HUD moves inward accordingly

    ⚠️ Don’t rename the events inside the code unless you know what you’re doing.
--]]

Config = {}

--========================================================--
-- 📍 Layout / Position (top-right)
--========================================================--
-- Offsets are in pixels and are applied after safezone adjustment.
Config.OffsetRight = 24
Config.OffsetTop   = 24

--========================================================--
-- 💶 Currency / Money
--========================================================--
-- Currency symbol shown before amounts.
Config.Currency = "€"         -- example: "$", "£", "€"
Config.ShowCash = true
Config.ShowBank = true

--========================================================--
-- 📡 Player / Server Metrics
--========================================================--
Config.ShowPing = true
-- Note: player count is collected client-side; UI currently reserves the space for future display.
Config.ShowPlayersOnline = true

--========================================================--
-- 🎙️ Voice Integration (pma-voice)
--========================================================--
-- If you don’t use pma-voice, you can set this to false.
Config.EnableVoice = true

--========================================================--
-- 🖼️ Branding (right side)
--========================================================--
-- If you want your own logo:
--  • replace: html/logo.svg (vector) or html/offmeta_logo.png (raster)
Config.ShowLogo = true

-- Animated brand text ("OFFMETA")
Config.ShowBrand = true
Config.BrandText = "OFFMETA"

-- 🌈 Enable animated RGB gradient on the brand text.
Config.BrandRGB = true
-- Duration of a full RGB color cycle (seconds). Lower = faster.
Config.BrandRGBSpeed = 12

--========================================================--
-- ⏱️ Update Rates (milliseconds)
--========================================================--
-- Fast tick: clock + talking + (optional) player count
Config.TickMs = 1000

-- Slow tick: safezone + money fallback refresh
Config.SlowTickMs = 5000

return Config
