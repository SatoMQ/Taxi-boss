--!nocheck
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
