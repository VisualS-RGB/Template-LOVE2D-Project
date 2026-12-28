local colors = {
    -- Without saturation:
    white = {1, 1, 1},
    lightGray = {0.75, 0.75, 0.75},
    gray = {0.5, 0.5, 0.5},
    darkGray = {0.25, 0.25, 0.25},
    black = {0, 0, 0},

    -- Base:
    red = {1, 0, 0},
    green = {0, 1, 0},
    blue = {0, 0, 1},
    cyan = {0, 1, 1},
    yellow = {1, 1, 0},
    pink = {1, 0, 1},
    orange = {1, 0.4, 0},
    purple = {0.25, 0, 1},
    fuchsia = {1, 0, 0.4},
    brown = {0.4, 0.15, 0.15},

    -- Pastel:
    pastelRed = {1, 0.6, 0.6},
    pastelGreen = {0.6, 1, 0.6},
    pastelBlue = {0.6, 0.6, 1},
    pastelCyan = {0.6, 1, 1},
    pastelYellow = {1, 1, 0.6},
    pastelPink = {1, 0.6, 1},
    pastelOrange = {1, 0.76, 0.6},
    pastelPurple = {0.7, 0.6, 1},
    pastelFuchsia = {1, 0.6, 0.76},
    pastelBrown = {0.76, 0.66, 0.66},

    -- Dark:
    darkRed = {0.5, 0, 0},
    darkGreen = {0, 0.5, 0},
    darkBlue = {0, 0, 0.5},
    darkCyan = {0, 0.5, 0.5},
    darkYellow = {0.5, 0.5, 0},
    darkPink = {0.5, 0, 0.5},
    darkOrange = {0.5, 0.2, 0},
    darkPurple = {0.125, 0, 0.5},
    darkFuchsia = {0.5, 0, 0.2},
    darkBrown = {0.2, 0.075, 0.075},
}

-- transparency compatibility:
function colors:withAlpha(color, alpha)
    return {color[1], color[2], color[3], alpha}
end

return colors