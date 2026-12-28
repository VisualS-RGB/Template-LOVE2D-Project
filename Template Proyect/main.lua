function love.load()
    require"source.globals"
    require"source.startup"
    StateManager:load()
end

function love.update(dt)
    dt = dt * TimeScale -- Set timescale.

    StateManager:update(dt)
    TransitionManager:update(dt)
    Debug:update()
end

function love.draw()
    Push:start()

    -- Draw static BG color:
    love.graphics.setColor(BgColor)
    love.graphics.rectangle("fill", 0, 0, Push:getWidth(), Push:getHeight())
    love.graphics.setColor(1, 1, 1, 1)

    StateManager:draw()
    TransitionManager:draw()
    Debug:draw()

    Push:finish()
end

-- Keyboard:
function love.keypressed(key)
    if key == "return" and love.keyboard.isDown("lalt") then Push:switchFullscreen() end -- Fullscreen.

    StateManager:keypressed(key)
    Debug:keypressed(key)
end

function love.keyreleased(key)
    StateManager:keyreleased(key)
end

function love.textinput(text)
    StateManager:textinput(text)
end

-- Mouse:
function love.mousepressed(x, y, button)
    x, y = Push:toGame(x, y) -- Set cursor position in the Push enviourment.
    if x and y then StateManager:mousepressed(x, y, button) end
end

function love.mousereleased(x, y, button)
    x, y = Push:toGame(x, y) -- Set cursor position in the Push enviourment.
    if x and y then StateManager:mousereleased(x, y, button) end
end

function love.mousemoved(x, y, dx, dy, istouch)
    x, y = Push:toGame(x, y) -- Set cursor position in the Push enviourment.
    if x and y then StateManager:mousemoved(x, y, dx / Push._SCALE.x, dy / Push._SCALE.y, istouch) end
end

function love.wheelmoved(x, y)
    StateManager:wheelmoved(x, y)
end

-- Joystick:
function love.joystickadded(joystick)
    StateManager:joystickadded(joystick)
end

function love.joystickremoved(joystick)
    StateManager:joystickremoved(joystick)
end

function love.gamepadpressed(joystick, button)
    StateManager:gamepadpressed(joystick, button)
end

function love.gamepadreleased(joystick, button)
    StateManager:gamepadreleased(joystick, button)
end

function love.gamepadaxis(joystick, axis, value)
    StateManager:gamepadaxis(joystick, axis, value)
end

-- Window:
function love.focus(focus)
    StateManager:focus(focus)
end

function love.visible(visible)
    StateManager:visible(visible)
end

function love.resize(x, y)
    Push:resize(x, y) -- Resize fixed resolution. 
    StateManager:resize(x, y)
end

function love.quit() -- Quit event.
    StateManager:quit()
end