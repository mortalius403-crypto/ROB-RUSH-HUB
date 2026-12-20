-- ROB RUSH HUB - safe starter loader
-- This loader is intended for a Roblox experience you own/control.
-- Put the project files in a GitHub repository and replace RAW_BASE below.

local RAW_BASE = "https://raw.githubusercontent.com/REPLACE_OWNER/ROB-RUSH-HUB/main/"
local modules = {
    "src/settings.lua",
    "src/interface.lua",
    "src/visuals.lua",
    "src/movement.lua",
    "src/combat.lua",
}

local Hub = { Modules = {}, Settings = nil }

for _, path in ipairs(modules) do
    local ok, source = pcall(function()
        return game:HttpGet(RAW_BASE .. path)
    end)
    if not ok or type(source) ~= "string" then
        warn("[ROB RUSH HUB] Download failed:", path, source)
        return
    end

    local compileOk, chunk = pcall(loadstring, source)
    if not compileOk or type(chunk) ~= "function" then
        warn("[ROB RUSH HUB] Compile failed:", path, chunk)
        return
    end

    local runOk, result = pcall(chunk)
    if not runOk then
        warn("[ROB RUSH HUB] Module failed:", path, result)
        return
    end
    Hub.Modules[path] = result
end

print("[ROB RUSH HUB] Safe modules loaded.")
