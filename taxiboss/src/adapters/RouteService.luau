--!nocheck
local PathfindingService = game:GetService("PathfindingService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local VectorUtil = nil
local VehicleService = nil

pcall(function()
    if typeof(script) == "Instance" and script.Parent then
        local utils = script.Parent.Parent:FindFirstChild("utils")
        local vu = utils and utils:FindFirstChild("VectorUtil")
        if vu and vu:IsA("ModuleScript") then VectorUtil = require(vu) end

        local vs = script.Parent:FindFirstChild("VehicleService")
        if vs and vs:IsA("ModuleScript") then VehicleService = require(vs) end
    end
end)

local function extractVector3(item)
    if VectorUtil and VectorUtil.extractVector3 then
        local res = VectorUtil.extractVector3(item)
        if res then return res end
    end
    if typeof(item) == "Vector3" then return item end
    if typeof(item) == "CFrame" then return item.Position end
    if typeof(item) == "Instance" and item:IsA("BasePart") then return item.Position end
    if typeof(item) == "table" then
        local px = item.x or item.X
        local pz = item.y or item.Y
        local py = item.z or item.Z
        if type(px) == "number" and type(py) == "number" and type(pz) == "number" then
            return Vector3.new(px, py, pz)
        end
    end
    return nil
end

local RouteService = {}

function RouteService.fetchRoadPath(startPos, targetPos, rawFindPathFn)
    local rawNodes = {}

    local sPos = extractVector3(startPos) or startPos
    local tPos = extractVector3(targetPos) or targetPos

    local fn = rawFindPathFn
    if not fn then
        pcall(function()
            local NavigationFolder = ReplicatedStorage:WaitForChild("Minimap"):WaitForChild("Navigation")
            local lpc = NavigationFolder:FindFirstChild("LanePathClient")
            if lpc then fn = require(lpc).FindLanePath end
            if not fn then
                local fp = NavigationFolder:FindFirstChild("FindPath")
                if fp then
                    local req = require(fp)
                    fn = (type(req) == "table" and req.findPath) or (type(req) == "function" and req)
                end
            end
        end)
    end

    if not fn then
        table.insert(rawNodes, tPos)
        return rawNodes
    end

    local ok, result = pcall(function() return fn(sPos, tPos) end)

    if ok and result then
        local listToParse = result
        if type(result) == "table" then
            if type(result.points) == "table" then listToParse = result.points
            elseif type(result.path) == "table" then listToParse = result.path
            elseif type(result.waypoints) == "table" then listToParse = result.waypoints
            elseif type(result.nodes) == "table" then listToParse = result.nodes end
        end

        if type(listToParse) == "table" then
            for k, node in pairs(listToParse) do
                if type(k) == "number" then
                    local pos = extractVector3(node)
                    if pos then table.insert(rawNodes, pos) end
                end
            end
        end
    end

    if #rawNodes == 0 then
        table.insert(rawNodes, tPos)
        return rawNodes
    end

    local distFirst = (rawNodes[1] - sPos).Magnitude
    local distLast = (rawNodes[#rawNodes] - sPos).Magnitude

    local waypoints = {}
    if distLast < distFirst and #rawNodes > 1 then
        for i = #rawNodes, 1, -1 do
            table.insert(waypoints, rawNodes[i])
        end
    else
        waypoints = rawNodes
    end

    return waypoints
end

function RouteService.getBypassWaypoints(startPos, endPos, model, vehicleServiceOverride)
    local vs = vehicleServiceOverride or VehicleService
    local agentRadius, agentHeight = 7.5, 10
    if vs and vs.getDimensions then
        agentRadius, agentHeight = vs.getDimensions(model)
    end
    local dynamicSpacing = math.clamp(agentRadius * 1.3, 10, 18)

    local path = PathfindingService:CreatePath({
        AgentRadius = agentRadius,
        AgentHeight = agentHeight,
        AgentCanJump = false,
        WaypointSpacing = dynamicSpacing
    })

    local success = pcall(function() path:ComputeAsync(startPos, endPos) end)
    if success and path.Status == Enum.PathStatus.Success then
        return path:GetWaypoints()
    end
    return nil
end

return RouteService
