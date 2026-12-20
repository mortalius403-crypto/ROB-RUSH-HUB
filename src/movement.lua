-- Movement settings applicator for your own experience's local test character.
local Players = game:GetService("Players")
local settings = require(script.Parent:WaitForChild("settings"))
local module = {}

function module.ApplyToLocalCharacter()
    local player = Players.LocalPlayer
    local character = player and player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if not humanoid then return false, "Humanoid unavailable" end

    humanoid.WalkSpeed = settings.Movement.WalkSpeed
    humanoid.UseJumpPower = true
    humanoid.JumpPower = settings.Movement.JumpPower
    return true
end

return module
