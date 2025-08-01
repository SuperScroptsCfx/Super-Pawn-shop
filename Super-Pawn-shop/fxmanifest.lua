fx_version 'cerulean'
game 'gta5'

author 'Super'
description 'Pawn Shop with ox_target support'
version '1.0.0'

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua',
}

client_script 'client.lua'
server_script 'server.lua'

dependencies {
    'qb-core',
    'ox_inventory',
    'ox_lib',
    'ox_target'
}
