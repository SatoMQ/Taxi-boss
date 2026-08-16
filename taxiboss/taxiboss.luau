--!nocheck
--[[ Taxi Boss Protected Execution ]]--
return (function(...)

local function _0xdec(_b, _k)
    local _t = {}
    for _i, _v in ipairs(_b) do
        local _rk = (_k + ((_i - 1) * 7)) % 256
        local _bx = 0
        local _p = 1
        local _a, _b_val = _v, _rk
        while _a > 0 or _b_val > 0 do
            local _ra = _a % 2
            local _rb = _b_val % 2
            if _ra ~= _rb then _bx = _bx + _p end
            _a = math.floor(_a / 2)
            _b_val = math.floor(_b_val / 2)
            _p = _p * 2
        end
        _t[_i] = string.char(_bx)
    end
    return table.concat(_t)
end

local EMBEDDED_MODULES = {
    [_0xdec({31,1,25,174,253,251,255,241,215,132,254,214,167,160,171,167,242,143,159,144,141},108)] = function()
    local Logger = {
        enabled = false 
    }
    function Logger.log(tag, message, level)
        if not Logger.enabled then return end
        local tagText = tostring(tag or _0xdec({151,178,161,173,133,138},196))
        local levelName = tostring(level or _0xdec({204,194,213,213},165))
        local icons = {
            info = _0xdec({76,49,5,44,114,94},174),
            success = _0xdec({86,39,71},180),
            warn = _0xdec({87,38,99,37,105,87},181),
            error = _0xdec({212,160,200},54)
        }
        local icon = icons[levelName] or _0xdec({181,218,220,131,203,245},87)
        print(string.format(_0xdec({225,228,187,146,246,248,151,203,215,138},186), tagText, icon, tostring(message)))
    end
    return Logger
    end,
    [_0xdec({246,254,240,181,212,220,198,218,206,235,157,183,186,148,136,156,160,136,106,102,63,116,106,71,88},133)] = function()
    local VectorUtil = {}
    function VectorUtil.extractVector3(item)
        if typeof(item) == _0xdec({252,212,219,203,169,191,231},170) then return item end
        if typeof(item) == _0xdec({11,9,36,60,9,14},72) then return item.Position end
        if typeof(item) == _0xdec({160,158,132,138,100,98,112,127},233) and item:IsA(_0xdec({34,6,29,16,44,226,248,229},96)) then return item.Position end
        if typeof(item) == _0xdec({150,136,146,155,155},226) then
            local px = item.x or item.X
            local pz = item.y or item.Y 
            local py = item.z or item.Z 
            if type(px) == _0xdec({81,51,32,54,62,16},63) and type(py) == _0xdec({134,154,155,159,97,121},232) and type(pz) == _0xdec({161,163,176,134,142,128},207) then
                return Vector3.new(px, py, pz)
            end
        end
        return nil
    end
    return VectorUtil
    end,
    [_0xdec({79,49,41,126,57,59,7,29,0,30,240,250,191,208,255,200,201,224,206,160,188,170,248,177,145,138,135},60)] = function()
    local Players = game:GetService(_0xdec({238,169,173,170,191,147,155},190))
    local Workspace = game:GetService(_0xdec({196,245,211,195,220,198,220,167,174},147))
    local LocalPlayer = Players.LocalPlayer
    local GameState = {}
    function GameState.valueOf(name, fallback)
        local vars = LocalPlayer:FindFirstChild(_0xdec({167,185,173,143,140,150,151,103,122},209))
        local obj = vars and vars:FindFirstChild(name)
        if obj then 
            local ok, val = pcall(function() return obj.Value end) 
            if ok then return val end 
        end
        return fallback
    end
    function GameState.isInMission()
        return GameState.valueOf(_0xdec({60,50,46,3,2,11,22,233,227},85), false) == true
    end
    function GameState.characterParts()
        local character = LocalPlayer.Character
        local humanoid = character and character:FindFirstChildOfClass(_0xdec({230,192,209,162,164,190,177,187},174)) or nil
        local root = character and character:FindFirstChild(_0xdec({216,226,243,196,194,220,211,165,154,160,185,169,180,138,128,141},144)) or nil
        return character, humanoid, root
    end
    function GameState.getVehicle()
        local _, humanoid = GameState.characterParts()
        local seat = humanoid and humanoid.SeatPart or nil
        if seat then
            local candidate = seat.Parent and seat.Parent.Parent or nil
            local vehicles = Workspace:FindFirstChild(_0xdec({247,205,199,223,222,168,174,161},161))
            if candidate and candidate:IsA(_0xdec({131,186,184,134,134},206)) and vehicles and candidate:IsDescendantOf(vehicles) then
                return candidate
            end
        end
        local vehicles = Workspace:FindFirstChild(_0xdec({91,113,115,75,74,92,82,77},13))
        if not vehicles then return nil end
        for _, item in ipairs(vehicles:GetDescendants()) do
            if item:IsA(_0xdec({172,136,155,157,156,114,91,117,119,87,76},227)) and item.Name == _0xdec({125,88,90,59,44,34},45) and item.Value == LocalPlayer then
                return item:FindFirstAncestorOfClass(_0xdec({56,19,231,239,253},117))
            end
        end
        return nil
    end
    function GameState.destinationPart()
        local markers = Workspace:FindFirstChild(_0xdec({219,243,235,203,206,192,210,241,162,184,186,189,173,149},139))
        return markers and markers:FindFirstChild(_0xdec({104,118,105,85,65,65,87,73,45,36,60,9,1,21,26},12)) or nil
    end
    function GameState.findCustomerPrompt(part)
        if not part then return nil end
        local client = part:FindFirstChild(_0xdec({153,141,129,138,152,137},218))
        local promptPart = client and client:FindFirstChild(_0xdec({252,193,213,172,184,187,134,188,150,159},172)) or nil
        local prompt = promptPart and promptPart:FindFirstChild(_0xdec({41,4,11,11,233,224,241,233,242,219,223,218,206,177},106)) or nil
        if prompt and prompt:IsA(_0xdec({146,187,191,175,183,136,133,135,131,81,122,96,123,109,80},194)) then return prompt end
        return part:FindFirstChildWhichIsA(_0xdec({36,9,237,241,249,250,247,209,213,227,200,174,165,191,162},116), true)
    end
    function GameState.getVehicleSeats()
        local seatAmountVar = tonumber(GameState.valueOf(_0xdec({209,204,209,195,255,168,163,166,180,149},162), nil))
        if seatAmountVar and seatAmountVar > 0 then
            return seatAmountVar
        end
        local character = LocalPlayer.Character
        if not character then return 4 end
        local humanoid = character:FindFirstChildOfClass(_0xdec({94,104,73,74,92,86,41,35},22))
        if not humanoid or not humanoid.SeatPart then return 4 end
        local carModel = humanoid.SeatPart:FindFirstAncestorOfClass(_0xdec({193,252,254,196,196},140))
        if not carModel then return 4 end
        local seats = 0
        for _, desc in ipairs(carModel:GetDescendants()) do
            if desc:IsA(_0xdec({146,173,174,162},193)) and not desc:IsA(_0xdec({64,120,76,66,81,85,37,20,43,52,40},22)) then
                seats = seats + 1
            end
        end
        return seats > 0 and seats or (tonumber(carModel:GetAttribute(_0xdec({220,243,252,208,216},143))) or 4)
    end
    return GameState
    end,
    [_0xdec({243,245,237,186,253,199,203,193,204,218,180,190,251,137,141,156,132,146,173,96,126,101,115,66,77,1,90,72,37,62},128)] = function()
    local PathfindingService = game:GetService(_0xdec({2,56,20,15,8,28,18,231,227,255,255,204,195,223,194,210,161,172},82))
    local ReplicatedStorage = game:GetService(_0xdec({119,73,67,86,40,43,46,34,56,0,56,6,22,242,230,233,240},37))
    local VectorUtil = nil
    local VehicleService = nil
    pcall(function()
        if typeof(script) == _0xdec({160,158,132,138,100,98,112,127},233) and script.Parent then
            local utils = script.Parent.Parent:FindFirstChild(_0xdec({150,158,152,148,140},227))
            local vu = utils and utils:FindFirstChild(_0xdec({241,203,214,200,172,184,132,172,182,138},167))
            if vu and vu:IsA(_0xdec({211,202,200,198,214,164,155,172,164,180,148,159},158)) then VectorUtil = require(vu) end
            local vs = script.Parent:FindFirstChild(_0xdec({36,28,232,238,237,249,249,240,207,195,206,214,165,168},114))
            if vs and vs:IsA(_0xdec({158,181,133,157,131,147,174,103,121,123,105,84},211)) then VehicleService = require(vs) end
        end
    end)
    local function extractVector3(item)
        if VectorUtil and VectorUtil.extractVector3 then
            local res = VectorUtil.extractVector3(item)
            if res then return res end
        end
        if typeof(item) == _0xdec({125,87,90,52,40,60,102},43) then return item end
        if typeof(item) == _0xdec({33,47,2,22,19,224},98) then return item.Position end
        if typeof(item) == _0xdec({194,252,234,212,198,192,214,217},139) and item:IsA(_0xdec({89,67,90,85,103,95,55,56},27)) then return item.Position end
        if typeof(item) == _0xdec({159,147,155,108,98},235) then
            local px = item.x or item.X
            local pz = item.y or item.Y
            local py = item.z or item.Z
            if type(px) == _0xdec({204,220,221,213,219,183},162) and type(py) == _0xdec({21,247,228,242,242,236},123) and type(pz) == _0xdec({52,20,5,13,19,15},90) then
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
                local NavigationFolder = ReplicatedStorage:WaitForChild(_0xdec({207,224,254,254,243,196,220},130)):WaitForChild(_0xdec({51,229,253,251,254,193,211,199,218,210},125))
                local lpc = NavigationFolder:FindFirstChild(_0xdec({2,52,50,6,58,16,12,23,197,225,253,254,204,221},78))
                if lpc then fn = require(lpc).FindLanePath end
                if not fn then
                    local fp = NavigationFolder:FindFirstChild(_0xdec({139,189,181,134,185,145,131,150},205))
                    if fp then
                        local req = require(fp)
                        fn = (type(req) == _0xdec({177,173,177,182,132},197) and req.findPath) or (type(req) == _0xdec({33,59,59,63,23,3,30,22},71) and req)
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
            if type(result) == _0xdec({53,41,45,58,56},65) then
                if type(result.points) == _0xdec({220,206,212,209,161},168) then listToParse = result.points
                elseif type(result.path) == _0xdec({103,123,67,68,74},19) then listToParse = result.path
                elseif type(result.waypoints) == _0xdec({253,241,245,242,192},137) then listToParse = result.waypoints
                elseif type(result.nodes) == _0xdec({45,1,5,2,16},89) then listToParse = result.nodes end
            end
            if type(listToParse) == _0xdec({144,138,144,149,101},228) then
                for k, node in pairs(listToParse) do
                    if type(k) == _0xdec({137,155,152,158,102,120},231) then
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
    [_0xdec({150,158,144,213,96,108,110,102,105,65,89,65,22,22,34,38,60,63,15,15,34,29,13,240,228,247,254,140,197,197,214,203},229)] = function()
    local Players = game:GetService(_0xdec({14,9,13,10,31,243,251},94))
    local ReplicatedStorage = game:GetService(_0xdec({1,63,17,4,6,21,28,240,238,246,202,212,200,220,212,219,166},83))
    local GameState = nil
    pcall(function()
        if typeof(script) == _0xdec({253,213,177,189,177,185,189,128},180) and script.Parent then
            local gs = script.Parent:FindFirstChild(_0xdec({41,20,17,230,217,229,249,235,195},110))
            if gs and gs:IsA(_0xdec({81,76,78,68,84,90,21,46,38,50,18,29},28)) then
                GameState = require(gs)
            end
        end
    end)
    local VehicleService = {}
    function VehicleService.getPrimaryPart(model)
        if not model then return nil end
        return model.PrimaryPart or model:FindFirstChildWhichIsA(_0xdec({160,136,131,146,174,100,126,103},226))
    end
    function VehicleService.getBottomOffset(model)
        if not model then return 1.2 end
        local primary = VehicleService.getPrimaryPart(model)
        if not primary then return 1.2 end
        local lowestY = math.huge
        for _, p in ipairs(model:GetDescendants()) do
            if p:IsA(_0xdec({152,128,155,138,166,156,118,127},218)) then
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
            carMaxSpeed = tonumber(model:GetAttribute(_0xdec({217,218,186,154,160,178,187,129},180)) or model:GetAttribute(_0xdec({255,216,184,148,190,176,185,135},178))) or 351
        end
        local selectedMode = mode or _0xdec({27,1,11,15,27,31,230,238,177,176,170,147,136,148,246,163,177,249},89)
        if selectedMode == _0xdec({234,213,210,228,227,225,236,197,199,163,148,132,42},175) then
            return math.floor(carMaxSpeed * 0.35)
        elseif selectedMode == _0xdec({104,80,84,94,40,46,49,63,66,65,69,66,91,165,193,242,226,136},42) then
            return math.floor(carMaxSpeed * 0.55)
        elseif selectedMode == _0xdec({14,20,4,0,13,160,175,182,165,185,131,231,208,192,150},93) then
            return math.floor(carMaxSpeed * 0.80)
        elseif selectedMode == _0xdec({106,82,89,85,87,51,228,244,179,201,209,205,202,210},91) then
            return carMaxSpeed
        elseif selectedMode == _0xdec({213,232,215,223,221,212,224,139,167,184,181,151},150) then
            return math.min(customLimit or 85, carMaxSpeed)
        end
        return math.floor(carMaxSpeed * 0.55)
    end
    function VehicleService.setCollision(model, canCollide)
        if not model then return end
        for _, part in ipairs(model:GetDescendants()) do
            if part:IsA(_0xdec({76,116,111,70,122,80,74,75},14)) then
                part.CanCollide = canCollide
            end
        end
    end
    function VehicleService.enterVehicle(gameStateOverride)
        local gs = gameStateOverride or GameState
        local vehiclesFolder = ReplicatedStorage:FindFirstChild(_0xdec({100,92,40,46,45,57,57,16},50))
        if not vehiclesFolder then return false end
        local getNearestSpot = vehiclesFolder:FindFirstChild(_0xdec({29,4,28,33,19,28,246,238,225,237,243,215,193,193},90))
        local enterRemote = vehiclesFolder:FindFirstChild(_0xdec({46,28,13,229,245,216,240,244,202,201,221,221,250,176,168,186,175},107))
        local carId = gs and gs.valueOf and gs.valueOf(_0xdec({44,55,47,45,15},79), nil)
        if getNearestSpot and carId then pcall(function() getNearestSpot:InvokeServer(carId) end) end
        task.wait(0.3)
        if enterRemote then pcall(function() enterRemote:InvokeServer() end) end
        task.wait(0.2)
        return (gs and gs.getVehicle and gs.getVehicle() or nil) ~= nil
    end
    return VehicleService
    end,
    [_0xdec({97,107,67,8,93,80,78,53,35,50,61,44,73,46,1,8,246,230,253,242,236,246,201,193,204,168,171,170,248,177,145,138,135},18)] = function()
    local Workspace = game:GetService(_0xdec({33,18,246,224,225,233,193,196,203},118))
    local GameState = nil
    local Logger = nil
    pcall(function()
        if typeof(script) == _0xdec({94,112,86,88,82,84,34,45},23) and script.Parent then
            local adapters = script.Parent.Parent:FindFirstChild(_0xdec({184,132,134,158,129,153,113,121},217))
            local gs = adapters and adapters:FindFirstChild(_0xdec({218,197,198,215,234,180,166,186,176},157))
            if gs and gs:IsA(_0xdec({91,114,64,94,94,92,19,36,60,60,44,23},22)) then GameState = require(gs) end
            local utils = script.Parent.Parent:FindFirstChild(_0xdec({78,54,32,60,36},59))
            local log = utils and utils:FindFirstChild(_0xdec({88,116,69,78,85,69},20))
            if log and log:IsA(_0xdec({204,231,235,227,241,193,248,209,203,169,183,186},129)) then Logger = require(log) end
        end
    end)
    local Dependencies = {
        GameState = GameState,
        Logger = Logger,
    }
    local LOG_FILE = _0xdec({84,70,86,92,94,44,57,34,7,60,19,30,0,20,239,236,226,228,176,201,195,212},32)
    local function isMilitaryBaseZone(pos, customerType, establishmentId)
        if establishmentId then
            local estLower = tostring(establishmentId):lower()
            if estLower:find(_0xdec({134,135,135,154,108,120,114,125},231)) or estLower:find(_0xdec({3,28,16,234,254,240,234,230},110)) or estLower:find(_0xdec({247,239,201,210},150)) then
                return true
            end
        end
        if customerType then
            local cLower = tostring(customerType):lower()
            if cLower:find(_0xdec({53,34,56,63,11,12,2},70)) or cLower:find(_0xdec({179,184,178,138,130,150,150},208)) then
                return true
            end
        end
        if pos then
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
        if type(deps) == _0xdec({177,173,177,182,132},197) then
            if deps.GameState then Dependencies.GameState = deps.GameState end
            if deps.Logger then Dependencies.Logger = deps.Logger end
        end
        local log = Dependencies.Logger
        if log and log.log then
            log.log(_0xdec({215,238,209,221,223,218,219,183,133,189,179,149},148), _0xdec({8,39,42,20,8,3,16,14,208,239,227,238,246,197,200,148,210,172,160,164,190,191,137,133,137,159,101,40,124,99,126,71,78,65,74,38,50,34,57,37},75), _0xdec({187,186,181,190,129,152,129},200))
        end
    end
    function CustomerService.evaluateCandidate(item, root, options)
        if not root or not item or not item:IsA(_0xdec({245,223,182,169,131,187,147,156},183)) then return nil end
        options = options or {}
        local gs = options.GameState or Dependencies.GameState
        local ignoredMap = options.ignoredCustomers or {}
        if ignoredMap[item] and (os.clock() - ignoredMap[item] < 15) then
            return nil
        end
        local destValue = item:FindFirstChild(_0xdec({167,175,162,172,182,136,140,128,146,109,103},195))
        if not destValue or not destValue:IsA(_0xdec({51,49,12,228,225,246,204,192,196,218,211},112)) then
            return nil
        end
        local isTaken = item:GetAttribute(_0xdec({254,208,211,218,168},170)) or item:GetAttribute(_0xdec({52,234,216,247,235,214,206,205,208},125))
        if isTaken then
            return nil
        end
        local missionType = tostring(item:GetAttribute(_0xdec({81,74,89,66,81,80,40,25,45,43,7},28)) or ""):lower()
        local customerType = tostring(item:GetAttribute(_0xdec({180,158,158,144},224)) or ""):lower()
        local estId = item:GetAttribute(_0xdec({160,142,129,141,105,105,111,97,117,76,68,116,75,75,39,47,56,50,17,1,29,18,16,241,197,247},228))
        local itemPos = item.Position
        if options.blockMilitaryBase ~= false then
            if isMilitaryBaseZone(itemPos, customerType, estId) then
                return nil
            end
            if destValue.Value and isMilitaryBaseZone(destValue.Value.Position, nil, estId) then
                return nil
            end
        end
        local isCrime = (missionType == _0xdec({84,75,95,76,90,34},35) or customerType == _0xdec({51,42,60,45,5,3},68) or customerType == _0xdec({108,100,116,73,66,92,88,44},15) or customerType == _0xdec({70,84,37,45,61,52,50,23,24},51) or customerType == _0xdec({32,60,10,15,19,21},86) or customerType == _0xdec({32,54,2,5,11,7},82))
        if not options.crimeAllowed and isCrime then
            return nil
        end
        local availableSeats = (gs and gs.getVehicleSeats and gs.getVehicleSeats()) or 4
        local groupSize = tonumber(item:GetAttribute(_0xdec({163,153,157,140,112,84,103,111,121},228)) or item:GetAttribute(_0xdec({60,19,28,240,248},111))) or 1
        if groupSize > availableSeats then
            return nil
        end
        local rating = tonumber(item:GetAttribute(_0xdec({46,226,254,248,246,248},124)) or item:GetAttribute(_0xdec({109,49,45,33,41},62))) or 1.0
        local playerRating = 999
        if gs then
            if gs.getVehicleRating then
                playerRating = tonumber(gs.getVehicleRating()) or 999
            elseif gs.valueOf then
                playerRating = tonumber(gs.valueOf(_0xdec({12,228,224,230,245,241,193,249,211,205,169,169,169},122), 999)) or 999
            end
        end
        if rating > playerRating and rating > 0 then
            return nil
        end
        local pickupDistance = (itemPos - root.Position).Magnitude
        local maxRadius = options.overrideMaxRadius or options.maxSearchRadius or 3000
        if pickupDistance > maxRadius then
            return nil
        end
        local tripDistance = 0
        if destValue.Value then
            tripDistance = (itemPos - destValue.Value.Position).Magnitude
        end
        local score = pickupDistance
        local mode = options.customerMode or _0xdec({39,9,28,2,24,247,255,178,205,210,206,222},97)
        if mode == _0xdec({243,161,170,160,188,147,147,206,165,149,96,97,100,104},189) then
            score = pickupDistance
        elseif mode == _0xdec({97,79,66,76,31,20,44,32,50,12,14},35) then
            score = pickupDistance - (rating * 450)
        elseif mode == _0xdec({188,155,156,104,103,119,106,84,7,105,71,83,54,58},239) then
            score = (groupSize * 100000) + pickupDistance
        elseif mode == _0xdec({149,187,146,156,138,133,137,36,95,96,112,80},211) then
            local effectiveTrip = (tripDistance > 0) and tripDistance or 5000
            score = effectiveTrip + (pickupDistance * 0.05)
        end
        local prompt = gs and gs.findCustomerPrompt and gs.findCustomerPrompt(item)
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
            customerType = tostring(item:GetAttribute(_0xdec({128,162,146,140},212)) or _0xdec({57,46,198},119)),
            distance = pickupDistance,
        }
    end
    function CustomerService.scanForCustomer(root, options)
        options = options or {}
        local gs = options.GameState or Dependencies.GameState
        local log = options.Logger or Dependencies.Logger
        local folders = {}
        local fNew = Workspace:FindFirstChild(_0xdec({103,85,64,125,48,63,39,53,12,13,29,5},41))
        if fNew then table.insert(folders, fNew) end
        local fCust = Workspace:FindFirstChild(_0xdec({199,254,225,237,207,202,203,199,207},132))
        if fCust then table.insert(folders, fCust) end
        if #folders == 0 then
            if log then log.log(_0xdec({45,230,237,253,223,211,218,192,196},126), _0xdec({163,146,157,129,147,110,111,99,56,121,73,65,80,94,48,58,112,127,16,0,27,48,15,242,252,224,251,248,214,216,157,250,181,180,186,186,177,134,152,130,209,223,104,98,96,59,68,70,69,89,90,101,37,61,122,54,7,29,29,14,244,234,241,252,129},224), _0xdec({93,77,52,34,38},56)) end
            return nil
        end
        local preferredRadius = options.maxSearchRadius or 3000
        local best = nil
        local currentCarRating = 0
        if gs then
            if gs.getVehicleRating then currentCarRating = tonumber(gs.getVehicleRating()) or 0
            elseif gs.valueOf then currentCarRating = tonumber(gs.valueOf(_0xdec({195,217,171,163,178,180,186,180,140,128,146,108,110},181), 0)) or 0 end
        end
        local seatsTotal = (gs and gs.getVehicleSeats and gs.getVehicleSeats()) or 4
        local candidateOpts = {
            GameState = gs,
            ignoredCustomers = options.ignoredCustomers,
            crimeAllowed = options.crimeAllowed,
            blockMilitaryBase = options.blockMilitaryBase ~= false,
            customerMode = options.customerMode,
            maxSearchRadius = preferredRadius,
            overrideMaxRadius = preferredRadius,
        }
        local evaluatedCount = 0
        for _, folder in ipairs(folders) do
            for _, desc in ipairs(folder:GetDescendants()) do
                if desc:IsA(_0xdec({220,196,223,214,234,160,186,187},158)) and desc:FindFirstChild(_0xdec({196,194,221,193,213,173,171,165,177,176,136},160)) then
                    evaluatedCount = evaluatedCount + 1
                    local candidate = CustomerService.evaluateCandidate(desc, root, candidateOpts)
                    if candidate and (best == nil or candidate.score < best.score) then
                        best = candidate
                    end
                end
            end
        end
        if not best and options.autoExpandRadius ~= false then
            candidateOpts.overrideMaxRadius = 999999
            for _, folder in ipairs(folders) do
                for _, desc in ipairs(folder:GetDescendants()) do
                    if desc:IsA(_0xdec({109,87,78,33,27,51,43,20},47)) and desc:FindFirstChild(_0xdec({36,34,61,33,53,13,11,5,17,16,232},64)) then
                        local candidate = CustomerService.evaluateCandidate(desc, root, candidateOpts)
                        if candidate and (best == nil or candidate.score < best.score) then
                            best = candidate
                        end
                    end
                end
            end
        end
        if best then
            local auditLine = string.format(_0xdec({119,22,73,28,104,191,201,210,226,75,49,49,207,212,203,219,188,244,227,255,246,250,148,247,244,128,199,154,173,215,154,108,127,103,32,1,13,1,6,91,100,56,38,44,4,20,78,9,92,241,235,229,241,241,193,151,148,158,236,248,182,53,70,96,204,143,218,114,109,110,98,110,30,11,23,93,96,59,110,33,46,10,26,75,88,90,168,189,242,187,209,221,197,211,205,229,176,243,191,146,156,213,214,216,119,43,110,57,83,68,65,71,89,121,106,116,118,110,0,77,92,30,244,232,252,173,190,128,200,154,176},44),
                os.date(_0xdec({13,119},40)), tostring(best.customerType):upper(), best.distance, best.rating, best.groupSize, best.tripDistance or 0, tostring(best.establishmentId or _0xdec({36,62,54,58},74)), best.score, evaluatedCount)
            pcall(function()
                if typeof(appendfile) == _0xdec({129,155,155,159,119,99,126,118},231) then appendfile(LOG_FILE, auditLine) end
            end)
            if log then
                local crimeTag = best.isCrime and _0xdec({112,12,29,55,37,62,63,220},80) or ""
                log.log(_0xdec({219,247,239,195,206,198},143), string.format(_0xdec({12,62,45,49,2,77,23,14,241,253,255,250,251,215,140,232,159,178,149,234,165,253,152,203,182,144,115,115,111,123,127,70,16,17,29,17,118,43,116,40,22,28,20,4,94,249,172,193,251,213,193,193,209,135,228,238,252,232,134,5,118,112,220,127,42,69,121,109,65,72,64,1,98,18,117,36,3},74),
                    tostring(best.customerType or _0xdec({11,28,16},69)):upper(), crimeTag, best.distance, best.rating, tostring(best.establishmentId or _0xdec({108,74,69,73,45,37,51,45,9,8,0},40))), _0xdec({65,76,35,36,43,38,47},50))
            end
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
            local isTaken = part:GetAttribute(_0xdec({29,49,60,59,11},73)) or part:GetAttribute(_0xdec({115,47,27,42,36,43,13,8,23},58))
            local isMilitary = (settings.blockMilitaryBase ~= false) and isMilitaryBaseZone(part.Position, part:GetAttribute(_0xdec({186,140,140,102},238)), part:GetAttribute(_0xdec({136,182,169,149,129,129,151,137,109,100,124,92,83,83,79,87,80,42,57,57,53,58,8,25,61,31},204)))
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
    [_0xdec({57,35,59,112,21,8,6,13,235,234,245,228,177,238,201,202,233,164,186,185,191,190,129,197,158,140,97,114},74)] = function()
    local HttpService = game:GetService(_0xdec({86,81,88,67,105,36,58,57,63,62,1},30))
    local KEY_FILE = _0xdec({97,93,59,35,19,55,44,21,38,17,2,172,253,232,227},53)
    local WORKINK_LINK = _0xdec({88,67,74,53,63,105,117,78,31,0,4,22,170,226,252,242,143,149,220,131,241,236,161,180,161,242,149,148,135,143,103,100},48)
    local API_ENDPOINT = _0xdec({15,26,1,12,240,176,190,183,232,201,223,223,149,171,167,187,248,129,132,156,154,213,119,58,32,98,114,79,78,92,22,41,52,24,52,48,10,14,94},103)
    local fSetClipboard = function(text)
        local fn = setclipboard or toclipboard or set_clipboard or (Clipboard and Clipboard.set) or (syn and syn.write_clipboard)
        if typeof(fn) == _0xdec({237,231,247,195,211,199,218,210},139) then
            pcall(fn, tostring(text))
        end
    end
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
            KeyService.onMessage(_0xdec({103,82,32,45,32,63,65,13,1,2,24,246,171,243,185,214,198,194,220,216,227,161,180,161,255,146,130,159,158,108,39},55))
            return false
        end
        token = tostring(token):gsub(_0xdec({98,61,126},71), "")
        if not fRequest then
            KeyService.onMessage(_0xdec({175,186,161,172,35,120,116,105,106,67,94,64,72,98,40,34,50,126,11,3,7,90,242,253,255,230,242,214,223,215,221,224,174,160,245,165,140,159,131,216,154,126,104,119,110,86,70,66,25},231))
            return false
        end
        local url = API_ENDPOINT .. token
        local ok, response = pcall(function()
            return fRequest({
                Url = url,
                Method = _0xdec({100,111,101},35),
            })
        end)
        if ok and typeof(response) == _0xdec({249,245,249,206,204},141) and response.StatusCode == 200 then
            local decoded = lDecode(response.Body)
            if decoded and decoded.valid == true then
                return true, decoded
            else
                KeyService.onMessage(_0xdec({188,128,157,152,106,43,123,106,0,78,64,67,93,47,35,53,120,48,20,77,17,3,242,224,226,242,250,139},232))
                return false
            end
        else
            KeyService.onMessage(_0xdec({141,179,176,140,130,138,213,136,108,42,114,119,113,72,72,87,79,98,61,63,119,9,10,30,24,84,232,230,228,182,238,193,217,196,220,178,233},203))
            return false
        end
    end
    function KeyService.getSavedKey()
        local isFile = typeof(isfile) == _0xdec({55,45,49,5,25,29,20,236},81) and isfile
        local readFile = typeof(readfile) == _0xdec({136,128,146,96,126,120,119,113},238) and readfile
        if isFile and readFile and isFile(KEY_FILE) then
            local ok, content = pcall(readFile, KEY_FILE)
            if ok and typeof(content) == _0xdec({224,238,211,193,193,209},147) and #content > 0 then
                return content:gsub(_0xdec({55,106,11},18), "")
            end
        end
        return nil
    end
    function KeyService.saveKey(key)
        local writeFile = typeof(writefile) == _0xdec({69,95,95,91,75,47,34,58},35) and writefile
        if writeFile and key then
            pcall(writeFile, KEY_FILE, tostring(key):gsub(_0xdec({226,189,254},199), ""))
        end
    end
    function KeyService.deleteSavedKey()
        local deleteFile = typeof(delfile) == _0xdec({22,2,16,230,248,250,245,207},112) and delfile
        local isFile = typeof(isfile) == _0xdec({142,154,152,158,112,98,125,119},232) and isfile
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
    end,
    [_0xdec({154,130,148,209,118,105,97,108,72,75,74,69,18,9,36,36,60,13,2,0,1,47,230,248,231,241,252,195,131,216,206,163,188},233)] = function()
    local Players = game:GetService(_0xdec({246,193,213,194,167,187,163},166))
    local RunService = game:GetService(_0xdec({253,195,211,151,174,160,175,137,132,139},175))
    local Workspace = game:GetService(_0xdec({143,176,148,134,135,139,99,106,117},216))
    local LocalPlayer = Players.LocalPlayer
    local VehicleService = nil
    local RouteService = nil
    local Logger = nil
    pcall(function()
        if typeof(script) == _0xdec({238,192,198,200,162,164,178,189},167) and script.Parent then
            local adapters = script.Parent.Parent:FindFirstChild(_0xdec({193,195,207,197,200,166,184,162},160))
            local vs = adapters and adapters:FindFirstChild(_0xdec({209,235,253,245,192,198,212,235,218,180,187,189,184,135},135))
            if vs and vs:IsA(_0xdec({252,215,219,179,161,177,136,129,155,153,135,138},177)) then VehicleService = require(vs) end
            local rs = adapters and adapters:FindFirstChild(_0xdec({134,180,151,157,149,164,155,119,122,122,121,68},212))
            if rs and rs:IsA(_0xdec({97,92,94,52,36,42,5,62,22,2,2,13},44)) then RouteService = require(rs) end
            local utils = script.Parent.Parent:FindFirstChild(_0xdec({97,111,75,69,67},20))
            local log = utils and utils:FindFirstChild(_0xdec({243,169,170,179,190,144},191))
            if log and log:IsA(_0xdec({159,182,132,146,130,144,175,96,120,120,104,107},210)) then Logger = require(log) end
        end
    end)
    local Dependencies = {
        VehicleService = VehicleService,
        RouteService = RouteService,
        Logger = Logger,
    }
    local MovementService = {}
    function MovementService.setDependencies(deps)
        if type(deps) == _0xdec({202,164,174,191,191},190) then
            if deps.VehicleService then Dependencies.VehicleService = deps.VehicleService end
            if deps.RouteService then Dependencies.RouteService = deps.RouteService end
            if deps.Logger then Dependencies.Logger = deps.Logger end
        end
        local log = Dependencies.Logger
        if log and log.log then
            log.log(_0xdec({49,236,252,244,245,250,200,217,253,213,171,189},124), _0xdec({10,33,35,57,14,15,31,12,44,227,255,226,242,193,204,144,222,208,172,184,186,187,141,129,149,147,153,36,120,103,122,67,66,93,70,90,54,38,61,33},71), _0xdec({56,39,58,3,2,29,6},75))
        end
    end
    local function getTargetCFrame(target)
        if not target then return nil end
        if typeof(target) == _0xdec({22,8,30,0,26,236,234,245},95) then
            if target:IsA(_0xdec({118,90,49,44,0,54,44,17},52)) then
                return target.CFrame
            elseif target:IsA(_0xdec({31,54,4,2,2},82)) then
                return target:GetPivot()
            end
        elseif typeof(target) == _0xdec({240,252,179,169,162,179},179) then
            return target
        elseif typeof(target) == _0xdec({42,230,233,229,247,237,149},124) then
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
        local markers = Workspace:FindFirstChild(_0xdec({9,1,21,5,28,18,228,199,240,234,244,195,223,199},89))
        if markers then table.insert(filterList, markers) end
        local newCustomers = Workspace:FindFirstChild(_0xdec({139,169,164,153,148,155,155,153,144,97,121,97},197))
        if newCustomers then table.insert(filterList, newCustomers) end
        local customers = Workspace:FindFirstChild(_0xdec({151,174,145,157,159,154,155,119,127},212))
        if customers then table.insert(filterList, customers) end
        raycastParams.FilterDescendantsInstances = filterList
        local rayOrigin = Vector3.new(targetPos.X, targetPos.Y + 50, targetPos.Z)
        local result = Workspace:Raycast(rayOrigin, Vector3.new(0, -150, 0), raycastParams)
        local offset = (vs and vs.getBottomOffset and vs.getBottomOffset(model)) or 1.2
        if result then
            return Vector3.new(targetPos.X, result.Position.Y + offset, targetPos.Z)
        end
        return targetPos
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
            log.log(_0xdec({220,250,233,215,207},142), string.format(_0xdec({196,242,209,223,215,153,167,162,160,176,174,130,158,148,156,197,38,40,112,59,65,65,85,84,85,53,35,58,52,21,27,79,10,93,192,226,225,237,193,201,205,208,134,227,239,255,232,185,198,158,128,142,102,122},150), #waypoints, totalDist), _0xdec({215,171,170,188},190))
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
                log.log(_0xdec({55,238,254,234,251,248,202,223},122), _0xdec({42,31,27,18,236,255,250,245,207,219,143,196,216,183,191,189,171,133,131,194,213,138,102,102,126,123,118,82,68,81,72,98,59,53,36,59,17},105), _0xdec({32,62,49,49},73))
            end
        end
        local success, completed = pcall(function()
            while isEnabledFn() and canContinueFn() and currentIndex <= #waypoints do
                if not model.Parent or not primary.Parent or not targetPart.Parent then
                    if log then log.log(_0xdec({209,204,220,212,213,218,168,185},156), _0xdec({183,139,131,159,154,114,45,123,105,2,68,95,83,91,41,108,33,63,12,7,25,19,25,164,237,224,246,205,135,249,218,206,168,185,161,185,188,131},227), _0xdec({73,36,62,61},62)) end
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
                        local methodTag = passedCheckpoint and _0xdec({53,23,13,29,5,21,235,228,230},90) or _0xdec({106,122,71,78,92,94,38},24)
                        log.log(_0xdec({196,242,209,223,215,233,178,168,169,167,185,144,153},150), string.format(_0xdec({212,246,192,207,216,202,174,161,161,162,253,193,143,221,220,100,39,126,116,111,80,79,85,24,23,99,62,125},151), currentIndex - 1, #waypoints, methodTag), _0xdec({135,155,154,108},238))
                    end
                    lastStuckCheckTime = os.clock()
                    lastStuckCheckPos = primary.Position
                    continue
                end
                if os.clock() - lastStuckCheckTime > 1.2 then
                    local movedDist = (currentPos - lastStuckCheckPos).Magnitude
                    if movedDist < 2.5 and dist > 8 then
                        if log then log.log(_0xdec({21,47,57,49,60,10,8},67), _0xdec({133,169,145,136,153,217,100,98,122,112,127,87,79,85,25,31,5,44,56,56,23,5,17,3,23,235,235,179,248,216,216,206,197,206,234,229,252},214), _0xdec({250,245,233,204},141)) end
                        primary.AssemblyLinearVelocity = Vector3.zero
                        primary.AssemblyAngularVelocity = Vector3.zero
                        local safeBackPos = currentPos - (dirFlat * 8) + Vector3.new(0, 3, 0)
                        model:PivotTo(CFrame.new(safeBackPos, safeBackPos + Vector3.new(dirFlat.X, 0, dirFlat.Z)))
                        task.wait(0.15)
                        local bypassWaypoints = rs.getBypassWaypoints(primary.Position, groundedTarget, model, vs)
                        if bypassWaypoints and #bypassWaypoints > 1 then
                            if log then log.log(_0xdec({19,41,59,51,2,4,10},69), _0xdec({208,224,208,198,221,198,156,177,165,164,172,186,198,132,154,136,103,123,100,114,122,5,69,93,78,46,104,63,55,41,12},146), _0xdec({124,114,69,69},21)) end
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
            if log then log.log(_0xdec({36,31,1,27,232,233,253,238,228,218,221,217,207},105), tostring(completed), _0xdec({52,42,45,9,31},81)) end
            return false
        end
        if completed and log then
            log.log(_0xdec({202,240,211,217,209},152), _0xdec({194,248,235,209,201,147,217,174,165,191,186,184,144,142,150,213,32,115,111,103,123,70,94,17,74,90,39,46,60,62,6},144), _0xdec({25,4,27,28,227,254,231},106))
        end
        return completed == true
    end
    return MovementService
    end,
}
local function loadModule(relPath)
    if typeof(script) == _0xdec({224,222,196,202,164,162,176,191},169) and script.Parent then
        local current = script.Parent
        for segment in string.gmatch(relPath, _0xdec({237,227,235,150,249},182)) do
            segment = segment:gsub(_0xdec({253,241,138,152,149,142,38},216), ""):gsub(_0xdec({128,130,223,207,160,236},165), "")
            current = current and current:FindFirstChild(segment)
        end
        if current and current:IsA(_0xdec({3,58,56,22,6,20,43,28,244,228,228,239},78)) then
            return require(current)
        end
    end
    local isFile = typeof(isfile) == _0xdec({238,250,248,254,208,194,221,215},136) and isfile
    local readFile = typeof(readfile) == _0xdec({64,88,90,88,54,32,63,57},38) and readfile
    local loadString = typeof(loadstring) == _0xdec({92,52,38,44,34,52,11,5},58) and loadstring
    if isFile and readFile and loadString then
        local searchPaths = {
            relPath,
            _0xdec({65,93,59,35,51,55,44,21,66},53) .. relPath,
        }
        for _, path in ipairs(searchPaths) do
            local exists = false
            pcall(function() exists = isFile(path) end)
            if exists then
                local readOk, content = pcall(readFile, path)
                if readOk and typeof(content) == _0xdec({15,247,248,248,246,248},124) and #content > 0 then
                    local fnOk, fn = pcall(loadString, content)
                    if fnOk and typeof(fn) == _0xdec({131,153,157,153,117,97,96,120},229) then
                        local runOk, result = pcall(fn)
                        if runOk and result ~= nil then
                            return result
                        end
                    end
                end
            end
        end
    end
    if EMBEDDED_MODULES[relPath] then
        return EMBEDDED_MODULES[relPath]()
    end
    error(string.format(_0xdec({117,91,40,36,42,50,125,16,4,82,21,239,230,234,181,241,204,206,196,212,218,230,234,241,168,197},51), relPath))
end
local SCRIPT_KEY = _0xdec({34,28,252,226,208,246,211,212,241,253,197,161,184,184,188,153,135,159,153,164,116,56,39,72,88,76,84},118)
local function getSharedStore()
    local ok, globals = pcall(function() return getscriptglobals() end)
    if ok and typeof(globals) == _0xdec({44,62,4,1,17},88) and globals.shared then return globals.shared end
    return _G
end
local SharedStore = getSharedStore()
local function fullyDestroy()
    if type(SharedStore[SCRIPT_KEY]) == _0xdec({205,161,165,162,176},185) then
        SharedStore[SCRIPT_KEY].running = false
    end
    local CoreGui = game:GetService(_0xdec({1,38,34,50,25,16,5},66))
    local hui = (typeof(gethui) == _0xdec({34,62,60,58,20,14,1,27},68) and gethui()) or CoreGui
    local PlayerGui = game:GetService(_0xdec({252,223,219,184,173,189,165},172)).LocalPlayer:FindFirstChild(_0xdec({15,10,12,13,30,240,206,229,254},95))
    local containers = { hui, CoreGui, PlayerGui }
    for _, container in ipairs(containers) do
        if container then
            for _, obj in ipairs(container:GetChildren()) do
                if obj:IsA(_0xdec({193,250,210,194,203,219,251,182,163},146)) and (obj.Name:find(_0xdec({61,23,4,226,226,247,245,196},111)) or obj.Name:lower():find(_0xdec({46,2,19,23,17,26,234,233},92)) or obj:FindFirstChild(_0xdec({90,127,76,66},23)) or obj:FindFirstChild(_0xdec({99,82,44,45,63,32},52))) then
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
        if rayfieldInst and type(rayfieldInst.Notify) == _0xdec({163,185,189,185,149,129,128,152},197) then
            rayfieldInst:Notify(options)
        end
    end)
end
local Logger = loadModule(_0xdec({236,212,206,155,206,182,160,188,164,241,169,131,148,157,100,122,33,122,104,69,94},159))
local VectorUtil = loadModule(_0xdec({157,135,159,44,127,101,113,115,85,2,98,94,33,61,63,37,11,17,5,31,84,237,253,238,227},238))
local GameState = loadModule(_0xdec({222,198,216,237,168,180,182,174,145,137,129,137,46,79,110,123,120,119,95,83,77,37,105,34,32,61,22},173))
local VehicleService = loadModule(_0xdec({110,86,72,29,88,36,38,62,33,57,17,25,94,46,26,238,228,247,247,199,250,213,197,200,172,175,182,244,141,157,142,131},29))
local RouteService = loadModule(_0xdec({226,234,252,137,204,208,218,178,189,181,165,173,202,190,156,143,117,109,92,115,111,82,66,81,92,110,43,59,52,41},145))
local MovementService = loadModule(_0xdec({192,200,162,231,188,179,175,146,130,145,156,115,40,67,122,106,70,71,84,86,75,21,40,38,45,11,10,21,89,18,240,237,230},179))
local CustomerService = loadModule(_0xdec({147,149,141,218,143,102,120,103,113,124,67,94,27,120,55,58,36,56,51,0,30,32,31,243,254,230,245,248,138,199,199,216,181},224))
local KeyService = loadModule(_0xdec({186,162,180,241,150,137,129,140,104,107,106,101,50,111,78,75,106,37,53,56,60,63,6,68,29,13,30,243},201))
MovementService.setDependencies({
    VehicleService = VehicleService,
    RouteService = RouteService,
    Logger = Logger,
})
CustomerService.setDependencies({
    GameState = GameState,
    Logger = Logger,
})
local Players = game:GetService(_0xdec({146,165,177,174,187,151,159},194))
local ReplicatedStorage = game:GetService(_0xdec({182,142,130,149,105,100,111,97,121,71,121,69,87,77,39,42,49},228))
local RunService = game:GetService(_0xdec({57,7,23,211,226,252,227,245,192,207},107))
local VirtualInputManager = game:GetService(_0xdec({29,59,43,20,18,15,25,53,237,250,228,236,210,199,195,213,220,167,187},75))
local Workspace = game:GetService(_0xdec({43,236,248,250,235,239,199,206,209},124))
local LocalPlayer = Players.LocalPlayer
local NavigationFolder = ReplicatedStorage:WaitForChild(_0xdec({208,205,197,219,212,161,183},157)):WaitForChild(_0xdec({93,123,87,65,72,87,73,45,36,60},19))
local LanePathClientModule = NavigationFolder:FindFirstChild(_0xdec({254,216,174,162,158,180,168,139,169,157,145,154,104,121},178))
local LanePathClient = LanePathClientModule and require(LanePathClientModule)
local FindPathModule = NavigationFolder:WaitForChild(_0xdec({95,73,73,74,101,93,55,34},25))
local FindPathTable = require(FindPathModule)
local rawFindPath = nil
if LanePathClient and type(LanePathClient.FindLanePath) == _0xdec({0,24,26,24,246,224,255,249},102) then
    rawFindPath = LanePathClient.FindLanePath
    Logger.log(_0xdec({4,48,46,22,8,4,0},74), _0xdec({47,11,31,29,47,231,249,252,216,206,192,213,217,202,229,175,188,180,143,141,140,130,152,96,43,97,108,67,68,75,70,79,37,63,61,52,38},99), _0xdec({66,77,92,37,40,39,40},49))
elseif type(FindPathTable) == _0xdec({173,129,133,130,144},217) and type(FindPathTable.findPath) == _0xdec({121,83,67,87,79,43,38,62},31) then
    rawFindPath = FindPathTable.findPath
    Logger.log(_0xdec({35,21,13,203,231,249,227},109), _0xdec({200,252,242,199,250,208,204,215,146,172,182,183,135,199,150,158,144,97,92,114,110,73,8,76,89,83,42,46,49,45,5,3,78,93,26,226,230,253,250,254,197,198,157},142), _0xdec({225,236,195,196,203,198,207},146))
elseif type(FindPathTable) == _0xdec({213,207,175,171,187,191,178,138},179) then
    rawFindPath = FindPathTable
    Logger.log(_0xdec({148,128,158,166,152,148,112},218), _0xdec({52,16,238,227,222,244,232,203,254,208,218,211,163,237,183,180,140,135,149,148,138,96,104,51,50,71,73,67,90,95,37,40,57,112},114), _0xdec({32,47,2,11,10,5,14},83))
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
    customerMode = _0xdec({233,215,206,176,174,161,173,192,179,156,156,140},175),
    speedMode = _0xdec({216,192,196,206,216,222,161,175,242,241,213,210,203,213,177,98,114,56},154),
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
    Logger.log(_0xdec({144,179,162,172,186,139},195), _0xdec({103,88,48,32,32,35,126,3,25,31,22,248,168,250,248,241,203,202,214,220,164,231,168,167,179,142,202,156,157,146,105,127,109},52), _0xdec({110,65,85,64},25))
end
local function updateStats()
    pcall(function()
        if State.statLabels.pickups and type(State.statLabels.pickups.Set) == _0xdec({201,195,211,167,191,187,182,142},175) then
            pcall(function() State.statLabels.pickups:Set(_0xdec({215,231,246,247,214,218,194,130,159},135) .. tostring(State.stats.pickups)) end)
        end
        if State.statLabels.deliveries and type(State.statLabels.deliveries.Set) == _0xdec({190,170,136,142,128,146,109,103},216) then
            pcall(function() State.statLabels.deliveries:Set(_0xdec({245,221,211,175,187,177,169,139,140,131,205,222},177) .. tostring(State.stats.deliveries)) end)
        end
        if State.statLabels.errors and type(State.statLabels.errors.Set) == _0xdec({117,111,79,75,91,95,82,42},19) then
            pcall(function() State.statLabels.errors:Set(_0xdec({103,91,66,88,76,54,118,115},34) .. tostring(State.stats.errors)) end)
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
    Logger.log(_0xdec({106,40,43,36,35,45},58), _0xdec({133,187,162,171,143,134,141,157,149,109,109,49,123,106,85,89,91,86,39,59,126,121,112},196), _0xdec({92,82,37,37},53))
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
    if prompt and typeof(fireproximityprompt) == _0xdec({251,209,197,209,205,169,168,160},157) then
        pcall(function() fireproximityprompt(prompt) end)
    end
    local t0 = os.clock()
    repeat 
        task.wait(0.1)
        prompt = GameState.findCustomerPrompt(customer.part)
        if prompt and typeof(fireproximityprompt) == _0xdec({140,132,150,156,114,100,123,117},234) and not GameState.isInMission() then
            pcall(function() fireproximityprompt(prompt) end)
        end
    until GameState.isInMission() or (os.clock() - t0 > 2.2)
    State.isPickingUp = false
    State.cachedCustomer = nil
    State.lastCustomerScan = 0
    if GameState.isInMission() then
        State.stats.pickups = State.stats.pickups + 1
        updateStats()
        Logger.log(_0xdec({215,231,246,247,214,218},135), _0xdec({7,63,22,31,22,20,230,237,253,182,255,203,202,192,221,165,163,238,163,185,139,131,146,148,154,39},87), _0xdec({237,208,207,208,223,178,187},158))
        return true
    else
        local part = customer.part
        State.failedPickups[part] = (State.failedPickups[part] or 0) + 1
        if State.failedPickups[part] >= 2 then
            State.ignoredCustomers[part] = os.clock()
            Logger.log(_0xdec({110,44,47,56,47,17},62), _0xdec({163,164,184,34,109,121,115,62,75,67,71,26,51,45,60,38,50,10,15,92,89,211,236,231,229,236,202,196,214,152,220,179,190,160,180,143,140,130,217,208,43},237), _0xdec({44,3,27,30},91))
        end
    end
    return false
end
local function finishDestination(model, destination)
    Logger.log(_0xdec({52,18,18,236,250,246,232,216},112), _0xdec({16,40,47,20,2,21,24,234,224,254,240,190,193,201,192,206,168,166,174,162,180,139,133,220,215,46},81), _0xdec({37,61,60,14},76))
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
        Logger.log(_0xdec({98,72,88,82,52,44,34,46},38), _0xdec({239,213,202,208,206,227,169,190,181,175,138,136,128,158,102,41,99,98,125,70,73,64,73,39,61,35,58,36,69},160), _0xdec({201,180,171,172,179,174,151},186))
    else
        Logger.log(_0xdec({58,224,224,250,236,196,218,214},126), _0xdec({56,12,225,233,225,186,197,205,195,223,203,161,185,171,249,148,142,131,144,147,118,126},119), _0xdec({79,94,52,35},56))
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
local Rayfield = loadstring(game:HttpGet(_0xdec({131,134,141,112,116,52,58,51,80,67,67,81,74,53,99,57,62,12,28,95,5,31,252,234,250,255,205,204},235)))()
local function initMainHub()
    local Window = Rayfield:CreateWindow({
        Name = _0xdec({4,54,38,12,76,49,21,242,251,175,234,189,236,210,208,203,169,163,238,147,189,145,135},80),
        LoadingTitle = _0xdec({249,213,195,171,233,146,184,173,150,204,187,143,99},173),
        LoadingSubtitle = _0xdec({120,88,8,124,87,73,43},26),
        ConfigurationSaving = { Enabled = false },
        KeySystem = false,
    })
    local FarmTab = Window:CreateTab(_0xdec({36,8,2,26},98), 4483362458)
    local TuningTab = Window:CreateTab(_0xdec({104,39,61,36,62,48,2,31},59), 4483362458)
    local StatsTab = Window:CreateTab(_0xdec({45,241,237,231,233},126), 4483362458)
    FarmTab:CreateToggle({
        Name = _0xdec({199,248,224,244,130,239,209,197,211},134),
        CurrentValue = false,
        Flag = _0xdec({110,67,73,43,8,39,42,20,8,3,16,14,240},47),
        Callback = function(value)
            Settings.enabled = value
            State.cachedCustomer = nil
            releaseArrivalKey()
            Logger.log(_0xdec({41,248,251,251,243,240},122), value and _0xdec({48,13,11,233,173,242,250,208,196,144,210,208,164,174,191,191,133},113) or _0xdec({74,103,109,79,7,72,84,78,46,106,53,49,44,7,15,24,30,230},11), _0xdec({131,159,158,144},234))
        end,
    })
    FarmTab:CreateToggle({
        Name = _0xdec({55,17,232,228,229,185,227,213,199,216,217,227,229,241,143,190,136,153,145,159,34,70,98,115,123,87,95},118),
        CurrentValue = false,
        Flag = _0xdec({131,181,167,184,185,162,134,157,151,136,99,105},192),
        Callback = function(value)
            Settings.crimeAllowed = value
            State.cachedCustomer = nil
            State.lastCustomerScan = 0
        end,
    })
    FarmTab:CreateToggle({
        Name = _0xdec({167,128,156,153,106,40,66,127,113,77,95,83,75,57,103,12,52,47,6,74,89,57,17,242,228,185,216,202,204,209,195,151},229),
        CurrentValue = true,
        Flag = _0xdec({127,40,36,49,50,45,14,2,28,8,226,248,232,218,254,213,200},61),
        Callback = function(value)
            Settings.blockMilitaryBase = value
            State.cachedCustomer = nil
            State.lastCustomerScan = 0
        end,
    })
    FarmTab:CreateDropdown({
        Name = _0xdec({40,7,10,244,232,227,240,238,131,250,195,209,208,180,164,160,162},107),
        Options = { _0xdec({3,45,32,46,4,27,27,86,41,246,226,226},69), _0xdec({40,8,21,9,231,250,228,183,206,204,207,216,207,177},102), _0xdec({164,136,135,143,34,91,113,99,119,75,75},230), _0xdec({206,201,202,222,213,165,180,186,245,155,145,133,132,136},157) },
        CurrentOption = _0xdec({154,130,153,133,157,140,114,45,64,105,75,89},220),
        Flag = _0xdec({204,227,238,208,196,223,220,178,151,188,188,179,145,131,133,129},143),
        Callback = function(value)
            Settings.customerMode = type(value) == _0xdec({215,203,211,212,218},163) and value[1] or value
            State.cachedCustomer = nil
            State.lastCustomerScan = 0
        end,
    })
    TuningTab:CreateSlider({
        Name = _0xdec({219,252,220,139,225,220,161,181,173,189,252,177,139,149,145,138,117},150),
        Range = {500, 10000},
        Increment = 250,
        Suffix = _0xdec({11,11,243,233,231},120),
        CurrentValue = Settings.maxSearchRadius,
        Flag = _0xdec({230,211,193,147,162,175,167,191,139,184,144,156,150,115,126,71,119,75,77,85,69},171),
        Callback = function(Value)
            Settings.maxSearchRadius = Value
        end,
    })
    TuningTab:CreateDropdown({
        Name = _0xdec({56,227,251,176,196,238,192,201,215,154,140,167,171,179},123),
        Options = { 
            _0xdec({168,151,148,34,33,35,34,59,5,97,82,66,104},237), 
            _0xdec({148,188,136,138,156,154,101,99,46,61,41,22,15,17,117,94,62,100},214), 
            _0xdec({230,204,172,184,165,248,247,222,221,209,219,79,104,104,62},181), 
            _0xdec({156,132,139,231,233,157,182,166,197,191,131,159,100,108},173), 
            _0xdec({210,237,236,210,194,217,155,142,160,189,190,170},145) 
        },
        CurrentOption = _0xdec({86,122,78,72,94,84,91,33,108,123,111,84,77,79,59,28,252,162},20),
        Flag = _0xdec({86,125,81,121,65,93,90,34,0,59,63,7},21),
        Callback = function(value)
            Settings.speedMode = type(value) == _0xdec({71,91,35,36,42},51) and value[1] or value
        end,
    })
    TuningTab:CreateButton({
        Name = _0xdec({23,55,45,5,8,84,40,246,230,224,183,184,133,232,214,201,181,186,160,175,253,177,162},81),
        Callback = function() 
            State.shutdown() 
        end,
    })
    State.statLabels.pickups = StatsTab:CreateLabel(_0xdec({59,27,26,235,242,254,230,166,131,154},107))
    State.statLabels.deliveries = StatsTab:CreateLabel(_0xdec({9,49,55,11,31,21,5,23,224,255,169,186,145},77))
    State.statLabels.errors = StatsTab:CreateLabel(_0xdec({137,161,168,142,154,156,204,221,52},204))
    updateStats()
    Logger.log(_0xdec({67,110,109,81,73,94},16), _0xdec({3,52,44,12,28,7,90,243,237,238,242,228},80), _0xdec({14,241,232,241,252,211,212},125))
    task.spawn(function()
        while State.running do
            if Settings.enabled then
                local ok, err = pcall(farmStep)
                if not ok then
                    State.stats.errors = State.stats.errors + 1
                    updateStats()
                    Logger.log(_0xdec({100,71,54,56,54,55},55), tostring(err), _0xdec({187,151,158,156,136},222))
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
local isAuthed, savedKey = KeyService.checkSavedKey()
if isAuthed then
    Logger.log(_0xdec({48,231,240,195,238,237,209,201,222},123), _0xdec({170,141,150,214,139,97,121,123,127,73,66,74,21,90,49,37,60,120,44,18,2,6,26,229,236,177},225), _0xdec({179,178,173,182,185,144,153},192))
    initMainHub()
else
    local KeyWindow = Rayfield:CreateWindow({
        Name = _0xdec({200,194,210,216,152,253,169,190,167,251,158,201,187,146,135,37,90,118,104,72,78,70,85,92,48,34,61,55},156),
        LoadingTitle = _0xdec({50,229,254,174,198,229,208,222,212,213},121),
        LoadingSubtitle = _0xdec({193,242,214,192,156,208,174,172,238,148,191,128,143,130,139},150),
        ConfigurationSaving = { Enabled = false },
        KeySystem = false,
    })
    local KeyTab = KeyWindow:CreateTab(_0xdec({20,3,20,84,40,251,250,228,242,243},95), 4483362458)
    local enteredKey = ""
    task.spawn(function()
        local success, link = KeyService.copyLink()
        if success then
            safeNotify(Rayfield, {
                Title = _0xdec({109,72,77,27,17,48,35,35,59,8},38),
                Content = _0xdec({0,49,23,7,93,19,239,227,175,253,248,221,139,222,208,174,172,238,182,179,147,131,148,156,223,114,98,52,120,78,64,64,85,81,36,62,55,123},87),
                Duration = 6,
                Image = 4483362458,
            })
        end
    end)
    KeyTab:CreateSection(_0xdec({42,17,26,229,244,253,181,215,198,211,145,238,218,180,164,178,178,129,136,132,158,145,107},107))
    KeyTab:CreateParagraph({
        Title = _0xdec({155,188,168,138,198,134,152,150,36,93,119,107,73,65,71,86,93,55,35,62,54},204),
        Content = _0xdec({137,145,230,153,188,190,194,130,149,142,222,105,101,125,113,1,64,78,69,29,38,46,55,55,64,6,27,1,19,238,235,229,241,252,199,193,216,194,226,170,191,167,183,128,136,211,142,110,40,118,121,104,86,11,81,85,41,55,44,58,61,17,14,80,114,77,168,173,219,235,199,199,144,222,202,229,165,189,250,152,135,154,132,221,102,121,125,110,83,66,92,21,20,0,62,35,52,116,48,68,84,26,236,237,176,244,241,200,220,223,223,181,173,239,162,181,129,203,145,145,101,100,101,101,115,74,68,69,22,53,117,99,116,11,3,26,4,18,94,241,228,246,186,198,205,193,211,207,165,191,183,189,192,147,129,158,153,109,42,120,118,63,82,69,81,27,43,39,32,34,42,69,14,28,2,161,234,234,250,242,211,133},184)
    })
    KeyTab:CreateButton({
        Name = _0xdec({82,54,35,60,158,134,163,163,163,193,163,138,143,221,72,98,124,114,0,15,121,90,78,40,100,56,54,52,79},162),
        Callback = function()
            local success, link = KeyService.copyLink()
            if success then
                safeNotify(Rayfield, {
                    Title = _0xdec({117,32,53,115,9,24,27,27,19,16},62),
                    Content = _0xdec({93,113,113,77,13,71,78,33,42,53,36,45,3,25,31,22,248,168,236,249,237,205,206,214,153,180,168,238,182,176,138,154,147,151,158,116,105,53},17),
                    Duration = 4,
                    Image = 4483362458,
                })
            else
                safeNotify(Rayfield, {
                    Title = _0xdec({154,143,137,128,144,159,119,99,126,118,63,99,95,70,84,48},217),
                    Content = tostring(link),
                    Duration = 4,
                    Image = 4483362458,
                })
            end
        end,
    })
    KeyTab:CreateInput({
        Name = _0xdec({90,72,89,81,73,98,29,63,60,59,11,76,92,90,202,237,246},31),
        PlaceholderText = _0xdec({212,234,225,237,197,135,215,218,201,177,234,134,183,173,141,195,157,149,105,41,100,120,117,64,66,19,82,36,58,42,120,115,74},132),
        RemoveTextAfterFocusLost = false,
        Callback = function(Text)
            enteredKey = Text
        end,
    })
    KeyTab:CreateButton({
        Name = _0xdec({99,5,53,57,143,224,216,182,162,180,160,192,193,206,176,146,119,111,99},147),
        Callback = function()
            if #enteredKey == 0 then
                safeNotify(Rayfield, {
                    Title = _0xdec({225,212,193,159,149,180,167,175,135,132},170),
                    Content = _0xdec({158,185,185,130,153,148,216,154,104,121,113,105,2,72,16,92,91,60,108,39,53,10,13,1,87},206),
                    Duration = 3,
                    Image = 4483362458,
                })
                return
            end
            safeNotify(Rayfield, {
                Title = _0xdec({113,36,49,111,5,36,23,31,23,20},58),
                Content = _0xdec({254,202,196,212,162,178,187,183,135,199,154,154,151,102,100,49,111,118,82,69,20,108,45,59,59,121,55,11,7,93,84,175},168),
                Duration = 2,
                Image = 4483362458,
            })
            local valid = KeyService.verifyKey(enteredKey)
            if valid then
                KeyService.saveKey(enteredKey)
                safeNotify(Rayfield, {
                    Title = _0xdec({255,198,217,162,173,188,165,252},172),
                    Content = _0xdec({79,77,66,85,89,30,51,41,33,51,7,1,10,18,92,164,199,243,236,206,196,198,220,210,164,234,133,185,167,143,205,182,148,113,122,48,95,107,71,2,29,20},27),
                    Duration = 3,
                    Image = 4483362458,
                })
                task.wait(1)
                fullyDestroy()
                task.wait(0.2)
                initMainHub()
            else
                safeNotify(Rayfield, {
                    Title = _0xdec({4,58,45,3,5,25,19,94,209,227,248,255,207},77),
                    Content = _0xdec({96,84,41,44,62,119,55,22,76,26,20,247,233,227,255,249,132,196,192,153,165,191,190,188,174,134,142,223,216,175,106,104,117,104,71,9,68,69,71,101,45,52,59,8,6,65},52),
                    Duration = 4,
                    Image = 4483362458,
                })
            end
        end,
    })
end
end)(...)
