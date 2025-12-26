function Dclog(name, message)
    if not Config.Hook then return end 
    local connect = {
        {
            ["color"] = 10616832, -- ZÜLD: 27946 PIROS: 10616832
            ["title"] = "**".. name .."**",
            ["description"] = message,
        }
    }
    PerformHttpRequest(Config.Hook, function(err, text, headers) end, 'POST', json.encode({embeds = connect}), { ['Content-Type'] = 'application/json' })
end

ESX.RegisterServerCallback('mk_crafting:getJob', function(source,cb, jobs)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer then cb(false) return end
    local allowed = true
    if not jobs or #jobs == 0 then cb(true) end

    for k, v in ipairs(jobs) do
        if v == xPlayer.getJob().name then
            cb(true)
            Dclog('Craft','Elkezdett craftolni egy '..k..'-t')
            return
        end
    end
    cb(false)
end)

ESX.RegisterServerCallback('mk_crafting:getItem',function (source,cb,recipes)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer then cb(false) return end

    for k, v in pairs(recipes) do
        local item = xPlayer.getInventoryItem(v.itemName)
        if item.count < v.count then
            cb(false)
            return
        end
    end

    cb(true)
end)
RegisterNetEvent('mk_crafting:Item')
AddEventHandler('mk_crafting:Item',function (ResultItem,RequireItem)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer then return end
    local additem = {}
    local removeitem = {}

    for k, v in pairs(RequireItem) do
        xPlayer.removeInventoryItem(v.itemName,v.count)
        table.insert(removeitem,{v.itemName,v.count})
    end

    for Rk, Rv in pairs(ResultItem) do
        xPlayer.addInventoryItem(Rv.itemName,Rv.count)
        table.insert(additem,{Rv.itemName,Rv.count})
    end

    Dclog('Craft','Name: '..GetPlayerName(src)..'\nElvett item: '..removeitem..'\nAdott item:'..additem..'')
end)