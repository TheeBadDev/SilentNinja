
local ICE_PADDING = Vector3.new(2, 2, 2)


local iceBlockTemplate = Instance.new("Part")
iceBlockTemplate.Name = "IceBlock"
iceBlockTemplate.Anchored = true
iceBlockTemplate.CanCollide = true
iceBlockTemplate.Material = Enum.Material.Ice
iceBlockTemplate.Color = Color3.fromRGB(173, 216, 230)
iceBlockTemplate.Transparency = 0.35


return function(character: Model): BasePart
	local characterCFrame, characterSize = character:GetBoundingBox()
	local blockSize = characterSize + ICE_PADDING

	local characterBottomY = characterCFrame.Position.Y - (characterSize.Y / 2)
	local blockCenterY = characterBottomY + (blockSize.Y / 2)
	local blockPosition = Vector3.new(characterCFrame.Position.X, blockCenterY, characterCFrame.Position.Z)

	local iceBlock = iceBlockTemplate:Clone()
	iceBlock.Size = blockSize
	iceBlock.CFrame = CFrame.new(blockPosition) * characterCFrame.Rotation
	
	local verticalOffsetToCenterCharacter = blockCenterY - characterCFrame.Position.Y
	
	-- PivotTo moves the whole rig together; setting CFrame on the root part alone
	-- would leave limbs/accessories behind.
	character:PivotTo(character:GetPivot() + Vector3.new(0, verticalOffsetToCenterCharacter, 0))
	
	iceBlock.Parent = character

	return iceBlock
end