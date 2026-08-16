--!nocheck
-- Taxi Boss Hybrid Auto Farm (OpenSource Delivery Logic v17.3 RESTORED & FIXED)

local SCRIPT_KEY = "TaxiBoss_HybridFarm_v17_Fix"

local EMBEDDED_MODULES = {
    ["src/utils/Logger.luau"] = function()
        local Logger = {}
        function Logger.log(tag, message, level)
            local tagText = tostring(tag or "System")
            local levelName = tostring(level or "info")
            local icons = { info = "ℹ️", success = "✅", warn = "⚠️", error = "❌" }
            local icon = icons[levelName] or "ℹ️"
            print(string.format("[%s] %s %s", tagText, icon, tostring(message)))
        end
        return Logger
    end,

    ["src/utils/VectorUtil.luau"] = function()
        local VectorUtil = {}
        function VectorUtil.extractVector3(item)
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
        return VectorUtil
    end,

    ["src/adapters/GameState.luau"] = function()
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
    end,

    ["src/adapters/VehicleService.luau"] = function()
        local ReplicatedStorage = game:GetService("ReplicatedStorage")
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
            local gs = gameStateOverride or (loadModule and loadModule("src/adapters/GameState.luau"))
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
    end,

    ["src/adapters/RouteService.luau"] = function()
        local PathfindingService = game:GetService("PathfindingService")
        local RouteService = {}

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
    end,

    ["src/services/MovementService.luau"] = function()
        local Players = game:GetService("Players")
        local RunService = game:GetService("RunService")
        local Workspace = game:GetService("Workspace")
        local LocalPlayer = Players.LocalPlayer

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
    end,

    ["src/services/CustomerService.luau"] = function()
        local Workspace = game:GetService("Workspace")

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
    end,
}

local function loadModule(relPath)
    -- 1. Studio / Rojo DataModel
    if typeof(script) == "Instance" and script.Parent then
        local current = script.Parent
        for segment in string.gmatch(relPath, "[^/]+") do
            segment = segment:gsub("%.luau$", ""):gsub("%.lua$", "")
            current = current and current:FindFirstChild(segment)
        end
        if current and current:IsA("ModuleScript") then
            return require(current)
        end
    end

    -- 2. Executor filesystem (readfile / loadfile / loadstring)
    if typeof(readfile) == "function" and typeof(loadstring) == "function" then
        local searchPaths = {
            relPath,
            "taxiboss/" .. relPath,
            "src/utils/" .. (relPath:match("[^/]+$") or ""),
            "src/adapters/" .. (relPath:match("[^/]+$") or ""),
        }
        for _, path in ipairs(searchPaths) do
            local ok, content = pcall(readfile, path)
            if ok and typeof(content) == "string" and #content > 0 then
                local loadOk, fn = pcall(loadstring, content)
                if loadOk and typeof(fn) == "function" then
                    local runOk, result = pcall(fn)
                    if runOk and result ~= nil then
                        return result
                    end
                end
            end
        end
    end

    if typeof(loadfile) == "function" then
        local searchPaths = {
            relPath,
            "taxiboss/" .. relPath,
        }
        for _, path in ipairs(searchPaths) do
            local ok, fn = pcall(loadfile, path)
            if ok and typeof(fn) == "function" then
                local runOk, result = pcall(fn)
                if runOk and result ~= nil then
                    return result
                end
            end
        end
    end

    -- 3. Embedded fallback for standalone execution
    if EMBEDDED_MODULES[relPath] then
        return EMBEDDED_MODULES[relPath]()
    end

    error(string.format("Failed to load module '%s'", relPath))
end

local Logger = loadModule("src/utils/Logger.luau")
local VectorUtil = loadModule("src/utils/VectorUtil.luau")
local GameState = loadModule("src/adapters/GameState.luau")
local VehicleService = loadModule("src/adapters/VehicleService.luau")
local RouteService = loadModule("src/adapters/RouteService.luau")
local MovementService = loadModule("src/services/MovementService.luau")
local CustomerService = loadModule("src/services/CustomerService.luau")

MovementService.setDependencies({
    VehicleService = VehicleService,
    RouteService = RouteService,
    Logger = Logger,
})

CustomerService.setDependencies({
    GameState = GameState,
    Logger = Logger,
})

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
    
    local PlayerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
    for _, obj in ipairs(PlayerGui:GetChildren()) do
        if obj:IsA("ScreenGui") and (obj.Name == "Rayfield" or obj:FindFirstChild("Main") or obj:FindFirstChild("Window")) then
            pcall(function() obj:Destroy() end)
        end
    end
    
    SharedStore[SCRIPT_KEY] = nil
    Logger.log("System", "Script fully unloaded from memory", "warn")
end

if SharedStore[SCRIPT_KEY] then
    fullyDestroy()
    task.wait(1)
end

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local Workspace = game:GetService("Workspace")
local PathfindingService = game:GetService("PathfindingService")

local LocalPlayer = Players.LocalPlayer

local NavigationFolder = ReplicatedStorage:WaitForChild("Minimap"):WaitForChild("Navigation")
local LanePathClientModule = NavigationFolder:FindFirstChild("LanePathClient")
local LanePathClient = LanePathClientModule and require(LanePathClientModule)
local FindPathModule = NavigationFolder:WaitForChild("FindPath")
local FindPathTable = require(FindPathModule)

local rawFindPath = nil
if LanePathClient and type(LanePathClient.FindLanePath) == "function" then
    rawFindPath = LanePathClient.FindLanePath
    Logger.log("NavInit", "LanePathClient.FindLanePath успешно подключен", "success")
elseif type(FindPathTable) == "table" and type(FindPathTable.findPath) == "function" then
    rawFindPath = FindPathTable.findPath
    Logger.log("NavInit", "FindPathTable.findPath успешно подключен (fallback)", "success")
elseif type(FindPathTable) == "function" then
    rawFindPath = FindPathTable
    Logger.log("NavInit", "FindPathTable успешно подключен (fallback)", "success")
else
    Logger.log("NavInit", "Навигация НЕ найдена, будет fallback [targetPos]", "warn")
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
    debug = true,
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
end

local function updateStats()
    if State.statLabels.pickups then State.statLabels.pickups:Set("Pickups: " .. State.stats.pickups) end
    if State.statLabels.deliveries then State.statLabels.deliveries:Set("Deliveries: " .. State.stats.deliveries) end
    if State.statLabels.errors then State.statLabels.errors:Set("Errors: " .. State.stats.errors) end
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
    Logger.log("Pickup", "Подъезжаем к клиенту...", "info")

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

    -- Активация ProximityPrompt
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
        Logger.log("Pickup", "Пассажир в машине!", "success")
        return true
    else
        local part = customer.part
        State.failedPickups[part] = (State.failedPickups[part] or 0) + 1
        
        if State.failedPickups[part] >= 2 then
            State.ignoredCustomers[part] = os.clock()
            Logger.log("Pickup", "NPC не отвечает. Пропускаем этого клиента...", "warn")
        end
    end
    return false
end

local function finishDestination(model, destination)
    Logger.log("Delivery", "Approaching destination", "info")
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
        Logger.log("Delivery", "Заказ успешно завершен!", "success")
    else
        Logger.log("Delivery", "Таймаут сдачи заказа", "warn")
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

-- ИНИЦИАЛИЗАЦИЯ RAYFIELD UI
local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

local Window = Rayfield:CreateWindow({
    Name = "Taxi Boss v17.3 Restored",
    LoadingTitle = "Загрузка...",
    LoadingSubtitle = "Prompt & Height Fix",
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
    Name = "Макс. Радиус поиска клиентов",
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