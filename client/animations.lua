-- Função para animações
function PlayAnimation(dict, anim, duration)
    RequestAnimDict(dict)
    while not HasAnimDictLoaded(dict) do Wait(10) end
    TaskPlayAnim(PlayerPedId(), dict, anim, 8.0, -8.0, duration or -1, 49, 0, false, false, false)
end

-- Exemplo de uso em vendas
RegisterNetEvent('drugSales:playNegotiateAnim')
AddEventHandler('drugSales:playNegotiateAnim', function()
    PlayAnimation(Config.Animations.Negotiate.dict, Config.Animations.Negotiate.anim, 5000)
end)