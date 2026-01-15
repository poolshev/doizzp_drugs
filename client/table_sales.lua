local activeTable = nil
local tableDrugs = {}

-- Usar item da bancada
RegisterNetEvent('drugSales:useTable')
AddEventHandler('drugSales:useTable', function()
    if activeTable then return end

    local player = PlayerPedId()
    local pos = GetEntityCoords(player)
    local heading = GetEntityHeading(player)

    RequestModel(Config.Table.Prop)
    while not HasModelLoaded(Config.Table.Prop) do Wait(10) end

    activeTable = CreateObject(Config.Table.Prop, pos.x, pos.y, pos.z - 1.0, true, true, true)
    SetEntityHeading(activeTable, heading)
    PlaceObjectOnGroundProperly(activeTable)
    FreezeEntityPosition(activeTable, true)

    -- Abrir UI
    SetNuiFocus(true, true)
    SendNUIMessage({action = 'openTable', drugs = tableDrugs})
end)

-- Adicionar/remover drogas via NUI
RegisterNUICallback('addDrug', function(data, cb)
    if #tableDrugs < Config.Table.MaxDrugs then
        table.insert(tableDrugs, data.drug)
        TriggerServerEvent('drugSales:addToTable', data.drug)
    end
    cb('ok')
end)

RegisterNUICallback('removeDrug', function(data, cb)
    for i, drug in ipairs(tableDrugs) do
        if drug == data.drug then
            table.remove(tableDrugs, i)
            TriggerServerEvent('drugSales:removeFromTable', data.drug)
            break
        end
    end
    cb('ok')
end)

-- NPCs comprando da bancada
Citizen.CreateThread(function()
    while true do
        Wait(10000)  -- Verifica a cada 10s
        if activeTable and #tableDrugs > 0 then
            local tablePos = GetEntityCoords(activeTable)
            local npc = CreatePed(4, Config.NPCs.Models[1], tablePos.x + 5.0, tablePos.y, tablePos.z, 0.0, false, true)
            TaskGoToCoordAnyMeans(npc, tablePos.x, tablePos.y, tablePos.z, Config.NPCs.WalkSpeed, 0, 0, 786603, 0xbf800000)
            Wait(5000)
            TriggerServerEvent('drugSales:attemptSale', 'table', tablePos)
            DeleteEntity(npc)
        end
    end
end)