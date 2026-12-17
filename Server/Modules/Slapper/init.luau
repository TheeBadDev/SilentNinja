


local ReplicatedStorage = game:GetService("ReplicatedStorage")


const equipSlapper = require(script.equipSlapper)
local _Maid = require(ReplicatedStorage.Shared.Libraries.Maid)


const SlapperFolder = ReplicatedStorage.Assets.Models.Slappers


local Slapper = {}
Slapper.__index = Slapper


type SlapperData = {
    Maid: _Maid.Type,
}

export type Interface = setmetatable<SlapperData, typeof(Slapper)>

function Slapper.new(character: Model, slapperName: string): Interface
    local self = setmetatable({
        Maid = _Maid.new(),
    }, Slapper)
    
    self:Execute(character,slapperName)

    return self
end


function Slapper.Execute(self: Interface, character: Model, slapperName: string)
    const model = SlapperFolder:FindFirstChild(slapperName)
    assert(model,`{slapperName} not found in {SlapperFolder} Folder`)

    equipSlapper(character,model)
end


function Slapper.Destroy(self: Interface)
    self.Maid:Destroy()
    for index, _ in pairs(self) do
        self[index] = nil
    end
end

return Slapper