-- Authorized combat-demo configuration only.
-- This module deliberately does not implement aimbot, Silent Aim,
-- hit manipulation, executor hooks, or targeting in third-party games.
local settings = require(script.Parent:WaitForChild("settings"))
local module = {}

function module.SetDemoAssist(enabled, fov, smoothness)
    settings.Combat.TargetAssistDemo = enabled == true
    if fov ~= nil then settings.Combat.FOV = math.clamp(tonumber(fov) or 120, 30, 400) end
    if smoothness ~= nil then
        settings.Combat.Smoothness = math.clamp(tonumber(smoothness) or 0.15, 0.01, 1)
    end
    return settings.Combat
end

return module
