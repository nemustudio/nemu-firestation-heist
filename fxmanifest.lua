fx_version 'cerulean'
game 'gta5'

author 'Nemu Studio LLC.'
description 'Advanced Fire Station Heist System for QBCORE'
version '1.0.3'

shared_scripts {
    'config.lua'
}

client_scripts {
    'client/main.lua'
}

server_scripts {
    'server/main.lua'
}

dependencies {
    'qb-core',
    'qb-target'
}

lua54 'yes'
