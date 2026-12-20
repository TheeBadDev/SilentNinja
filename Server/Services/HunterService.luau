
const ReplicatedStorage = game:GetService("ReplicatedStorage")


const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)
const CharacterUtil = require(ReplicatedStorage.Shared.Modules.Character.CharacterUtil)
const ParticleUtil = require(ReplicatedStorage.Shared.Utils.ParticleUtil)
const SoundUtil = require(ReplicatedStorage.Shared.Utils.SoundUtil)


const HunterEvents = ReplicatedStorage.Events.HunterEvents
const RunnerEvents = game.ReplicatedStorage.Events.RunnerEvents

const ParticleEmitters = ReplicatedStorage.Assets.ParticleEmitters

const smackSound = ReplicatedStorage.Assets.Sounds.SFX.Smack


local function OnTagEvent(player: Player, _target: Model)
    const character, target: Model = CharacterUtil.IsAlive(player.Character, _target) 
    assert(character and target)

    const targetCFrame = target:GetPivot()

    ParticleUtil.EmitParticlesAtPosition(ParticleEmitters.Hit1, targetCFrame.Position)
    SoundUtil.AtPosition(smackSound,targetCFrame.Position)
    
    task.wait(0.2)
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