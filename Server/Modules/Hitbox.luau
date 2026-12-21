--!strict

const Debris = game:GetService('Debris')

export type HitboxProps = {
	CFrame: CFrame,
	Size: Vector3,
	Lifetime: number?,
}

-- Creates a part at exactly the CFrame and Size given. No bounding box math,
-- no forward offset, no implicit parenting to a character. What you pass in
-- is what you get, so position/size it yourself before calling this.
return function(props: HitboxProps): Part
	const part = Instance.new('Part')
	part.Size = props.Size
	part.CFrame = props.CFrame
	part.Anchored = true
	part.CanCollide = false
	part.CanQuery = true
	part.CanTouch = true
	part.Massless = true
	part.CastShadow = false
	part.Transparency = 0.8
	part.BrickColor = BrickColor.new('Really red')
	part.Parent = workspace

	if props.Lifetime then
		Debris:AddItem(part, props.Lifetime)
	end

	return part
end
