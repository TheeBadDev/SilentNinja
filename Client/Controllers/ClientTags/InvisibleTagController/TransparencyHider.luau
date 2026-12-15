const HIDDEN_TRANSPARENCY = 1
const VISUAL_CLASSES = { "BasePart", "Decal" }

local function IsVisual(instance: Instance): boolean
    for _, className in VISUAL_CLASSES do
        if instance:IsA(className) then
            return true
        end
    end
    return false
end

local function Hide(visual: BasePart): () -> ()
    local originalTransparency = visual.Transparency
    visual.Transparency = HIDDEN_TRANSPARENCY

    const transparencyConnection = visual:GetPropertyChangedSignal("Transparency"):Connect(function()
        if visual.Transparency ~= HIDDEN_TRANSPARENCY then
            originalTransparency = visual.Transparency
            visual.Transparency = HIDDEN_TRANSPARENCY
        end
    end)

    return function()
        transparencyConnection:Disconnect()
        visual.Transparency = originalTransparency
    end
end

return {
    IsVisual = IsVisual,
    Hide = Hide,
}