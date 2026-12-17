local function IsAlive(...: any?): ...Model? | boolean
	const instances = { ... }
	const results = {}

	for i, instance in instances do
		results[i] = false

		if typeof(instance) ~= "Instance" then continue end
		if not instance.Parent then continue end

		const humanoid = instance:FindFirstChildWhichIsA("Humanoid")
		if not humanoid then continue end
		if humanoid.Health <= 0 then continue end

		results[i] = instance
	end

	return table.unpack(results, 1, select("#", ...))
end

local function Rootpart(character: any): BasePart
	return character:FindFirstChild("HumanoidRootPart") :: BasePart
end

local function Humanoid(character: any): Humanoid
	return character:FindFirstChildWhichIsA("Humanoid") :: Humanoid
end

local function FindRootpart(character: any?): BasePart?
	const validCharacter = IsAlive(character)
	if not validCharacter then return end

	return Rootpart(validCharacter)
end

local function FindHumanoid(character: any?): Humanoid?
	const validCharacter = IsAlive(character)
	if not validCharacter then return end

	return Humanoid(validCharacter)
end

return {
	IsAlive = IsAlive,
	Rootpart = Rootpart,
	Humanoid = Humanoid,
	FindRootpart = FindRootpart,
	FindHumanoid = FindHumanoid,
}