const ReplicatedStorage = game:GetService("ReplicatedStorage")
const frozenCharacterState = require(script.frozenCharacterState)
const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)
const Observers = require(ReplicatedStorage.Shared.Libraries.Observers)
const CharacterUtil = require(ReplicatedStorage.Shared.Modules.Character.CharacterUtil)





local function OnTagAdded(character: Model)
    if not CharacterUtil.IsAlive(character) then return end
    
    frozenCharacterState.Enable(character)
    
    return function()
        if not CharacterUtil.IsAlive(character) then return end
        frozenCharacterState.Disable(character)

    end
end


Observers.observeTag(TagEnums.FROZEN_PLAYER, OnTagAdded)


return {}