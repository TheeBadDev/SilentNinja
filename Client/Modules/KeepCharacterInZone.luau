const ReplicatedStorage = game:GetService("ReplicatedStorage")
const RunService = game:GetService("RunService")


const HasAliveHumanoid = require(ReplicatedStorage.Shared.Modules.Character.HasAliveHumanoid)


const ROOT_PART_NAME = "HumanoidRootPart"
const HALF = 0.5


local function KeepCharacterInZone(character: Model, zone: BasePart): RBXScriptConnection
	return RunService.PostSimulation:Connect(function()
		if not HasAliveHumanoid.Fire(character) then return end

		const rootPart = character:FindFirstChild(ROOT_PART_NAME) :: BasePart?
		if not rootPart then return end

		const position = zone.CFrame:PointToObjectSpace(rootPart.Position)
		const halfSize = zone.Size * HALF
		const clamped = position:Max(-halfSize):Min(halfSize)
		if position:FuzzyEq(clamped) then return end

		rootPart.CFrame = rootPart.CFrame.Rotation + zone.CFrame:PointToWorldSpace(clamped)
	end)
end


return {
	Fire = KeepCharacterInZone,
}