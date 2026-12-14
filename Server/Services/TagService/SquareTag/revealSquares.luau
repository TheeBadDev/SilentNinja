
const ReplicatedStorage = game:GetService("ReplicatedStorage")


const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)


-- Reaches into all 8 surrounding squares without reaching the ring beyond them
const SEARCH_SCALE = Vector3.new(2, 1, 2)


local function isBomb(square: BasePart): boolean
	return square:HasTag(TagEnums.BOMB)
end

local function countBombs(squares: { BasePart }): number
	local count = 0
	for _, square in squares do
		if isBomb(square) then
			count += 1
		end
	end
	return count
end

local function getNeighbors(square: BasePart): { BasePart }
	const params = OverlapParams.new()
	params.FilterType = Enum.RaycastFilterType.Include
	params.FilterDescendantsInstances = { workspace.MapAssets.Squares }

	const neighbors = workspace:GetPartBoundsInBox(square.CFrame, square.Size * SEARCH_SCALE, params)
	const selfIndex = table.find(neighbors, square)
	if selfIndex then
		table.remove(neighbors, selfIndex)
	end

	return neighbors
end


return function(start: BasePart)
	if not start.Parent or isBomb(start) then return end

	const queue = { start }
	const queued = { [start] = true }
	local index = 1

	while index <= #queue do
		const square = queue[index]
		index += 1

		const neighbors = getNeighbors(square)
		const bombCount = countBombs(neighbors)

		if bombCount == 0 then
			for _, neighbor in neighbors do
				if queued[neighbor] then continue end
				queued[neighbor] = true
				table.insert(queue, neighbor)
			end
		end

		square:Destroy()
	end
end
