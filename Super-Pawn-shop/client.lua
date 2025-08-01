local QBCore = exports['qb-core']:GetCoreObject()

local npc = nil

CreateThread(function()
    local model = Config.PawnShop.npcModel
    RequestModel(model)
    while not HasModelLoaded(model) do Wait(0) end

    npc = CreatePed(0, model, Config.PawnShop.coords.x, Config.PawnShop.coords.y, Config.PawnShop.coords.z - 1.0, Config.PawnShop.heading, false, true)
    SetEntityInvincible(npc, true)
    FreezeEntityPosition(npc, true)
    SetBlockingOfNonTemporaryEvents(npc, true)

    -- Add Blip
    if Config.PawnShop.showBlip then
        local blip = AddBlipForCoord(Config.PawnShop.coords)
        SetBlipSprite(blip, 605)
        SetBlipScale(blip, 0.75)
        SetBlipColour(blip, 5)
        SetBlipAsShortRange(blip, true)
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString("Pawn Shop")
        EndTextCommandSetBlipName(blip)
    end

    exports.ox_target:addLocalEntity(npc, {
        {
            name = 'pawnshop_sell',
            label = '🛒 Sell Items',
            icon = 'fa-solid fa-sack-dollar',
            onSelect = function()
                TriggerServerEvent("pawnshop:sellItems")
            end
        }
    })
end)

CreateThread(function()
    while true do
        if npc then
            local player = PlayerPedId()
            local playerCoords = GetEntityCoords(player)
            local dist = #(playerCoords - Config.PawnShop.coords)

            if dist < 15.0 then
                DrawMarker(27,
                    Config.PawnShop.coords.x, Config.PawnShop.coords.y, Config.PawnShop.coords.z - 0.95,
                    0.0, 0.0, 0.0, 0.0, 0.0, 0.0,
                    1.6, 1.6, 1.0,
                    255, 204, 0, 180,
                    false, true, 2, nil, nil, false)
            else
                Wait(500)
            end
        end
        Wait(0)
    end
end)
