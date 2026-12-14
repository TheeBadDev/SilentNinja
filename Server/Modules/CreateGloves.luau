


export type Props = {
	Color: Color3?,
	BrickColor: BrickColor?,
}


const DEFAULT_COLOR = Color3.new(1, 0, 0)
const MODEL_NAME = 'Gloves'
const HANDLE_NAMES = { 'RightHandle', 'LeftHandle' }
const GLOVE_SIZE = Vector3.new(1.2, 1.26, 1.26)


local function CreateGloves(props: Props?): Model
	const options: Props = props or {}
	const color = options.Color or (if options.BrickColor then options.BrickColor.Color else DEFAULT_COLOR)
	const model = Instance.new('Model')
	model.Name = MODEL_NAME

	for _, handleName in HANDLE_NAMES do
		const handle = Instance.new('Part')
		handle.Name = handleName
		handle.Size = GLOVE_SIZE
		handle.Color = color
		handle.CanCollide = false
		handle.Massless = true
		handle.Parent = model
	end

	return model
end


return {
	Fire = CreateGloves,
}