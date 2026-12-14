
local Debris = game:GetService("Debris")


export type Target = {
    Name: string,
    Humanoid: Humanoid,
    HumanoidRootPart: BasePart,
    PrimaryPart: BasePart?,
    Children: {Instance},
}

export type Props = {
	Character: Model, 
	Size: Vector3?, 
	ForwardOffset: number?,
	CustomValidation: (Model)-> (boolean)?,
}

export type Results = {
	Target: Model?,
}

function Validate(target: Model): boolean
	return true
end


function CreateHitBox(props: Props): Results
	local size = props.Size or Vector3.new(4.2, 4.2, 4.2)
	local forwardOffset =  size.Z * (props.ForwardOffset or 0.5)
	local humanoidRootPart = props.Character:WaitForChild("HumanoidRootPart") :: BasePart
	local CustomValidation = props.CustomValidation or Validate

	local hitBox = Instance.new("Part")
	hitBox.Size = size
	hitBox.Anchored = false
	hitBox.CanCollide = false
	hitBox.Massless = true
	hitBox.CastShadow = false
	hitBox.Transparency = 0.8
	hitBox.Parent = workspace
	hitBox.BrickColor = BrickColor.Red()

	hitBox.CFrame = humanoidRootPart.CFrame * CFrame.new(0, 0, -forwardOffset)

	local weld = Instance.new("WeldConstraint")
	weld.Part0 = humanoidRootPart
	weld.Part1 = hitBox
	weld.Parent = hitBox

	local nearestCharacter = nil
	local touchConnection = hitBox.Touched:Connect(function() end)
	local touchingParts = hitBox:GetTouchingParts()

	for _, part in ipairs(touchingParts) do
		local char = part.Parent
		local targetHumanoid: Humanoid = char:FindFirstChildWhichIsA("Humanoid")
		local charHRP: Part = char:FindFirstChild("HumanoidRootPart")
		local forceFeild: ForceField = char:FindFirstChildWhichIsA('ForceField')
		
		if forceFeild then continue end
		if char == props.Character then continue end
		if not charHRP then continue end
		if not targetHumanoid then continue end
		if targetHumanoid.Health <= 0 then continue end
		if not CustomValidation(char) then continue end

		if not nearestCharacter then 
			nearestCharacter = char
			continue
		end

		local nearestHRP: Part = nearestCharacter:FindFirstChild("HumanoidRootPart")
		if (humanoidRootPart.Position - nearestHRP.Position).Magnitude > (humanoidRootPart.Position - charHRP.Position).Magnitude then
			nearestCharacter = char
		end
	end

	touchConnection:Disconnect()
	Debris:AddItem(hitBox, 0.6)

	return { Target = nearestCharacter }
end

return {
	Create = CreateHitBox
}