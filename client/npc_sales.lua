local activeNPCs = {}

-- Função para spawnar NPCs dinamicamente
local function SpawnNPC(location)
    local model = Config.NPCs.Models[math.random(#Config.NPCs.Models)]
    RequestModel(model)
    while not HasModelLoaded(model) do Wait(10) end

    local npc = CreatePed(4, model, location.x, location.y, location.z, 0.0, false, true)
    SetEntityAsMissionEntity(npc, true, true)
    SetPedFleeAttributes(npc, 0, 0)
    SetPedCombatAttributes(npc, 46, 1)
    SetPedKeepTask(npc, true)
    TaskWanderStandard(npc, 10.0, 10)

    table.insert(activeNPCs, {ped = npc, location = location})
    return npc
end

-- Thread para gerenciar NPCs próximos
Citizen.CreateThread(function()
    while true do
        Wait(5000)  -- Verifica a cada 5s para performance
        local player = PlayerPedId()
        local pos = GetEntityCoords(player)

        for _, npcData in ipairs(activeNPCs) do
            local dist = Vdist(pos.x, pos.y, pos.z, npcData.location.x, npcData.location.y, npcData.location.z)
            if dist > Config.NPCs.SpawnDistance then
                DeleteEntity(npcData.ped)
                table.remove(activeNPCs, _)
            end
        end

        -- Spawn NPCs se nenhum ativo
        if #activeNPCs < 3 then
            local loc = Config.SpawnLocations[math.random(#Config.SpawnLocations)]
            SpawnNPC(loc)
        end
    end
end)

-- Interação com NPC
Citizen.CreateThread(function()
    while true do
        Wait(0)
        local player = PlayerPedId()
        local pos = GetEntityCoords(player)

        for _, npcData in ipairs(activeNPCs) do
            local dist = Vdist(pos.x, pos.y, pos.z, npcData.location.x, npcData.location.y, npcData.location.z)
            if dist < 2.0 then
                lib.showTextUI('[E] Negociar')
                if IsControlJustPressed(0, 38) then  -- E
                    TriggerServerEvent('drugSales:attemptSale', 'npc', npcData.location)
                    lib.hideTextUI()
                    break
                end
            else
                lib.hideTextUI()
            end
        end
    end
end)