const StarterPlayer = game:GetService("StarterPlayer")


return function(character: Model, speed: number?)
	const humanoid = character:FindFirstChildWhichIsA("Humanoid") :: Humanoid
	assert(humanoid)
	humanoid.WalkSpeed = speed or StarterPlayer.CharacterWalkSpeed
end
