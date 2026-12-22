

const ReplicatedStorage = game:GetService("ReplicatedStorage")


const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)
const Observers = require(ReplicatedStorage.Shared.Libraries.Observers)



Observers.observeCharacter(function(player: Player, character: Model)
    task.wait(2)
    -- character:AddTag(TagEnums.HUNTER)
end)

return {}