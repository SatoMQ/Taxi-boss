--!nocheck
--[[
    KeyService (Direct Work.ink Native API Integration)
    Validates keys directly via Work.ink official API endpoint.
    Handles token persistence, clipboard copying, and auto-verification.
]]

local HttpService = game:GetService("HttpService")

local KEY_FILE = "TaxiBossKey.txt"
local WORKINK_LINK = "https://work.ink/2r6M/key-system"
local API_ENDPOINT = "https://work.ink/_api/v2/token/isValid/"

-- Clipboard utility supporting all executor environments
local fSetClipboard = function(text)
    local fn = setclipboard or toclipboard or set_clipboard or (Clipboard and Clipboard.set) or (syn and syn.write_clipboard)
    if typeof(fn) == "function" then
        pcall(fn, tostring(text))
    end
end

-- HTTP Request utility supporting all executor environments
local fRequest = http_request or request or syn_request or (http and http.request)

local function lDecode(str)
    local ok, res = pcall(function() return HttpService:JSONDecode(str) end)
    return ok and res or {}
end

local KeyService = {
    link = WORKINK_LINK
}

KeyService.onMessage = function(msg) end

function KeyService.getLink()
    return WORKINK_LINK
end

function KeyService.copyLink()
    fSetClipboard(WORKINK_LINK)
    return true, WORKINK_LINK
end

function KeyService.verifyKey(token)
    if not token or #tostring(token) == 0 then
        KeyService.onMessage("Please enter a valid key token.")
        return false
    end

    token = tostring(token):gsub("%s+", "")
    if not fRequest then
        KeyService.onMessage("HTTP requests are not supported in your executor.")
        return false
    end

    local url = API_ENDPOINT .. token
    local ok, response = pcall(function()
        return fRequest({
            Url = url,
            Method = "GET",
        })
    end)

    if ok and typeof(response) == "table" and response.StatusCode == 200 then
        local decoded = lDecode(response.Body)
        if decoded and decoded.valid == true then
            return true, decoded
        else
            KeyService.onMessage("Token is invalid or expired.")
            return false
        end
    else
        KeyService.onMessage("Failed to connect to Work.ink server.")
        return false
    end
end

function KeyService.getSavedKey()
    local isFile = typeof(isfile) == "function" and isfile
    local readFile = typeof(readfile) == "function" and readfile
    if isFile and readFile and isFile(KEY_FILE) then
        local ok, content = pcall(readFile, KEY_FILE)
        if ok and typeof(content) == "string" and #content > 0 then
            return content:gsub("%s+", "")
        end
    end
    return nil
end

function KeyService.saveKey(key)
    local writeFile = typeof(writefile) == "function" and writefile
    if writeFile and key then
        pcall(writeFile, KEY_FILE, tostring(key):gsub("%s+", ""))
    end
end

function KeyService.deleteSavedKey()
    local deleteFile = typeof(delfile) == "function" and delfile
    local isFile = typeof(isfile) == "function" and isfile
    if deleteFile and isFile and isFile(KEY_FILE) then
        pcall(deleteFile, KEY_FILE)
    end
end

function KeyService.checkSavedKey()
    local saved = KeyService.getSavedKey()
    if saved then
        local valid = KeyService.verifyKey(saved)
        if valid then
            return true, saved
        else
            KeyService.deleteSavedKey()
        end
    end
    return false, nil
end

return KeyService
