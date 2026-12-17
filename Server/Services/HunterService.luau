
const ReplicatedStorage = game:GetService("ReplicatedStorage")
const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)
const CharacterUtil = require(ReplicatedStorage.Shared.Modules.Character.CharacterUtil)


const HunterEvents = ReplicatedStorage.Events.HunterEvents
const RunnerEvents = game.ReplicatedStorage.Events.RunnerEvents


local function OnTagEvent(player: Player, _target: Model)
    const character, target = CharacterUtil.IsAlive(player.Character, _target) 
    assert(character and target)

    target:AddTag(TagEnums.FROZEN_PLAYER)
end

local function OnUnfreezeEvent(player: Player, _target: Model)
     const character, target = CharacterUtil.IsAlive(player.Character, _target) 
    assert(character and target)

    target:RemoveTag(TagEnums.FROZEN_PLAYER)
end


HunterEvents.Tag.OnServerEvent:Connect(OnTagEvent)
RunnerEvents.Unfreeze.OnServerEvent:Connect(OnUnfreezeEvent)


return {}