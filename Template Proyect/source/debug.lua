local Colors = require"libraries.colors"

local debug = {
    debugMenu = false,
    vSync = not GameReleased and love.window.getVSync() == 1 and true,

    text = "",

    texts = {},
    rightTexts = {},
}

function debug:update()
    if GameReleased or not self.debugMenu then return end

    -- Get RAM parameters in MB:
    local ram = collectgarbage('count') / 1024
    local vram = love.graphics.getStats().texturememory / 1024 / 1024

    -- Left column:
    self.texts = {
        " -Debug Panel- ",
        "GameName v0.2.1-Development",
        string.format("FPS: %d, VSync: %s", love.timer.getFPS(), self.vSync),
        string.format("RAM: %d MB, VRAM: %d MB", ram, vram),
        "GameState: " .. tostring(StateManager:StateName()),
        "",
        "U can print data here ;)",
    }
end

function debug:draw()
    if GameReleased or not self.debugMenu then return end

    local font = love.graphics.getFont()
    love.graphics.setColor(1, 1, 1, 1)
    local h = font:getHeight("text") + 2 -- Get font height.

    -- Draw darker corner:
    for i, text in ipairs(self.texts) do
        local w = font:getWidth(text)
        love.graphics.setColor(Colors:withAlpha(Colors.black, 0.5))
        love.graphics.rectangle("fill", 0, h * (i - 1), w + 4, h)
    end

    -- Print data:
    for i, text in ipairs(self.texts) do
        love.graphics.setColor(Colors.white)
        love.graphics.print(text, 0, h * (i - 1))
    end
end

function debug:keypressed(k)
    if GameReleased then return end

    if k == "tab" then
        self.debugMenu = not self.debugMenu
    end

    -- Debug panel keycaps:
    if not self.debugMenu then return end

    if k == "v" then self.vSync = not self.vSync
    love.window.setVSync(self.vSync) end
end

return debug