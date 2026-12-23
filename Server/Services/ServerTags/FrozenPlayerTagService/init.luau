
const Players = game:GetService("Players")
const ReplicatedStorage = game:GetService("ReplicatedStorage")
const ServerScriptService = game:GetService("ServerScriptService")


const FrozenPoseManager = require(ServerScriptService.Server.Modules.FrozenPoseManager)
const IceBlock = require(ServerScriptService.Server.Modules.IceBlock)
const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)
const Observers = require(ReplicatedStorage.Shared.Libraries.Observers)
const CharacterUtil = require(ReplicatedStorage.Shared.Modules.Character.CharacterUtil)

const frozenCharacterState = require(script.frozenCharacterState)
const offsetInstanceHight = require(script.offsetInstanceHight)



local function enableFrozenPose(character: Model)
    frozenCharacterState.Enable(character)
    FrozenPoseManager.Play(character)
    offsetInstanceHight.Fire(character)
end

local function disableFrozenPose(character: Model)
     FrozenPoseManager.Stop(character)
    frozenCharacterState.Disable(character)
end

local function OnTagAdded(character: Model)
    if not CharacterUtil.IsAlive(character) then return end
    const rootPart = CharacterUtil.Rootpart(character)

    enableFrozenPose(character)

    rootPart.Anchored = true
    IceBlock.create(character)
    task.wait(IceBlock.TweenDuration)
    rootPart.Anchored = false
    rootPart:SetNetworkOwner(nil)
    
    
    return function()
        if not CharacterUtil.IsAlive(character) then return end
        rootPart:SetNetworkOwner(Players:GetPlayerFromCharacter(character))
        
        IceBlock.remove(character)
        disableFrozenPose(character)
    end
end


Observers.observeTag(TagEnums.FROZEN_PLAYER, OnTagAdded)


return {}