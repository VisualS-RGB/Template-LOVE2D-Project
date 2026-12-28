-- Setup fixed resolution:
Push = require"libraries.push"

-- Managers:
TransitionManager = require"source.managers.transition_manager"
AudioManager = require"source.managers.audio_manager"
Debug = require"source.debug"
StateManager = require"source.managers.state_manager"

-- Parameters:
TimeScale = 1
BgColor = {love.math.colorFromBytes(50, 0, 230)}