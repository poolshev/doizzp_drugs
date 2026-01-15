fx_version 'cerulean'
game 'gta5'

author 'DOIZZP'
description 'Script Standalone de Venda de Drogas para FiveM'
version '1.0.0'

shared_scripts {
    'config.lua'
}

client_scripts {
    'client/npc_sales.lua',
    'client/table_sales.lua',
    'client/vehicle_sales.lua',
    'client/animations.lua',
    'client/nui.lua'
}

server_scripts {
    'server/main.lua',
    'server/sales_handler.lua',
    'server/police_check.lua',
    'server/inventory_adapter.lua'
}

ui_page 'ui/index.html'

files {
    'ui/index.html',
    'ui/style.css',
    'ui/script.js'
}

dependencies {
    'ox_lib'  -- Para notificações e prompts; remova se não usar
}