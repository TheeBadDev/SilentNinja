

const keyEnums = {
	Win = 'Win',
	Rank = "Rank",
}

const schema = {
	Win = 0,
	Rank = '🔰'
}


export type LeaderstatKey = keyof<typeof(schema)>
export type LeaderstatValue = number | string


const FOLDER_NAME = "leaderstats"
const WIN_INCREMENT = 1


local function createStatValue(key: string, defaultValue: LeaderstatValue): ValueBase
	const statValue = if typeof(defaultValue) == "number" then Instance.new("IntValue") else Instance.new("StringValue")
	statValue.Name = key
	statValue.Value = defaultValue
	return statValue
end

local function createLeaderstats(player: Player)
	const folder = Instance.new("Folder")
	folder.Name = FOLDER_NAME

	for key, defaultValue in schema do
		createStatValue(key, defaultValue).Parent = folder
	end

	folder.Parent = player
end

local function IncrementPlayerWinStat(player: Player)
	const folder = player:FindFirstChild(FOLDER_NAME)
	if not folder then return end

	const winValue = folder:FindFirstChild(keyEnums.Win) :: IntValue?
	if not winValue then return end

	winValue.Value += WIN_INCREMENT
end




return {
	Create = createLeaderstats,
	IncrementWin = IncrementPlayerWinStat,
}