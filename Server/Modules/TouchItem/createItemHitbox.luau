
const ReplicatedStorage = game:GetService("ReplicatedStorage")


const ConstraintUtil = require(ReplicatedStorage.Shared.Utils.ConstraintUtil)


local partTemplate = Instance.new("Part")
partTemplate.CanCollide = false
partTemplate.CanQuery = false
partTemplate.Anchored = false
partTemplate.Massless = true

partTemplate.Transparency = 0.8



return function(model: Model): BasePart
    assert(model.PrimaryPart,`{model} model has no PrimaryPart`)

    const part = partTemplate:Clone()
    const modelCFrame, modelSize = model:GetBoundingBox()
    
    part.Size = modelSize
    part.CFrame = modelCFrame
    ConstraintUtil.Weld(model.PrimaryPart, part)

    
    part.Parent = model

    return part
end