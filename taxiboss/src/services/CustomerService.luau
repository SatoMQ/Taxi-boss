--!nocheck
local Workspace = game:GetService("Workspace")

local GameState = nil
local Logger = nil

pcall(function()
    if typeof(script) == "Instance" and script.Parent then
        local adapters = script.Parent.Parent:FindFirstChild("adapters")
        local gs = adapters and adapters:FindFirstChild("GameState")
        if gs and gs:IsA("ModuleScript") then GameState = require(gs) end

        local utils = script.Parent.Parent:FindFirstChild("utils")
        local log = utils and utils:FindFirstChild("Logger")
        if log and log:IsA("ModuleScript") then Logger = require(log) end
    end
end)

local Dependencies = {
    GameState = GameState,
    Logger = Logger,
}

local LOG_FILE = "taxiboss_customers.log"

local function appendLog(text)
    local line = string.format("[%s] %s\n", os.date("%X"), text)
    pcall(function()
        if typeof(appendfile) == "function" then
            appendfile(LOG_FILE, line)
        elseif typeof(writefile) == "function" then
            local prev = (pcall(readfile, LOG_FILE) and readfile(LOG_FILE)) or ""
            writefile(LOG_FILE, prev .. line)
        end
    end)
end

local function isMilitaryBaseZone(pos, customerType, establishmentId)
    if establishmentId then
        local estLower = tostring(establishmentId):lower()
        if estLower:find("airforce") or estLower:find("military") or estLower:find("base") then
            return true
        end
    end
    if customerType then
        local cLower = tostring(customerType):lower()
        if cLower:find("soldier") or cLower:find("colonel") then
            return true
        end
    end
    if pos then
        -- Military Base bounding box: X [-2050 .. -1200], Z [2150 .. 2750]
        if pos.X >= -2050 and pos.X <= -1200 and pos.Z >= 2150 and pos.Z <= 2750 then
            return true
        end
    end
    return false
end

local CustomerService = {}

function CustomerService.isMilitaryBase(pos, customerType, establishmentId)
    return isMilitaryBaseZone(pos, customerType, establishmentId)
end

function CustomerService.setDependencies(deps)
    if type(deps) == "table" then
        if deps.GameState then Dependencies.GameState = deps.GameState end
        if deps.Logger then Dependencies.Logger = deps.Logger end
    end
    local log = Dependencies.Logger
    if log and log.log then
        log.log("CustomerInit", "CustomerService успешно инициализирован", "success")
    end
end

function CustomerService.evaluateCandidate(item, root, options)
    if not root or not item or not item:IsA("BasePart") then return nil end
    options = options or {}
    local gs = options.GameState or Dependencies.GameState
    local audit = options.auditLog ~= false

    local ignoredMap = options.ignoredCustomers or {}
    if ignoredMap[item] and (os.clock() - ignoredMap[item] < 15) then
        if audit then appendLog(string.format("  ❌ REJECT [%s] - Ignored list cooldown", item.Name)) end
        return nil
    end

    local destValue = item:FindFirstChild("destination")
    if not destValue or not destValue:IsA("CFrameValue") then
        if audit then appendLog(string.format("  ❌ REJECT [%s] - No destination CFrameValue", item.Name)) end
        return nil
    end

    local prompt = gs and gs.findCustomerPrompt and gs.findCustomerPrompt(item)

    local isTaken = item:GetAttribute("Taken") or item:GetAttribute("InService")
    if isTaken then
        if audit then appendLog(string.format("  ❌ REJECT [%s] - Taken/InService by another player", item.Name)) end
        return nil
    end

    local missionType = tostring(item:GetAttribute("MissionType") or ""):lower()
    local customerType = tostring(item:GetAttribute("Type") or ""):lower()
    local estId = item:GetAttribute("DestinationEstablishmentId")
    local itemPos = item.Position

    -- Block Military Base (by Establishment ID "Airforce", by NPC type "Soldier", or by Coordinates)
    if options.blockMilitaryBase ~= false then
        if isMilitaryBaseZone(itemPos, customerType, estId) then
            if audit then appendLog(string.format("  ❌ REJECT [%s] - Military/Airforce base pickup blocked (est: %s)", customerType, tostring(estId))) end
            return nil
        end
        if destValue.Value and isMilitaryBaseZone(destValue.Value.Position, nil, estId) then
            if audit then appendLog(string.format("  ❌ REJECT [%s] - Military/Airforce base destination blocked (est: %s)", customerType, tostring(estId))) end
            return nil
        end
    end

    local isCrime = (missionType == "wanted" or customerType == "wanted" or customerType == "criminal" or customerType == "underboss" or customerType == "vandal" or customerType == "robber")
    if not options.crimeAllowed and isCrime then
        if audit then appendLog(string.format("  ❌ REJECT [%s] - Crime disallowed (%s)", customerType, missionType)) end
        return nil
    end

    local availableSeats = (gs and gs.getVehicleSeats and gs.getVehicleSeats()) or 4
    local groupSize = tonumber(item:GetAttribute("GroupSize") or item:GetAttribute("Seats")) or 1
    if groupSize > availableSeats then
        if audit then appendLog(string.format("  ❌ REJECT [%s] - Group size (%d) > available seats (%d)", customerType, groupSize, availableSeats)) end
        return nil
    end

    local rating = tonumber(item:GetAttribute("Rating") or item:GetAttribute("Stars")) or 1.0
    local playerRating = 999
    if gs then
        if gs.getVehicleRating then
            playerRating = tonumber(gs.getVehicleRating()) or 999
        elseif gs.valueOf then
            playerRating = tonumber(gs.valueOf("vehicleRating", 999)) or 999
        end
    end

    if rating > playerRating and rating > 0 then
        if audit then appendLog(string.format("  ❌ REJECT [%s] - Required rating (%.1f★) > car rating (%.1f★)", customerType, rating, playerRating)) end
        return nil
    end

    local pickupDistance = (itemPos - root.Position).Magnitude
    local maxRadius = options.overrideMaxRadius or options.maxSearchRadius or 3000

    if pickupDistance > maxRadius then
        if audit then appendLog(string.format("  ❌ REJECT [%s] - Distance (%.0f) > maxRadius (%.0f)", customerType, pickupDistance, maxRadius)) end
        return nil
    end

    local tripDistance = 0
    if destValue.Value then
        tripDistance = (itemPos - destValue.Value.Position).Magnitude
    end

    local score = pickupDistance
    local mode = options.customerMode or "Fastest Trip"

    if mode == "Nearest Pickup" then
        score = pickupDistance
    elseif mode == "Best Rating" then
        score = pickupDistance - (rating * 450)
    elseif mode == "Smallest Group" then
        score = (groupSize * 100000) + pickupDistance
    elseif mode == "Fastest Trip" then
        local effectiveTrip = (tripDistance > 0) and tripDistance or 5000
        score = effectiveTrip + (pickupDistance * 0.05)
    end

    if audit then
        appendLog(string.format("  ✔️ ACCEPT [%s] dist: %.0f | rating: %.1f★ | seats: %d | trip: %.0f | est: %s | score(%s): %.1f",
            customerType, pickupDistance, rating, groupSize, tripDistance, tostring(estId or "none"), mode, score))
    end

    return {
        part = item,
        prompt = prompt,
        destinationCFrame = destValue.Value,
        score = score,
        isCrime = isCrime,
        rating = rating,
        groupSize = groupSize,
        tripDistance = tripDistance,
        establishmentId = estId,
        customerType = tostring(item:GetAttribute("Type") or "NPC"),
        distance = pickupDistance,
    }
end

function CustomerService.scanForCustomer(root, options)
    options = options or {}
    local gs = options.GameState or Dependencies.GameState
    local log = options.Logger or Dependencies.Logger

    local folders = {}
    local fNew = Workspace:FindFirstChild("NewCustomers")
    if fNew then table.insert(folders, fNew) end
    local fCust = Workspace:FindFirstChild("Customers")
    if fCust then table.insert(folders, fCust) end

    if #folders == 0 then
        if log then log.log("ScanError", "Папки клиентов (NewCustomers/Customers) НЕ найдены в Workspace!", "error") end
        return nil
    end

    local preferredRadius = options.maxSearchRadius or 3000
    local best = nil

    local currentCarRating = 0
    if gs then
        if gs.getVehicleRating then currentCarRating = tonumber(gs.getVehicleRating()) or 0
        elseif gs.valueOf then currentCarRating = tonumber(gs.valueOf("vehicleRating", 0)) or 0 end
    end
    local seatsTotal = (gs and gs.getVehicleSeats and gs.getVehicleSeats()) or 4

    appendLog(string.format("--- SCAN START (mode: %s, maxRadius: %.0f, carRating: %.1f★, seats: %d, blockMilitary: %s) ---",
        options.customerMode or "Fastest Trip", preferredRadius, currentCarRating, seatsTotal, tostring(options.blockMilitaryBase ~= false)))

    local candidateOpts = {
        GameState = gs,
        ignoredCustomers = options.ignoredCustomers,
        crimeAllowed = options.crimeAllowed,
        blockMilitaryBase = options.blockMilitaryBase ~= false,
        customerMode = options.customerMode,
        maxSearchRadius = preferredRadius,
        overrideMaxRadius = preferredRadius,
        auditLog = true,
    }

    for _, folder in ipairs(folders) do
        for _, desc in ipairs(folder:GetDescendants()) do
            if desc:IsA("BasePart") and desc:FindFirstChild("destination") then
                local candidate = CustomerService.evaluateCandidate(desc, root, candidateOpts)
                if candidate and (best == nil or candidate.score < best.score) then
                    best = candidate
                end
            end
        end
    end

    if not best and options.autoExpandRadius ~= false then
        appendLog("  ⚠️ Никого не найдено в базовом радиусе -> Расширяем радиус до 999999...")
        candidateOpts.overrideMaxRadius = 999999
        for _, folder in ipairs(folders) do
            for _, desc in ipairs(folder:GetDescendants()) do
                if desc:IsA("BasePart") and desc:FindFirstChild("destination") then
                    local candidate = CustomerService.evaluateCandidate(desc, root, candidateOpts)
                    if candidate and (best == nil or candidate.score < best.score) then
                        best = candidate
                    end
                end
            end
        end
    end

    if best then
        appendLog(string.format("🏆 CHOSEN WINNER: [%s] dist: %.0f studs | rating: %.1f★ | seats: %d | trip: %.0f studs | est: %s | score: %.1f",
            tostring(best.customerType):upper(), best.distance, best.rating, best.groupSize, best.tripDistance or 0, tostring(best.establishmentId or "none"), best.score))
        if log then
            local crimeTag = best.isCrime and " 🚨[CRIME]" or ""
            log.log("Target", string.format("Найден клиент [%s]%s | Дистанция: %.0f studs | Рейтинг: %.1f★ (авто: %.1f★) | Места: %d/%d",
                tostring(best.customerType or "NPC"):upper(), crimeTag, best.distance, best.rating, currentCarRating, best.groupSize, seatsTotal), "success")
        end
    else
        appendLog("  ❌ Ни один подходящий клиент не найден на карте.")
    end

    return best
end

function CustomerService.getCustomer(root, state, settings, options)
    options = options or {}
    local cached = state.cachedCustomer
    if cached and cached.part and cached.part.Parent then
        local part = cached.part
        local ignoredMap = state.ignoredCustomers or {}
        local isIgnored = ignoredMap[part] and (os.clock() - ignoredMap[part] < 15)
        local isTaken = part:GetAttribute("Taken") or part:GetAttribute("InService")
        local isMilitary = (settings.blockMilitaryBase ~= false) and isMilitaryBaseZone(part.Position, part:GetAttribute("Type"), part:GetAttribute("DestinationEstablishmentId"))
        if not isIgnored and not isTaken and not isMilitary then
            return cached
        end
        state.cachedCustomer = nil
    end

    if os.clock() - (state.lastCustomerScan or 0) < (settings.scanInterval or 0.5) then
        return nil
    end

    local scanOptions = {
        GameState = options.GameState or Dependencies.GameState,
        Logger = options.Logger or Dependencies.Logger,
        ignoredCustomers = state.ignoredCustomers,
        crimeAllowed = settings.crimeAllowed,
        blockMilitaryBase = settings.blockMilitaryBase ~= false,
        customerMode = settings.customerMode,
        maxSearchRadius = settings.maxSearchRadius,
        autoExpandRadius = settings.autoExpandRadius,
    }

    local best = CustomerService.scanForCustomer(root, scanOptions)
    state.cachedCustomer = best
    state.lastCustomerScan = os.clock()
    return best
end

return CustomerService
