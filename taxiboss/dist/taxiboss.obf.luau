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
    [_0xdec({42,18,4,65,0,8,234,230,226,183,211,201,202,211,222,176,231,188,162,191,144},89)] = function()
    local Logger = {
        enabled = false 
    }
    function Logger.log(tag, message, level)
        if not Logger.enabled then return end
        local tagText = tostring(tag or _0xdec({108,63,62,32,62,15},63))
        local levelName = tostring(level or _0xdec({16,238,225,225},121))
        local icons = {
            info = _0xdec({204,177,133,172,242,222},46),
            success = _0xdec({101,18,16},135),
            warn = _0xdec({160,211,240,184,230,234},66),
            error = _0xdec({160,212,220},66)
        }
        local icon = icons[levelName] or _0xdec({82,51,7,42,116,92},176)
        print(string.format(_0xdec({221,168,231,198,130,140,195,151,155,182},134), tagText, icon, tostring(message)))
    end
    return Logger
    end,
    [_0xdec({250,226,244,177,208,216,218,214,178,231,153,179,190,144,132,128,172,116,110,98,59,112,86,75,68},137)] = function()
    local VectorUtil = {}
    function VectorUtil.extractVector3(item)
        if typeof(item) == _0xdec({16,40,55,47,13,27,67},70) then return item end
        if typeof(item) == _0xdec({113,127,50,38,35,48},50) then return item.Position end
        if typeof(item) == _0xdec({114,44,58,36,54,48,6,9},59) and item:IsA(_0xdec({130,166,189,176,140,130,152,133},192)) then return item.Position end
        if typeof(item) == _0xdec({1,29,225,230,244},117) then
            local px = item.x or item.X
            local pz = item.y or item.Y 
            local py = item.z or item.Z 
            if type(px) == _0xdec({46,50,35,55,57,17},64) and type(py) == _0xdec({210,182,167,179,189,173},188) and type(pz) == _0xdec({208,176,161,177,191,147},190) then
                return Vector3.new(px, py, pz)
            end
        end
        return nil
    end
    return VectorUtil
    end,
    [_0xdec({5,15,231,164,243,253,193,215,218,208,206,176,229,150,185,178,131,190,128,154,118,108,62,123,107,68,89},118)] = function()
    local Players = game:GetService(_0xdec({176,139,143,140,153,113,121},224))
    local Workspace = game:GetService(_0xdec({192,241,215,199,192,202,160,171,170},151))
    local LocalPlayer = Players.LocalPlayer
    local GameState = {}
    function GameState.valueOf(name, fallback)
        local vars = LocalPlayer:FindFirstChild(_0xdec({175,129,149,135,148,158,111,111,98},217))
        local obj = vars and vars:FindFirstChild(name)
        if obj then 
            local ok, val = pcall(function() return obj.Value end) 
            if ok then return val end 
        end
        return fallback
    end
    function GameState.isInMission()
        return GameState.valueOf(_0xdec({26,20,204,225,252,229,244,203,197},115), false) == true
    end
    function GameState.characterParts()
        local character = LocalPlayer.Character
        local humanoid = character and character:FindFirstChildOfClass(_0xdec({68,102,119,64,70,64,95,89},12)) or nil
        local root = character and character:FindFirstChild(_0xdec({89,109,114,71,67,91,82,38,27,63,56,42,53,13,1,14},17)) or nil
        return character, humanoid, root
    end
    function GameState.getVehicle()
        local _, humanoid = GameState.characterParts()
        local seat = humanoid and humanoid.SeatPart or nil
        if seat then
            local candidate = seat.Parent and seat.Parent.Parent or nil
            local vehicles = Workspace:FindFirstChild(_0xdec({47,229,239,231,246,240,198,217},121))
            if candidate and candidate:IsA(_0xdec({6,61,61,5,11},75)) and vehicles and candidate:IsDescendantOf(vehicles) then
                return candidate
            end
        end
        local vehicles = Workspace:FindFirstChild(_0xdec({195,249,203,195,210,212,218,181},149))
        if not vehicles then return nil end
        for _, item in ipairs(vehicles:GetDescendants()) do
            if item:IsA(_0xdec({127,85,84,32,47,39,12,0,4,26,19},48)) and item.Name == _0xdec({201,204,198,215,208,206},153) and item.Value == LocalPlayer then
                return item:FindFirstAncestorOfClass(_0xdec({22,13,13,21,27},91))
            end
        end
        return nil
    end
    function GameState.destinationPart()
        local markers = Workspace:FindFirstChild(_0xdec({118,76,70,80,43,39,55,26,63,23,7,22,8,242},38))
        return markers and markers:FindFirstChild(_0xdec({119,127,82,92,70,88,92,48,34,61,55,48,6,28,1},19)) or nil
    end
    function GameState.findCustomerPrompt(part)
        if not part then return nil end
        local client = part:FindFirstChild(_0xdec({139,163,191,184,138,159},200))
        local promptPart = client and client:FindFirstChild(_0xdec({253,198,212,175,185,164,135,191,151,152},173)) or nil
        local prompt = promptPart and promptPart:FindFirstChild(_0xdec({248,183,186,164,184,179,128,158,163,136,110,101,127,98},187)) or nil
        if prompt and prompt:IsA(_0xdec({237,182,164,170,176,141,142,154,140,172,113,101,124,104,107},189)) then return prompt end
        return part:FindFirstChildWhichIsA(_0xdec({112,85,65,77,85,46,35,37,33,15,20,2,25,11,246},32), true)
    end
    function GameState.getVehicleSeats()
        local seatAmountVar = tonumber(GameState.valueOf(_0xdec({47,6,11,5,57,18,233,248,250,239},92), nil))
        if seatAmountVar and seatAmountVar > 0 then
            return seatAmountVar
        end
        local character = LocalPlayer.Character
        if not character then return 4 end
        local humanoid = character:FindFirstChildOfClass(_0xdec({103,67,80,37,37,61,48,4},47))
        if not humanoid or not humanoid.SeatPart then return 4 end
        local carModel = humanoid.SeatPart:FindFirstAncestorOfClass(_0xdec({127,86,36,34,34},50))
        if not carModel then return 4 end
        local seats = 0
        for _, desc in ipairs(carModel:GetDescendants()) do
            if desc:IsA(_0xdec({228,219,164,184},183)) and not desc:IsA(_0xdec({52,12,24,30,29,233,233,192,255,192,220},98)) then
                seats = seats + 1
            end
        end
        return seats > 0 and seats or (tonumber(carModel:GetAttribute(_0xdec({158,177,186,150,154},205))) or 4)
    end
    return GameState
    end,
    [_0xdec({155,157,149,210,101,111,115,105,84,66,92,70,19,17,37,36,44,58,53,8,6,13,235,234,245,185,242,208,205,198},232)] = function()
    local PathfindingService = game:GetService(_0xdec({72,126,82,69,82,82,44,45,57,57,57,54,9,1,12,232,235,234},24))
    local ReplicatedStorage = game:GetService(_0xdec({96,92,48,43,39,54,61,23,15,21,43,11,233,255,245,252,199},50))
    local VectorUtil = nil
    local VehicleService = nil
    pcall(function()
        if typeof(script) == _0xdec({115,47,59,59,55,51,7,14},58) and script.Parent then
            local utils = script.Parent.Parent:FindFirstChild(_0xdec({42,18,4,24,8},95))
            local vu = utils and utils:FindFirstChild(_0xdec({206,250,197,217,219,201,151,189,185,187},152))
            if vu and vu:IsA(_0xdec({189,152,154,112,96,118,73,66,90,70,70,73},240)) then VectorUtil = require(vu) end
            local vs = script.Parent:FindFirstChild(_0xdec({112,72,92,82,33,37,53,4,59,23,26,26,25,228},38))
            if vs and vs:IsA(_0xdec({247,174,172,186,186,184,183,136,128,144,112,115},186)) then VehicleService = require(vs) end
        end
    end)
    local function extractVector3(item)
        if VectorUtil and VectorUtil.extractVector3 then
            local res = VectorUtil.extractVector3(item)
            if res then return res end
        end
        if typeof(item) == _0xdec({73,67,78,64,84,48,122},31) then return item end
        if typeof(item) == _0xdec({102,106,65,91,44,45},37) then return item.Position end
        if typeof(item) == _0xdec({53,237,249,229,249,241,197,200},124) and item:IsA(_0xdec({1,43,34,61,15,7,31,0},67)) then return item.Position end
        if typeof(item) == _0xdec({77,33,37,34,48},57) then
            local px = item.x or item.X
            local pz = item.y or item.Y
            local py = item.z or item.Z
            if type(px) == _0xdec({46,50,35,55,57,17},64) and type(py) == _0xdec({40,56,57,57,7,27},70) and type(pz) == _0xdec({21,247,228,242,242,236},123) then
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
                local NavigationFolder = ReplicatedStorage:WaitForChild(_0xdec({99,92,82,42,39,48,40},46)):WaitForChild(_0xdec({202,234,228,240,199,198,218,220,211,173},132))
                local lpc = NavigationFolder:FindFirstChild(_0xdec({20,62,8,8,36,26,246,225,211,251,247,192,194,199},88))
                if lpc then fn = require(lpc).FindLanePath end
                if not fn then
                    local fp = NavigationFolder:FindFirstChild(_0xdec({16,52,10,15,34,24,244,239},86))
                    if fp then
                        local req = require(fp)
                        fn = (type(req) == _0xdec({81,77,81,86,36},37) and req.findPath) or (type(req) == _0xdec({90,54,36,50,44,54,9,3},60) and req)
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
            if type(result) == _0xdec({16,10,16,21,229},100) then
                if type(result.points) == _0xdec({255,243,251,204,194},139) then listToParse = result.points
                elseif type(result.path) == _0xdec({61,49,53,50,0},73) then listToParse = result.path
                elseif type(result.waypoints) == _0xdec({198,216,162,171,171},178) then listToParse = result.waypoints
                elseif type(result.nodes) == _0xdec({45,1,5,2,16},89) then listToParse = result.nodes end
            end
            if type(listToParse) == _0xdec({99,127,71,64,86},23) then
                for k, node in pairs(listToParse) do
                    if type(k) == _0xdec({54,42,11,15,17,9},88) then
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
    [_0xdec({28,4,30,171,234,246,248,208,211,203,199,207,236,156,180,176,182,133,129,145,168,103,123,102,126,125,64,2,95,79,32,61},111)] = function()
    local Players = game:GetService(_0xdec({6,49,5,18,23,11,243},86))
    local ReplicatedStorage = game:GetService(_0xdec({214,238,226,245,201,196,207,193,217,167,153,165,183,173,135,138,145},132))
    local GameState = nil
    pcall(function()
        if typeof(script) == _0xdec({80,78,84,90,84,82,32,47},25) and script.Parent then
            local gs = script.Parent:FindFirstChild(_0xdec({128,175,184,185,176,158,144,140,154},199))
            if gs and gs:IsA(_0xdec({2,57,57,17,7,23,42,227,245,231,229,232},79)) then
                GameState = require(gs)
            end
        end
    end)
    local VehicleService = {}
    function VehicleService.getPrimaryPart(model)
        if not model then return nil end
        return model.PrimaryPart or model:FindFirstChildWhichIsA(_0xdec({30,2,25,20,40,30,244,249},92))
    end
    function VehicleService.getBottomOffset(model)
        if not model then return 1.2 end
        local primary = VehicleService.getPrimaryPart(model)
        if not primary then return 1.2 end
        local lowestY = math.huge
        for _, p in ipairs(model:GetDescendants()) do
            if p:IsA(_0xdec({79,117,104,71,121,81,69,74},13)) then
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
            carMaxSpeed = tonumber(model:GetAttribute(_0xdec({192,213,195,145,185,181,178,186},173)) or model:GetAttribute(_0xdec({227,212,196,144,186,180,189,187},174))) or 351
        end
        local selectedMode = mode or _0xdec({197,239,249,253,205,201,212,220,159,238,248,225,254,194,164,145,143,215},135)
        if selectedMode == _0xdec({240,223,172,234,249,235,234,195,205,185,154,122,32},181) then
            return math.floor(carMaxSpeed * 0.35)
        elseif selectedMode == _0xdec({250,222,170,172,186,184,135,141,208,223,203,48,41,51,87,64,80,6},184) then
            return math.floor(carMaxSpeed * 0.55)
        elseif selectedMode == _0xdec({185,129,151,141,114,45,60,35,18,12,16,122,95,61,101},234) then
            return math.floor(carMaxSpeed * 0.80)
        elseif selectedMode == _0xdec({122,98,105,69,71,35,20,4,163,217,225,253,250,194},75) then
            return carMaxSpeed
        elseif selectedMode == _0xdec({220,211,222,192,212,175,233,156,190,179,140,152},159) then
            return math.min(customLimit or 85, carMaxSpeed)
        end
        return math.floor(carMaxSpeed * 0.55)
    end
    function VehicleService.setCollision(model, canCollide)
        if not model then return end
        for _, part in ipairs(model:GetDescendants()) do
            if part:IsA(_0xdec({230,202,193,220,144,166,188,161},164)) then
                part.CanCollide = canCollide
            end
        end
    end
    function VehicleService.enterVehicle(gameStateOverride)
        local gs = gameStateOverride or GameState
        local vehiclesFolder = ReplicatedStorage:FindFirstChild(_0xdec({127,85,95,87,38,32,54,41},41))
        if not vehiclesFolder then return false end
        local getNearestSpot = vehiclesFolder:FindFirstChild(_0xdec({50,25,247,196,244,249,237,195,222,192,232,178,166,164},117))
        local enterRemote = vehiclesFolder:FindFirstChild(_0xdec({134,164,165,189,173,176,136,156,146,97,101,117,82,104,64,66,71},195))
        local carId = gs and gs.valueOf and gs.valueOf(_0xdec({10,17,5,55,225},105), nil)
        if getNearestSpot and carId then pcall(function() getNearestSpot:InvokeServer(carId) end) end
        task.wait(0.3)
        if enterRemote then pcall(function() enterRemote:InvokeServer() end) end
        task.wait(0.2)
        return (gs and gs.getVehicle and gs.getVehicle() or nil) ~= nil
    end
    return VehicleService
    end,
    [_0xdec({18,26,12,89,14,225,249,228,240,195,194,221,154,255,182,185,165,183,178,131,159,167,158,112,127,121,116,123,11,64,70,91,52},97)] = function()
    local Workspace = game:GetService(_0xdec({128,177,151,135,128,138,96,107,106},215))
    local GameState = nil
    local Logger = nil
    pcall(function()
        if typeof(script) == _0xdec({34,28,10,244,230,224,246,249},107) and script.Parent then
            local adapters = script.Parent.Parent:FindFirstChild(_0xdec({128,140,142,134,137,97,121,97},225))
            local gs = adapters and adapters:FindFirstChild(_0xdec({220,195,196,213,228,202,164,184,182},155))
            if gs and gs:IsA(_0xdec({137,164,182,172,140,130,189,150,142,106,122,101},196)) then GameState = require(gs) end
            local utils = script.Parent.Parent:FindFirstChild(_0xdec({105,87,67,93,75},28))
            local log = utils and utils:FindFirstChild(_0xdec({165,159,144,153,96,126},233))
            if log and log:IsA(_0xdec({163,154,152,118,102,116,75,124,84,68,68,79},238)) then Logger = require(log) end
        end
    end)
    local Dependencies = {
        GameState = GameState,
        Logger = Logger,
    }
    local LOG_FILE = _0xdec({60,46,46,52,6,4,1,10,223,228,251,230,232,204,199,212,202,204,232,161,187,188},72)
    local function isMilitaryBaseZone(pos, customerType, establishmentId)
        if establishmentId then
            local estLower = tostring(establishmentId):lower()
            if estLower:find(_0xdec({175,188,174,133,133,131,155,154},206)) or estLower:find(_0xdec({226,255,241,205,223,211,203,185},143)) or estLower:find(_0xdec({3,27,29,14},98)) then
                return true
            end
        end
        if customerType then
            local cLower = tostring(customerType):lower()
            if cLower:find(_0xdec({184,189,181,132,142,139,135},203)) or cLower:find(_0xdec({227,232,226,250,242,198,198},128)) then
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
        if type(deps) == _0xdec({228,246,252,201,201},144) then
            if deps.GameState then Dependencies.GameState = deps.GameState end
            if deps.Logger then Dependencies.Logger = deps.Logger end
        end
        local log = Dependencies.Logger
        if log and log.log then
            log.log(_0xdec({110,65,72,54,38,61,50,44,44,2,26,14},45), _0xdec({142,161,168,150,134,157,146,140,86,105,97,108,72,75,74,22,84,42,34,38,48,1,11,7,15,25,231,170,226,237,252,197,200,199,200,164,188,188,187,167},205), _0xdec({15,246,233,242,253,236,213},124))
        end
    end
    function CustomerService.evaluateCandidate(item, root, options)
        if not root or not item or not item:IsA(_0xdec({15,53,40,7,57,17,5,10},77)) then return nil end
        options = options or {}
        local gs = options.GameState or Dependencies.GameState
        local ignoredMap = options.ignoredCustomers or {}
        if ignoredMap[item] and (os.clock() - ignoredMap[item] < 15) then
            return nil
        end
        local destValue = item:FindFirstChild(_0xdec({18,24,247,255,251,247,193,211,199,218,210},118))
        if not destValue or not destValue:IsA(_0xdec({28,32,31,21,22,231,223,241,251,235,192},95)) then
            return nil
        end
        local isTaken = item:GetAttribute(_0xdec({159,179,178,133,137},203)) or item:GetAttribute(_0xdec({215,203,255,214,200,183,161,172,179},158))
        if isTaken then
            return nil
        end
        local missionType = tostring(item:GetAttribute(_0xdec({208,205,216,193,208,175,169,154,172,172,134},157)) or ""):lower()
        local customerType = tostring(item:GetAttribute(_0xdec({154,172,172,134},206)) or ""):lower()
        local estId = item:GetAttribute(_0xdec({228,194,221,193,213,173,171,165,177,176,136,168,135,143,99,107,124,126,109,77,65,86,84,53,1,43},160))
        local itemPos = item.Position
        if options.blockMilitaryBase ~= false then
            if isMilitaryBaseZone(itemPos, customerType, estId) then
                return nil
            end
            if destValue.Value and isMilitaryBaseZone(destValue.Value.Position, nil, estId) then
                return nil
            end
        end
        local isCrime = (missionType == _0xdec({241,236,250,239,199,205},134) or customerType == _0xdec({189,176,182,171,131,137},202) or customerType == _0xdec({233,227,241,242,207,195,213,215},138) or customerType == _0xdec({19,3,16,30,240,235,255,228,237},102) or customerType == _0xdec({194,218,172,173,177,187},180) or customerType == _0xdec({108,74,78,81,95,51},30))
        if not options.crimeAllowed and isCrime then
            return nil
        end
        local availableSeats = (gs and gs.getVehicleSeats and gs.getVehicleSeats()) or 4
        local groupSize = tonumber(item:GetAttribute(_0xdec({236,192,214,181,183,157,188,166,134},171)) or item:GetAttribute(_0xdec({36,27,228,248,224},119))) or 1
        if groupSize > availableSeats then
            return nil
        end
        local rating = tonumber(item:GetAttribute(_0xdec({229,223,177,165,189,189},183)) or item:GetAttribute(_0xdec({122,68,86,76,54},41))) or 1.0
        local playerRating = 999
        if gs then
            if gs.getVehicleRating then
                playerRating = tonumber(gs.getVehicleRating()) or 999
            elseif gs.valueOf then
                playerRating = tonumber(gs.valueOf(_0xdec({223,213,223,215,166,160,182,136,128,156,134,152,154},169), 999)) or 999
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
        local mode = options.customerMode or _0xdec({86,118,109,81,73,64,78,97,28,61,63,45},16)
        if mode == _0xdec({149,135,136,130,146,141,113,44,67,115,66,67,90,70},219) then
            score = pickupDistance
        elseif mode == _0xdec({105,87,74,52,103,28,52,40,10,4,22},43) then
            score = pickupDistance - (rating * 450)
        elseif mode == _0xdec({3,58,63,9,0,22,9,245,168,200,228,242,209,219},80) then
            score = (groupSize * 100000) + pickupDistance
        elseif mode == _0xdec({166,134,157,129,153,112,126,49,76,109,79,93},224) then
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
            customerType = tostring(item:GetAttribute(_0xdec({222,232,232,250},138)) or _0xdec({45,58,50},99)),
            distance = pickupDistance,
        }
    end
    function CustomerService.scanForCustomer(root, options)
        options = options or {}
        local gs = options.GameState or Dependencies.GameState
        local log = options.Logger or Dependencies.Logger
        local folders = {}
        local fNew = Workspace:FindFirstChild(_0xdec({162,150,141,66,125,124,98,114,73,78,64,74},236))
        if fNew then table.insert(folders, fNew) end
        local fCust = Workspace:FindFirstChild(_0xdec({28,19,30,0,20,239,236,226,228},95))
        if fCust then table.insert(folders, fCust) end
        if #folders == 0 then
            if log then log.log(_0xdec({209,234,241,249,219,215,222,220,200},130), _0xdec({38,25,0,14,238,229,234,228,189,194,196,222,221,165,181,189,245,244,173,143,134,187,138,117,121,123,118,71,91,67,24,125,48,63,39,53,12,13,29,5,84,164,229,253,237,128,193,193,192,210,167,234,184,182,255,177,130,134,144,113,121,113,116,123,4},101), _0xdec({87,75,50,40,60},50)) end
            return nil
        end
        local preferredRadius = options.maxSearchRadius or 3000
        local best = nil
        local currentCarRating = 0
        if gs then
            if gs.getVehicleRating then currentCarRating = tonumber(gs.getVehicleRating()) or 0
            elseif gs.valueOf then currentCarRating = tonumber(gs.valueOf(_0xdec({109,71,65,89,84,82,32,30,50,46,8,6,8},27), 0)) or 0 end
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
                if desc:IsA(_0xdec({114,86,77,32,28,50,40,21},48)) and desc:FindFirstChild(_0xdec({131,139,134,136,106,100,112,108,118,73,67},231)) then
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
                    if desc:IsA(_0xdec({55,29,240,239,193,249,237,210},117)) and desc:FindFirstChild(_0xdec({60,58,21,25,29,21,227,253,249,248,240},88)) then
                        local candidate = CustomerService.evaluateCandidate(desc, root, candidateOpts)
                        if candidate and (best == nil or candidate.score < best.score) then
                            best = candidate
                        end
                    end
                end
            end
        end
        if best then
            local auditLine = string.format(_0xdec({206,185,208,247,145,72,32,73,75,244,152,170,166,163,178,176,37,91,90,84,111,109,125,12,29,31,110,33,4,64,3,7,6,8,185,170,180,182,175,192,141,199,207,183,173,163,247,162,197,158,146,142,104,102,104,44,61,1,5,3,95,162,223,203,117,32,67,25,20,25,11,245,183,180,190,198,137,204,151,202,183,165,163,224,193,205,193,198,155,36,120,102,108,68,84,14,73,28,38,57,37,98,127,67,30,84,7,162,250,243,248,236,192,150,147,159,239,249,169,246,245,129,157,147,149,58,39,43,113,53,41},149),
                os.date(_0xdec({65,51},100)), tostring(best.customerType):upper(), best.distance, best.rating, best.groupSize, best.tripDistance or 0, tostring(best.establishmentId or _0xdec({234,228,252,252},132)), best.score, evaluatedCount)
            pcall(function()
                if typeof(appendfile) == _0xdec({73,67,83,39,63,59,54,14},47) then appendfile(LOG_FILE, auditLine) end
            end)
            if log then
                local crimeTag = best.isCrime and _0xdec({75,41,58,210,206,195,208,193},107) or ""
                log.log(_0xdec({48,10,0,30,229,243},100), string.format(_0xdec({9,57,40,10,15,82,26,245,244,250,250,241,198,216,145,227,154,181,144,241,168,194,149,208,179,151,118,120,114,116,66,77,21,22,24,106,123,52,121,19,19,27,17,15,163,246,177,202,254,210,196,218,220,248,233,245,249,239,131,14,107,127,33,116,47,66,124,86,76,87,77,122,103,21,112,47,62},79),
                    tostring(best.customerType or _0xdec({230,255,245},168)):upper(), crimeTag, best.distance, best.rating, tostring(best.establishmentId or _0xdec({227,203,198,200,170,164,176,172,182,137,131},167))), _0xdec({77,48,47,48,63,18,27},62))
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
            local isTaken = part:GetAttribute(_0xdec({44,30,237,232,250},120)) or part:GetAttribute(_0xdec({37,29,41,228,250,249,255,254,193},108))
            local isMilitary = (settings.blockMilitaryBase ~= false) and isMilitaryBaseZone(part.Position, part:GetAttribute(_0xdec({2,36,20,14},86)), part:GetAttribute(_0xdec({41,17,8,246,224,254,246,234,204,195,221,255,178,188,174,180,177,141,152,154,148,101,105,122,92,120},109)))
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
    [_0xdec({126,102,120,13,90,85,69,72,44,47,54,41,78,35,10,15,46,225,249,228,240,195,194,128,217,201,162,191},13)] = function()
    local HttpService = game:GetService(_0xdec({154,173,148,151,189,144,142,117,99,114,125},210))
    local KEY_FILE = _0xdec({206,192,208,198,244,210,183,184,153,188,153,201,154,141,136},154)
    local WORKINK_LINK = _0xdec({181,144,159,130,138,58,40,33,98,115,81,65,31,81,81,45,98,102,41,84,36,95,28,27,252,161,224,227,210,220,202,219},221)
    local API_ENDPOINT = _0xdec({167,162,169,148,152,200,214,47,112,97,103,119,13,67,95,83,16,25,44,36,50,77,31,66,88,10,234,231,246,244,142,193,220,224,220,168,162,182,246},207)
    local fSetClipboard = function(text)
        local fn = setclipboard or toclipboard or set_clipboard or (Clipboard and Clipboard.set) or (syn and syn.write_clipboard)
        if typeof(fn) == _0xdec({82,78,44,42,36,62,49,11},52) then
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
            KeyService.onMessage(_0xdec({71,114,64,77,64,95,97,45,33,34,56,22,75,19,89,246,230,226,252,248,131,193,212,193,159,178,162,191,190,140,199},23))
            return false
        end
        token = tostring(token):gsub(_0xdec({63,82,3},26), "")
        if not fRequest then
            KeyService.onMessage(_0xdec({197,192,207,242,137,194,210,207,176,169,160,174,146,200,142,132,152,36,101,125,109,0,84,91,69,76,44,56,37,61,59,70,4,26,91,251,230,229,229,190,192,212,214,217,180,188,160,164,243},141))
            return false
        end
        local url = API_ENDPOINT .. token
        local ok, response = pcall(function()
            return fRequest({
                Url = url,
                Method = _0xdec({73,80,72},14),
            })
        end)
        if ok and typeof(response) == _0xdec({168,130,136,157,157},220) and response.StatusCode == 200 then
            local decoded = lDecode(response.Body)
            if decoded and decoded.valid == true then
                return true, decoded
            else
                KeyService.onMessage(_0xdec({44,16,237,232,250,187,203,218,144,222,208,179,173,191,179,133,200,128,132,221,97,115,98,112,82,66,74,27},120))
                return false
            end
        else
            KeyService.onMessage(_0xdec({147,189,138,134,148,156,223,114,98,52,120,77,71,94,82,93,49,108,39,53,65,63,0,4,22,170,226,252,242,128,212,203,199,202,166,184,255},213))
            return false
        end
    end
    function KeyService.getSavedKey()
        local isFile = typeof(isfile) == _0xdec({22,2,16,230,248,250,245,207},112) and isfile
        local readFile = typeof(readfile) == _0xdec({225,251,251,255,215,195,222,214},135) and readfile
        if isFile and readFile and isFile(KEY_FILE) then
            local ok, content = pcall(readFile, KEY_FILE)
            if ok and typeof(content) == _0xdec({40,22,27,25,25,25},91) and #content > 0 then
                return content:gsub(_0xdec({61,108,13},24), "")
            end
        end
        return nil
    end
    function KeyService.saveKey(key)
        local writeFile = typeof(writefile) == _0xdec({23,13,17,229,249,253,244,204},113) and writefile
        if writeFile and key then
            pcall(writeFile, KEY_FILE, tostring(key):gsub(_0xdec({200,135,208},237), ""))
        end
    end
    function KeyService.deleteSavedKey()
        local deleteFile = typeof(delfile) == _0xdec({204,196,214,220,178,164,187,181},170) and delfile
        local isFile = typeof(isfile) == _0xdec({117,111,79,75,91,95,82,42},19) and isfile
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
    [_0xdec({161,171,131,200,157,144,142,117,99,114,125,108,9,96,91,77,39,36,53,57,42,54,9,1,12,232,235,234,184,241,209,202,199},210)] = function()
    local Players = game:GetService(_0xdec({11,14,8,9,18,12,246},91))
    local RunService = game:GetService(_0xdec({34,2,16,214,233,225,236,200,203,202},112))
    local Workspace = game:GetService(_0xdec({251,220,200,170,187,191,183,190,129},172))
    local LocalPlayer = Players.LocalPlayer
    local VehicleService = nil
    local RouteService = nil
    local Logger = nil
    pcall(function()
        if typeof(script) == _0xdec({243,175,187,187,183,179,135,142},186) and script.Parent then
            local adapters = script.Parent.Parent:FindFirstChild(_0xdec({163,173,177,167,170,128,158,128},194))
            local vs = adapters and adapters:FindFirstChild(_0xdec({132,188,136,142,141,153,153,80,111,99,110,118,69,72},210))
            if vs and vs:IsA(_0xdec({137,164,182,172,140,130,189,150,142,106,122,101},196)) then VehicleService = require(vs) end
            local rs = adapters and adapters:FindFirstChild(_0xdec({59,31,2,10,224,223,246,232,215,193,204,211},105))
            if rs and rs:IsA(_0xdec({88,115,71,95,93,93,108,37,63,61,43,22},21)) then RouteService = require(rs) end
            local utils = script.Parent.Parent:FindFirstChild(_0xdec({38,46,8,4,28},83))
            local log = utils and utils:FindFirstChild(_0xdec({147,137,138,147,158,112},223))
            if log and log:IsA(_0xdec({211,202,200,198,214,164,155,172,164,180,148,159},158)) then Logger = require(log) end
        end
    end)
    local Dependencies = {
        VehicleService = VehicleService,
        RouteService = RouteService,
        Logger = Logger,
    }
    local MovementService = {}
    function MovementService.setDependencies(deps)
        if type(deps) == _0xdec({58,52,62,15,15},78) then
            if deps.VehicleService then Dependencies.VehicleService = deps.VehicleService end
            if deps.RouteService then Dependencies.RouteService = deps.RouteService end
            if deps.Logger then Dependencies.Logger = deps.Logger end
        end
        local log = Dependencies.Logger
        if log and log.log then
            log.log(_0xdec({157,184,168,128,129,150,148,117,65,97,127,105},208), _0xdec({219,242,210,206,223,220,174,179,157,176,174,149,131,146,157,223,111,99,125,111,75,72,92,94,68,32,40,115,41,20,11,12,19,14,247,237,231,245,204,222},150), _0xdec({229,232,199,200,215,202,179},150))
        end
    end
    local function getTargetCFrame(target)
        if not target then return nil end
        if typeof(target) == _0xdec({159,179,151,159,147,151,99,98},214) then
            if target:IsA(_0xdec({98,70,93,80,108,34,56,37},32)) then
                return target.CFrame
            elseif target:IsA(_0xdec({250,209,161,169,191},183)) then
                return target:GetPivot()
            end
        elseif typeof(target) == _0xdec({241,255,178,166,163,176},178) then
            return target
        elseif typeof(target) == _0xdec({130,190,129,157,159,133,205},212) then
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
        local markers = Workspace:FindFirstChild(_0xdec({236,162,184,186,177,177,129,160,149,137,105,108,98,100},188))
        if markers then table.insert(filterList, markers) end
        local newCustomers = Workspace:FindFirstChild(_0xdec({237,207,198,251,202,181,185,187,182,135,155,131},163))
        if newCustomers then table.insert(filterList, newCustomers) end
        local customers = Workspace:FindFirstChild(_0xdec({227,210,221,193,211,174,175,163,171},160))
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
            log.log(_0xdec({198,244,215,221,213},148), string.format(_0xdec({234,208,179,185,177,251,133,140,158,146,140,100,120,118,126,27,8,10,82,29,39,35,55,58,11,23,1,28,18,247,249,177,228,191,226,196,199,207,163,167,179,178,228,197,201,221,202,103,40,124,98,104,64,88},184), #waypoints, totalDist), _0xdec({165,189,188,142},204))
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
                log.log(_0xdec({138,161,163,185,142,143,159,140},199), _0xdec({29,10,0,31,19,242,225,224,248,238,132,217,215,202,180,168,188,176,184,207,202,135,157,147,105,110,125,111,75,76,67,23,76,32,63,54,46},94), _0xdec({168,166,169,185},193))
            end
        end
        local success, completed = pcall(function()
            while isEnabledFn() and canContinueFn() and currentIndex <= #waypoints do
                if not model.Parent or not primary.Parent or not targetPart.Parent then
                    if log then log.log(_0xdec({28,55,41,3,0,17,21,246},81), _0xdec({8,2,24,22,29,11,166,226,230,187,207,198,212,210,210,229,190,182,183,142,158,138,146,221,98,121,125,116,0,112,65,71,87,48,58,48,59,58},92), _0xdec({176,175,167,178},199)) end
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
                        local methodTag = passedCheckpoint and _0xdec({212,180,172,162,164,182,138,131,135},187) or _0xdec({154,138,151,158,108,110,118},232)
                        log.log(_0xdec({151,163,166,174,132,184,157,153,154,118,110,97,106},197), string.format(_0xdec({236,222,216,167,160,162,182,137,137,154,213,217,103,37,52,124,63,86,76,71,72,39,45,112,127,123,22,69},175), currentIndex - 1, #waypoints, methodTag), _0xdec({33,33,48,50},72))
                    end
                    lastStuckCheckTime = os.clock()
                    lastStuckCheckPos = primary.Position
                    continue
                end
                if os.clock() - lastStuckCheckTime > 1.2 then
                    local movedDist = (currentPos - lastStuckCheckPos).Magnitude
                    if movedDist < 2.5 and dist > 8 then
                        if log then log.log(_0xdec({192,248,204,194,209,213,165},150), _0xdec({124,66,72,39,32,114,61,5,19,11,22,8,230,238,176,184,220,199,193,215,206,174,168,164,190,176,130,204,145,131,113,105,124,101,51,10,5},47), _0xdec({41,4,30,29},94)) end
                        primary.AssemblyLinearVelocity = Vector3.zero
                        primary.AssemblyAngularVelocity = Vector3.zero
                        local safeBackPos = currentPos - (dirFlat * 8) + Vector3.new(0, 3, 0)
                        model:PivotTo(CFrame.new(safeBackPos, safeBackPos + Vector3.new(dirFlat.X, 0, dirFlat.Z)))
                        task.wait(0.15)
                        local bypassWaypoints = rs.getBypassWaypoints(primary.Position, groundedTarget, model, vs)
                        if bypassWaypoints and #bypassWaypoints > 1 then
                            if log then log.log(_0xdec({113,75,93,85,32,38,52},39), _0xdec({158,154,154,144,139,140,38,127,123,110,86,76,16,94,80,54,41,33,46,4,12,79,31,19,240,228,178,233,193,211,198},220), _0xdec({50,12,15,31},91)) end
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
            if log then log.log(_0xdec({201,228,228,252,205,194,192,193,249,177,184,190,170},132), tostring(completed), _0xdec({246,232,211,199,221},147)) end
            return false
        end
        if completed and log then
            log.log(_0xdec({113,69,68,76,90},35), _0xdec({114,72,91,65,89,99,41,62,53,47,10,8,0,30,230,165,176,227,255,215,203,214,206,225,186,170,183,190,140,142,150},32), _0xdec({212,219,214,223,166,185,162},167))
        end
        return completed == true
    end
    return MovementService
    end,
}
local function loadModule(relPath)
    if typeof(script) == _0xdec({58,20,242,252,238,248,254,193},115) and script.Parent then
        local current = script.Parent
        for segment in string.gmatch(relPath, _0xdec({218,214,160,203,182},129)) do
            segment = segment:gsub(_0xdec({94,172,229,229,246,235,129},123), ""):gsub(_0xdec({67,67,24,14,227,173},102), "")
            current = current and current:FindFirstChild(segment)
        end
        if current and current:IsA(_0xdec({110,69,85,77,83,35,30,55,41,11,25,4},35)) then
            return require(current)
        end
    end
    local isFile = typeof(isfile) == _0xdec({234,230,244,194,220,198,217,211},140) and isfile
    local readFile = typeof(readfile) == _0xdec({242,238,204,202,196,222,209,171},148) and readfile
    local loadString = typeof(loadstring) == _0xdec({7,29,1,21,9,237,228,252},97) and loadstring
    if isFile and readFile and loadString then
        local searchPaths = {
            relPath,
            _0xdec({170,132,148,154,152,110,123,124,57},222) .. relPath,
        }
        for _, path in ipairs(searchPaths) do
            local exists = false
            pcall(function() exists = isFile(path) end)
            if exists then
                local readOk, content = pcall(readFile, path)
                if readOk and typeof(content) == _0xdec({219,219,196,212,170,172},168) and #content > 0 then
                    local fnOk, fn = pcall(loadString, content)
                    if fnOk and typeof(fn) == _0xdec({205,199,215,163,179,167,186,178},171) then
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
    error(string.format(_0xdec({210,250,203,197,213,211,158,177,163,243,182,142,137,139,214,144,107,111,103,117,69,7,9,16,79,100},148), relPath))
end
local SCRIPT_KEY = _0xdec({124,78,78,84,6,36,33,42,63,47,23,23,14,234,238,215,249,237,203,242,194,138,245,150,150,190,166},40)
local function getSharedStore()
    local ok, globals = pcall(function() return getscriptglobals() end)
    if ok and typeof(globals) == _0xdec({146,140,150,151,103},230) and globals.shared then return globals.shared end
    return _G
end
local SharedStore = getSharedStore()
local function fullyDestroy()
    if type(SharedStore[SCRIPT_KEY]) == _0xdec({17,13,17,22,228},101) then
        SharedStore[SCRIPT_KEY].running = false
    end
    local CoreGui = game:GetService(_0xdec({143,188,168,132,175,154,159},204))
    local hui = (typeof(gethui) == _0xdec({200,192,210,160,190,184,183,177},174) and gethui()) or CoreGui
    local PlayerGui = game:GetService(_0xdec({39,18,228,245,246,232,210},119)).LocalPlayer:FindFirstChild(_0xdec({99,86,32,49,42,36,26,17,2},51))
    local containers = { hui, CoreGui, PlayerGui }
    for _, container in ipairs(containers) do
        if container then
            for _, obj in ipairs(container:GetChildren()) do
                if obj:IsA(_0xdec({140,133,159,145,158,108,78,101,126},223)) and (obj.Name:find(_0xdec({254,210,195,167,161,170,186,185},172)) or obj:FindFirstChild(_0xdec({192,245,242,204},141)) or obj:FindFirstChild(_0xdec({219,250,244,197,199,216},140))) then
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
local Logger = loadModule(_0xdec({145,155,147,216,139,113,101,127,105,14,100,64,81,90,33,57,124,53,21,6,27},226))
local VectorUtil = loadModule(_0xdec({61,39,63,76,31,5,17,19,245,162,194,254,193,221,223,197,235,177,165,191,244,141,157,142,131},78))
local GameState = loadModule(_0xdec({15,241,233,190,249,251,199,221,192,222,176,186,255,144,191,136,137,160,142,96,124,106,56,113,81,74,71},124))
local VehicleService = loadModule(_0xdec({111,81,73,30,89,91,39,61,32,62,16,26,95,33,27,237,229,240,246,196,251,202,196,203,173,168,183,247,140,146,143,128},28))
local RouteService = loadModule(_0xdec({63,33,57,78,9,11,23,13,240,238,224,234,143,245,193,192,200,166,153,180,170,169,143,142,145,213,110,124,113,98},76))
local MovementService = loadModule(_0xdec({13,247,239,188,233,196,218,217,223,222,161,184,253,148,143,145,139,152,153,109,126,66,125,109,80,68,87,94,108,37,37,54,43},126))
local CustomerService = loadModule(_0xdec({63,33,57,78,27,10,4,11,237,232,247,234,143,228,219,198,200,172,167,180,170,140,131,159,130,146,97,108,62,123,107,68,89},76))
local KeyService = loadModule(_0xdec({185,163,187,240,149,136,134,141,107,106,117,100,49,110,73,74,105,36,58,57,63,62,1,69,30,12,225,242},202))
MovementService.setDependencies({
    VehicleService = VehicleService,
    RouteService = RouteService,
    Logger = Logger,
})
CustomerService.setDependencies({
    GameState = GameState,
    Logger = Logger,
})
local Players = game:GetService(_0xdec({149,160,178,163,132,154,156},197))
local ReplicatedStorage = game:GetService(_0xdec({97,95,49,36,38,53,60,16,14,22,42,244,232,252,244,251,198},51))
local RunService = game:GetService(_0xdec({45,243,227,199,254,208,223,217,212,219},127))
local VirtualInputManager = game:GetService(_0xdec({19,37,33,46,20,9,3,63,19,244,254,230,212,193,201,207,210,217,177},69))
local Workspace = game:GetService(_0xdec({253,222,202,212,181,189,181,184,135},170))
local LocalPlayer = Players.LocalPlayer
local NavigationFolder = ReplicatedStorage:WaitForChild(_0xdec({58,23,235,229,254,251,209},119)):WaitForChild(_0xdec({142,166,184,188,187,130,158,152,151,145},192))
local LanePathClientModule = NavigationFolder:FindFirstChild(_0xdec({201,237,253,255,241,201,219,222,254,168,162,183,183,148},133))
local LanePathClient = LanePathClientModule and require(LanePathClientModule)
local FindPathModule = NavigationFolder:WaitForChild(_0xdec({34,2,28,29,208,230,250,253},100))
local FindPathTable = require(FindPathModule)
local rawFindPath = nil
if LanePathClient and type(LanePathClient.FindLanePath) == _0xdec({225,251,251,255,215,195,222,214},135) then
    rawFindPath = LanePathClient.FindLanePath
    Logger.log(_0xdec({59,29,245,195,255,241,235},117), _0xdec({136,170,188,188,176,134,154,157,191,111,99,116,118,107,6,78,91,85,44,44,51,35,59,1,76,0,15,226,235,234,229,238,194,222,222,213,185},196), _0xdec({2,13,28,229,232,231,232},113))
elseif type(FindPathTable) == _0xdec({36,54,60,9,9},80) and type(FindPathTable.findPath) == _0xdec({19,9,237,233,229,241,240,200},117) then
    rawFindPath = FindPathTable.findPath
    Logger.log(_0xdec({38,14,0,52,234,226,230},104), _0xdec({214,254,240,193,252,210,206,169,156,174,180,177,129,197,148,144,110,99,94,116,104,75,10,82,87,81,40,40,55,47,7,13,80,95,24,228,224,255,248,192,203,196,159},144), _0xdec({152,135,154,99,98,125,102},235))
elseif type(FindPathTable) == _0xdec({67,89,93,89,53,33,32,56},37) then
    rawFindPath = FindPathTable
    Logger.log(_0xdec({161,151,139,77,101,123,109},239), _0xdec({229,195,223,220,239,167,185,188,143,131,139,156,146,222,102,99,125,116,68,75,91,83,89,100,99,52,56,12,11,12,20,31,232,163},163), _0xdec({8,247,234,243,242,237,214},123))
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
    customerMode = _0xdec({198,230,253,225,249,208,222,145,236,205,175,189},128),
    speedMode = _0xdec({211,249,243,199,195,215,222,166,233,248,226,235,192,204,190,155,121,33},145),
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
    Logger.log(_0xdec({152,171,170,148,130,131},203), _0xdec({228,221,183,165,163,174,193,142,154,154,145,125,43,103,119,76,72,79,81,89,39,106,55,42,48,11,77,25,30,239,230,226,238},183), _0xdec({28,19,11,238},107))
end
local function updateStats()
    pcall(function()
        if State.statLabels.pickups and type(State.statLabels.pickups.Set) == _0xdec({143,133,153,157,113,101,124,116},233) then
            pcall(function() State.statLabels.pickups:Set(_0xdec({113,65,76,93,72,52,56,104,121},33) .. tostring(State.stats.pickups)) end)
        end
        if State.statLabels.deliveries and type(State.statLabels.deliveries.Set) == _0xdec({109,103,119,67,83,71,90,82},11) then
            pcall(function() State.statLabels.deliveries:Set(_0xdec({207,247,245,201,209,203,199,213,166,185,235,248},139) .. tostring(State.stats.deliveries)) end)
        end
        if State.statLabels.errors and type(State.statLabels.errors.Set) == _0xdec({222,202,168,174,160,178,141,135},184) then
            pcall(function() State.statLabels.errors:Set(_0xdec({249,177,184,190,170,172,220,205},188) .. tostring(State.stats.errors)) end)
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
    Logger.log(_0xdec({178,128,147,156,139,117},226), _0xdec({128,184,191,164,178,133,136,154,144,110,96,46,118,105,80,94,94,85,90,52,99,122,117},193), _0xdec({202,196,215,215},163))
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
    if prompt and typeof(fireproximityprompt) == _0xdec({9,3,19,231,255,251,246,206},111) then
        pcall(function() fireproximityprompt(prompt) end)
    end
    local t0 = os.clock()
    repeat 
        task.wait(0.1)
        prompt = GameState.findCustomerPrompt(customer.part)
        if prompt and typeof(fireproximityprompt) == _0xdec({81,75,43,47,39,51,14,6},55) and not GameState.isInMission() then
            pcall(function() fireproximityprompt(prompt) end)
        end
    until GameState.isInMission() or (os.clock() - t0 > 2.2)
    State.isPickingUp = false
    State.cachedCustomer = nil
    State.lastCustomerScan = 0
    if GameState.isInMission() then
        State.stats.pickups = State.stats.pickups + 1
        updateStats()
        Logger.log(_0xdec({245,197,208,209,180,184},165), _0xdec({44,226,249,226,253,241,193,200,198,155,160,166,177,165,186,128,136,211,140,100,96,102,117,113,65,10},124), _0xdec({164,171,134,143,150,137,114},215))
        return true
    else
        local part = customer.part
        State.failedPickups[part] = (State.failedPickups[part] or 0) + 1
        if State.failedPickups[part] >= 2 then
            State.ignoredCustomers[part] = os.clock()
            Logger.log(_0xdec({201,201,196,197,192,204},153), _0xdec({45,58,50,88,27,239,233,180,245,205,221,144,197,219,182,188,188,180,133,198,207,165,150,109,123,98,112,78,64,14,86,73,48,62,62,53,58,20,67,90,85},99), _0xdec({245,232,226,249},130))
        end
    end
    return false
end
local function finishDestination(model, destination)
    Logger.log(_0xdec({103,79,93,81,73,35,63,45},35), _0xdec({248,176,183,188,186,189,128,130,152,150,152,38,105,113,104,86,64,94,86,74,44,35,61,116,79,70},185), _0xdec({83,47,46,32},58))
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
        Logger.log(_0xdec({122,32,32,58,44,4,26,22},62), _0xdec({229,195,220,218,180,237,183,180,143,153,156,146,138,96,104,51,105,84,75,76,83,78,55,45,39,53,12,30,79},170), _0xdec({224,239,194,203,202,197,206},147))
    else
        Logger.log(_0xdec({24,6,6,24,14,26,244,244},92), _0xdec({163,129,158,100,122,47,114,120,72,66,68,92,50,62,110,33,53,14,15,30,13,11},236), _0xdec({163,186,144,135},212))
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
local Rayfield = loadstring(game:HttpGet(_0xdec({62,41,16,27,1,67,175,168,253,252,238,202,223,194,150,210,163,163,161,244,144,136,137,145,151,96,96,119},86)))()
local function initMainHub()
    local Window = Rayfield:CreateWindow({
        Name = _0xdec({243,207,205,213,227,136,190,171,172,198,145,212,179,123,107,98,126,122,5,106,82,72,44},167),
        LoadingTitle = _0xdec({26,52,36,10,74,51,23,12,245,173,220,238,192},78),
        LoadingSubtitle = _0xdec({84,68,100,24,51,45,15},54),
        ConfigurationSaving = { Enabled = false },
        KeySystem = false,
    })
    local FarmTab = Window:CreateTab(_0xdec({35,13,1,23},101), 4483362458)
    local TuningTab = Window:CreateTab(_0xdec({193,252,212,211,199,219,219,176},146), 4483362458)
    local StatsTab = Window:CreateTab(_0xdec({49,29,17,3,13},98), 4483362458)
    FarmTab:CreateToggle({
        Name = _0xdec({133,190,166,182,192,161,143,135,145},196),
        CurrentValue = false,
        Flag = _0xdec({230,219,193,211,128,191,162,172,176,139,136,134,136},167),
        Callback = function(value)
            Settings.enabled = value
            State.cachedCustomer = nil
            releaseArrivalKey()
            Logger.log(_0xdec({68,103,86,88,86,87},23), value and _0xdec({237,198,206,174,232,169,183,175,137,203,151,151,97,101,98,112,120},172) or _0xdec({162,159,133,151,223,96,108,102,118,2,77,89,68,95,39,32,54,62},227), _0xdec({76,66,85,85},37))
        end,
    })
    FarmTab:CreateToggle({
        Name = _0xdec({41,3,26,18,243,171,209,235,201,202,203,149,147,227,157,176,182,171,131,137,212,180,112,109,117,101,109},104),
        CurrentValue = false,
        Flag = _0xdec({198,254,250,247,196,233,195,218,210,179,174,182},133),
        Callback = function(value)
            Settings.crimeAllowed = value
            State.cachedCustomer = nil
            State.lastCustomerScan = 0
        end,
    })
    FarmTab:CreateToggle({
        Name = _0xdec({85,114,74,79,88,26,12,33,35,63,41,5,25,11,89,194,230,253,240,188,139,235,223,204,214,235,142,188,190,131,157,217},23),
        CurrentValue = true,
        Flag = _0xdec({103,64,92,89,42,5,38,58,52,16,10,0,0,194,230,253,240},37),
        Callback = function(value)
            Settings.blockMilitaryBase = value
            State.cachedCustomer = nil
            State.lastCustomerScan = 0
        end,
    })
    FarmTab:CreateDropdown({
        Name = _0xdec({244,203,182,184,188,183,132,154,207,166,143,109,100,96,112,84,94},183),
        Options = { _0xdec({109,83,74,52,34,61,33,124,55,24,24,8},43), _0xdec({120,88,37,57,55,42,20,71,62,28,31,232,255,225},54), _0xdec({247,217,176,190,241,138,190,146,132,154,156},181), _0xdec({116,67,84,80,47,47,34,44,127,33,31,27,14,242},39) },
        CurrentOption = _0xdec({43,21,8,246,236,227,227,190,241,222,218,202},109),
        Flag = _0xdec({4,59,38,40,12,7,20,10,47,244,228,251,233,203,221,201},71),
        Callback = function(value)
            Settings.customerMode = type(value) == _0xdec({145,141,145,150,100},229) and value[1] or value
            State.cachedCustomer = nil
            State.lastCustomerScan = 0
        end,
    })
    TuningTab:CreateSlider({
        Name = _0xdec({81,66,82,17,107,90,39,63,55,51,66,59,17,19,23,240,255},28),
        Range = {500, 10000},
        Increment = 250,
        Suffix = _0xdec({54,56,38,62,18},69),
        CurrentValue = Settings.maxSearchRadius,
        Flag = _0xdec({112,37,51,1,60,1,21,13,29,46,226,238,248,237,236,245,193,221,223,167,187},61),
        Callback = function(Value)
            Settings.maxSearchRadius = Value
        end,
    })
    TuningTab:CreateDropdown({
        Name = _0xdec({206,245,233,130,250,192,210,219,161,236,158,181,133,141},141),
        Options = { 
            _0xdec({88,71,68,18,17,115,114,107,117,17,2,18,88},29), 
            _0xdec({85,127,73,77,93,89,36,44,111,126,104,81,78,82,52,225,255,167},23), 
            _0xdec({223,227,245,211,220,143,158,133,244,238,242,148,129,159,199},140), 
            _0xdec({130,138,241,237,239,155,188,156,203,161,137,101,98,106},179), 
            _0xdec({17,44,19,19,1,24,92,207,227,252,241,235},82) 
        },
        CurrentOption = _0xdec({243,217,211,167,163,183,190,134,201,216,194,203,32,44,94,123,89,1},177),
        Flag = _0xdec({143,178,168,178,152,138,147,153,73,100,118,124},204),
        Callback = function(value)
            Settings.speedMode = type(value) == _0xdec({233,197,201,222,220},157) and value[1] or value
        end,
    })
    TuningTab:CreateButton({
        Name = _0xdec({109,93,75,35,34,110,6,40,12,26,81,94,95,194,232,231,239,208,198,201,151,235,140},43),
        Callback = function() 
            State.shutdown() 
        end,
    })
    State.statLabels.pickups = StatsTab:CreateLabel(_0xdec({56,6,21,22,241,251,225,163,128,151},104))
    State.statLabels.deliveries = StatsTab:CreateLabel(_0xdec({150,188,140,142,152,144,142,106,111,98,34,63,22},210))
    State.statLabels.errors = StatsTab:CreateLabel(_0xdec({222,208,219,223,197,205,255,236,227},155))
    updateStats()
    Logger.log(_0xdec({39,2,241,253,245,250},116), _0xdec({216,241,235,201,215,218,149,206,166,171,181,161},139), _0xdec({209,220,211,212,219,182,191},162))
    task.spawn(function()
        while State.running do
            if Settings.enabled then
                local ok, err = pcall(farmStep)
                if not ok then
                    State.stats.errors = State.stats.errors + 1
                    updateStats()
                    Logger.log(_0xdec({57,8,11,11,227,224},106), tostring(err), _0xdec({191,147,154,128,132},218))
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
    Logger.log(_0xdec({111,78,75,106,57,52,58,48,49},36), _0xdec({255,222,187,233,166,178,172,140,138,154,159,101,40,105,100,114,73,11,65,77,47,53,47,50,57,66},180), _0xdec({169,148,139,140,147,142,119},218))
    initMainHub()
else
    local KeyWindow = Rayfield:CreateWindow({
        Name = _0xdec({144,170,170,176,192,165,129,134,143,35,118,49,83,122,95,13,98,94,48,32,54,62,61,4,24,26,21,239},196),
        LoadingTitle = _0xdec({142,169,170,250,178,145,156,130,152,105},197),
        LoadingSubtitle = _0xdec({54,7,29,29,83,237,229,249,185,225,196,205,208,207,176},97),
        ConfigurationSaving = { Enabled = false },
        KeySystem = false,
    })
    local KeyTab = KeyWindow:CreateTab(_0xdec({158,185,154,202,162,129,140,114,104,121},213), 4483362458)
    local enteredKey = ""
    task.spawn(function()
        local success, link = KeyService.copyLink()
        if success then
            Rayfield:Notify({
                Title = _0xdec({54,225,242,178,202,217,212,218,208,209},125),
                Content = _0xdec({69,118,82,76,0,92,82,40,106,58,61,38,70,1,29,21,233,169,243,248,238,204,201,215,154,181,167,239,181,177,141,155,144,150,97,117,106,52},18),
                Duration = 6,
                Image = 4483362458,
            })
        end
    end)
    KeyTab:CreateSection(_0xdec({111,86,95,38,57,34,120,20,3,20,84,45,231,251,249,241,247,198,205,199,211,174,166},46))
    KeyTab:CreateParagraph({
        Title = _0xdec({36,21,243,227,161,255,243,207,139,228,220,178,174,168,188,191,130,158,152,151,145},115),
        Content = _0xdec({138,236,233,132,191,187,197,135,150,131,33,100,102,120,118,4,67,83,74,96,37,43,48,50,67,11,4,12,16,235,236,224,242,193,200,220,219,199,229,175,188,170,136,141,139,214,137,107,43,107,118,85,85,14,86,80,42,58,51,55,62,20,9,85,113,176,167,176,216,238,192,194,147,211,181,232,166,184,253,157,132,135,139,32,101,124,122,107,80,79,67,24,23,5,57,38,55,73,63,89,87,31,235,232,179,249,206,197,223,218,216,176,174,242,173,136,130,206,150,148,102,105,122,104,112,79,67,64,21,72,122,126,119,14,4,31,7,31,161,252,231,243,189,195,206,220,220,178,166,186,176,184,195,158,158,147,154,104,45,125,117,2,93,88,82,30,44,34,35,47,21,72,13,25,5,164,233,247,245,207,208,128},187)
    })
    KeyTab:CreateButton({
        Name = _0xdec({155,237,234,11,167,205,250,236,218,138,250,221,198,230,129,189,181,137,201,216,160,145,119,103,61,115,79,67,6},107),
        Callback = function()
            local success, link = KeyService.copyLink()
            if success then
                Rayfield:Notify({
                    Title = _0xdec({68,115,100,4,120,75,74,52,34,35},15),
                    Content = _0xdec({110,64,94,92,30,54,57,48,57,4,27,28,16,8,232,231,235,185,195,200,222,220,217,167,234,165,183,255,133,129,157,139,96,102,113,101,122,4},34),
                    Duration = 4,
                    Image = 4483362458,
                })
            else
                Rayfield:Notify({
                    Title = _0xdec({59,16,232,227,241,248,214,192,223,217,158,128,190,161,181,147},120),
                    Content = tostring(link),
                    Duration = 4,
                    Image = 4483362458,
                })
            end
        end,
    })
    KeyTab:CreateInput({
        Name = _0xdec({215,247,212,194,220,149,232,172,161,180,182,255,201,205,191,158,123},146),
        PlaceholderText = _0xdec({229,221,176,190,180,248,166,137,152,134,219,85,102,98,124,48,76,66,88,26,53,39,36,51,51,68,3,23,11,229,169,160,187},181),
        RemoveTextAfterFocusLost = false,
        Callback = function(Text)
            enteredKey = Text
        end,
    })
    KeyTab:CreateButton({
        Name = _0xdec({87,49,33,45,227,156,180,170,182,128,148,212,221,34,76,126,99,123,87},167),
        Callback = function()
            if #enteredKey == 0 then
                Rayfield:Notify({
                    Title = _0xdec({119,38,51,113,11,38,21,25,17,22},60),
                    Content = _0xdec({28,63,63,0,27,10,86,24,234,255,247,235,128,198,142,222,217,186,234,165,183,180,131,131,213},76),
                    Duration = 3,
                    Image = 4483362458,
                })
                return
            end
            Rayfield:Notify({
                Title = _0xdec({21,0,21,83,41,248,251,251,243,240},94),
                Content = _0xdec({190,138,132,148,98,114,123,119,71,7,90,90,87,38,36,113,47,54,18,5,84,44,237,251,251,185,247,203,199,157,148,239},232),
                Duration = 2,
                Image = 4483362458,
            })
            local valid = KeyService.verifyKey(enteredKey)
            if valid then
                KeyService.saveKey(enteredKey)
                Rayfield:Notify({
                    Title = _0xdec({10,21,4,13,16,15,240,171},89),
                    Content = _0xdec({240,196,217,220,174,231,184,176,174,138,140,152,157,155,39,45,88,122,87,71,83,95,87,43,43,115,14,0,16,6,86,63,235,248,225,185,232,210,204,155,146,237},164),
                    Duration = 3,
                    Image = 4483362458,
                })
                task.wait(1)
                fullyDestroy()
                task.wait(0.2)
                initMainHub()
            else
                Rayfield:Notify({
                    Title = _0xdec({135,187,170,130,134,152,156,223,82,98,127,126,76},206),
                    Content = _0xdec({196,248,245,192,194,147,211,178,232,166,184,171,133,135,155,157,32,104,124,53,121,91,90,88,74,90,34,99,116,11,14,12,17,4,27,165,248,225,227,129,201,200,215,212,170,229},144),
                    Duration = 4,
                    Image = 4483362458,
                })
            end
        end,
    })
end
end)(...)
