local zones = lib.load('config.zones')
local banks = lib.load('config.banks')
local fleecaClass = lib.load('server.class')

local FleecaBanks = {}

for name, data in pairs(banks) do
    FleecaBanks[name] = fleecaClass:new(name, data)
end

local function inside(source, name)
    local fleeca = zones[name]
    if not fleeca then
        return false
    end

    local playerPed = GetPlayerPed(source)
    local playerCoords = GetEntityCoords(playerPed)

    local relative = playerCoords - fleeca.coords
    local heading = fleeca.rotation or 0.0

    local rad = math.rad(-heading)
    local cosH = math.cos(rad)
    local sinH = math.sin(rad)

    local localX = relative.x * cosH - relative.y * sinH
    local localY = relative.x * sinH + relative.y * cosH
    local localZ = relative.z

    local halfSize = fleeca.size / 2

    return math.abs(localX) <= halfSize.x and math.abs(localY) <= halfSize.y and math.abs(localZ) <= halfSize.z
end

lib.callback.register('mnr_robbery_fleeca:server:FleecaZone', function(source, name)
	if not type(name) == 'string' or not zones[name] then
        return
    end

    local isInside = inside(source, name)
    if isInside then
        FleecaBanks[name]:addPlayer(source)
        return true
    elseif not isInside then
        FleecaBanks[name]:removePlayer(source)
        return false
    else
        return false
    end
end)

local function insideFleeca(source, name)
	return FleecaBanks[name].players[source] ~= nil
end

lib.callback.register('mnr_robbery_fleeca:server:InsideFleeca', insideFleeca)