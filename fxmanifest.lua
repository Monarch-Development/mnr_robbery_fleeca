fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'mnr_robbery_fleeca'
description 'Fleeca Bank Robbery'
author 'IlMelons'
version '1.0.0'
repository 'https://github.com/Monarch-Development/mnr_robbery_fleeca'

shared_scripts {
    '@ox_lib/init.lua',
}

client_scripts {
    'config/zones.lua',
    'client/client.lua',
}

server_scripts {
    'config/banks.lua',
    'server/*.lua',
}