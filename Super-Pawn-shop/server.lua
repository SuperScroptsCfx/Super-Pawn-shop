local QBCore = exports['qb-core']:GetCoreObject()

RegisterServerEvent('pawnshop:sellItems', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    local total = 0
    local sold = false

    for item, price in pairs(Config.SellableItems) do
        local count = exports.ox_inventory:Search(src, 'count', item)
        if count and count > 0 then
            exports.ox_inventory:RemoveItem(src, item, count)
            local amount = count * price
            Player.Functions.AddMoney("cash", amount, "pawnshop_sale")
            total = total + amount
            sold = true
        end
    end

    if sold then
        TriggerClientEvent('ox_lib:notify', src, {
            title = 'Pawn Shop',
            description = 'You sold items for $' .. total,
            type = 'success',
            icon = 'dollar-sign'
        })
    else
        TriggerClientEvent('ox_lib:notify', src, {
            title = 'Pawn Shop',
            description = 'You don’t have any sellable items.',
            type = 'error',
            icon = 'circle-xmark'
        })
    end
end)
