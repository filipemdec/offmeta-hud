fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'offmeta-hud'
author 'OFFMETA (Filipe)'
description 'Clean top-right HUD for QBCore with optional pma-voice integration'
version '1.0.1'

ui_page 'html/index.html'

files {
  'html/index.html',
  'html/style.css',
  'html/app.js',
  'html/offmeta_logo.png',
  'html/logo.svg'
}

shared_script 'config.lua'

client_scripts {
  'client/main.lua'
}

server_scripts {
  'server/main.lua'
}
