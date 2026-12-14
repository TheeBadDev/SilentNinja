

return function(character: Model, isEnabled: boolean)
	const humanoid = character:FindFirstChildWhichIsA('Humanoid') :: Humanoid
	assert(humanoid)
	humanoid.AutoRotate = isEnabled
end
