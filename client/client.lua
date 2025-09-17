local zones = lib.load('config.zones')

local function zoneInteraction(self)
    local inside = lib.callback.await('mnr_robbery_fleeca:server:FleecaZone', false, self.name)

    if not inside then
        return
    end

    toggleTargets(self.name)
end

local function createFleecaZone(name, data)
    lib.zones.box({
        name = name,
        coords = data.coords,
        size = data.size,
        rotation = data.rotation,
        onEnter = zoneInteraction,
        onExit = zoneInteraction,
        debug = data.debug,
    })
end

for name, data in pairs(zones) do
    createFleecaZone(name, data)
end