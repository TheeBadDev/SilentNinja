

const HANDLE_NAME = 'Handle'
const GRIP_POSITION_OFFSET = Vector3.new(0, -1.2, 0)
const GRIP_OFFSET = CFrame.new(GRIP_POSITION_OFFSET) * CFrame.Angles(math.rad(-90), 0, 0)


return function(character: Model, model: Model)
	const humanoid = character:FindFirstChildOfClass('Humanoid')
	const isR15 = humanoid and humanoid.RigType == Enum.HumanoidRigType.R15
	const rightHand = character:FindFirstChild(isR15 and 'RightHand' or 'Right Arm') :: BasePart
	const handle = model:FindFirstChild(HANDLE_NAME) :: BasePart
	assert(rightHand and handle)

	handle.CFrame = rightHand.CFrame * GRIP_OFFSET

	const weld = Instance.new('Weld')
	weld.Part0 = rightHand
	weld.Part1 = handle
	weld.C0 = GRIP_OFFSET
	weld.Parent = handle

	model.Parent = character
end