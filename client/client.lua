ESX = exports.es_extended:getSharedObject()

local function RequireItemText(Require)
    local text = 'Szükséges \n'

    for k, v in pairs(Require) do
        text = text .. k .. ' ' .. v.count .. 'x \n'
    end

    return text
end

local function OpenContext(Id,v)
    ESX.TriggerServerCallback('mk_crafting:getJob', function(PlayerIsAllowed)
        if PlayerIsAllowed then
            lib.showContext(Id)
        else
            ESX.ShowNotification('Nincs jogod ehhez a craft asztalhoz!')
        end
    end, v.jobs)
end

Citizen.CreateThread(function()
    for k, v in pairs(Config.CraftTable) do
        local pc = v.propCoords
        lib.requestModel(v.propModel, 10000)
        local object = CreateObject(v.propModel, pc.x, pc.y, pc.z, false, false, false)
        FreezeEntityPosition(object, true)
        SetEntityHeading(object, pc.w)
        PlaceObjectOnGroundProperly(object)

        local options = {}

        for recipeskey, recipesvalue in pairs(v.Recipes) do
            local text = RequireItemText(recipesvalue.Requirements)
            table.insert(options, {
                title = recipeskey,
                icon = 'hammer',
                description = text,
                onSelect = function()
                    ESX.TriggerServerCallback('mk_crafting:getItem', function(Allowed)
                        if Allowed then
                            lib.hideContext('craft_table' .. k)
                            if lib.progressBar({
                                    duration = recipesvalue.time * 60000,
                                    label = 'Crafting',
                                    canCancel = true,
                                    disable = {
                                        move = true,
                                    },
                                    anim = {
                                        dict = 'mini@repair',
                                        clip = 'fixing_a_player'
                                    }
                                }) then
                                lib.showContext('craft_table' .. k)
                                TriggerServerEvent('mk_crafting:Item',recipesvalue.ResultItem,recipesvalue.Requirements)
                                ESX.ShowNotification('Kész Craftolás')
                            else
                                ESX.ShowNotification('Elcancelelted a crafting-ot', 5000, 'info')
                            end
                        else
                            ESX.ShowNotification('Nincs elég tárgyad', 5000, 'info')
                        end
                    end, recipesvalue.Requirements)
                end
            })
        end

        lib.registerContext({
            id = 'craft_table' .. k,
            title = v.menuTitle,
            options = options,
        })

        if Config.Ox_target then
            exports.ox_target:addSphereZone({
                coords = vector3(pc.x, pc.y, pc.z),
                name = 'Crafting Table',
                radius = 2.0,
                debug = false,
                drawsprite = true,
                options = {
                    {
                        name = "target",
                        icon = 'fas fa-hammer',
                        label = 'Craft',
                        onSelect = function()
                            OpenContext('craft_table'..k,v)
                        end
                    }
                }
            })
        else
            while true do
                local playerCoords = GetEntityCoords(PlayerPedId())
                local sleep = 1000
                local dist = #(playerCoords - vector3(pc.x,pc.y,pc.z))
                if dist <= 2.0 then
                    sleep = 0
                    if IsControlJustPressed(0,38) then
                        OpenContext('craft_table'..k,v)
                    end
                end
                Citizen.Wait(sleep)
            end
        end
    end
end)
