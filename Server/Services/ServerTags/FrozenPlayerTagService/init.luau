
const ReplicatedStorage = game:GetService("ReplicatedStorage")
const ServerScriptService = game:GetService("ServerScriptService")


const FrozenPoseManager = require(ServerScriptService.Server.Modules.FrozenPoseManager)
const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)
const Observers = require(ReplicatedStorage.Shared.Libraries.Observers)
const CharacterUtil = require(ReplicatedStorage.Shared.Modules.Character.CharacterUtil)

const frozenCharacterState = require(script.frozenCharacterState)
const offsetInstanceHight = require(script.offsetInstanceHight)


local function OnTagAdded(character: Model)
    if not CharacterUtil.IsAlive(character) then return end
    const rootPart = CharacterUtil.Rootpart(character)

    frozenCharacterState.Enable(character)
    FrozenPoseManager.Play(character)
    offsetInstanceHight.Fire(character)

    rootPart.Anchored = true
    
    
    return function()
        if not CharacterUtil.IsAlive(character) then return end
        
        FrozenPoseManager.Stop(character)
        frozenCharacterState.Disable(character)
    end
end


Observers.observeTag(TagEnums.FROZEN_PLAYER, OnTagAdded)


return {}