--!nocheck
-- ====================================================================
-- Test & Parser Script for Taxi Boss LanePath / LanePathClient System
-- ====================================================================

local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer

local function printHeader(title)
    print("\n" .. string.rep("=", 60))
    print("  " .. title)
    print(string.rep("=", 60))
end

local function printSuccess(msg)
    print("  [OK] " .. msg)
end

local function printWarn(msg)
    warn("  [WARN] " .. msg)
end

local function printInfo(msg)
    print("  [INFO] " .. msg)
end

-- 1. Discover Navigation Modules in ReplicatedStorage
printHeader("1. DISCOVERY & INITIALIZATION")

local Minimap = ReplicatedStorage:FindFirstChild("Minimap")
if not Minimap then
    printWarn("ReplicatedStorage.Minimap не найден!")
    return
end

local Navigation = Minimap:FindFirstChild("Navigation")
if not Navigation then
    printWarn("ReplicatedStorage.Minimap.Navigation не найден!")
    return
end

local FindPathModule = Navigation:FindFirstChild("FindPath")
local LanePathModule = Navigation:FindFirstChild("LanePath")
local LanePathClientModule = Navigation:FindFirstChild("LanePathClient")
local GraphDataV2 = Navigation:FindFirstChild("GraphDataV2")

printInfo(string.format("FindPath: %s", FindPathModule and "НАЙДЕН" or "НЕТ"))
printInfo(string.format("LanePath: %s", LanePathModule and "НАЙДЕН" or "НЕТ"))
printInfo(string.format("LanePathClient: %s", LanePathClientModule and "НАЙДЕН" or "НЕТ"))
printInfo(string.format("GraphDataV2: %s", GraphDataV2 and "НАЙДЕН" or "НЕТ"))

local LanePathClient = LanePathClientModule and require(LanePathClientModule)
local LanePath = LanePathModule and require(LanePathModule)
local FindPath = FindPathModule and require(FindPathModule)

-- 2. Check Graph Readiness & Attributes
printHeader("2. GRAPH STATUS")

if GraphDataV2 then
    local isReady = GraphDataV2:GetAttribute("Ready")
    local chunkCountAttr = GraphDataV2:GetAttribute("ChunkCount")
    local actualChunks = #GraphDataV2:GetChildren()
    local laneReady = LanePath and LanePath.IsReady and LanePath.IsReady()

    printInfo(string.format("GraphDataV2.Ready: %s", tostring(isReady)))
    printInfo(string.format("GraphDataV2.ChunkCount (attr): %s | Actual children: %d", tostring(chunkCountAttr), actualChunks))
    printInfo(string.format("LanePath.IsReady(): %s", tostring(laneReady)))
end

-- 3. Standalone LanePath Parser Wrapper (Ready for RouteService)
local LanePathAdapter = {}

function LanePathAdapter.extractVector3(item)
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

function LanePathAdapter.findPath(startPos, targetPos)
    local sPos = LanePathAdapter.extractVector3(startPos)
    local tPos = LanePathAdapter.extractVector3(targetPos)
    if not sPos or not tPos then return nil end

    local rawPoints = nil
    local pathLength = 0
    local source = "unknown"

    -- Priority 1: High-level LanePathClient (with automatic Vector3 parsing and server-fallback)
    if LanePathClient and type(LanePathClient.FindLanePath) == "function" then
        local ok, res = pcall(function() return LanePathClient.FindLanePath(sPos, tPos) end)
        if ok and res and type(res.points) == "table" and #res.points > 1 then
            rawPoints = res.points
            pathLength = res.pathLength or 0
            source = res.source or "LanePathClient"
        end
    end

    -- Priority 2: Direct LanePath.FindLanePath
    if not rawPoints and LanePath and type(LanePath.FindLanePath) == "function" then
        local ok, res = pcall(function() return LanePath.FindLanePath(sPos, tPos, true) end)
        if ok and res and type(res.points) == "table" and #res.points > 1 then
            rawPoints = res.points
            pathLength = res.pathLength or 0
            source = "LanePath"
        end
    end

    -- Priority 3: Fallback to raw FindPath
    if not rawPoints and FindPath then
        local findFn = (type(FindPath) == "table" and FindPath.findPath) or (type(FindPath) == "function" and FindPath)
        if findFn then
            local ok, res = pcall(findFn, sPos, tPos)
            if ok and type(res) == "table" and #res > 0 then
                local parsed = {}
                for _, node in ipairs(res) do
                    local v3 = LanePathAdapter.extractVector3(node)
                    if v3 then table.insert(parsed, v3) end
                end
                if #parsed > 1 then
                    rawPoints = parsed
                    source = "FindPath"
                end
            end
        end
    end

    if not rawPoints or #rawPoints == 0 then
        return {
            points = { tPos },
            pathLength = (tPos - sPos).Magnitude,
            source = "direct-fallback"
        }
    end

    -- Reversal Check (Ensure route begins near startPos and ends near targetPos)
    local firstPoint = LanePathAdapter.extractVector3(rawPoints[1]) or sPos
    local lastPoint = LanePathAdapter.extractVector3(rawPoints[#rawPoints]) or tPos

    local distFirst = (firstPoint - sPos).Magnitude
    local distLast = (lastPoint - sPos).Magnitude

    local orderedPoints = {}
    if distLast < distFirst and #rawPoints > 1 then
        for i = #rawPoints, 1, -1 do
            table.insert(orderedPoints, LanePathAdapter.extractVector3(rawPoints[i]))
        end
    else
        for i = 1, #rawPoints do
            table.insert(orderedPoints, LanePathAdapter.extractVector3(rawPoints[i]))
        end
    end

    return {
        points = orderedPoints,
        pathLength = pathLength,
        source = source
    }
end

-- 4. Execute Benchmark & Validation Tests
printHeader("3. RUNNING ROUTE TESTS")

local char = LocalPlayer.Character
local hrp = char and char:FindFirstChild("HumanoidRootPart")
local playerPos = hrp and hrp.Position or Vector3.new(-749, 38, 4211)

-- Test 1: Standard Player to Offset Position
printInfo(string.format("Тест 1: Маршрут от позиции игрока (%.0f, %.0f, %.0f) на +500 studs...", playerPos.X, playerPos.Y, playerPos.Z))
local t0 = os.clock()
local res1 = LanePathAdapter.findPath(playerPos, playerPos + Vector3.new(500, 0, 500))
local dt1 = (os.clock() - t0) * 1000

if res1 and #res1.points > 1 then
    printSuccess(string.format("Тест 1 пройден: %d точек | Длина: %.0f studs | Время: %.2f ms | Источник: %s", 
        #res1.points, res1.pathLength, dt1, res1.source))
    for i = 1, math.min(5, #res1.points) do
        local p = res1.points[i]
        print(string.format("    Точка #%d: (X: %.1f, Y: %.1f, Z: %.1f)", i, p.X, p.Y, p.Z))
    end
else
    printWarn("Тест 1: Не удалось построить маршрут")
end

-- Test 2: Military Base to City Destination
printHeader("4. MILITARY BASE ROUTE TEST")
local militaryStart = Vector3.new(-1884.69, 19.42, 2584.68)
local cityEnd = Vector3.new(-930, 36, 4252.5)

printInfo(string.format("Тест 2: Военная база -> Город (Дистанция напрямую: %.0f studs)", (cityEnd - militaryStart).Magnitude))
local t1 = os.clock()
local res2 = LanePathAdapter.findPath(militaryStart, cityEnd)
local dt2 = (os.clock() - t1) * 1000

if res2 and #res2.points > 1 then
    printSuccess(string.format("Тест 2 пройден: %d точек | Длина: %.0f studs | Время: %.2f ms | Источник: %s", 
        #res2.points, res2.pathLength, dt2, res2.source))
    printInfo(string.format("    Стартовая точка маршрута: (%.1f, %.1f, %.1f)", res2.points[1].X, res2.points[1].Y, res2.points[1].Z))
    printInfo(string.format("    Вторая точка (выезд): (%.1f, %.1f, %.1f) [дистанция шага: %.0f studs]", 
        res2.points[2].X, res2.points[2].Y, res2.points[2].Z, (res2.points[2] - res2.points[1]).Magnitude))
    printInfo(string.format("    Финальная точка: (%.1f, %.1f, %.1f)", res2.points[#res2.points].X, res2.points[#res2.points].Y, res2.points[#res2.points].Z))
else
    printWarn("Тест 2: Не удалось построить маршрут с военной базы")
end

printHeader("ИТОГ: LanePathAdapter готов к интеграции в RouteService!")
return LanePathAdapter
