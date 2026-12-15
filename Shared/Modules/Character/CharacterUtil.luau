local function Character(instance: any?): Model?
	if not instance then return end
	if typeof(instance) ~= "Instance" then return end
	if not instance.Parent then return end

	const humanoid = instance:FindFirstChildWhichIsA("Humanoid")
	if not humanoid then return end
	if humanoid.Health <= 0 then return end

	return instance
end

local function Rootpart(character: any): BasePart
	return character:FindFirstChild("HumanoidRootPart") :: BasePart
end

local function Humanoid(character: any): Humanoid
	return character:FindFirstChildWhichIsA("Humanoid") :: Humanoid
end

local function FindRootpart(character: any?): BasePart?
	const validCharacter = Character(character)
	if not validCharacter then return end

	return Rootpart(validCharacter)
end

local function FindHumanoid(character: any?): Humanoid?
	const validCharacter = Character(character)
	if not validCharacter then return end

	return Humanoid(validCharacter)
end

return {
	Character = Character,
	Rootpart = Rootpart,
	Humanoid = Humanoid,
	FindRootpart = FindRootpart,
	FindHumanoid = FindHumanoid,
}