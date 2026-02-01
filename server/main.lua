-- offmeta_hud/server/main.lua
local QBCore = exports['qb-core']:GetCoreObject()

QBCore.Functions.CreateCallback('offmeta_hud:getInitial', function(source, cb)
    local Player = QBCore.Functions.GetPlayer(source)
    if not Player then cb(nil) return end
    local pdata = Player.PlayerData or {}
    local name = GetPlayerName(source)
    if pdata.charinfo then
        name = (pdata.charinfo.firstname or "") .. " " .. (pdata.charinfo.lastname or "")
    end
    local jobLabel, jobGrade = "Unemployed", ""
    if pdata.job then
        jobLabel = pdata.job.label or jobLabel
        jobGrade = (type(pdata.job.grade) == "table" and (pdata.job.grade.name or pdata.job.grade.level) or pdata.job.grade) or ""
    end
    local cash = 0
    local bank = 0
    if pdata.money then
        cash = pdata.money['cash'] or 0
        bank = pdata.money['bank'] or 0
    end
    cb({
        name = name,
        jobLabel = jobLabel,
        jobGrade = jobGrade,
        cash = cash,
        bank = bank
    })
end)

QBCore.Functions.CreateCallback('offmeta_hud:getMoney', function(source, cb)
    local Player = QBCore.Functions.GetPlayer(source)
    if not Player then cb(nil) return end
    local pdata = Player.PlayerData or {}
    local cash = pdata.money and pdata.money['cash'] or 0
    local bank = pdata.money and pdata.money['bank'] or 0
    cb({cash=cash, bank=bank})
end)

-- Ping loop (lightweight)
CreateThread(function()
    while true do
        Wait(1000)
        for _, src in pairs(QBCore.Functions.GetPlayers()) do
            local ping = GetPlayerPing(src) or 0
            TriggerClientEvent('offmeta_hud:ping', src, ping)
        end
    end
end)
