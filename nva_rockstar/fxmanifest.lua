fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'nva_rockstar'
author 'NVA Studio'
description 'Lightweight Rockstar Editor Recorder Menu powered by nva_lib'
version '1.0.0'

dependency 'nva_lib'

shared_scripts {
    'config.lua',
}

client_scripts {
    '@nva_lib/imports/menu.lua',
    'client/main.lua',
}

escrow_ignore {
    'config.lua',
}
