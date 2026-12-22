
const ReplicatedStorage = game:GetService("ReplicatedStorage")


const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)
const Observers = require(ReplicatedStorage.Shared.Libraries.Observers)
const CharacterUtil = require(ReplicatedStorage.Shared.Modules.Character.CharacterUtil)

const frozenCharacterState = require(script.frozenCharacterState)
const modelAnchored = require(script.modelAnchored)
const offsetInstanceHight = require(script.offsetInstanceHight)


local function OnTagAdded(character: Model)
    if not CharacterUtil.IsAlive(character) then return end
    
    frozenCharacterState.Enable(character)
    modelAnchored.SetEnabled(character, true)
    offsetInstanceHight.Fire(character)
    
    return function()
        if not CharacterUtil.IsAlive(character) then return end
        frozenCharacterState.Disable(character)
        modelAnchored.SetEnabled(character, false)

    end
end


Observers.observeTag(TagEnums.FROZEN_PLAYER, OnTagAdded)


return {}