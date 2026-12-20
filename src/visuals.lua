-- Visual helpers for NPCs/dummies in your own experience only.
-- Call AttachToDummy(model) from your own game code; do not scan other players.
local settings = require(script.Parent:WaitForChild("settings"))

local module = {}

function module.AttachToDummy(model)
    assert(typeof(model) == "Instance" and model:IsA("Model"), "Expected a Model")
    if not settings.Visuals.Highlight then return nil end

    local highlight = Instance.new("Highlight")
    highlight.Name = "RRH_DemoHighlight"
    highlight.Adornee = model
    highlight.FillColor = settings.Theme.Accent
    highlight.OutlineColor = Color3.new(1, 1, 1)
    highlight.FillTransparency = 0.65
    highlight.Parent = model
    return highlight
end

return module
