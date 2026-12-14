
const ReplicatedStorage = game:GetService("ReplicatedStorage")


const template = ReplicatedStorage.Assets.Misc.NumberTile


const colors: {[number]: Color3} = {
	[1] = Color3.new(0, 0, 255),
	[2] = Color3.new(0, 128, 0),
	[3] = Color3.new(255, 0, 0),
	[4] = Color3.new(0, 0, 128),
	[5] = Color3.new(128, 0, 0),
	[6] = Color3.new(0, 128, 128),
	[7] = Color3.new(0, 0, 0),
	[8] = Color3.new(128, 128, 128), 
}


return function(square: BasePart, number: number): BasePart
	const tile = template:Clone()
	tile.CFrame = square.CFrame * CFrame.new(0, (tile.Size.Y - square.Size.Y) / 2, 0)

	const label = tile:FindFirstChildWhichIsA("TextLabel", true)
	if label then
		label.Text = tostring(number)
		label.TextColor3 = colors[number]
	end

	return tile
end