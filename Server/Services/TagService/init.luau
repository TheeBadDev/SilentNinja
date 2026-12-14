
const ReplicatedStorage = game:GetService("ReplicatedStorage")


const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)
const TagLoader = require(ReplicatedStorage.Shared.Modules.Loaders.TagLoader)

const BombTag = require(script.BombTag)
const SquareTag = require(script.SquareTag)
const FlagTag = require(script.FlagTag)



const list = {
	[TagEnums.BOMB] = BombTag,
	[TagEnums.SQUARE] = SquareTag,
	[TagEnums.FLAG] = FlagTag,
}


return function()
	TagLoader(list)
end