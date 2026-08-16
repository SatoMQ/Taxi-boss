--!nocheck
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer

local GameState = {}

function GameState.valueOf(name, fallback)
    local vars = LocalPlayer:FindFirstChild("variables")
    local obj = vars and vars:FindFirstChild(name)
    if obj then 
        local ok, val = pcall(function() return obj.Value end) 
        if ok then return val end 
    end
    return fallback
end

function GameState.isInMission()
    return GameState.valueOf("inMission", false) == true
end

function GameState.characterParts()
    local character = LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid") or nil
    local root = character and character:FindFirstChild("HumanoidRootPart") or nil
    return character, humanoid, root
end

function GameState.getVehicle()
    local _, humanoid = GameState.characterParts()
    local seat = humanoid and humanoid.SeatPart or nil
    if seat then
        local candidate = seat.Parent and seat.Parent.Parent or nil
        local vehicles = Workspace:FindFirstChild("Vehicles")
        if candidate and candidate:IsA("Model") and vehicles and candidate:IsDescendantOf(vehicles) then
            return candidate
        end
    end
    local vehicles = Workspace:FindFirstChild("Vehicles")
    if not vehicles then return nil end
    for _, item in ipairs(vehicles:GetDescendants()) do
        if item:IsA("ObjectValue") and item.Name == "Player" and item.Value == LocalPlayer then
            return item:FindFirstAncestorOfClass("Model")
        end
    end
    return nil
end

function GameState.destinationPart()
    local markers = Workspace:FindFirstChild("ParkingMarkers")
    return markers and markers:FindFirstChild("destinationPart") or nil
end

function GameState.findCustomerPrompt(part)
    if not part then return nil end
    local client = part:FindFirstChild("Client")
    local promptPart = client and client:FindFirstChild("PromptPart") or nil
    local prompt = promptPart and promptPart:FindFirstChild("CustomerPrompt") or nil
    if prompt and prompt:IsA("ProximityPrompt") then return prompt end
    return part:FindFirstChildWhichIsA("ProximityPrompt", true)
end

function GameState.getVehicleSeats()
    local seatAmountVar = tonumber(GameState.valueOf("seatAmount", nil))
    if seatAmountVar and seatAmountVar > 0 then
        return seatAmountVar
    end

    local character = LocalPlayer.Character
    if not character then return 4 end
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if not humanoid or not humanoid.SeatPart then return 4 end
    
    local carModel = humanoid.SeatPart:FindFirstAncestorOfClass("Model")
    if not carModel then return 4 end

    local seats = 0
    for _, desc in ipairs(carModel:GetDescendants()) do
        if desc:IsA("Seat") and not desc:IsA("VehicleSeat") then
            seats = seats + 1
        end
    end
    return seats > 0 and seats or (tonumber(carModel:GetAttribute("Seats")) or 4)
end

return GameState
