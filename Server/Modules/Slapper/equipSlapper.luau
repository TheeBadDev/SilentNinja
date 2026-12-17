

const RIGHT_HAND_NAME = 'RightHand'
const HANDLE_NAME = 'Handle'
const GRIP_OFFSET = CFrame.Angles(math.rad(-90), 0, 0)


return function(character: Model, model: Model)
	const rightHand = character:FindFirstChild(RIGHT_HAND_NAME) :: BasePart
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