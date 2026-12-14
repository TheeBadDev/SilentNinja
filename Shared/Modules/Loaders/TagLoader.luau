
const ReplicatedStorage = game:GetService("ReplicatedStorage")


const Observers = require(ReplicatedStorage.Shared.Libraries.Observers)


export type TagHandler = (instance: Instance) -> (() -> ())?
export type TagHandlerList = { [string]: TagHandler }


local function validateList(list: TagHandlerList)
	assert(typeof(list) == "table", `TagLoader: list must be a table, got {typeof(list)}`)
	for tag, handler in list do
		assert(typeof(tag) == "string", `TagLoader: tag must be a string, got {typeof(tag)} ({tag})`)
		assert(typeof(handler) == "function", `TagLoader: handler for "{tag}" must be a function, got {typeof(handler)}`)
	end
end

return function(list: TagHandlerList): () -> ()
	validateList(list)

	const stopObservers: { () -> () } = {}
	for tag, handler in list do
		table.insert(stopObservers, Observers.observeTag(tag, handler))
	end

	return function()
		for _, stopObserver in stopObservers do
			stopObserver()
		end
		table.clear(stopObservers)
	end
end
