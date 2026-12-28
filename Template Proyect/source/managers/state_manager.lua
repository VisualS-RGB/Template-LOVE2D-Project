local statesPath = "source.states."

local self = {
    states = {
        -- Game state:
        Game = require(statesPath .. "game"),
    },
    updating = true,
}
self.stateSelected = nil

function self:LoadState(_state, _fade, _load)
    if self.states[_state] == nil then assert(false, "no ai un estado re nuv") end

    if _fade == true then
        self.updating = false
        TransitionManager:Fade("out", 0.2, function() -- Transition Fade Out.
            self.stateSelected = self.states[_state]
            if _load ~= false then self:load() end
            self.updating = true
        end)
    else
        self.stateSelected = self.states[_state]
        if _load ~= false then self:load() end
    end
end

function self:ReloadState()
    self.updating = false
    TransitionManager:Fade("out", 0.2, function()
        self:load()
        self.updating = true
    end)
end

function self:StateName()
    -- Return state name:
    for name, state in pairs(self.states) do
        if state == self.stateSelected then
            return name
        end
    end
end

function self:CustomStateInstruction(_stateName, _instruction)
    if self.stateSelected == self.states[_stateName] then
        _instruction()
    end
end

function self:load()
    TransitionManager:Fade("in", 0.3)
    if self.stateSelected and self.stateSelected.load then self.stateSelected:load() end
end

function self:update(dt)
    if not self.updating then return end
    if self.stateSelected and self.stateSelected.update then self.stateSelected:update(dt) end
end

function self:draw()
    if self.stateSelected and self.stateSelected.draw then self.stateSelected:draw() end
end

-- Keyboard:
function self:keypressed(k)
    if self.stateSelected and self.stateSelected.keypressed then self.stateSelected:keypressed(k) end
end

function self:keyreleased(k)
    if self.stateSelected and self.stateSelected.keyreleased then self.stateSelected:keyreleased(k) end
end

function self:textinput(text)
    if self.stateSelected and self.stateSelected.textinput then self.stateSelected:textinput(text) end
end

-- Mouse:
function self:mousepressed(x, y, button)
    if self.stateSelected and self.stateSelected.mousepressed then self.stateSelected:mousepressed(x, y, button) end
end

function self:mousereleased(x, y, button)
    if self.stateSelected and self.stateSelected.mousereleased then self.stateSelected:mousereleased(x, y, button) end
end

function self:mousemoved(x, y, dx, dy, istouch)
    if self.stateSelected and self.stateSelected.mousemoved then self.stateSelected:mousemoved(x, y, dx, dy, istouch) end
end

function self:wheelmoved(x, y)
    if self.stateSelected and self.stateSelected.wheelmoved then self.stateSelected:wheelmoved(x, y) end
end

-- Joystick:
function self:joystickadded(joystick)
    if self.stateSelected and self.stateSelected.joystickadded then self.stateSelected:joystickadded(joystick) end
end

function self:joystickremoved(joystick)
    if self.stateSelected and self.stateSelected.joystickremoved then self.stateSelected:joystickremoved(joystick) end
end

function self:gamepadpressed(joystick, button)
    if self.stateSelected and self.stateSelected.gamepadpressed then self.stateSelected:gamepadpressed(joystick, button) end
end

function self:gamepadreleased(joystick, button)
    if self.stateSelected and self.stateSelected.gamepadreleased then self.stateSelected:gamepadreleased(joystick, button) end
end

function self:gamepadaxis(joystick, axis, value)
    if self.stateSelected and self.stateSelected.gamepadaxis then self.stateSelected:gamepadaxis(joystick, axis, value) end
end

-- Window:
function self:focus(focus)
    if self.stateSelected and self.stateSelected.focus then self.stateSelected:focus(focus) end
end

function self:visible(visible)
    if self.stateSelected and self.stateSelected.visible then self.stateSelected:visible(visible) end
end

function self:resize(x, y)
    if self.stateSelected and self.stateSelected.resize then self.stateSelected:resize(x, y) end
end

function self:quit() -- Quit event.
    if self.stateSelected and self.stateSelected.quit then self.stateSelected:quit() end
end

return self