-- Eventos principais
RegisterNetEvent('drugSales:attemptSale')
AddEventHandler('drugSales:attemptSale', function(method, location)
    local src = source
    if not PoliceCheck() then return end

    local drugs = GetPlayerDrugs(src)
    if #drugs == 0 then return end

    local drug = drugs[math.random(#drugs)]
    local units = math.random(Config.Sale.MinUnits, Config.Sale.MaxUnits)
    local price = math.random(Config.Sale.MinPrice, Config.Sale.MaxPrice)

    -- Bônus
    local bonus = 1.0
    if #drugs >= Config.Sale.MinDrugTypesForBonus then
        bonus = math.random(Config.Sale.BonusMultiplier[1] * 100, Config.Sale.BonusMultiplier[2] * 100) / 100
    end
    price = price * bonus

    if RemoveItem(src, drug, units) then
        AddMoney(src, price * units)
        TriggerClientEvent('ox_lib:notify', src, {title = 'Venda Realizada', description = 'Recebeu $' .. (price * units) .. ' (sujo)', type = 'success'})

        -- Chance de alerta
        if math.random() < Config.NPCs.AlertChance then
            TriggerEvent('drugSales:policeAlert', location)
        end
    end
end)

-- Outros eventos
RegisterNetEvent('drugSales:useTable')
AddEventHandler('drugSales:useTable', function()
    TriggerClientEvent('drugSales:useTable', source)
end)

RegisterNetEvent('drugSales:checkVehicleSale')
AddEventHandler('drugSales:checkVehicleSale', function()
    if GetPlayerDrugs(source) then
        TriggerClientEvent('drugSales:startVehicleSale', source)
    end
end)