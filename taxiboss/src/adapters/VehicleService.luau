--!nocheck
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local GameState = nil
pcall(function()
    if typeof(script) == "Instance" and script.Parent then
        local gs = script.Parent:FindFirstChild("GameState")
        if gs and gs:IsA("ModuleScript") then
            GameState = require(gs)
        end
    end
end)

local VehicleService = {}

function VehicleService.getPrimaryPart(model)
    if not model then return nil end
    return model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart")
end

function VehicleService.getBottomOffset(model)
    if not model then return 1.2 end
    local primary = VehicleService.getPrimaryPart(model)
    if not primary then return 1.2 end

    local lowestY = math.huge
    for _, p in ipairs(model:GetDescendants()) do
        if p:IsA("BasePart") then
            local bottom = p.Position.Y - (p.Size.Y / 2)
            if bottom < lowestY then lowestY = bottom end
        end
    end

    if lowestY ~= math.huge then
        local diff = primary.Position.Y - lowestY
        return math.clamp(diff + 0.15, 0.6, 4.0)
    end
    return 1.2
end

function VehicleService.getDimensions(model)
    if not model then return 7.5, 10 end
    local rawSize = model:GetExtentsSize()
    local height = math.ceil(rawSize.Y) + 2
    local maxHorizontal = math.max(rawSize.X, rawSize.Z)
    local radius = math.ceil(maxHorizontal / 2) + 2.5
    return math.clamp(radius, 6, 22), math.clamp(height, 4, 12)
end

function VehicleService.getEffectiveSpeed(model, mode, customLimit)
    local carMaxSpeed = 351
    if model then
        carMaxSpeed = tonumber(model:GetAttribute("maxSpeed") or model:GetAttribute("MaxSpeed")) or 351
    end

    local selectedMode = mode or "Balanced (55% Max)"
    if selectedMode == "Eco (35% Max)" then
        return math.floor(carMaxSpeed * 0.35)
    elseif selectedMode == "Balanced (55% Max)" then
        return math.floor(carMaxSpeed * 0.55)
    elseif selectedMode == "Sport (80% Max)" then
        return math.floor(carMaxSpeed * 0.80)
    elseif selectedMode == "100% Max Speed" then
        return carMaxSpeed
    elseif selectedMode == "Custom Limit" then
        return math.min(customLimit or 85, carMaxSpeed)
    end
    return math.floor(carMaxSpeed * 0.55)
end

function VehicleService.setCollision(model, canCollide)
    if not model then return end
    for _, part in ipairs(model:GetDescendants()) do
        if part:IsA("BasePart") then
            part.CanCollide = canCollide
        end
    end
end

function VehicleService.enterVehicle(gameStateOverride)
    local gs = gameStateOverride or GameState
    local vehiclesFolder = ReplicatedStorage:FindFirstChild("Vehicles")
    if not vehiclesFolder then return false end
    local getNearestSpot = vehiclesFolder:FindFirstChild("GetNearestSpot")
    local enterRemote = vehiclesFolder:FindFirstChild("EnterVehicleEvent")
    local carId = gs and gs.valueOf and gs.valueOf("carId", nil)

    if getNearestSpot and carId then pcall(function() getNearestSpot:InvokeServer(carId) end) end
    task.wait(0.3)
    if enterRemote then pcall(function() enterRemote:InvokeServer() end) end
    task.wait(0.2)
    return (gs and gs.getVehicle and gs.getVehicle() or nil) ~= nil
end

return VehicleService
