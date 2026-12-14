const ReplicatedStorage = game:GetService("ReplicatedStorage")
const RunService = game:GetService("RunService")


const NAME = 'SyncedUI'
const PARENT = ReplicatedStorage

local function findFolder(): Folder?
	return PARENT:FindFirstChild(NAME) :: Folder?
end

local function createFolder(): Folder
	const folder = Instance.new("Folder")
	folder.Name = NAME
	folder.Parent = PARENT
	return folder
end


return function(): Folder
	const existing = findFolder()

	if RunService:IsServer() then
		return existing or createFolder()
	end

	if not existing then
		error(`SyncFolder: {PARENT:GetFullName()}.{NAME} not found on the client. The server must create it first.`)
	end

	return existing
end