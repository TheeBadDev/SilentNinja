const PlayerKey = require(script.Parent.PlayerKey)


const IS_ASCENDING = false
const MAX_PAGE_SIZE = 50
const LOG_PREFIX = "[Leaderboard]"


export type Entry = {
	UserId: number,
	Value: number,
}


return function(dataStore: OrderedDataStore, maxEntries: number): { Entry }?
	const pageSize = math.clamp(maxEntries, 1, MAX_PAGE_SIZE)
	const success, pages = pcall(dataStore.GetSortedAsync, dataStore, IS_ASCENDING, pageSize)
	if not success then
		warn(`{LOG_PREFIX} Reading {dataStore.Name} failed: {pages}`)
		return nil
	end

	const entries: { Entry } = {}
	for _, item in (pages :: DataStorePages):GetCurrentPage() do
		const userId = PlayerKey.Decode(item.key)
		if not userId then continue end
		table.insert(entries, { UserId = userId, Value = item.value })
	end

	return entries
end
