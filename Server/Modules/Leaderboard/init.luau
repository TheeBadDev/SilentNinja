const DataStoreService = game:GetService("DataStoreService")
const Players = game:GetService("Players")
const ReplicatedStorage = game:GetService("ReplicatedStorage")


const Maid = require(ReplicatedStorage.Shared.Libraries.Maid)
const findBoardParts = require(script.findBoardParts)
const savePlayerScore = require(script.savePlayerScore)
const saveScores = require(script.saveScores)
const fetchTopScores = require(script.fetchTopScores)
const renderEntries = require(script.renderEntries)
const setRefreshText = require(script.setRefreshText)


const DEFAULT_REFRESH_TIME = 60
const DEFAULT_MAX_ENTRIES = 50
const LOG_PREFIX = "[Leaderboard]"


export type FetchData = (player: Player) -> number


const Leaderboard = {}
Leaderboard.__index = Leaderboard

type LeaderboardData = {
	RefreshTimeInSeconds: number,
	MaxEntries: number,
	FetchData: FetchData?,
	Maid: Maid.Type,
	_name: string,
	_dataStore: OrderedDataStore,
	_boardParts: findBoardParts.BoardParts,
	_isRunning: boolean,
}

export type Interface = setmetatable<LeaderboardData, typeof(Leaderboard)>


function Leaderboard.new(dataStoreName: string, board: Instance): Interface
	assert(typeof(dataStoreName) == "string", `{LOG_PREFIX} dataStoreName must be a string, got {typeof(dataStoreName)}`)
	assert(typeof(board) == "Instance", `{LOG_PREFIX} board must be an Instance, got {typeof(board)}`)

	const self = setmetatable({
		RefreshTimeInSeconds = DEFAULT_REFRESH_TIME,
		MaxEntries = DEFAULT_MAX_ENTRIES,
		FetchData = nil,
		Maid = Maid.new(),
		_name = dataStoreName,
		_dataStore = DataStoreService:GetOrderedDataStore(dataStoreName),
		_boardParts = findBoardParts(board),
		_isRunning = false,
	}, Leaderboard)

	return self
end

function Leaderboard._GetFetchData(self: Interface): FetchData
	assert(typeof(self.FetchData) == "function", `{LOG_PREFIX} {self._name}: set FetchData before calling Start`)
	return self.FetchData :: FetchData
end

function Leaderboard.Refresh(self: Interface)
	saveScores(self._dataStore, Players:GetPlayers(), self:_GetFetchData())

	const entries = fetchTopScores(self._dataStore, self.MaxEntries)
	if not entries then return end

	renderEntries(self._boardParts.List, self._boardParts.Template, entries)
end

function Leaderboard.Start(self: Interface)
	if self._isRunning then return end
	self:_GetFetchData()
	assert(typeof(self.RefreshTimeInSeconds) == "number" and self.RefreshTimeInSeconds > 0, `{LOG_PREFIX} {self._name}: RefreshTimeInSeconds must be a positive number`)
	self._isRunning = true

	setRefreshText(self._boardParts.RefreshLabel, self.RefreshTimeInSeconds)

	self.Maid:GiveTask(Players.PlayerRemoving:Connect(function(player: Player)
		savePlayerScore(self._dataStore, player, self:_GetFetchData())
	end))

	self.Maid:GiveTask(task.spawn(function()
		while true do
			self:Refresh()
			task.wait(self.RefreshTimeInSeconds)
		end
	end))
end

function Leaderboard.Destroy(self: Interface)
	self._isRunning = false
	self.Maid:Destroy()
end


return Leaderboard
