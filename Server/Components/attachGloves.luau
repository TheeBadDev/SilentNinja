

const RIGHT_HANDLE_NAME = 'RightHandle'
const LEFT_HANDLE_NAME = 'LeftHandle'
const RIGHT_HAND_NAME = 'RightHand'
const LEFT_HAND_NAME = 'LeftHand'
const RIGHT_ARM_NAME = 'Right Arm'
const LEFT_ARM_NAME = 'Left Arm'
const R15_OFFSET = CFrame.identity
const R6_OFFSET = CFrame.new(0, -1, 0)


local function weldToHand(character: Model, handle: BasePart, handName: string, armName: string)
	const hand = character:FindFirstChild(handName)
	const limb = (hand or character:FindFirstChild(armName)) :: BasePart
	assert(limb)

	const offset = if hand then R15_OFFSET else R6_OFFSET
	handle.CFrame = limb.CFrame * offset

	const weld = Instance.new('Weld')
	weld.Part0 = limb
	weld.Part1 = handle
	weld.C0 = offset
	weld.Parent = handle
end


return function(character: Model, gloves: Model)
	const rightHandle = gloves:FindFirstChild(RIGHT_HANDLE_NAME) :: BasePart
	const leftHandle = gloves:FindFirstChild(LEFT_HANDLE_NAME) :: BasePart
	assert(rightHandle and leftHandle)

	weldToHand(character, rightHandle, RIGHT_HAND_NAME, RIGHT_ARM_NAME)
	weldToHand(character, leftHandle, LEFT_HAND_NAME, LEFT_ARM_NAME)
	gloves.Parent = character
end