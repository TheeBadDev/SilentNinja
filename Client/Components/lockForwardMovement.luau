
const BLOCKED_FORCE = 1000000
const FREE_FORCE = 0


return function(character: Model): BodyVelocity
	const rootPart = character:FindFirstChild("HumanoidRootPart") :: BasePart
	const lookVector = rootPart.CFrame.LookVector
	const isFacingX = math.abs(lookVector.X) > math.abs(lookVector.Z)

	const bodyVelocity = Instance.new("BodyVelocity")
	bodyVelocity.MaxForce = Vector3.new(
		if isFacingX then BLOCKED_FORCE else FREE_FORCE,
		FREE_FORCE,
		if isFacingX then FREE_FORCE else BLOCKED_FORCE
	)
	bodyVelocity.Velocity = Vector3.zero
	bodyVelocity.Parent = rootPart

	return bodyVelocity
end
