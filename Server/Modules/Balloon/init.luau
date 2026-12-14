


local ReplicatedStorage = game:GetService("ReplicatedStorage")

const createBalloonTool = require(script.createBalloonTool)
local _Maid = require(ReplicatedStorage.Shared.Libraries.Maid)

local Balloon = {}
Balloon.__index = Balloon

type BalloonData = {
    Maid: _Maid.Type,
    Character: Model,
}

export type Interface = setmetatable<BalloonData, typeof(Balloon)>

function Balloon.new(character: Model): Interface
    local self = setmetatable({
        Maid = _Maid.new(),
        Character = character,
    }, Balloon)
    
    self:Execute()
    
    return self
end


function Balloon.Execute(self: Interface)
    const tool = createBalloonTool.Fire()
    self.Maid:GiveTask(tool)
    tool.Parent = self.Character
end

function Balloon.Destroy(self: Interface)
    self.Maid:Destroy()
    for index, _ in pairs(self) do
        self[index] = nil
    end
end

return Balloon