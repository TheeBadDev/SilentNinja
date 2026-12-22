
const Players = game:GetService("Players")
const ReplicatedStorage = game:GetService("ReplicatedStorage")
const StarterPlayer = game:GetService("StarterPlayer")

const CharacterUtil = require(ReplicatedStorage.Shared.Modules.Character.CharacterUtil)



local function EnableFrozenCharacterState(character: Model)
    const humanoid = CharacterUtil.Humanoid(character)

    humanoid.AutoRotate = false
    
    humanoid.WalkSpeed = 0
	humanoid.JumpPower = 0
	humanoid.JumpHeight = 0

	humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)
	humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall, false)
	humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing, false)
	humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming, false)
	humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp, false)
end

local function DisableFrozenCharacterState(character: Model)
    const humanoid = CharacterUtil.Humanoid(character)
    
    humanoid.AutoRotate = true
    
    humanoid.WalkSpeed = StarterPlayer.CharacterWalkSpeed
	humanoid.JumpPower = StarterPlayer.CharacterJumpPower
	humanoid.JumpHeight = StarterPlayer.CharacterJumpHeight
    
	humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)
	humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall, false)
	humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing, false)
	humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming, false)
	humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp, false)
end



return {
    Enable = EnableFrozenCharacterState,
    Disable = DisableFrozenCharacterState
}