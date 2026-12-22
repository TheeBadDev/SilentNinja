
const OFFSET = Vector3.new(0, 2, 0)

local function offsetModelPosition(model: Model)
	local pivot = model:GetPivot()
	model:PivotTo(pivot + OFFSET)
end

return {
	Fire = offsetModelPosition
}