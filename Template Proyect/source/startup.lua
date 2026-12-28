-- Setup resolution:
local windowSizeMultiply = 0.8
love.graphics.setDefaultFilter("nearest", "nearest") -- Setup texture filter mode.
Push:setupScreen(
    320, 240, -- Fixed resolution.
    love.graphics.getWidth() * windowSizeMultiply, love.graphics.getHeight() * windowSizeMultiply, -- Real resolution.
    {
        fullscreen = false,
        resizable = false,
        highdpi = true
    }
)

StateManager:LoadState("Game") -- Starter state.