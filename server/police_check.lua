function PoliceCheck()
    -- Contar policiais online (adapte para seu framework)
    local cops = 0
    for _, player in ipairs(GetPlayers()) do
        if GetPlayerJob(player) == 'police' then  -- Exemplo genérico; adapte
            cops = cops + 1
        end
    end
    return cops >= Config.Police.MinOnline
end

RegisterNetEvent('drugSales:policeAlert')
AddEventHandler('drugSales:policeAlert', function(location)
    -- Enviar alerta para polícia (adapte)
    for _, player in ipairs(GetPlayers()) do
        if GetPlayerJob(player) == 'police' then
            TriggerClientEvent('ox_lib:notify', player, {title = 'Alerta Policial', description = Config.Police.AlertMessage, type = 'error'})
        end
    end
end)