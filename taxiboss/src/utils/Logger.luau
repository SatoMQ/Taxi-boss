--!nocheck
local Logger = {}

function Logger.log(tag, message, level)
    local tagText = tostring(tag or "System")
    local levelName = tostring(level or "info")
    local icons = {
        info = "ℹ️",
        success = "✅",
        warn = "⚠️",
        error = "❌"
    }
    local icon = icons[levelName] or "ℹ️"

    print(string.format("[%s] %s %s", tagText, icon, tostring(message)))
end

return Logger
