
const ReplicatedStorage = game:GetService("ReplicatedStorage")
const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)

const BalloonTools = ReplicatedStorage.Assets.Tools.Balloon
const Template = BalloonTools.Red


local function CreateBalloonTool(): Tool
    const tool = Template:Clone()
    tool:AddTag(TagEnums.BALLOON)
    return tool
end

return {
    Fire = CreateBalloonTool
}