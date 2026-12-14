
const ReplicatedStorage = game:GetService("ReplicatedStorage")


const Template = ReplicatedStorage.Assets.Misc.Square
const Folder = workspace.MapAssets.Squares

const Brickcolor1 = BrickColor.new('Sea green')
const Brickcolor2 = BrickColor.new('Bright green')

const BrickColors = {
	[1] = Brickcolor1,
	[2] = Brickcolor2,
}

const COLOR_COUNT = #BrickColors


local function getCheckerColor(row: number, column: number): BrickColor
	return BrickColors[(row + column) % COLOR_COUNT + 1]
end

return function(row: number?, column: number?): BasePart
	const square = Template:Clone()
	
	square.BrickColor = getCheckerColor(row or 0, column or 0)
	
	return square
end