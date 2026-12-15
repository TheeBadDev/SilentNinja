const EFFECT_CLASSES = { "ParticleEmitter", "Beam", "Trail", "Fire", "Smoke", "Sparkles" }

local function IsEffect(instance: Instance): boolean
    for _, className in EFFECT_CLASSES do
        if instance:IsA(className) then
            return true
        end
    end
    return false
end

local function Hide(effect: ParticleEmitter): () -> ()
    const wasEnabled = effect.Enabled
    effect.Enabled = false
    if effect:IsA("ParticleEmitter") then
        effect:Clear()
    end

    return function()
        effect.Enabled = wasEnabled
    end
end

return {
    IsEffect = IsEffect,
    Hide = Hide,
}