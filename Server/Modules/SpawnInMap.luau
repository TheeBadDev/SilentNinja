

const ReplicatedStorage = game:GetService("ReplicatedStorage")
const CollectionService = game:GetService("CollectionService")
const Players = game:GetService("Players")


const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)


const Y_OFFSET = 6

const BASEPLATE = workspace.MapAssets.Baseplate
const SPAWN_HIGHT_OFFSET = Vector3.new(0,20,0)



local function equipBalloon(character: Model)
	const player = Players:GetPlayerFromCharacter(character)
	if not player then return end
	
	const selector = `Tool:Has(.{TagEnums.BALLOON})`
	const tool = player.Backpack:QueryDescendants(selector)[1]

	if not tool then return end
	tool.Parent = character
end

local function SpawnInMap(character: Model)
	equipBalloon(character)
	
	character:PivotTo(CFrame.new(BASEPLATE.CFrame.Position + SPAWN_HIGHT_OFFSET))
end


return {
	Fire = SpawnInMap,
}