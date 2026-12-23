

local ReplicatedStorage = game:GetService("ReplicatedStorage")


const Maid = require(ReplicatedStorage.Shared.Libraries.Maid)
const DestroyUtil = require(ReplicatedStorage.Shared.Utils.DestroyUtil)
const ParticleUtil = require(ReplicatedStorage.Shared.Utils.ParticleUtil)
const SoundUtil = require(ReplicatedStorage.Shared.Utils.SoundUtil)

const createIceBlock = require(script.createIceBlock)
const tweenIceBlock = require(script.tweenIceBlock)
const updateNetworkOwnerOnTouch = require(script.updateNetworkOwnerOnTouch)


const _Maid = Maid.new()


const SFXFolder = ReplicatedStorage.Assets.Sounds.SFX
const EffectFolder = ReplicatedStorage.Assets.ParticleEmitters

const FreezeSound = SFXFolder.Freeze
const FreezeParticle = EffectFolder.ForceFieldBreak01

const TWEEN_DURATION = 0.6
const SMALL_CUBE_SIZE = Vector3.zero


local function CreateIceBlock(target: Model, customSize: Vector3?): BasePart
    const iceBlock = createIceBlock(target,customSize)
    _Maid[target] = iceBlock

    SoundUtil.InInstance(FreezeSound, target)
    ParticleUtil.EmitParticlesAtPosition(FreezeParticle, target:GetPivot().Position)
    

    DestroyUtil.Callback(target, function()
        _Maid[target] = nil
    end)

    return iceBlock
end



local function CreatePlayerIceBlock(target: Model)
    const iceBlock = CreateIceBlock(target,SMALL_CUBE_SIZE)

    tweenIceBlock(iceBlock,TWEEN_DURATION,target)
    updateNetworkOwnerOnTouch.Fire(iceBlock)
    
end
local function RemoveIceBlock(target: Model)
    _Maid[target] = nil
end


return {
    TweenDuration = TWEEN_DURATION,
    create = CreatePlayerIceBlock,
    remove = RemoveIceBlock,
}