
const ReplicatedStorage = game:GetService("ReplicatedStorage")


const Maid = require(ReplicatedStorage.Shared.Libraries.Maid)
const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)

const ToolDetector = require(ReplicatedStorage.Client.Modules.ToolDetector)


const _Maid = Maid.new()



local function Activated()
    print('Tool Activated')
end

local function onToolAdded(tool: Tool)
    _Maid['Activated'] = tool.Activated:Connect(Activated)
end


ToolDetector.OnTaggedAdded(TagEnums.KUNAI_TOOL, onToolAdded)

return {}