local fleeca = {}
fleeca.__index = fleeca

function fleeca:new(name)
    local obj = setmetatable({}, self)

    obj.name = name
    obj.players = {}
    obj.active = false
    obj.cooldown = 0

    return obj
end

---@description Getters
function fleeca:getPlayers()
    return self.players
end

function fleeca:isActive()
    return self.active
end

function fleeca:getCooldown()
    return self.cooldown
end

---@description Setters
function fleeca:setActive(state)
    self.active = state
end

function fleeca:setCooldown(time)
    self.cooldown = time
end

function fleeca:addPlayer(playerId)
    self.players[playerId] = true
end

function fleeca:removePlayer(playerId)
    self.players[playerId] = nil
end

return fleeca