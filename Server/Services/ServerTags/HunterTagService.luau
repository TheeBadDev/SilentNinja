
const ReplicatedStorage = game:GetService("ReplicatedStorage")
const ServerScriptService = game:GetService("ServerScriptService")


const TouchItem = require(ServerScriptService.Server.Modules.TouchItem)
const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)
const Observers = require(ReplicatedStorage.Shared.Libraries.Observers)


const TOUCH_ITEM_NAME = "FlatPointer"


local function OnHunterTagAdded(character: Model)
    const touchItem = TouchItem.new(character,TOUCH_ITEM_NAME)

    return function()
        touchItem:Destroy()
    end
end


Observers.observeTag(TagEnums.HUNTER, OnHunterTagAdded)


return {}