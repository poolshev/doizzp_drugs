-- Abrir porta-malas
Citizen.CreateThread(function()
    while true do
        Wait(0)
        local player = PlayerPedId()
        if IsPedInAnyVehicle(player, false) then
            local veh = GetVehiclePedIsIn(player, false)
            local trunkPos = GetWorldPositionOfEntityBone(veh, GetEntityBoneIndexByName(veh, 'boot'))
            local dist = Vdist(GetEntityCoords(player).x, GetEntityCoords(player).y, GetEntityCoords(player).z, trunkPos.x, trunkPos.y, trunkPos.z)

            if dist < Config.Vehicle.TrunkDistance then
                lib.showTextUI('[E] Abrir Porta-Malas')
                if IsControlJustPressed(0, 38) then
                    TriggerServerEvent('drugSales:checkVehicleSale')
                    lib.hideTextUI()
                end
            else
                lib.hideTextUI()
            end
        end
    end
end)

-- NPCs chegando de veículo
RegisterNetEvent('drugSales:startVehicleSale')
AddEventHandler('drugSales:startVehicleSale', function()
    local playerPos = GetEntityCoords(PlayerPedId())
    local vehModel = Config.Vehicle.NPCVehicleModels[math.random(#Config.Vehicle.NPCVehicleModels)]
    RequestModel(vehModel)
    while not HasModelLoaded(vehModel) do Wait(10) end

    local npcVeh = CreateVehicle(vehModel, playerPos.x + 20.0, playerPos.y, playerPos.z, 0.0, true, true)
    local npc = CreatePedInsideVehicle(npcVeh, 4, Config.NPCs.Models[1], -1, true, true)
    TaskVehicleDriveToCoord(npc, npcVeh, playerPos.x, playerPos.y, playerPos.z, 10.0, 0, vehModel, 786603, 1.0, true)

    Wait(5000)
    TriggerServerEvent('drugSales:attemptSale', 'vehicle', playerPos)
    TaskVehicleDriveWander(npc, npcVeh, 10.0, 786603)
    Wait(10000)
    DeleteEntity(npcVeh)
    DeleteEntity(npc)
end)