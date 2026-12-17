
const ReplicatedStorage = game:GetService("ReplicatedStorage")
const ServerScriptService = game:GetService("ServerScriptService")


const Slapper = require(ServerScriptService.Server.Modules.Slapper)
const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)
const Observers = require(ReplicatedStorage.Shared.Libraries.Observers)


const SLAPPER_NAME = "White"


local function OnHunterTagAdded(character: Model)
    const slapper = Slapper.new(character,SLAPPER_NAME)

    return function()
        slapper:Destroy()
    end
end


Observers.observeTag(TagEnums.HUNTER, OnHunterTagAdded)


return {}