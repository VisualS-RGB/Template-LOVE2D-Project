local Timer = require "libraries.timer"

local self = {
    alpha = 1,
    timer = Timer.new()
}

function self:update(dt)
    self.timer:update(dt)
end

function self:draw()
    love.graphics.setColor(0, 0, 0, self.alpha)
    love.graphics.rectangle("fill", 0, 0, Push:getWidth(), Push:getHeight())
end

function self:Fade(_type, _duration, _function)
    local target
    if _type == "in" then target = 0 elseif _type == "out" then target = 1 else assert(false, "Invalid transition fade type.") end
    self.timer:tween(_duration, self, {alpha = target}, "out-quad")
    self.timer:after(_duration * 2, _function)
end

return self