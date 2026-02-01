-- offmeta_hud/client/main.lua
local QBCore = exports['qb-core']:GetCoreObject()
local uiVisible = true
local cached = {
    time = "00:00",
    job = {label = "Unemployed", grade = ""},
    player = { name = "Unknown", id = 0 },
    money = { cash = 0, bank = 0 },
    ping = 0,
    players = 1,
    voice = { mode = 2, talking = false, radio = 0 },
    safezone = 1.0
}

-- Utility
local function formatMoney(n)
    local left,num,right = string.match(tostring(math.floor(n)), '^([^%d]*%d)(%d*)(.-)$')
    local formatted = left..(num:reverse():gsub('(%%%d%d%d)','%1.'):reverse())
    return formatted..right
end

local function sendUI(payload)
    SendNUIMessage(payload)
end

local function updateSafezone()
    local sz = GetSafeZoneSize()
    cached.safezone = sz
    sendUI({action="safezone", safezone=sz, offRight=Config.OffsetRight, offTop=Config.OffsetTop})
end

-- Initial fetch from server for name, job, money
CreateThread(function()
    TriggerServerEvent('offmeta_hud:reqPingLoop') -- no-op, ensures server thread started
    QBCore.Functions.TriggerCallback('offmeta_hud:getInitial', function(data)
        if data then
            cached.player.name = data.name or cached.player.name
            cached.player.id = GetPlayerServerId(PlayerId())
            cached.job.label = data.jobLabel or cached.job.label
            cached.job.grade = data.jobGrade or ""
            cached.money.cash = data.cash or 0
            cached.money.bank = data.bank or 0
            sendUI({action="setAll", data=cached, config={
                currency=Config.Currency,
                showCash=Config.ShowCash,
                showBank=Config.ShowBank,
                showPing=Config.ShowPing,
                showPlayers=Config.ShowPlayersOnline,
                showLogo=Config.ShowLogo,
                showBrand=Config.ShowBrand,
                brandText=Config.BrandText,
                brandRGB=Config.BrandRGB,
                brandSpeed=Config.BrandRGBSpeed
            }})
        end
        updateSafezone()
    end)
end)

-- Time + talking + player count quick tick
CreateThread(function()
    while true do
        local hour, minute = GetClockHours(), GetClockMinutes()
        cached.time = string.format("%02d:%02d", hour, minute)
        cached.voice.talking = NetworkIsPlayerTalking(PlayerId())
        if Config.ShowPlayersOnline then
            cached.players = #GetActivePlayers()
        end
        sendUI({action="tick", data={time=cached.time, talking=cached.voice.talking, players=cached.players}})
        Wait(Config.TickMs or 1000)
    end
end)

-- Slower updates (safezone, money fallback)
CreateThread(function()
    while true do
        updateSafezone()
        -- fallback money refresh (in case client money events aren't firing)
        QBCore.Functions.TriggerCallback('offmeta_hud:getMoney', function(m)
            if not m then return end
            cached.money.cash = m.cash or cached.money.cash
            cached.money.bank = m.bank or cached.money.bank
            sendUI({action="money", data={cash=cached.money.cash, bank=cached.money.bank}})
        end)
        Wait(Config.SlowTickMs or 5000)
    end
end)

-- Ping from server
RegisterNetEvent('offmeta_hud:ping', function(p)
    cached.ping = p or 0
    if Config.ShowPing then
        sendUI({action="ping", ping=cached.ping})
    end
end)

-- QB Events
RegisterNetEvent('QBCore:Client:OnPlayerLoaded', function()
    local pdata = QBCore.Functions.GetPlayerData()
    if pdata then
        cached.player.id = GetPlayerServerId(PlayerId())
        if pdata.charinfo then
            cached.player.name = (pdata.charinfo.firstname or "") .. " " .. (pdata.charinfo.lastname or "")
        end
        if pdata.job then
            cached.job.label = pdata.job.label or cached.job.label
            cached.job.grade = (type(pdata.job.grade) == "table" and (pdata.job.grade.name or pdata.job.grade.level) or pdata.job.grade) or ""
        end
        sendUI({action="player", data=cached.player})
        sendUI({action="job", data=cached.job})
    end
end)

RegisterNetEvent('QBCore:Client:OnJobUpdate', function(job)
    if job then
        cached.job.label = job.label or cached.job.label
        cached.job.grade = (type(job.grade) == "table" and (job.grade.name or job.grade.level) or job.grade) or ""
        sendUI({action="job", data=cached.job})
    end
end)

RegisterNetEvent('QBCore:Client:OnMoneyChange', function(moneyType, amount, isAddition, reason)
    local pdata = QBCore.Functions.GetPlayerData()
    if pdata and pdata.money then
        cached.money.cash = pdata.money['cash'] or cached.money.cash
        cached.money.bank = pdata.money['bank'] or cached.money.bank
        sendUI({action="money", data={cash=cached.money.cash, bank=cached.money.bank}})
    end
end)

-- Voice (pma-voice) optional
RegisterNetEvent('pma-voice:setTalkingMode', function(mode)
    if not Config.EnableVoice then return end
    cached.voice.mode = mode
    sendUI({action="voiceMode", mode=mode})
end)

RegisterNetEvent('pma-voice:setRadioChannel', function(channel)
    if not Config.EnableVoice then return end
    cached.voice.radio = channel or 0
    sendUI({action="radio", channel=cached.voice.radio})
end)

-- Visibility toggle
RegisterCommand('hud', function()
    uiVisible = not uiVisible
    sendUI({action="visibility", show=uiVisible})
end, false)
RegisterKeyMapping('hud', 'Toggle OFFMETA HUD', 'keyboard', 'F10')

-- Safe start
AddEventHandler('onResourceStart', function(res)
    if GetCurrentResourceName() ~= res then return end
    Wait(500)
    sendUI({action="visibility", show=true})
end)
