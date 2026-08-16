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
    [_0xdec({85,95,87,20,55,61,57,59,45,74,32,28,29,230,237,253,184,241,209,202,199},38)] = function()
    local Logger = {
        enabled = false 
    }
    function Logger.log(tag, message, level)
        if not Logger.enabled then return end
        local tagText = tostring(tag or _0xdec({224,195,178,188,170,187},179))
        local levelName = tostring(level or _0xdec({250,244,199,199},147))
        local icons = {
            info = _0xdec({136,245,193,144,62,2},106),
            success = _0xdec({252,185,169},30),
            warn = _0xdec({213,164,229,163,235,213},55),
            error = _0xdec({142,238,246},108)
        }
        local icon = icons[levelName] or _0xdec({125,34,20,91,3,77},159)
        print(string.format(_0xdec({62,73,0,39,161,173,252,182,184,215},101), tagText, icon, tostring(message)))
    end
    return Logger
    end,
    [_0xdec({102,110,64,5,68,76,86,42,62,123,13,7,10,4,24,12,208,248,250,246,143,196,218,215,200},21)] = function()
    local VectorUtil = {}
    function VectorUtil.extractVector3(item)
        if typeof(item) == _0xdec({141,135,138,132,152,140,54},219) then return item end
        if typeof(item) == _0xdec({115,113,76,36,33,54},48) then return item.Position end
        if typeof(item) == _0xdec({42,4,2,12,30,232,238,241},99) and item:IsA(_0xdec({89,67,90,85,103,95,55,56},27)) then return item.Position end
        if typeof(item) == _0xdec({245,233,237,250,248},129) then
            local px = item.x or item.X
            local pz = item.y or item.Y 
            local py = item.z or item.Z 
            if type(px) == _0xdec({72,88,89,89,39,59},38) and type(py) == _0xdec({217,203,168,174,182,168},183) and type(pz) == _0xdec({132,132,149,157,99,127},234) then
                return Vector3.new(px, py, pz)
            end
        end
        return nil
    end
    return VectorUtil
    end,
    [_0xdec({192,200,162,231,174,178,188,148,159,151,139,115,40,73,116,113,70,121,69,89,75,35,99,56,46,3,28},179)] = function()
    local Players = game:GetService(_0xdec({110,41,45,42,63,19,27},62))
    local Workspace = game:GetService(_0xdec({248,217,207,175,184,162,184,131,130},175))
    local LocalPlayer = Players.LocalPlayer
    local GameState = {}
    function GameState.valueOf(name, fallback)
        local vars = LocalPlayer:FindFirstChild(_0xdec({3,29,241,227,240,250,243,195,222},117))
        local obj = vars and vars:FindFirstChild(name)
        if obj then 
            local ok, val = pcall(function() return obj.Value end) 
            if ok then return val end 
        end
        return fallback
    end
    function GameState.isInMission()
        return GameState.valueOf(_0xdec({128,158,186,151,118,127,122,117,79},233), false) == true
    end
    function GameState.characterParts()
        local character = LocalPlayer.Character
        local humanoid = character and character:FindFirstChildOfClass(_0xdec({160,154,155,156,106,100,123,125},232)) or nil
        local root = character and character:FindFirstChild(_0xdec({2,36,53,62,8,2,29,31,208,230,255,227,206,196,222,199},74)) or nil
        return character, humanoid, root
    end
    function GameState.getVehicle()
        local _, humanoid = GameState.characterParts()
        local seat = humanoid and humanoid.SeatPart or nil
        if seat then
            local candidate = seat.Parent and seat.Parent.Parent or nil
            local vehicles = Workspace:FindFirstChild(_0xdec({222,234,254,244,199,199,215,202},136))
            if candidate and candidate:IsA(_0xdec({123,82,32,46,62},54)) and vehicles and candidate:IsDescendantOf(vehicles) then
                return candidate
            end
        end
        local vehicles = Workspace:FindFirstChild(_0xdec({71,125,119,79,78,88,94,49},17))
        if not vehicles then return nil end
        for _, item in ipairs(vehicles:GetDescendants()) do
            if item:IsA(_0xdec({169,143,158,158,97,125,70,118,114,80,73},230)) and item.Name == _0xdec({23,34,52,37,6,24},71) and item.Value == LocalPlayer then
                return item:FindFirstAncestorOfClass(_0xdec({104,67,87,95,45},37))
            end
        end
        return nil
    end
    function GameState.destinationPart()
        local markers = Workspace:FindFirstChild(_0xdec({3,59,19,3,6,24,26,201,234,224,242,197,213,221},83))
        return markers and markers:FindFirstChild(_0xdec({42,48,47,23,3,31,25,11,239,226,250,203,195,219,196},78)) or nil
    end
    function GameState.findCustomerPrompt(part)
        if not part then return nil end
        local client = part:FindFirstChild(_0xdec({72,126,112,69,73,90},11))
        local promptPart = client and client:FindFirstChild(_0xdec({190,135,147,110,122,101,72,126,84,89},238)) or nil
        local prompt = promptPart and promptPart:FindFirstChild(_0xdec({241,204,179,179,161,184,185,145,186,131,151,146,118,121},178)) or nil
        if prompt and prompt:IsA(_0xdec({117,94,92,66,40,37,38,34,36,52,25,29,20,240,243},37)) then return prompt end
        return part:FindFirstChildWhichIsA(_0xdec({232,205,169,181,189,182,139,157,137,167,140,106,97,99,110},184), true)
    end
    function GameState.getVehicleSeats()
        local seatAmountVar = tonumber(GameState.valueOf(_0xdec({206,161,170,166,152,141,136,155,155,136},189), nil))
        if seatAmountVar and seatAmountVar > 0 then
            return seatAmountVar
        end
        local character = LocalPlayer.Character
        if not character then return 4 end
        local humanoid = character:FindFirstChildOfClass(_0xdec({130,164,181,190,136,130,157,159},202))
        if not humanoid or not humanoid.SeatPart then return 4 end
        local carModel = humanoid.SeatPart:FindFirstAncestorOfClass(_0xdec({7,62,60,58,10},74))
        if not carModel then return 4 end
        local seats = 0
        for _, desc in ipairs(carModel:GetDescendants()) do
            if desc:IsA(_0xdec({135,190,131,157},212)) and not desc:IsA(_0xdec({122,86,82,40,43,35,51,14,1,10,6},44)) then
                seats = seats + 1
            end
        end
        return seats > 0 and seats or (tonumber(carModel:GetAttribute(_0xdec({101,88,37,63,33},54))) or 4)
    end
    return GameState
    end,
    [_0xdec({153,131,155,208,103,105,117,107,86,76,66,68,17,23,35,38,46,4,59,10,4,11,237,232,247,183,204,210,207,192},234)] = function()
    local PathfindingService = game:GetService(_0xdec({156,178,174,137,142,134,152,153,109,101,117,74,69,85,88,92,95,38},204))
    local ReplicatedStorage = game:GetService(_0xdec({29,51,45,8,2,17,24,244,226,234,198,232,204,216,208,223,218},79))
    local VectorUtil = nil
    local VehicleService = nil
    pcall(function()
        if typeof(script) == _0xdec({162,156,138,116,102,96,118,121},235) and script.Parent then
            local utils = script.Parent.Parent:FindFirstChild(_0xdec({12,244,238,226,230},121))
            local vu = utils and utils:FindFirstChild(_0xdec({110,90,37,57,59,41,55,29,25,27},56))
            if vu and vu:IsA(_0xdec({251,210,160,190,190,188,179,132,156,156,140,119},182)) then VectorUtil = require(vu) end
            local vs = script.Parent:FindFirstChild(_0xdec({36,28,232,238,237,249,249,240,207,195,206,214,165,168},114))
            if vs and vs:IsA(_0xdec({227,218,216,182,166,180,139,188,148,132,132,143},174)) then VehicleService = require(vs) end
        end
    end)
    local function extractVector3(item)
        if VectorUtil and VectorUtil.extractVector3 then
            local res = VectorUtil.extractVector3(item)
            if res then return res end
        end
        if typeof(item) == _0xdec({121,83,94,48,36,32,106},47) then return item end
        if typeof(item) == _0xdec({194,206,253,247,240,193},129) then return item.Position end
        if typeof(item) == _0xdec({24,54,44,18,12,26,24,231},81) and item:IsA(_0xdec({242,214,205,160,156,178,168,149},176)) then return item.Position end
        if typeof(item) == _0xdec({188,174,180,177,129},200) then
            local px = item.x or item.X
            local pz = item.y or item.Y
            local py = item.z or item.Z
            if type(px) == _0xdec({167,165,186,188,128,158},201) and type(py) == _0xdec({182,170,139,143,145,137},216) and type(pz) == _0xdec({79,93,66,84,88,54},33) then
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
                local NavigationFolder = ReplicatedStorage:WaitForChild(_0xdec({147,140,130,154,151,96,120},222)):WaitForChild(_0xdec({51,229,253,251,254,193,211,199,218,210},125))
                local lpc = NavigationFolder:FindFirstChild(_0xdec({226,212,210,166,154,176,172,183,165,129,157,158,108,125},174))
                if lpc then fn = require(lpc).FindLanePath end
                if not fn then
                    local fp = NavigationFolder:FindFirstChild(_0xdec({161,135,155,152,83,107,101,112},231))
                    if fp then
                        local req = require(fp)
                        fn = (type(req) == _0xdec({122,116,126,79,79},14) and req.findPath) or (type(req) == _0xdec({81,75,43,47,39,51,14,6},55) and req)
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
            if type(result) == _0xdec({218,212,222,175,175},174) then
                if type(result.points) == _0xdec({199,219,163,164,170},179) then listToParse = result.points
                elseif type(result.path) == _0xdec({147,143,151,144,102},231) then listToParse = result.path
                elseif type(result.waypoints) == _0xdec({97,125,65,70,84},21) then listToParse = result.waypoints
                elseif type(result.nodes) == _0xdec({43,7,15,24,30},95) then listToParse = result.nodes end
            end
            if type(listToParse) == _0xdec({41,5,9,30,28},93) then
                for k, node in pairs(listToParse) do
                    if type(k) == _0xdec({169,187,184,190,134,152},199) then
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
    [_0xdec({39,41,1,70,17,19,31,245,248,246,232,210,135,249,211,213,173,168,190,188,179,130,156,131,149,96,111,63,116,106,71,88},84)] = function()
    local Players = game:GetService(_0xdec({8,51,7,20,17,9,241},88))
    local ReplicatedStorage = game:GetService(_0xdec({23,41,35,54,8,11,14,2,24,224,216,230,246,210,198,201,208},69))
    local GameState = nil
    pcall(function()
        if typeof(script) == _0xdec({16,14,20,26,20,18,224,239},89) and script.Parent then
            local gs = script.Parent:FindFirstChild(_0xdec({204,243,244,197,244,218,212,200,166},139))
            if gs and gs:IsA(_0xdec({96,91,95,55,37,53,4,61,23,5,3,14},45)) then
                GameState = require(gs)
            end
        end
    end)
    local VehicleService = {}
    function VehicleService.getPrimaryPart(model)
        if not model then return nil end
        return model.PrimaryPart or model:FindFirstChildWhichIsA(_0xdec({117,95,54,41,3,59,19,28},55))
    end
    function VehicleService.getBottomOffset(model)
        if not model then return 1.2 end
        local primary = VehicleService.getPrimaryPart(model)
        if not primary then return 1.2 end
        local lowestY = math.huge
        for _, p in ipairs(model:GetDescendants()) do
            if p:IsA(_0xdec({126,34,57,52,8,62,20,25},60)) then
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
            carMaxSpeed = tonumber(model:GetAttribute(_0xdec({84,33,63,29,37,57,6,14},57)) or model:GetAttribute(_0xdec({113,34,50,2,40,58,3,9},60))) or 351
        end
        local selectedMode = mode or _0xdec({116,92,40,42,60,58,5,3,78,93,73,182,175,177,213,254,222,132},54)
        if selectedMode == _0xdec({215,250,207,135,134,134,137,230,234,156,185,167,207},146) then
            return math.floor(carMaxSpeed * 0.35)
        elseif selectedMode == _0xdec({54,26,238,232,254,244,251,193,140,155,143,244,237,239,155,188,156,194},116) then
            return math.floor(carMaxSpeed * 0.55)
        elseif selectedMode == _0xdec({93,101,115,81,94,17,16,7,118,104,116,22,3,17,89},14) then
            return math.floor(carMaxSpeed * 0.80)
        elseif selectedMode == _0xdec({33,39,46,0,12,126,91,57,104,28,38,56,1,15},16) then
            return carMaxSpeed
        elseif selectedMode == _0xdec({97,92,67,67,81,40,108,31,51,12,1,27},34) then
            return math.min(customLimit or 85, carMaxSpeed)
        end
        return math.floor(carMaxSpeed * 0.55)
    end
    function VehicleService.setCollision(model, canCollide)
        if not model then return end
        for _, part in ipairs(model:GetDescendants()) do
            if part:IsA(_0xdec({98,70,93,80,108,34,56,37},32)) then
                part.CanCollide = canCollide
            end
        end
    end
    function VehicleService.enterVehicle(gameStateOverride)
        local gs = gameStateOverride or GameState
        local vehiclesFolder = ReplicatedStorage:FindFirstChild(_0xdec({148,172,184,190,189,137,137,128},194))
        if not vehiclesFolder then return false end
        local getNearestSpot = vehiclesFolder:FindFirstChild(_0xdec({207,234,226,211,193,202,192,220,179,179,157,165,179,151},136))
        local enterRemote = vehiclesFolder:FindFirstChild(_0xdec({16,50,23,15,3,46,26,238,228,247,247,199,236,198,210,208,177},85))
        local carId = gs and gs.valueOf and gs.valueOf(_0xdec({246,253,209,227,213},149), nil)
        if getNearestSpot and carId then pcall(function() getNearestSpot:InvokeServer(carId) end) end
        task.wait(0.3)
        if enterRemote then pcall(function() enterRemote:InvokeServer() end) end
        task.wait(0.2)
        return (gs and gs.getVehicle and gs.getVehicle() or nil) ~= nil
    end
    return VehicleService
    end,
    [_0xdec({87,89,81,22,51,34,60,35,53,0,15,2,87,60,243,254,224,244,207,204,194,228,219,183,186,186,185,132,198,131,131,156,113},36)] = function()
    local Workspace = game:GetService(_0xdec({42,235,249,249,234,208,198,205,208},125))
    local GameState = nil
    local Logger = nil
    pcall(function()
        if typeof(script) == _0xdec({226,220,202,180,166,160,182,185},171) and script.Parent then
            local adapters = script.Parent.Parent:FindFirstChild(_0xdec({194,206,208,200,203,163,191,167},163))
            local gs = adapters and adapters:FindFirstChild(_0xdec({107,82,87,36,27,59,55,41,1},44))
            if gs and gs:IsA(_0xdec({63,22,228,242,226,240,207,192,216,216,200,203},114)) then GameState = require(gs) end
            local utils = script.Parent.Parent:FindFirstChild(_0xdec({15,245,225,227,229},122))
            local log = utils and utils:FindFirstChild(_0xdec({231,221,222,167,162,188},171))
            if log and log:IsA(_0xdec({87,78,76,90,90,88,23,40,32,48,16,19},26)) then Logger = require(log) end
        end
    end)
    local Dependencies = {
        GameState = GameState,
        Logger = Logger,
    }
    local LOG_FILE = _0xdec({3,31,253,229,241,245,210,219,240,213,200,183,191,189,180,133,149,157,219,144,108,109},119)
    local function isMilitaryBaseZone(pos, customerType, establishmentId)
        if establishmentId then
            local estLower = tostring(establishmentId):lower()
            if estLower:find(_0xdec({254,207,223,210,212,176,170,181},159)) or estLower:find(_0xdec({195,220,208,170,190,176,170,166},174)) or estLower:find(_0xdec({219,179,165,182},186)) then
                return true
            end
        end
        if customerType then
            local cLower = tostring(customerType):lower()
            if cLower:find(_0xdec({181,162,184,191,139,140,130},198)) or cLower:find(_0xdec({24,237,229,255,249,251,201},123)) then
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
        if type(deps) == _0xdec({87,75,83,84,90},35) then
            if deps.GameState then Dependencies.GameState = deps.GameState end
            if deps.Logger then Dependencies.Logger = deps.Logger end
        end
        local log = Dependencies.Logger
        if log and log.log then
            log.log(_0xdec({250,181,180,186,186,177,134,152,184,150,150,114},185), _0xdec({101,88,71,79,45,36,53,37,13,0,30,5,19,226,237,175,255,243,205,223,219,216,172,174,180,176,184,195,153,132,155,156,99,126,103,125,87,69,92,78},38), _0xdec({6,9,224,233,244,235,236},117))
        end
    end
    function CustomerService.evaluateCandidate(item, root, options)
        if not root or not item or not item:IsA(_0xdec({47,21,8,231,217,241,229,234},109)) then return nil end
        options = options or {}
        local gs = options.GameState or Dependencies.GameState
        local ignoredMap = options.ignoredCustomers or {}
        if ignoredMap[item] and (os.clock() - ignoredMap[item] < 15) then
            return nil
        end
        local destValue = item:FindFirstChild(_0xdec({86,92,51,51,39,59,61,23,3,30,22},50))
        if not destValue or not destValue:IsA(_0xdec({248,132,187,177,186,187,179,141,159,143,100},187)) then
            return nil
        end
        local isTaken = item:GetAttribute(_0xdec({75,71,70,81,85},31)) or item:GetAttribute(_0xdec({3,63,11,58,20,27,29,24,231},74))
        if isTaken then
            return nil
        end
        local missionType = tostring(item:GetAttribute(_0xdec({225,218,201,178,161,160,184,137,157,155,151},172)) or ""):lower()
        local customerType = tostring(item:GetAttribute(_0xdec({119,83,65,93},35)) or ""):lower()
        local estId = item:GetAttribute(_0xdec({168,150,137,117,97,97,119,105,77,68,92,124,51,51,47,55,48,10,25,25,21,26,232,249,221,255},236))
        local itemPos = item.Position
        if options.blockMilitaryBase ~= false then
            if isMilitaryBaseZone(itemPos, customerType, estId) then
                return nil
            end
            if destValue.Value and isMilitaryBaseZone(destValue.Value.Position, nil, estId) then
                return nil
            end
        end
        local isCrime = (missionType == _0xdec({98,125,77,94,84,92},21) or customerType == _0xdec({194,221,173,190,180,188},181) or customerType == _0xdec({8,0,16,237,238,224,244,240},107) or customerType == _0xdec({213,201,202,208,206,161,165,162,171},160) or customerType == _0xdec({63,49,57,58,4,0},73) or customerType == _0xdec({222,220,216,163,173,189},172))
        if not options.crimeAllowed and isCrime then
            return nil
        end
        local availableSeats = (gs and gs.getVehicleSeats and gs.getVehicleSeats()) or 4
        local groupSize = tonumber(item:GetAttribute(_0xdec({154,150,132,135,137,83,110,116,112},221)) or item:GetAttribute(_0xdec({140,131,140,128,136},223))) or 1
        if groupSize > availableSeats then
            return nil
        end
        local rating = tonumber(item:GetAttribute(_0xdec({183,141,135,147,111,111},229)) or item:GetAttribute(_0xdec({78,80,74,64,74},29))) or 1.0
        local playerRating = 999
        if gs then
            if gs.getVehicleRating then
                playerRating = tonumber(gs.getVehicleRating()) or 999
            elseif gs.valueOf then
                playerRating = tonumber(gs.valueOf(_0xdec({148,140,152,158,157,105,105,65,123,85,65,65,81},226), 999)) or 999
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
        local mode = options.customerMode or _0xdec({50,26,241,253,245,228,234,133,248,193,211,177},116)
        if mode == _0xdec({194,246,251,211,205,220,194,157,148,162,177,178,149,151},140) then
            score = pickupDistance
        elseif mode == _0xdec({248,164,187,187,246,143,133,159,155,151,103},186) then
            score = pickupDistance - (rating * 450)
        elseif mode == _0xdec({130,181,190,138,129,145,136,118,41,87,101,113,80,92},209) then
            score = (groupSize * 100000) + pickupDistance
        elseif mode == _0xdec({230,198,221,193,217,176,190,241,140,173,143,157},160) then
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
            customerType = tostring(item:GetAttribute(_0xdec({7,35,17,13},83)) or _0xdec({160,165,191},238)),
            distance = pickupDistance,
        }
    end
    function CustomerService.scanForCustomer(root, options)
        options = options or {}
        local gs = options.GameState or Dependencies.GameState
        local log = options.Logger or Dependencies.Logger
        local folders = {}
        local fNew = Workspace:FindFirstChild(_0xdec({226,214,205,130,189,188,162,178,137,142,128,138},172))
        if fNew then table.insert(folders, fNew) end
        local fCust = Workspace:FindFirstChild(_0xdec({50,13,12,242,226,249,254,208,218},113))
        if fCust then table.insert(folders, fCust) end
        if #folders == 0 then
            if log then log.log(_0xdec({109,38,45,61,31,19,26,0,4},62), _0xdec({101,88,71,79,45,36,53,37,126,3,3,31,30,228,250,252,182,181,234,206,197,250,181,180,186,186,177,134,152,130,215,188,115,126,96,116,79,76,66,68,23,101,34,60,46,65,14,0,3,19,224,171,251,247,128,240,193,199,215,176,186,176,187,186,199},38), _0xdec({50,44,23,3,1},87)) end
            return nil
        end
        local preferredRadius = options.maxSearchRadius or 3000
        local best = nil
        local currentCarRating = 0
        if gs then
            if gs.getVehicleRating then currentCarRating = tonumber(gs.getVehicleRating()) or 0
            elseif gs.valueOf then currentCarRating = tonumber(gs.valueOf(_0xdec({190,170,190,180,135,135,151,171,97,115,103,123,123},200), 0)) or 0 end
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
                if desc:IsA(_0xdec({87,125,80,79,97,89,77,50},21)) and desc:FindFirstChild(_0xdec({139,147,142,112,98,124,120,84,78,65,91},239)) then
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
                    if desc:IsA(_0xdec({2,38,61,48,12,2,24,5},64)) and desc:FindFirstChild(_0xdec({253,197,212,218,220,210,162,190,184,183,177},153)) then
                        local candidate = CustomerService.evaluateCandidate(desc, root, candidateOpts)
                        if candidate and (best == nil or candidate.score < best.score) then
                            best = candidate
                        end
                    end
                end
            end
        end
        if best then
            local auditLine = string.format(_0xdec({225,228,187,146,246,45,123,100,116,217,67,79,65,70,89,109,10,102,113,113,8,8,6,97,66,50,85,4,35,165,232,250,233,213,146,143,147,147,244,173,242,170,148,146,138,134,220,127,42,99,121,107,79,67,83,1,98,108,126,102,56,135,244,246,90,253,168,252,243,252,208,216,136,153,229,163,238,169,252,151,152,152,136,197,38,40,58,43,68,9,67,67,75,33,63,115,38,65,13,28,2,71,164,174,225,185,220,135,221,214,211,177,175,235,248,250,200,220,146,219,42,108,102,118,114,31,12,22,94,104,66},186),
                os.date(_0xdec({242,134},215)), tostring(best.customerType):upper(), best.distance, best.rating, best.groupSize, best.tripDistance or 0, tostring(best.establishmentId or _0xdec({224,250,242,198},142)), best.score, evaluatedCount)
            pcall(function()
                if typeof(appendfile) == _0xdec({171,161,181,129,157,153,152,144},205) then appendfile(LOG_FILE, auditLine) end
            end)
            if log then
                local crimeTag = best.isCrime and _0xdec({88,36,197,223,221,214,231,244},120) or ""
                log.log(_0xdec({30,48,42,56,3,25},74), string.format(_0xdec({220,206,221,193,210,157,167,190,161,173,143,138,139,135,220,88,47,98,69,58,85,13,72,27,6,32,35,35,63,11,15,22,64,161,173,161,166,251,132,216,198,204,164,180,238,169,252,177,139,133,145,145,97,55,52,62,12,24,86,213,166,192,108,47,122,53,9,29,17,24,240,177,178,194,133,212,243},154),
                    tostring(best.customerType or _0xdec({237,250,242},163)):upper(), crimeTag, best.distance, best.rating, tostring(best.establishmentId or _0xdec({174,148,139,139,111,99,117,111,75,70,94},234))), _0xdec({172,147,142,151,158,113,122},223))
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
            local isTaken = part:GetAttribute(_0xdec({4,54,53,0,2},80)) or part:GetAttribute(_0xdec({47,3,39,30,240,255,249,244,251},102))
            local isMilitary = (settings.blockMilitaryBase ~= false) and isMilitaryBaseZone(part.Position, part:GetAttribute(_0xdec({23,51,33,61},67)), part:GetAttribute(_0xdec({2,40,39,47,11,7,17,3,23,234,226,214,233,213,201,205,218,212,183,163,191,188,142,147,167,145},70)))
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
    [_0xdec({158,134,152,45,122,117,101,104,76,79,86,73,110,3,42,47,14,1,25,4,16,227,226,160,249,233,194,223},237)] = function()
    local HttpService = game:GetService(_0xdec({143,186,161,172,176,143,131,142,150,101,104},199))
    local KEY_FILE = _0xdec({125,81,79,87,7,35,32,41,42,13,22,88,9,252,255},41)
    local WORKINK_LINK = _0xdec({197,192,207,178,186,234,248,241,146,131,129,145,47,97,97,125,50,22,89,4,116,111,44,43,44,113,16,19,2,12,26,235},173)
    local API_ENDPOINT = _0xdec({245,208,223,194,202,250,232,225,162,179,145,129,223,145,145,109,34,75,122,82,64,31,65,12,106,56,60,49,4,6,64,31,14,210,234,254,240,196,136},157)
    local fSetClipboard = function(text)
        local fn = setclipboard or toclipboard or set_clipboard or (Clipboard and Clipboard.set) or (syn and syn.write_clipboard)
        if typeof(fn) == _0xdec({119,109,113,69,89,93,84,44},17) then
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
            KeyService.onMessage(_0xdec({127,90,88,37,56,55,121,5,9,26,16,14,163,235,177,238,254,202,196,208,155,169,172,169,247,170,138,135,150,148,47},47))
            return false
        end
        token = tostring(token):gsub(_0xdec({23,74,107},50), "")
        if not fRequest then
            KeyService.onMessage(_0xdec({222,201,240,251,146,203,165,182,187,176,175,151,153,209,153,141,99,45,122,116,86,9,67,66,78,53,35,33,46,4,12,79,31,19,164,242,253,236,210,135,203,205,217,160,191,165,183,173,200},150))
            return false
        end
        local url = API_ENDPOINT .. token
        local ok, response = pcall(function()
            return fRequest({
                Url = url,
                Method = _0xdec({90,97,127},29),
            })
        end)
        if ok and typeof(response) == _0xdec({177,173,177,182,132},197) and response.StatusCode == 200 then
            local decoded = lDecode(response.Body)
            if decoded and decoded.valid == true then
                return true, decoded
            else
                KeyService.onMessage(_0xdec({55,5,26,29,17,166,228,231,187,203,199,198,214,210,172,168,243,181,147,200,138,142,141,109,121,119,125,14},99))
                return false
            end
        else
            KeyService.onMessage(_0xdec({226,202,219,213,165,163,238,161,179,195,137,158,150,145,99,110,96,59,86,70,16,96,81,55,39,125,51,15,3,79,5,24,246,253,247,235,142},164))
            return false
        end
    end
    function KeyService.getSavedKey()
        local isFile = typeof(isfile) == _0xdec({91,49,37,49,45,9,8,0},61) and isfile
        local readFile = typeof(readfile) == _0xdec({92,52,38,44,34,52,11,5},58) and readfile
        if isFile and readFile and isFile(KEY_FILE) then
            local ok, content = pcall(readFile, KEY_FILE)
            if ok and typeof(content) == _0xdec({238,208,217,219,215,167},157) and #content > 0 then
                return content:gsub(_0xdec({60,83,12},25), "")
            end
        end
        return nil
    end
    function KeyService.saveKey(key)
        local writeFile = typeof(writefile) == _0xdec({26,246,228,242,236,246,201,195},124) and writefile
        if writeFile and key then
            pcall(writeFile, KEY_FILE, tostring(key):gsub(_0xdec({158,177,226},187), ""))
        end
    end
    function KeyService.deleteSavedKey()
        local deleteFile = typeof(delfile) == _0xdec({66,94,92,90,52,46,33,59},36) and delfile
        local isFile = typeof(isfile) == _0xdec({176,168,138,136,134,144,111,105},214) and isfile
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
    [_0xdec({153,131,155,208,117,104,102,109,75,74,85,68,17,8,35,37,63,12,13,1,2,46,225,249,228,240,195,194,128,217,201,162,191},234)] = function()
    local Players = game:GetService(_0xdec({205,200,202,203,220,178,180},157))
    local RunService = game:GetService(_0xdec({101,75,43,31,54,40,23,1,12,19},55))
    local Workspace = game:GetService(_0xdec({239,208,180,166,167,171,131,138,149},184))
    local LocalPlayer = Players.LocalPlayer
    local VehicleService = nil
    local RouteService = nil
    local Logger = nil
    pcall(function()
        if typeof(script) == _0xdec({69,125,105,85,73,65,85,88},12) and script.Parent then
            local adapters = script.Parent.Parent:FindFirstChild(_0xdec({173,183,187,145,156,138,132,142},204))
            local vs = adapters and adapters:FindFirstChild(_0xdec({55,13,7,31,30,232,238,193,252,210,209,199,214,217},97))
            if vs and vs:IsA(_0xdec({55,238,236,250,250,248,247,200,192,208,176,179},122)) then VehicleService = require(vs) end
            local rs = adapters and adapters:FindFirstChild(_0xdec({207,203,222,198,220,147,162,188,163,181,128,143},157))
            if rs and rs:IsA(_0xdec({99,90,88,54,38,52,11,60,20,4,4,15},46)) then RouteService = require(rs) end
            local utils = script.Parent.Parent:FindFirstChild(_0xdec({108,84,78,66,70},25))
            local log = utils and utils:FindFirstChild(_0xdec({82,74,75,84,95,51},30))
            if log and log:IsA(_0xdec({2,57,57,17,7,23,42,227,245,231,229,232},79)) then Logger = require(log) end
        end
    end)
    local Dependencies = {
        VehicleService = VehicleService,
        RouteService = RouteService,
        Logger = Logger,
    }
    local MovementService = {}
    function MovementService.setDependencies(deps)
        if type(deps) == _0xdec({162,188,134,135,151},214) then
            if deps.VehicleService then Dependencies.VehicleService = deps.VehicleService end
            if deps.RouteService then Dependencies.RouteService = deps.RouteService end
            if deps.Logger then Dependencies.Logger = deps.Logger end
        end
        local log = Dependencies.Logger
        if log and log.log then
            log.log(_0xdec({49,236,252,244,245,250,200,217,253,213,171,189},124), _0xdec({229,192,192,216,169,174,188,173,179,130,156,131,149,96,111,49,113,113,79,89,93,90,46,32,42,50,58,69,31,6,25,226,237,252,229,251,209,199,222,192},168), _0xdec({20,27,22,31,230,249,226},103))
        end
    end
    local function getTargetCFrame(target)
        if not target then return nil end
        if typeof(target) == _0xdec({83,79,91,91,87,83,39,46},26) then
            if target:IsA(_0xdec({237,215,206,161,155,179,171,148},175)) then
                return target.CFrame
            elseif target:IsA(_0xdec({52,239,227,235,249},121)) then
                return target:GetPivot()
            end
        elseif typeof(target) == _0xdec({164,168,135,157,110,111},231) then
            return target
        elseif typeof(target) == _0xdec({236,164,171,187,185,175,215},186) then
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
        local markers = Workspace:FindFirstChild(_0xdec({16,38,60,62,53,13,13,60,25,13,237,232,230,232},64))
        if markers then table.insert(filterList, markers) end
        local newCustomers = Workspace:FindFirstChild(_0xdec({143,173,184,149,168,151,159,157,148,101,117,125},193))
        if newCustomers then table.insert(filterList, newCustomers) end
        local customers = Workspace:FindFirstChild(_0xdec({159,150,153,133,151,146,99,127,103},220))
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
            log.log(_0xdec({63,27,14,246,236},109), string.format(_0xdec({211,231,250,226,248,132,204,215,215,165,181,175,161,185,135,208,209,221,155,38,110,124,126,65,66,64,88,87,43,56,32,122,29,72,43,31,14,240,234,252,250,197,157,142,144,146,243,172,241,171,171,147,137,135},129), #waypoints, totalDist), _0xdec({60,50,5,5},85))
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
                log.log(_0xdec({105,68,68,92,45,34,32,33},36), _0xdec({168,157,149,108,110,125,124,115,77,89,17,74,90,53,57,59,41,7,13,92,87,8,224,224,252,249,200,220,198,211,206,228,185,183,170,133,147},235), _0xdec({222,208,163,163},183))
            end
        end
        local success, completed = pcall(function()
            while isEnabledFn() and canContinueFn() and currentIndex <= #waypoints do
                if not model.Parent or not primary.Parent or not targetPart.Parent then
                    if log then log.log(_0xdec({99,90,74,38,39,52,54,43},46), _0xdec({121,85,73,37,44,36,119,49,23,76,30,21,229,237,227,182,239,193,198,221,207,165,163,238,179,174,140,135,209,175,144,116,102,103,107,67,74,85},45), _0xdec({31,14,4,19},104)) end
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
                        local methodTag = passedCheckpoint and _0xdec({255,225,251,215,223,219,213,174,188},144) or _0xdec({158,150,155,98,96,106,114},236)
                        log.log(_0xdec({241,197,196,204,218,150,191,187,188,144,140,131,132},163), string.format(_0xdec({166,132,150,153,106,120,96,127,115,80,11,23,93,111,98,42,117,44,2,25,2,29,27,166,165,177,232,139},229), currentIndex - 1, #waypoints, methodTag), _0xdec({226,252,255,207},139))
                    end
                    lastStuckCheckTime = os.clock()
                    lastStuckCheckPos = primary.Position
                    continue
                end
                if os.clock() - lastStuckCheckTime > 1.2 then
                    local movedDist = (currentPos - lastStuckCheckPos).Magnitude
                    if movedDist < 2.5 and dist > 8 then
                        if log then log.log(_0xdec({79,69,79,71,86,80,38},25), _0xdec({223,231,239,194,195,143,210,216,176,174,177,173,133,131,207,213,191,98,102,114,109,115,71,89,93,85,37,105,50,46,46,4,31,0,84,175,166},140), _0xdec({72,39,63,58},63)) end
                        primary.AssemblyLinearVelocity = Vector3.zero
                        primary.AssemblyAngularVelocity = Vector3.zero
                        local safeBackPos = currentPos - (dirFlat * 8) + Vector3.new(0, 3, 0)
                        model:PivotTo(CFrame.new(safeBackPos, safeBackPos + Vector3.new(dirFlat.X, 0, dirFlat.Z)))
                        task.wait(0.15)
                        local bypassWaypoints = rs.getBypassWaypoints(primary.Position, groundedTarget, model, vs)
                        if bypassWaypoints and #bypassWaypoints > 1 then
                            if log then log.log(_0xdec({192,248,204,194,209,213,165},150), _0xdec({24,24,24,14,5,14,164,249,253,236,212,194,142,220,210,176,175,163,172,186,130,205,157,149,118,102,48,103,127,81,68},90), _0xdec({20,234,237,253},125)) end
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
            if log then log.log(_0xdec({25,52,20,12,29,18,16,241,201,225,232,206,218},84), tostring(completed), _0xdec({61,45,20,2,6},88)) end
            return false
        end
        if completed and log then
            log.log(_0xdec({140,138,153,135,159},222), _0xdec({55,3,6,14,228,168,236,249,240,212,199,215,205,165,163,226,245,168,130,152,150,157,139,38,127,113,122,65,65,85,83},101), _0xdec({52,59,54,63,6,25,2},71))
        end
        return completed == true
    end
    return MovementService
    end,
}
local function loadModule(relPath)
    if typeof(script) == _0xdec({203,231,227,227,255,203,207,214},130) and script.Parent then
        local current = script.Parent
        for segment in string.gmatch(relPath, _0xdec({194,254,136,243,158},153)) do
            segment = segment:gsub(_0xdec({117,121,50,16,13,6,94},80), ""):gsub(_0xdec({250,200,129,129,154,38},223), "")
            current = current and current:FindFirstChild(segment)
        end
        if current and current:IsA(_0xdec({31,54,4,18,2,16,47,224,248,248,232,235},82)) then
            return require(current)
        end
    end
    local isFile = typeof(isfile) == _0xdec({214,194,208,166,184,186,181,143},176) and isfile
    local readFile = typeof(readfile) == _0xdec({135,157,129,149,137,109,100,124},225) and readfile
    local loadString = typeof(loadstring) == _0xdec({141,135,151,99,115,103,122,114},235) and loadstring
    if isFile and readFile and loadString then
        local searchPaths = {
            relPath,
            _0xdec({189,177,175,183,135,131,128,137,46},201) .. relPath,
        }
        for _, path in ipairs(searchPaths) do
            local exists = false
            pcall(function() exists = isFile(path) end)
            if exists then
                local readOk, content = pcall(readFile, path)
                if readOk and typeof(content) == _0xdec({166,168,145,131,159,159},213) and #content > 0 then
                    local fnOk, fn = pcall(loadString, content)
                    if fnOk and typeof(fn) == _0xdec({46,58,56,62,16,2,29,23},72) then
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
    error(string.format(_0xdec({125,35,32,60,50,58,69,24,28,90,237,231,238,242,189,201,196,214,204,172,162,238,242,249,144,205},59), relPath))
end
local SCRIPT_KEY = _0xdec({155,183,165,141,169,157,138,115,88,70,108,126,81,67,85,126,94,52,32,11,45,83,94,47,49,23,253},207)
local function getSharedStore()
    local ok, globals = pcall(function() return getscriptglobals() end)
    if ok and typeof(globals) == _0xdec({219,215,223,168,174},175) and globals.shared then return globals.shared end
    return _G
end
local SharedStore = getSharedStore()
local function fullyDestroy()
    if type(SharedStore[SCRIPT_KEY]) == _0xdec({85,73,77,90,88},33) then
        SharedStore[SCRIPT_KEY].running = false
    end
    local CoreGui = game:GetService(_0xdec({236,217,207,161,140,167,176},175))
    local hui = (typeof(gethui) == _0xdec({116,108,78,68,90,92,83,45},18) and gethui()) or CoreGui
    local PlayerGui = game:GetService(_0xdec({46,233,237,234,255,211,219},126)).LocalPlayer:FindFirstChild(_0xdec({130,181,129,158,139,135,187,118,99},210))
    local containers = { hui, CoreGui, PlayerGui }
    for _, container in ipairs(containers) do
        if container then
            for _, obj in ipairs(container:GetChildren()) do
                if obj:IsA(_0xdec({96,89,51,45,42,56,26,17,2},51)) and (obj.Name:find(_0xdec({99,89,70,32,36,49,55,6},49)) or obj.Name:lower():find(_0xdec({32,56,25,1,7,16,16,231},82)) or obj:FindFirstChild(_0xdec({64,117,114,76},13)) or obj:FindFirstChild(_0xdec({0,55,11,8,28,13},87))) then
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
        if rayfieldInst and type(rayfieldInst.Notify) == _0xdec({7,29,1,21,9,237,228,252},97) then
            rayfieldInst:Notify(options)
        end
    end)
end
local Logger = loadModule(_0xdec({183,185,177,246,149,147,135,153,143,44,70,126,127,120,67,95,26,87,55,40,37},196))
local VectorUtil = loadModule(_0xdec({188,164,190,203,158,134,144,108,116,33,67,121,64,94,94,74,106,50,36,56,117,14,28,17,2},207))
local GameState = loadModule(_0xdec({222,198,216,237,168,180,182,174,145,137,129,137,46,79,110,123,120,119,95,83,77,37,105,34,32,61,22},173))
local VehicleService = loadModule(_0xdec({246,254,240,181,192,204,206,198,201,161,185,161,246,182,130,134,156,159,111,111,66,125,109,80,68,87,94,108,37,37,54,43},133))
local RouteService = loadModule(_0xdec({99,101,125,10,77,87,91,49,60,42,36,46,75,57,29,12,244,226,221,240,238,213,195,210,221,145,170,184,181,174},16))
local MovementService = loadModule(_0xdec({51,53,45,122,47,6,24,7,17,28,227,254,187,214,205,223,213,218,219,171,184,128,191,147,158,134,149,152,42,103,103,120,85},64))
local CustomerService = loadModule(_0xdec({33,43,3,72,29,16,14,245,227,242,253,236,137,238,193,200,182,166,189,178,172,182,137,129,140,104,107,106,56,113,81,74,71},82))
local KeyService = loadModule(_0xdec({66,74,92,105,62,49,41,20,0,19,18,13,170,199,246,227,242,205,221,192,212,167,174,252,181,149,134,155},49))
MovementService.setDependencies({
    VehicleService = VehicleService,
    RouteService = RouteService,
    Logger = Logger,
})
CustomerService.setDependencies({
    GameState = GameState,
    Logger = Logger,
})
local Players = game:GetService(_0xdec({145,164,174,175,184,150,152},193))
local ReplicatedStorage = game:GetService(_0xdec({38,30,242,229,249,244,255,209,201,215,233,181,167,189,183,186,129},116))
local RunService = game:GetService(_0xdec({32,12,238,212,235,231,234,202,201,212},114))
local VirtualInputManager = game:GetService(_0xdec({211,229,225,238,212,201,195,255,211,180,190,166,148,129,137,143,146,153,113},133))
local Workspace = game:GetService(_0xdec({71,120,108,78,95,67,91,34,45},16))
local LocalPlayer = Players.LocalPlayer
local NavigationFolder = ReplicatedStorage:WaitForChild(_0xdec({61,30,16,236,225,242,234},112)):WaitForChild(_0xdec({200,236,226,242,197,200,196,222,209,171},134))
local LanePathClientModule = NavigationFolder:FindFirstChild(_0xdec({142,168,190,178,142,132,152,155,185,109,97,106,120,105},194))
local LanePathClient = LanePathClientModule and require(LanePathClientModule)
local FindPathModule = NavigationFolder:WaitForChild(_0xdec({253,171,167,180,135,191,145,132},187))
local FindPathTable = require(FindPathModule)
local rawFindPath = nil
if LanePathClient and type(LanePathClient.FindLanePath) == _0xdec({234,230,244,194,220,198,217,211},140) then
    rawFindPath = LanePathClient.FindLanePath
    Logger.log(_0xdec({109,75,71,113,81,47,57},35), _0xdec({29,57,49,3,61,21,15,234,202,252,254,251,203,216,147,217,174,166,161,179,190,144,142,150,217,115,114,109,118,121,80,89,87,77,83,42,52},81), _0xdec({71,78,33,42,53,36,45},52))
elseif type(FindPathTable) == _0xdec({159,147,155,108,98},235) and type(FindPathTable.findPath) == _0xdec({114,110,76,74,68,94,81,43},20) then
    rawFindPath = FindPathTable.findPath
    Logger.log(_0xdec({120,92,50,2,60,48,20},54), _0xdec({213,243,207,204,255,215,201,172,159,179,187,140,130,192,147,149,109,110,65,121,107,78,13,87,84,44,39,53,52,42,0,8,83,82,231,233,227,250,255,197,200,217,144},147), _0xdec({254,225,248,193,204,195,196},141))
elseif type(FindPathTable) == _0xdec({92,52,38,44,34,52,11,5},58) then
    rawFindPath = FindPathTable
    Logger.log(_0xdec({221,251,215,225,193,223,201},147), _0xdec({43,29,21,230,217,241,227,246,241,205,209,214,164,232,172,185,179,138,142,145,141,101,99,46,61,122,66,70,93,90,94,37,38,125},109), _0xdec({51,50,45,54,57,16,25},64))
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
    customerMode = _0xdec({33,15,6,8,230,249,229,184,203,212,196,196},103),
    speedMode = _0xdec({153,131,133,145,153,157,96,104,51,50,20,29,10,22,112,37,51,123},219),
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
    Logger.log(_0xdec({242,209,220,194,216,169},161), _0xdec({157,182,174,138,154,133,216,153,115,97,120,98,2,92,94,91,81,36,40,54,62,65,14,29,25,16,164,230,247,244,207,213,215},206), _0xdec({236,195,219,222},155))
end
local function updateStats()
    pcall(function()
        if State.statLabels.pickups and type(State.statLabels.pickups.Set) == _0xdec({27,241,229,241,237,201,200,192},125) then
            pcall(function() State.statLabels.pickups:Set(_0xdec({114,64,83,92,75,53,63,105,122},34) .. tostring(State.stats.pickups)) end)
        end
        if State.statLabels.deliveries and type(State.statLabels.deliveries.Set) == _0xdec({32,56,58,56,22,0,31,25},70) then
            pcall(function() State.statLabels.deliveries:Set(_0xdec({104,86,86,40,62,42,36,52,1,24,72,89},44) .. tostring(State.stats.deliveries)) end)
        end
        if State.statLabels.errors and type(State.statLabels.errors.Set) == _0xdec({7,29,1,21,9,237,228,252},97) then
            pcall(function() State.statLabels.errors:Set(_0xdec({120,54,57,61,43,19,93,78},61) .. tostring(State.stats.errors)) end)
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
    Logger.log(_0xdec({209,225,236,253,232,212},129), _0xdec({12,36,43,16,6,17,20,22,236,226,244,186,194,221,220,194,210,169,174,160,247,206,201},77), _0xdec({190,176,131,131},215))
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
    if prompt and typeof(fireproximityprompt) == _0xdec({33,59,59,63,23,3,30,22},71) then
        pcall(function() fireproximityprompt(prompt) end)
    end
    local t0 = os.clock()
    repeat 
        task.wait(0.1)
        prompt = GameState.findCustomerPrompt(customer.part)
        if prompt and typeof(fireproximityprompt) == _0xdec({126,106,72,78,64,82,45,39},24) and not GameState.isInMission() then
            pcall(function() fireproximityprompt(prompt) end)
        end
    until GameState.isInMission() or (os.clock() - t0 > 2.2)
    State.isPickingUp = false
    State.cachedCustomer = nil
    State.lastCustomerScan = 0
    if GameState.isInMission() then
        State.stats.pickups = State.stats.pickups + 1
        updateStats()
        Logger.log(_0xdec({192,254,253,206,217,195},144), _0xdec({138,128,155,156,147,147,99,110,96,57,66,72,79,71,88,38,46,113,46,58,14,4,23,23,231,168},218), _0xdec({94,65,88,33,44,35,36},45))
        return true
    else
        local part = customer.part
        State.failedPickups[part] = (State.failedPickups[part] or 0) + 1
        if State.failedPickups[part] >= 2 then
            State.ignoredCustomers[part] = os.clock()
            Logger.log(_0xdec({159,191,190,143,158,130},207), _0xdec({116,17,11,111,50,52,0,75,28,22,244,167,252,240,239,211,197,223,220,145,230,158,191,178,146,153,153,153,153,37,111,102,105,85,71,66,83,79,106,101,124},58), _0xdec({253,240,234,241},138))
        end
    end
    return false
end
local function finishDestination(model, destination)
    Logger.log(_0xdec({98,72,88,82,52,44,34,46},38), _0xdec({135,189,164,169,141,136,147,159,151,107,107,51,126,68,91,91,95,83,37,63,59,54,14,73,64,91},198), _0xdec({206,192,211,211},167))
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
        Logger.log(_0xdec({133,173,163,191,171,129,153,139},193), _0xdec({218,238,199,207,195,152,220,169,160,164,183,135,157,149,147,222,118,121,112,121,68,91,92,80,72,40,39,43,120},149), _0xdec({189,160,191,128,143,130,139},206))
    else
        Logger.log(_0xdec({104,86,86,40,62,42,36,36},44), _0xdec({157,171,132,130,156,213,152,102,102,120,110,122,84,84,20,79,43,36,53,56,43,17},210), _0xdec({220,211,203,174},171))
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
local Rayfield = loadstring(game:HttpGet(_0xdec({228,231,238,209,219,149,153,146,183,162,160,176,149,148,192,152,153,109,127,62,106,126,95,75,93,94,46,45},140)))()
local function initMainHub(rf)
    local lib = rf or Rayfield
    State.running = true
    SharedStore[SCRIPT_KEY] = State
    local Window = lib:CreateWindow({
        Name = _0xdec({77,65,95,71,21,126,44,57,34,120,35,70,37,13,25,240,224,244,183,216,196,222,222},25),
        LoadingTitle = _0xdec({74,68,84,90,26,3,39,60,37,125,44,30,16},30),
        LoadingSubtitle = _0xdec({165,183,245,143,130,158,158},199),
        ConfigurationSaving = { Enabled = false },
        KeySystem = false,
    })
    local FarmTab = Window:CreateTab(_0xdec({124,32,58,34},58), 4483362458)
    local TuningTab = Window:CreateTab(_0xdec({214,233,231,238,200,198,200,197},133), 4483362458)
    local StatsTab = Window:CreateTab(_0xdec({119,95,83,77,51},36), 4483362458)
    FarmTab:CreateToggle({
        Name = _0xdec({229,222,198,214,224,129,175,167,177},164),
        CurrentValue = false,
        Flag = _0xdec({177,130,138,106,79,102,105,85,71,66,83,79,55},240),
        Callback = function(value)
            Settings.enabled = value
            State.cachedCustomer = nil
            releaseArrivalKey()
            Logger.log(_0xdec({47,250,249,229,253,242},124), value and _0xdec({223,208,216,220,154,167,169,189,187,253,129,133,147,155,108,98,106},158) or _0xdec({61,246,254,254,184,249,199,223,217,155,166,160,163,182,188,137,137,151},124), _0xdec({86,40,43,59},63))
        end,
    })
    FarmTab:CreateToggle({
        Name = _0xdec({141,191,182,142,159,207,181,143,109,102,119,57,15,7,121,84,82,55,47,53,120,16,20,9,17,9,241},204),
        CurrentValue = false,
        Flag = _0xdec({248,176,160,189,178,159,137,128,156,141,100,108},187),
        Callback = function(value)
            Settings.crimeAllowed = value
            State.cachedCustomer = nil
            State.lastCustomerScan = 0
        end,
    })
    FarmTab:CreateToggle({
        Name = _0xdec({136,189,183,188,141,205,185,146,110,96,100,118,108,92,12,113,91,50,45,111,126,28,10,31,27,84,195,239,235,244,232,138},202),
        CurrentValue = true,
        Flag = _0xdec({0,37,63,52,53,40,5,31,19,245,233,253,239,223,197,216,215},66),
        Callback = function(value)
            Settings.blockMilitaryBase = value
            State.cachedCustomer = nil
            State.lastCustomerScan = 0
        end,
    })
    FarmTab:CreateDropdown({
        Name = _0xdec({154,149,148,154,154,145,102,120,49,72,109,79,66,70,82,54,48},217),
        Options = { _0xdec({127,33,52,58,48,47,23,74,37,10,22,246},57), _0xdec({15,45,46,36,56,23,31,82,41,233,228,229,224,236},65), _0xdec({149,187,150,152,211,168,96,124,102,120,122},215), _0xdec({21,32,53,55,14,12,3,3,94,194,254,252,239,209},70) },
        CurrentOption = _0xdec({47,17,4,10,224,255,231,186,245,218,198,198},105),
        Flag = _0xdec({43,26,5,9,235,230,247,235,240,213,199,218,206,170,190,168},104),
        Callback = function(value)
            Settings.customerMode = type(value) == _0xdec({69,89,93,42,40},49) and value[1] or value
            State.cachedCustomer = nil
            State.lastCustomerScan = 0
        end,
    })
    TuningTab:CreateSlider({
        Name = _0xdec({4,49,47,126,54,9,18,8,226,224,175,196,252,192,194,199,202},73),
        Range = {500, 10000},
        Increment = 250,
        Suffix = _0xdec({189,161,169,135,153},206),
        CurrentValue = Settings.maxSearchRadius,
        Flag = _0xdec({218,255,221,255,214,219,179,171,167,132,188,128,130,135,138,83,107,103,113,121,81},151),
        Callback = function(Value)
            Settings.maxSearchRadius = Value
        end,
    })
    TuningTab:CreateDropdown({
        Name = _0xdec({247,218,176,233,131,167,187,128,136,211,183,110,108,106},180),
        Options = { 
            _0xdec({137,176,181,193,192,220,195,216,36,70,115,97,9},204), 
            _0xdec({6,42,62,56,14,4,11,17,92,171,191,164,189,191,235,204,204,146},68), 
            _0xdec({45,245,227,225,238,129,128,151,134,152,228,134,179,161,201},126), 
            _0xdec({114,122,97,125,127,43,12,12,91,209,249,245,242,250},67), 
            _0xdec({198,249,224,238,206,197,143,250,212,169,162,166},133) 
        },
        CurrentOption = _0xdec({4,44,56,58,12,10,21,19,94,173,185,166,191,129,229,206,206,148},70),
        Flag = _0xdec({91,126,84,126,68,94,39,45,29,56,58,0},24),
        Callback = function(value)
            Settings.speedMode = type(value) == _0xdec({106,68,78,95,95},30) and value[1] or value
        end,
    })
    TuningTab:CreateButton({
        Name = _0xdec({5,37,35,59,58,70,62,0,20,242,169,182,183,218,192,223,199,200,174,177,239,131,148},67),
        Callback = function() 
            State.shutdown() 
        end,
    })
    State.statLabels.pickups = StatsTab:CreateLabel(_0xdec({232,214,165,166,161,171,145,211,208,199},184))
    State.statLabels.deliveries = StatsTab:CreateLabel(_0xdec({240,222,174,160,166,178,172,140,137,128,192,33,56},180))
    State.statLabels.errors = StatsTab:CreateLabel(_0xdec({34,28,7,19,241,249,171,184,175},103))
    updateStats()
    Logger.log(_0xdec({58,9,4,10,224,225},105), _0xdec({108,37,63,61,43,22,73,2,18,31,225,245},63), _0xdec({198,201,160,169,180,171,172},181))
    task.spawn(function()
        while State.running do
            if Settings.enabled then
                local ok, err = pcall(farmStep)
                if not ok then
                    State.stats.errors = State.stats.errors + 1
                    updateStats()
                    Logger.log(_0xdec({197,228,215,223,215,212},150), tostring(err), _0xdec({160,190,161,181,147},197))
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
    Logger.log(_0xdec({128,183,160,179,158,157,129,153,110},203), _0xdec({136,175,168,248,169,131,159,157,157,107,108,116,55,120,87,67,94,26,50,60,32,36,60,3,14,83},195), _0xdec({233,212,203,204,211,206,183},154))
    initMainHub(Rayfield)
else
    local KeyWindow = Rayfield:CreateWindow({
        Name = _0xdec({237,161,191,167,245,158,140,153,130,216,131,38,70,113,98,2,127,85,69,87,35,37,48,59,21,1,0,24},185),
        LoadingTitle = _0xdec({214,193,210,146,234,185,180,186,176,177},157),
        LoadingSubtitle = _0xdec({46,239,245,229,187,245,205,193,145,249,220,165,168,167,168},121),
        ConfigurationSaving = { Enabled = false },
        KeySystem = false,
    })
    local KeyTab = KeyWindow:CreateTab(_0xdec({128,183,160,192,180,151,134,136,102,103},203), 4483362458)
    local enteredKey = ""
    task.spawn(function()
        local success, link = KeyService.copyLink()
        if success then
            safeNotify(Rayfield, {
                Title = _0xdec({217,252,217,135,253,204,207,183,175,188},146),
                Content = _0xdec({3,52,16,2,94,30,16,238,172,248,255,216,136,195,223,211,175,235,177,182,144,142,139,145,220,119,101,49,123,115,79,93,86,84,35,59,52,118},84),
                Duration = 6,
            })
        end
    end)
    KeyTab:CreateSection(_0xdec({57,28,229,232,231,232,130,226,213,206,158,147,169,161,179,135,129,140,151,137,109,100,124},120))
    KeyTab:CreateParagraph({
        Title = _0xdec({124,93,75,43,105,39,59,55,67,60,20,10,22,224,228,247,250,214,192,223,217},43),
        Content = _0xdec({148,130,147,238,169,173,239,189,184,157,203,158,144,110,108,46,125,125,80,10,83,93,90,40,109,53,46,22,6,29,22,10,236,239,242,246,205,209,143,213,210,180,162,183,189,192,147,129,213,133,108,127,99,56,124,74,68,68,89,45,40,34,51,127,111,94,93,90,206,248,234,248,189,205,223,146,208,174,231,183,186,169,145,202,147,138,144,113,126,113,105,2,1,115,67,76,41,103,5,115,65,9,1,18,93,231,228,255,233,204,194,218,208,156,183,162,180,248,188,142,136,151,144,114,102,121,121,106,11,38,0,20,97,24,46,37,41,1,75,6,17,229,167,233,240,242,198,216,208,204,218,162,237,160,180,137,140,158,215,151,107,44,103,114,68,8,70,88,77,49,63,114,59,15,31,78,23,25,239,229,230,182},165)
    })
    KeyTab:CreateButton({
        Name = _0xdec({19,117,98,115,223,69,98,100,98,2,98,85,78,30,9,37,61,49,65,64,56,25,15,239,165,251,247,203,142},227),
        Callback = function()
            local success, link = KeyService.copyLink()
            if success then
                safeNotify(Rayfield, {
                    Title = _0xdec({12,43,44,124,48,19,2,12,26,235},71),
                    Content = _0xdec({215,203,199,219,151,205,176,175,176,191,146,155,137,131,145,104,114,50,122,79,87,71,80,88,99,62,62,120,60,10,4,4,25,237,232,226,243,191},155),
                    Duration = 4,
                })
            else
                safeNotify(Rayfield, {
                    Title = _0xdec({90,79,73,64,80,95,55,35,62,54,127,35,31,6,20,240},25),
                    Content = tostring(link),
                    Duration = 4,
                })
            end
        end,
    })
    KeyTab:CreateInput({
        Name = _0xdec({162,128,129,153,113,42,69,119,116,67,67,20,20,98,2,53,46},231),
        PlaceholderText = _0xdec({68,122,81,93,85,23,71,42,57,33,122,54,7,29,29,83,237,229,249,185,212,200,197,208,210,227,162,180,170,186,200,195,218},20),
        RemoveTextAfterFocusLost = false,
        Callback = function(Text)
            enteredKey = Text
        end,
    })
    KeyTab:CreateButton({
        Name = _0xdec({145,247,251,231,93,210,238,224,240,198,222,142,147,156,134,164,165,189,173},97),
        Callback = function()
            if #enteredKey == 0 then
                safeNotify(Rayfield, {
                    Title = _0xdec({38,17,2,162,218,233,228,234,192,193},109),
                    Content = _0xdec({121,92,82,95,54,41,115,63,15,28,10,4,93,229,171,249,252,217,135,218,218,215,166,164,240},41),
                    Duration = 3,
                    Image = 4483362458,
                })
                return
            end
            safeNotify(Rayfield, {
                Title = _0xdec({218,253,230,134,254,205,200,182,172,189},145),
                Content = _0xdec({151,173,189,191,187,157,130,156,158,32,115,97,126,121,77,10,70,81,75,46,109,3,52,16,2,94,30,16,238,162,189,180},193),
                Duration = 2,
                Image = 4483362458,
            })
            local valid = KeyService.verifyKey(enteredKey)
            if valid then
                KeyService.saveKey(enteredKey)
                safeNotify(Rayfield, {
                    Title = _0xdec({59,26,21,30,225,248,225,184},104),
                    Content = _0xdec({97,83,40,47,63,120,41,3,31,29,29,235,236,244,182,190,233,205,198,212,162,160,166,184,186,196,191,147,129,105,39,76,122,111,80,10,121,77,93,104,99,122},53),
                    Duration = 2,
                })
                task.delay(0.4, function()
                    pcall(function()
                        if Rayfield and type(Rayfield.Destroy) == _0xdec({140,132,150,156,114,100,123,117},234) then
                            Rayfield:Destroy()
                        end
                    end)
                    local CoreGui = game:GetService(_0xdec({138,191,165,187,162,153,154},201))
                    local hui = (typeof(gethui) == _0xdec({246,226,240,198,216,218,213,175},144) and gethui()) or CoreGui
                    local PlayerGui = game:GetService(_0xdec({55,2,20,5,230,248,226},103)).LocalPlayer:FindFirstChild(_0xdec({42,237,233,246,243,239,227,222,219},122))
                    for _, container in ipairs({ hui, CoreGui, PlayerGui }) do
                        if container then
                            for _, obj in ipairs(container:GetChildren()) do
                                if obj:IsA(_0xdec({125,86,78,38,47,63,31,42,15},46)) and (obj.Name:find(_0xdec({68,124,93,77,91,92,44,35},22)) or obj.Name:lower():find(_0xdec({23,13,10,28,232,237,227,242},101)) or obj:FindFirstChild(_0xdec({116,33,46,32},57))) then
                                    pcall(function() obj:Destroy() end)
                                end
                            end
                        end
                    end
                    task.wait(0.2)
                    local FreshRayfield = loadstring(game:HttpGet(_0xdec({205,216,199,202,178,242,224,249,174,141,153,155,140,115,41,99,112,114,86,5,67,89,70,32,36,49,55,6},165)))()
                    initMainHub(FreshRayfield)
                end)
            else
                safeNotify(Rayfield, {
                    Title = _0xdec({198,248,235,197,199,219,221,224,147,161,190,185,141},143),
                    Content = _0xdec({155,185,182,129,133,210,144,115,39,103,123,106,66,70,88,92,31,41,63,116,62,26,25,25,5,27,225,162,179,202,205,205,206,197,216,228,191,160,160,192,134,137,148,149,109,36},207),
                    Duration = 4,
                })
            end
        end,
    })
end
end)(...)
