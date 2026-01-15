-- Funções auxiliares
function GetPlayerDrugs(src)
    local drugs = {}
    for _, drug in ipairs(Config.Drugs) do
        if HasItem(src, drug, 1) then
            table.insert(drugs, drug)
        end
    end
    return drugs
end