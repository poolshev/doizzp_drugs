-- Adapter genérico (adapte para seu framework)
function HasItem(src, item, amount)
    -- Exemplo para QBCore: return exports['qb-inventory']:HasItem(src, item, amount)
    -- Para ESX: return ESX.GetPlayerFromId(src).getInventoryItem(item).count >= amount
    -- Placeholder: retorne true/false baseado no seu sistema
    return true  -- Substitua
end

function RemoveItem(src, item, amount)
    -- Exemplo: exports['qb-inventory']:RemoveItem(src, item, amount)
    return true  -- Substitua
end

function AddMoney(src, amount)
    -- Exemplo: exports['qb-core']:AddMoney(src, 'dirty', amount)
    -- Para dinheiro sujo, use dollars2 ou similar
    return true  -- Substitua
end