--!nocheck
--[[
    Taxi Boss - Hybrid Autofarm & Navigation Hub
    Modular Entrypoint with Work.ink Native Key System Integration
]]

local SCRIPT_KEY = "TaxiBoss_HybridFarm_v17_Fix"

local function getSharedStore()
    local ok, globals = pcall(function() return getscriptglobals() end)
    if ok and typeof(globals) == "table" and globals.shared then return globals.shared end
    return _G
end

local SharedStore = getSharedStore()

local function fullyDestroy()
    if type(SharedStore[SCRIPT_KEY]) == "table" then
        SharedStore[SCRIPT_KEY].running = false
    end

    local CoreGui = game:GetService("CoreGui")
    local hui = (typeof(gethui) == "function" and gethui()) or CoreGui
    local PlayerGui = game:GetService("Players").LocalPlayer:FindFirstChild("PlayerGui")

    local containers = { hui, CoreGui, PlayerGui }
    for _, container in ipairs(containers) do
        if container then
            for _, obj in ipairs(container:GetChildren()) do
                if obj:IsA("ScreenGui") and (obj.Name:find("Rayfield") or obj.Name:lower():find("rayfield") or obj:FindFirstChild("Main") or obj:FindFirstChild("Window")) then
                    pcall(function() obj:Destroy() end)
                end
            end
        end
    end

    SharedStore[SCRIPT_KEY] = nil
end

if SharedStore[SCRIPT_KEY] then
    fullyDestroy()
    task.wait(0.5)
end

local function safeNotify(rayfieldInst, options)
    pcall(function()
        if rayfieldInst and type(rayfieldInst.Notify) == "function" then
            rayfieldInst:Notify(options)
        end
    end)
end

-- Initialize Module Dependencies
local Logger = loadModule("src/utils/Logger.luau")
local VectorUtil = loadModule("src/utils/VectorUtil.luau")
local GameState = loadModule("src/adapters/GameState.luau")
local VehicleService = loadModule("src/adapters/VehicleService.luau")
local RouteService = loadModule("src/adapters/RouteService.luau")
local MovementService = loadModule("src/services/MovementService.luau")
local CustomerService = loadModule("src/services/CustomerService.luau")
local KeyService = loadModule("src/services/KeyService.luau")

MovementService.setDependencies({
    VehicleService = VehicleService,
    RouteService = RouteService,
    Logger = Logger,
})

CustomerService.setDependencies({
    GameState = GameState,
    Logger = Logger,
})

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer

-- Navigation Road Graph
local NavigationFolder = ReplicatedStorage:WaitForChild("Minimap"):WaitForChild("Navigation")
local LanePathClientModule = NavigationFolder:FindFirstChild("LanePathClient")
local LanePathClient = LanePathClientModule and require(LanePathClientModule)
local FindPathModule = NavigationFolder:WaitForChild("FindPath")
local FindPathTable = require(FindPathModule)

local rawFindPath = nil
if LanePathClient and type(LanePathClient.FindLanePath) == "function" then
    rawFindPath = LanePathClient.FindLanePath
    Logger.log("NavInit", "LanePathClient connected successfully", "success")
elseif type(FindPathTable) == "table" and type(FindPathTable.findPath) == "function" then
    rawFindPath = FindPathTable.findPath
    Logger.log("NavInit", "FindPathTable.findPath connected (fallback)", "success")
elseif type(FindPathTable) == "function" then
    rawFindPath = FindPathTable
    Logger.log("NavInit", "FindPathTable connected (fallback)", "success")
end

local State = {
    running = true,
    arrivalKeyDown = false,
    isNavigating = false,
    isPickingUp = false,
    lastCustomerScan = 0,
    lastDeliveryTime = 0,
    cachedCustomer = nil,
    ignoredCustomers = {},
    failedPickups = {},
    stats = { pickups = 0, deliveries = 0, errors = 0 },
    statLabels = {},
}

SharedStore[SCRIPT_KEY] = State

local Settings = {
    debug = false,
    enabled = false,
    autoEnter = true,
    crimeAllowed = false,
    blockMilitaryBase = true,
    customerMode = "Fastest Trip",
    speedMode = "Balanced (55% Max)",
    pickupDelay = 0.3,
    targetSpeed = 85,
    scanInterval = 0.5,
    orderCooldown = 1.0,
    arrivalTimeout = 7,
    maxSearchRadius = 3000,
    autoExpandRadius = true,
}

local function releaseArrivalKey()
    if not State.arrivalKeyDown then return end
    State.arrivalKeyDown = false
    pcall(function() VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.LeftShift, false, game) end)
end

function State.shutdown()
    State.running = false
    Settings.enabled = false
    releaseArrivalKey()
    fullyDestroy()
    Logger.log("System", "Script fully unloaded from memory", "warn")
end

local function updateStats()
    pcall(function()
        if State.statLabels.pickups and type(State.statLabels.pickups.Set) == "function" then
            pcall(function() State.statLabels.pickups:Set("Pickups: " .. tostring(State.stats.pickups)) end)
        end
        if State.statLabels.deliveries and type(State.statLabels.deliveries.Set) == "function" then
            pcall(function() State.statLabels.deliveries:Set("Deliveries: " .. tostring(State.stats.deliveries)) end)
        end
        if State.statLabels.errors and type(State.statLabels.errors.Set) == "function" then
            pcall(function() State.statLabels.errors:Set("Errors: " .. tostring(State.stats.errors)) end)
        end
    end)
end

local function goToCustomer(carModel, customerCandidate)
    if not carModel or not customerCandidate or not customerCandidate.part then return false end
    return MovementService.driveAlongNodes(carModel, customerCandidate.part, {
        rawFindPath = rawFindPath,
        speedMode = Settings.speedMode,
        targetSpeed = Settings.targetSpeed,
        isEnabled = function() return Settings.enabled end,
        canContinue = function() return GameState.isInMission() or State.cachedCustomer ~= nil end,
        onNavigatingChanged = function(val) State.isNavigating = val end,
        VehicleService = VehicleService,
        RouteService = RouteService,
        Logger = Logger,
    })
end

local function pickupCustomer(model, customer)
    if not customer or not customer.part then return false end

    State.isPickingUp = true
    Logger.log("Pickup", "Approaching customer...", "info")

    local primary = VehicleService.getPrimaryPart(model)
    if not primary then 
        State.isPickingUp = false
        return false 
    end

    local groundTarget = MovementService.getGroundedPosition(customer.part.Position, model, VehicleService)
    model:PivotTo(CFrame.new(groundTarget) * (customer.part.CFrame - customer.part.Position))
    
    primary.AssemblyLinearVelocity = Vector3.zero
    primary.AssemblyAngularVelocity = Vector3.zero

    task.wait(Settings.pickupDelay or 0.3)

    local prompt = GameState.findCustomerPrompt(customer.part)
    if prompt and typeof(fireproximityprompt) == "function" then
        pcall(function() fireproximityprompt(prompt) end)
    end

    local t0 = os.clock()
    repeat 
        task.wait(0.1)
        prompt = GameState.findCustomerPrompt(customer.part)
        if prompt and typeof(fireproximityprompt) == "function" and not GameState.isInMission() then
            pcall(function() fireproximityprompt(prompt) end)
        end
    until GameState.isInMission() or (os.clock() - t0 > 2.2)

    State.isPickingUp = false
    State.cachedCustomer = nil
    State.lastCustomerScan = 0

    if GameState.isInMission() then
        State.stats.pickups = State.stats.pickups + 1
        updateStats()
        Logger.log("Pickup", "Passenger boarded vehicle!", "success")
        return true
    else
        local part = customer.part
        State.failedPickups[part] = (State.failedPickups[part] or 0) + 1
        
        if State.failedPickups[part] >= 2 then
            State.ignoredCustomers[part] = os.clock()
            Logger.log("Pickup", "NPC did not respond. Skipping customer...", "warn")
        end
    end
    return false
end

local function finishDestination(model, destination)
    Logger.log("Delivery", "Approaching destination...", "info")
    MovementService.driveAlongNodes(model, destination, {
        rawFindPath = rawFindPath,
        speedMode = Settings.speedMode,
        targetSpeed = Settings.targetSpeed,
        isEnabled = function() return Settings.enabled end,
        canContinue = function() return GameState.isInMission() or State.cachedCustomer ~= nil end,
        onNavigatingChanged = function(val) State.isNavigating = val end,
        VehicleService = VehicleService,
        RouteService = RouteService,
        Logger = Logger,
    })

    local primary = VehicleService.getPrimaryPart(model)
    local originalAnchored = primary and primary.Anchored or false

    local function cleanupAnchor()
        pcall(releaseArrivalKey)
        if primary and primary.Parent then
            pcall(function()
                primary.Anchored = originalAnchored
                primary.AssemblyLinearVelocity = Vector3.zero
                primary.AssemblyAngularVelocity = Vector3.zero
            end)
        end
    end

    local function runArrival()
        if primary and primary.Parent then
            local groundTarget = MovementService.getGroundedPosition(destination.Position, model, VehicleService)
            local boxRotation = destination.CFrame - destination.CFrame.Position
            model:PivotTo(CFrame.new(groundTarget) * boxRotation)

            primary.AssemblyLinearVelocity = Vector3.zero
            primary.AssemblyAngularVelocity = Vector3.zero
            primary.Anchored = true
        end

        task.wait(math.random(5, 15) / 100)

        State.arrivalKeyDown = true
        pcall(function() VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.LeftShift, false, game) end)

        local startTime = os.clock()
        repeat 
            task.wait(0.1)
        until not GameState.destinationPart() or not Settings.enabled or not GameState.isInMission() or (os.clock() - startTime > Settings.arrivalTimeout)
    end

    local ok, err = pcall(runArrival)
    cleanupAnchor()
    if not ok then
        error(err)
    end

    if not GameState.isInMission() then
        State.stats.deliveries = State.stats.deliveries + 1
        State.lastDeliveryTime = os.clock()
        State.cachedCustomer = nil
        State.lastCustomerScan = 0
        updateStats()
        Logger.log("Delivery", "Order completed successfully!", "success")
    else
        Logger.log("Delivery", "Order delivery timeout", "warn")
    end

    task.wait(0.5)
end

local function farmStep()
    if State.isPickingUp then
        task.wait(0.1)
        return
    end

    local character, humanoid, root = GameState.characterParts()
    if not character or not humanoid or not root then
        task.wait(0.5)
        return
    end

    if humanoid.SeatPart == nil and Settings.autoEnter then
        VehicleService.enterVehicle(GameState)
        task.wait(0.2)
        return
    end

    local model = GameState.getVehicle()
    if not model then
        task.wait(0.5)
        return
    end

    if GameState.isInMission() then
        local destination = GameState.destinationPart()
        if destination then
            finishDestination(model, destination)
        else
            task.wait(0.2)
        end
        return
    end

    releaseArrivalKey()

    local cooldownLeft = Settings.orderCooldown - (os.clock() - State.lastDeliveryTime)
    if cooldownLeft > 0 then
        task.wait(math.min(cooldownLeft, 0.2))
        return
    end

    local customer = CustomerService.getCustomer(root, State, Settings, {
        GameState = GameState,
        Logger = Logger,
    })

    if customer then
        goToCustomer(model, customer)
        pickupCustomer(model, customer)
    else
        task.wait(0.2)
    end
end

local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

-- Initializing Main Hub
local function initMainHub(rf)
    local lib = rf or Rayfield
    State.running = true
    SharedStore[SCRIPT_KEY] = State

    local Window = lib:CreateWindow({
        Name = "Taxi Boss | Hybrid Farm",
        LoadingTitle = "Taxi Boss Hub",
        LoadingSubtitle = "by Sato",
        ConfigurationSaving = { Enabled = false },
        KeySystem = false,
    })

    local FarmTab = Window:CreateTab("Farm", 4483362458)
    local TuningTab = Window:CreateTab("Settings", 4483362458)
    local StatsTab = Window:CreateTab("Stats", 4483362458)

    FarmTab:CreateToggle({
        Name = "Auto Farm",
        CurrentValue = false,
        Flag = "AutoCustomers",
        Callback = function(value)
            Settings.enabled = value
            State.cachedCustomer = nil
            releaseArrivalKey()
            Logger.log("System", value and "Auto farm enabled" or "Auto farm disabled", "info")
        end,
    })

    FarmTab:CreateToggle({
        Name = "Allow Crime / Wanted Orders",
        CurrentValue = false,
        Flag = "CrimeAllowed",
        Callback = function(value)
            Settings.crimeAllowed = value
            State.cachedCustomer = nil
            State.lastCustomerScan = 0
        end,
    })

    FarmTab:CreateToggle({
        Name = "Block Military Base (Anti-Cheat)",
        CurrentValue = true,
        Flag = "BlockMilitaryBase",
        Callback = function(value)
            Settings.blockMilitaryBase = value
            State.cachedCustomer = nil
            State.lastCustomerScan = 0
        end,
    })

    FarmTab:CreateDropdown({
        Name = "Customer Priority",
        Options = { "Fastest Trip", "Nearest Pickup", "Best Rating", "Smallest Group" },
        CurrentOption = "Fastest Trip",
        Flag = "CustomerPriority",
        Callback = function(value)
            Settings.customerMode = type(value) == "table" and value[1] or value
            State.cachedCustomer = nil
            State.lastCustomerScan = 0
        end,
    })

    TuningTab:CreateSlider({
        Name = "Max Search Radius",
        Range = {500, 10000},
        Increment = 250,
        Suffix = "studs",
        CurrentValue = Settings.maxSearchRadius,
        Flag = "MaxSearchRadiusSlider",
        Callback = function(Value)
            Settings.maxSearchRadius = Value
        end,
    })

    TuningTab:CreateDropdown({
        Name = "Car Speed Mode",
        Options = { 
            "Eco (35% Max)", 
            "Balanced (55% Max)", 
            "Sport (80% Max)", 
            "100% Max Speed", 
            "Custom Limit" 
        },
        CurrentOption = "Balanced (55% Max)",
        Flag = "CarSpeedMode",
        Callback = function(value)
            Settings.speedMode = type(value) == "table" and value[1] or value
        end,
    })

    TuningTab:CreateButton({
        Name = "Force Stop & Destroy UI",
        Callback = function() 
            State.shutdown() 
        end,
    })

    State.statLabels.pickups = StatsTab:CreateLabel("Pickups: 0")
    State.statLabels.deliveries = StatsTab:CreateLabel("Deliveries: 0")
    State.statLabels.errors = StatsTab:CreateLabel("Errors: 0")

    updateStats()
    Logger.log("System", "Script ready", "success")

    task.spawn(function()
        while State.running do
            if Settings.enabled then
                local ok, err = pcall(farmStep)
                if not ok then
                    State.stats.errors = State.stats.errors + 1
                    updateStats()
                    Logger.log("System", tostring(err), "error")
                    releaseArrivalKey()
                    task.wait(0.5)
                end
            else
                releaseArrivalKey()
                task.wait(0.2)
            end
            task.wait(0.02)
        end
        releaseArrivalKey()
    end)
end

-- Key System Flow
local isAuthed, savedKey = KeyService.checkSavedKey()

if isAuthed then
    Logger.log("KeySystem", "Key verified from storage!", "success")
    initMainHub(Rayfield)
else
    local KeyWindow = Rayfield:CreateWindow({
        Name = "Taxi Boss | Key Verification",
        LoadingTitle = "Key System",
        LoadingSubtitle = "Work.ink Access",
        ConfigurationSaving = { Enabled = false },
        KeySystem = false,
    })

    local KeyTab = KeyWindow:CreateTab("Key System", 4483362458)
    local enteredKey = ""

    -- Auto-copy link to clipboard in background and notify
    task.spawn(function()
        local success, link = KeyService.copyLink()
        if success then
            safeNotify(Rayfield, {
                Title = "Key System",
                Content = "Work.ink key link copied to clipboard!",
                Duration = 6,
            })
        end
    end)

    KeyTab:CreateSection("Access Key Verification")
    KeyTab:CreateParagraph({
        Title = "Work.ink Verification",
        Content = "1. The key link has been automatically copied to your clipboard!\n2. Open it in your browser (Ctrl+V) and complete the checkpoint.\n3. Paste the generated token in the input box below."
    })

    KeyTab:CreateButton({
        Name = "📋 Copy Key Link (Work.ink)",
        Callback = function()
            local success, link = KeyService.copyLink()
            if success then
                safeNotify(Rayfield, {
                    Title = "Key System",
                    Content = "Link successfully copied to clipboard!",
                    Duration = 4,
                })
            else
                safeNotify(Rayfield, {
                    Title = "Connection Error",
                    Content = tostring(link),
                    Duration = 4,
                })
            end
        end,
    })

    KeyTab:CreateInput({
        Name = "Enter Token / Key",
        PlaceholderText = "Paste your Work.ink token here...",
        RemoveTextAfterFocusLost = false,
        Callback = function(Text)
            enteredKey = Text
        end,
    })

    KeyTab:CreateButton({
        Name = "🔑 Verify & Enter",
        Callback = function()
            if #enteredKey == 0 then
                safeNotify(Rayfield, {
                    Title = "Key System",
                    Content = "Please enter a key token!",
                    Duration = 3,
                    Image = 4483362458,
                })
                return
            end

            safeNotify(Rayfield, {
                Title = "Key System",
                Content = "Verifying token with Work.ink...",
                Duration = 2,
                Image = 4483362458,
            })

            local valid = KeyService.verifyKey(enteredKey)
            if valid then
                KeyService.saveKey(enteredKey)
                safeNotify(Rayfield, {
                    Title = "Success!",
                    Content = "Token verified! Launching Taxi Boss Hub...",
                    Duration = 2,
                })
                
                task.delay(0.4, function()
                    pcall(function()
                        if Rayfield and type(Rayfield.Destroy) == "function" then
                            Rayfield:Destroy()
                        end
                    end)
                    local CoreGui = game:GetService("CoreGui")
                    local hui = (typeof(gethui) == "function" and gethui()) or CoreGui
                    local PlayerGui = game:GetService("Players").LocalPlayer:FindFirstChild("PlayerGui")
                    for _, container in ipairs({ hui, CoreGui, PlayerGui }) do
                        if container then
                            for _, obj in ipairs(container:GetChildren()) do
                                if obj:IsA("ScreenGui") and (obj.Name:find("Rayfield") or obj.Name:lower():find("rayfield") or obj:FindFirstChild("Main")) then
                                    pcall(function() obj:Destroy() end)
                                end
                            end
                        end
                    end
                    task.wait(0.2)
                    local FreshRayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()
                    initMainHub(FreshRayfield)
                end)
            else
                safeNotify(Rayfield, {
                    Title = "Invalid Token",
                    Content = "Token is invalid or expired. Please try again.",
                    Duration = 4,
                })
            end
        end,
    })
end
