local scene = {}

function scene:load()
end

function scene:keypressed(k)
    if k == "r" then StateManager:ReloadState() end
end

function scene:draw()
    love.graphics.printf("Empty World...", 0, Push:getHeight() / 2 - 10, Push:getWidth(), "center")
end

return scene