-- Minimal mobile-friendly starter UI; intended for your own Roblox experience.
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local settings = require(script.Parent:WaitForChild("settings"))

local gui = Instance.new("ScreenGui")
gui.Name = "RobRushHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(300, 180)
frame.Position = UDim2.new(0.5, -150, 0.5, -90)
frame.BackgroundColor3 = settings.Theme.Background
frame.Parent = gui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)
local stroke = Instance.new("UIStroke", frame)
stroke.Color = settings.Theme.Accent

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 42)
title.BackgroundColor3 = settings.Theme.Panel
title.Text = "ROB RUSH HUB • DEV BUILD"
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.Parent = frame

local info = Instance.new("TextLabel")
info.Position = UDim2.fromOffset(12, 55)
info.Size = UDim2.new(1, -24, 0, 100)
info.BackgroundTransparency = 1
info.TextWrapped = true
info.TextYAlignment = Enum.TextYAlignment.Top
info.TextColor3 = Color3.fromRGB(220, 210, 235)
info.Font = Enum.Font.Gotham
info.TextSize = 13
info.Text = "Developer starter UI. Configure the authorized demo modules in src/.\nNo executor hooks, remote-game manipulation, or anti-cheat bypass included."
info.Parent = frame

return { Gui = gui, Settings = settings }
