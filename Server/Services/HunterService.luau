
const ReplicatedStorage = game:GetService("ReplicatedStorage")
const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)
const CharacterUtil = require(ReplicatedStorage.Shared.Modules.Character.CharacterUtil)


const HunterEvents = ReplicatedStorage.Events.HunterEvents


local function OnTagEvent(player: Player, target: Model)
    print(player,target)
    if not CharacterUtil.Character(target) then return end

    const character = CharacterUtil.Character(player.Character)
    assert(character)

    target:AddTag(TagEnums.FROZEN_PLAYER)
end


HunterEvents.Tag.OnServerEvent:Connect(OnTagEvent)

return {}