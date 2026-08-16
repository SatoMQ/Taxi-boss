--!nocheck
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer

local VehicleService = nil
local RouteService = nil
local Logger = nil

pcall(function()
    if typeof(script) == "Instance" and script.Parent then
        local adapters = script.Parent.Parent:FindFirstChild("adapters")
        local vs = adapters and adapters:FindFirstChild("VehicleService")
        if vs and vs:IsA("ModuleScript") then VehicleService = require(vs) end

        local rs = adapters and adapters:FindFirstChild("RouteService")
        if rs and rs:IsA("ModuleScript") then RouteService = require(rs) end

        local utils = script.Parent.Parent:FindFirstChild("utils")
        local log = utils and utils:FindFirstChild("Logger")
        if log and log:IsA("ModuleScript") then Logger = require(log) end
    end
end)

local Dependencies = {
    VehicleService = VehicleService,
    RouteService = RouteService,
    Logger = Logger,
}

local MovementService = {}

function MovementService.setDependencies(deps)
    if type(deps) == "table" then
        if deps.VehicleService then Dependencies.VehicleService = deps.VehicleService end
        if deps.RouteService then Dependencies.RouteService = deps.RouteService end
        if deps.Logger then Dependencies.Logger = deps.Logger end
    end
    local log = Dependencies.Logger
    if log and log.log then
        log.log("MovementInit", "MovementService успешно инициализирован", "success")
    end
end

local function getTargetCFrame(target)
    if not target then return nil end
    if typeof(target) == "Instance" then
        if target:IsA("BasePart") then
            return target.CFrame
        elseif target:IsA("Model") then
            return target:GetPivot()
        end
    elseif typeof(target) == "CFrame" then
        return target
    elseif typeof(target) == "Vector3" then
        return CFrame.new(target)
    end
    return nil
end

function MovementService.getGroundedPosition(targetPos, model, vehicleServiceOverride)
    local vs = vehicleServiceOverride or Dependencies.VehicleService
    local raycastParams = RaycastParams.new()
    raycastParams.FilterType = Enum.RaycastFilterType.Exclude
    raycastParams.IgnoreWater = true

    local filterList = {}
    if model then table.insert(filterList, model) end
    if LocalPlayer and LocalPlayer.Character then table.insert(filterList, LocalPlayer.Character) end

    local markers = Workspace:FindFirstChild("ParkingMarkers")
    if markers then table.insert(filterList, markers) end

    local newCustomers = Workspace:FindFirstChild("NewCustomers")
    if newCustomers then table.insert(filterList, newCustomers) end

    local customers = Workspace:FindFirstChild("Customers")
    if customers then table.insert(filterList, customers) end

    raycastParams.FilterDescendantsInstances = filterList

    local carY = (model and model.GetPivot and model:GetPivot().Position.Y) or targetPos.Y
    local originY = math.max(targetPos.Y, carY) + 12
    local rayOrigin = Vector3.new(targetPos.X, originY, targetPos.Z)
    local result = Workspace:Raycast(rayOrigin, Vector3.new(0, -60, 0), raycastParams)

    local offset = (vs and vs.getBottomOffset and vs.getBottomOffset(model)) or 2.8

    if result then
        return Vector3.new(targetPos.X, result.Position.Y + offset, targetPos.Z)
    end
    return targetPos + Vector3.new(0, offset, 0)
end

function MovementService.driveAlongNodes(model, targetPart, options)
    options = options or {}
    local vs = options.VehicleService or Dependencies.VehicleService
    local rs = options.RouteService or Dependencies.RouteService
    local log = options.Logger or Dependencies.Logger
    local rawFindPathFn = options.rawFindPath

    if not model or not model.Parent then return false end
    local primary = vs and vs.getPrimaryPart and vs.getPrimaryPart(model)
    if not primary or not primary.Parent or not targetPart or not targetPart.Parent then return false end

    local targetCF = getTargetCFrame(targetPart)
    if not targetCF then return false end

    local waypoints = rs.fetchRoadPath(primary.Position, targetCF.Position, rawFindPathFn)
    if options.onNavigatingChanged then options.onNavigatingChanged(true) end

    local totalDist = (targetCF.Position - primary.Position).Magnitude
    if log then
        log.log("Route", string.format("Маршрут построен: %d чекпоинтов | Дистанция: %.0f studs", #waypoints, totalDist), "info")
    end

    vs.setCollision(model, false)

    local currentSpeed = 20
    local currentIndex = 1
    local lastStuckCheckPos = primary.Position
    local lastStuckCheckTime = os.clock()

    local isEnabledFn = options.isEnabled or function() return true end
    local canContinueFn = options.canContinue or function() return true end

    local function cleanup()
        if primary and primary.Parent then
            pcall(function()
                primary.AssemblyLinearVelocity = Vector3.zero
                primary.AssemblyAngularVelocity = Vector3.zero
            end)
        end
        if model and model.Parent and vs and vs.setCollision then
            pcall(function() vs.setCollision(model, true) end)
        end
        if options.onNavigatingChanged then
            pcall(function() options.onNavigatingChanged(false) end)
        end
        if log then
            log.log("Movement", "Коллизии восстановлены, скорости сброшены", "info")
        end
    end

    local success, completed = pcall(function()
        while isEnabledFn() and canContinueFn() and currentIndex <= #waypoints do
            if not model.Parent or not primary.Parent or not targetPart.Parent then
                if log then log.log("Movement", "Цель или модель удалены из Workspace", "warn") end
                return false
            end

            local dt = RunService.RenderStepped:Wait()
            local currentPos = primary.Position
            local nodePos = waypoints[currentIndex]

            local isLastNode = (currentIndex == #waypoints)
            local groundedTarget = MovementService.getGroundedPosition(nodePos, model, vs)

            local maxTargetSpeed = vs.getEffectiveSpeed(model, options.speedMode, options.targetSpeed)
            local threshold = isLastNode and 3.0 or math.clamp(maxTargetSpeed * 0.08, 4.0, 15.0)

            local flatCurrent = Vector3.new(currentPos.X, 0, currentPos.Z)
            local flatTarget = Vector3.new(groundedTarget.X, 0, groundedTarget.Z)
            local toTarget = flatTarget - flatCurrent
            local dist = toTarget.Magnitude

            local dirFlat = dist > 0.1 and toTarget.Unit or primary.CFrame.LookVector

            -- Overshoot check (passed checkpoint in motion direction) or distance threshold
            local passedCheckpoint = false
            if not isLastNode and dist < threshold * 2.5 then
                local heading = primary.CFrame.LookVector
                if toTarget:Dot(Vector3.new(heading.X, 0, heading.Z)) < 0 then
                    passedCheckpoint = true
                end
            end

            if dist < threshold or passedCheckpoint then
                currentIndex = currentIndex + 1
                if currentIndex <= #waypoints and log then
                    local methodTag = passedCheckpoint and "overshoot" or "reached"
                    log.log("RouteProgress", string.format("Чекпоинт %d/%d пройден (%s)", currentIndex - 1, #waypoints, methodTag), "info")
                end
                lastStuckCheckTime = os.clock()
                lastStuckCheckPos = primary.Position
                continue
            end

            if os.clock() - lastStuckCheckTime > 1.2 then
                local movedDist = (currentPos - lastStuckCheckPos).Magnitude

                if movedDist < 2.5 and dist > 8 then
                    if log then log.log("Vehicle", "Застревание! Построение объезда...", "warn") end

                    primary.AssemblyLinearVelocity = Vector3.zero
                    primary.AssemblyAngularVelocity = Vector3.zero

                    local safeBackPos = currentPos - (dirFlat * 8) + Vector3.new(0, 3, 0)
                    model:PivotTo(CFrame.new(safeBackPos, safeBackPos + Vector3.new(dirFlat.X, 0, dirFlat.Z)))
                    task.wait(0.15)

                    local bypassWaypoints = rs.getBypassWaypoints(primary.Position, groundedTarget, model, vs)

                    if bypassWaypoints and #bypassWaypoints > 1 then
                        if log then log.log("Vehicle", "Маршрут объезда встроен в путь", "info") end
                        local newWaypoints = {}
                        for k = 1, currentIndex - 1 do table.insert(newWaypoints, waypoints[k]) end
                        for _, wp in ipairs(bypassWaypoints) do table.insert(newWaypoints, wp.Position) end
                        for k = currentIndex + 1, #waypoints do table.insert(newWaypoints, waypoints[k]) end
                        waypoints = newWaypoints
                    else
                        local sideVector = Vector3.new(-dirFlat.Z, 0, dirFlat.X)
                        local sidePos = currentPos + (sideVector * 6) + Vector3.new(0, 2, 0)
                        model:PivotTo(CFrame.new(sidePos, sidePos + Vector3.new(dirFlat.X, 0, dirFlat.Z)))
                    end

                    lastStuckCheckTime = os.clock()
                    lastStuckCheckPos = primary.Position
                    continue
                else
                    lastStuckCheckPos = currentPos
                    lastStuckCheckTime = os.clock()
                end
            end

            local currentTargetCF = getTargetCFrame(targetPart)
            local currentTargetPos = currentTargetCF and currentTargetCF.Position or targetCF.Position
            local distToFinalTarget = (currentTargetPos - currentPos).Magnitude
            local nodeMaxSpeed = (distToFinalTarget < 120) and math.min(maxTargetSpeed, 60) or maxTargetSpeed

            if isLastNode and dist < 25 then
                currentSpeed = math.max(12, currentSpeed - (dt * 40))
            else
                currentSpeed = math.min(nodeMaxSpeed, currentSpeed + (dt * 45))
            end

            primary.AssemblyLinearVelocity = Vector3.new(dirFlat.X * currentSpeed, 0, dirFlat.Z * currentSpeed)
            primary.AssemblyAngularVelocity = Vector3.zero

            local nextY = currentPos.Y + ((groundedTarget.Y - currentPos.Y) * math.min(dt * 10, 1))
            local nextPos = Vector3.new(currentPos.X, nextY, currentPos.Z)

            local targetCFrame
            if isLastNode and dist < 18 and currentTargetCF then
                local boxRotation = currentTargetCF - currentTargetCF.Position
                targetCFrame = CFrame.new(nextPos) * boxRotation
            else
                local targetLookPos = nextPos + Vector3.new(dirFlat.X, 0, dirFlat.Z)
                targetCFrame = CFrame.lookAt(nextPos, targetLookPos)
            end

            model:PivotTo(primary.CFrame:Lerp(targetCFrame, math.min(dt * 10, 1)))
        end

        return currentIndex > #waypoints
    end)

    cleanup()

    if not success then
        if log then log.log("MovementError", tostring(completed), "error") end
        return false
    end

    if completed and log then
        log.log("Route", "Маршрут завершен, цель достигнута", "success")
    end

    return completed == true
end

return MovementService
