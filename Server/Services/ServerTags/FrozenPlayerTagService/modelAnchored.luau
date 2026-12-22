


local function setPartsAnchored(model: Model, value: boolean)
     for _, part: BasePart in model:QueryDescendants(`BasePart`) do
        part.Anchored = value
    end
end

return {
    SetEnabled = setPartsAnchored,
}