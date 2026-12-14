

return function(humanoid: Humanoid): boolean
	const isEnabled = not humanoid:GetStateEnabled(Enum.HumanoidStateType.Jumping)
	humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, isEnabled)

	return isEnabled
end
