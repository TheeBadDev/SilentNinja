
const ReplicatedStorage = game:GetService("ReplicatedStorage")


const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)
const CharacterUtil = require(ReplicatedStorage.Shared.Modules.Character.CharacterUtil)
const ConstraintUtil = require(ReplicatedStorage.Shared.Utils.ConstraintUtil)


local iceBlockTemplate = Instance.new("Part")
iceBlockTemplate.Material = Enum.Material.Ice
iceBlockTemplate.Color = Color3.fromRGB(173, 216, 230)
iceBlockTemplate.Size = Vector3.new(2,2,2)
iceBlockTemplate.Name = "IceBlock"

iceBlockTemplate.Transparency = 0.35

iceBlockTemplate.Anchored = false
iceBlockTemplate.CanCollide = true
iceBlockTemplate.Massless = true
iceBlockTemplate.CanTouch = true

iceBlockTemplate.CustomPhysicalProperties = PhysicalProperties.new(
	0.01, -- density: very light, so characters push it easily
	0.1,  -- friction: low, so it slides instead of catching
	0,    -- elasticity
	1,    -- frictionWeight
	1     -- elasticityWeight
)


return function(target: Model, startSize: Vector3?): BasePart
	local _, characterSize = target:GetBoundingBox()
	local rootPart = CharacterUtil.FindRootpart(target) or target.PrimaryPart

	local iceBlock = iceBlockTemplate:Clone()
	iceBlock.Size = startSize or characterSize
	iceBlock.CFrame = target:GetPivot()


	iceBlock:AddTag(TagEnums.ICE_BLOCK)
	iceBlock.Parent = workspace

	ConstraintUtil.Weld(iceBlock, rootPart,true)

	return iceBlock
end