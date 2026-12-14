
const Players = game:GetService("Players")
const ReplicatedStorage = game:GetService("ReplicatedStorage")



local instanceTable = {} :: {[Model]: {Instance}}


const DELAY = 0.003


local function updateNewtworkOwner(model: Model, player: Player?)
	for _, part: BasePart in model:QueryDescendants(`BasePart`) do
		pcall(part.SetNetworkOwner,part,player)
	end
end

local function forgetWhenRemoved(character: Model)
	local connection: RBXScriptConnection?

	connection = character.AncestryChanged:Connect(function()
		if character:IsDescendantOf(game) then return end

		if connection then
			connection:Disconnect()
			connection = nil
		end
		instanceTable[character] = nil
	end)
end

local function AddRagdoll(character: Model)
	local humanoid = character:FindFirstChildWhichIsA('Humanoid')
	const rootPart = character:FindFirstChild('HumanoidRootPart') :: BasePart
	
	if not rootPart then warn(`{character} has no HumanoidRootPart`) return end
	if not humanoid then warn(`{character} has no humanoid`) return end

	if instanceTable[character] then
		return
	end
	
	
	
	updateNewtworkOwner(character,nil)

	local newInstanceTable = {}

	for index, value in character:QueryDescendants('Motor6D') do
		local motor6D: Motor6D = value
		local motor6DPart0 = motor6D.Part0 :: Part
		local motor6DPart1 = motor6D.Part1 :: Part

		local attachment0: Attachment = Instance.new('Attachment')
		attachment0.Parent = motor6DPart0
		attachment0.CFrame = motor6D.C0

		local attachment1: Attachment = Instance.new('Attachment')
		attachment1.Parent = motor6DPart1
		attachment1.CFrame = motor6D.C1

		table.insert(newInstanceTable,attachment0)
		table.insert(newInstanceTable,attachment1)

		local ballSocketConstraint = Instance.new('BallSocketConstraint',motor6D.Parent)
		ballSocketConstraint.Attachment0 = attachment0
		ballSocketConstraint.Attachment1 = attachment1

		table.insert(newInstanceTable,ballSocketConstraint)

		motor6D.Enabled = false 
	end

	instanceTable[character] = newInstanceTable
	forgetWhenRemoved(character)

	humanoid.AutoRotate = false
	humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp, false)
	humanoid:ChangeState(Enum.HumanoidStateType.PlatformStanding)

	task.wait(DELAY)

	humanoid:ChangeState(Enum.HumanoidStateType.Physics)
	rootPart.AssemblyLinearVelocity = -(rootPart.CFrame.LookVector * 8)
end

local function RemoveRagdoll(character: Model)
	
	const maybePlayer = Players:GetPlayerFromCharacter(character)
	const rootPart = character:FindFirstChild('HumanoidRootPart') :: BasePart

	if not rootPart then warn(`{character} has no HumanoidRootPart`) return end
	
	if not instanceTable[character] then return end

	local humanoid = character:FindFirstChildWhichIsA('Humanoid')
	if not humanoid then warn(`{character} has no humanoid`) return end
	

	for _, motor6D: Motor6D in character:QueryDescendants('Motor6D') do
		motor6D.Enabled = true
	end

	for _, instance: Instance in instanceTable[character] do
		instance:Destroy()
	end

	humanoid.AutoRotate = true
	humanoid:ChangeState(Enum.HumanoidStateType.Landed)
	
	if maybePlayer then
		updateNewtworkOwner(character,maybePlayer)
	end
	
	instanceTable[character] = nil
end

return {
	Enable = AddRagdoll,
	Disable = RemoveRagdoll,
}
