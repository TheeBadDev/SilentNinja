local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")

local MaidModule = require(ReplicatedStorage.Shared.Libraries.Maid)
local Signal = require(ReplicatedStorage.Shared.Libraries.Signal)


const Player = Players.LocalPlayer
Player:WaitForChild('Backpack')

const Maid: MaidModule.Type = MaidModule.new()


const toolTable: {Tool} = {}
const destroyWatchers: {[Tool]: RBXScriptConnection} = {}

-- Tag state
const tagSignals: {[string]: {Added: any, Removed: any}} = {}
const activeTags: {[Tool]: {[string]: true}} = {} -- tags already announced per tool

const function GetTools(): {Tool}
	return table.clone(toolTable)
end

const Signals = {
	AddedSignal = Signal.new(),
	EquippedSignal = Signal.new(),
	UnequippedSignal = Signal.new(),
	DestroyedSignal = Signal.new(),
	GetDetected = GetTools,
}


-- Tag helpers
-- Dedupe through activeTags. Event never fires twice in a row for same tool and tag.

const function FireTagAdded(tool: Tool, tag: string)
	const signals = tagSignals[tag]
	if not signals then return end

	local fired = activeTags[tool]
	if not fired then
		fired = {}
		activeTags[tool] = fired
	end
	if fired[tag] then return end

	fired[tag] = true
	signals.Added:Fire(tool)
end

const function FireTagRemoved(tool: Tool, tag: string)
	const signals = tagSignals[tag]
	const fired = activeTags[tool]
	if not signals or not fired or not fired[tag] then return end

	fired[tag] = nil
	signals.Removed:Fire(tool)
end

const function SyncToolTags(tool: Tool)
	for tag in tagSignals do
		if tool:HasTag(tag) then
			FireTagAdded(tool, tag)
		end
	end
end

const function EnsureTag(tag: string)
	if tagSignals[tag] then return end

	tagSignals[tag] = {
		Added = Signal.new(),
		Removed = Signal.new(),
	}

	Maid[`TagAdded_{tag}`] = CollectionService:GetInstanceAddedSignal(tag):Connect(function(instance: Instance)
		if instance:IsA('Tool') and table.find(toolTable, instance) then
			FireTagAdded(instance, tag)
		end
	end)

	Maid[`TagRemoved_{tag}`] = CollectionService:GetInstanceRemovedSignal(tag):Connect(function(instance: Instance)
		if instance:IsA('Tool') then
			FireTagRemoved(instance, tag)
		end
	end)

	-- Tools already tracked and tagged. Mark them so replay works.
	for _, tool in toolTable do
		if tool:HasTag(tag) then
			FireTagAdded(tool, tag)
		end
	end
end


-- Public tag API

function Signals.OnTaggedAdded(tag: string, callback: (Tool) -> ()): any
	EnsureTag(tag)

	-- Replay tools already tagged
	for _, tool in toolTable do
		const fired = activeTags[tool]
		if fired and fired[tag] then
			task.spawn(callback, tool)
		end
	end

	return tagSignals[tag].Added:Connect(callback)
end

function Signals.OnTaggedRemoved(tag: string, callback: (Tool) -> ()): any
	EnsureTag(tag)
	return tagSignals[tag].Removed:Connect(callback)
end


-- Tool tracking

const function NewToolCheck(tool: Tool)
	if table.find(toolTable, tool) then return end
	table.insert(toolTable, tool)
	Signals.AddedSignal:Fire(tool)
	SyncToolTags(tool)
	task.wait()
	return
end

const function ToolFoundInCharacter(tool: Tool)
	NewToolCheck(tool)
	Signals.EquippedSignal:Fire(tool)
end

const function ToolFoundInBackPack(tool: Tool)
	NewToolCheck(tool)
	Signals.UnequippedSignal:Fire(tool)
end

const function ToolDestroyed(tool: Tool)
	-- Fire Removed for tags still active. Dedupe skips ones CollectionService already sent.
	const fired = activeTags[tool]
	if fired then
		for tag in table.clone(fired) do
			FireTagRemoved(tool, tag)
		end
	end
	activeTags[tool] = nil

	Signals.DestroyedSignal:Fire(tool)
	const index = table.find(toolTable, tool)
	if index then
		table.remove(toolTable, index)
	end
	destroyWatchers[tool] = nil
end

const function DetectToolDestroying(tool: Tool)
	if destroyWatchers[tool] then return end

	destroyWatchers[tool] = tool.AncestryChanged:Connect(function(_, parent: Instance?)
		if not parent then
			const conn = destroyWatchers[tool]
			if conn then
				conn:Disconnect()
			end
			ToolDestroyed(tool)
		end
	end)
end

const function CheckForTool(parent: Instance, child: Instance?)
	if not child or not child:IsA('Tool') then return end
	if parent:IsA('Model') then
		ToolFoundInCharacter(child)
	else
		ToolFoundInBackPack(child)
	end
	DetectToolDestroying(child)
end

const function CreateToolAddedConnection(instance: Instance)
	Maid[instance] = instance.ChildAdded:Connect(function(child)
		CheckForTool(instance, child)
	end)
end

const function FindTool(instance: Instance)
	for _, child in instance:GetChildren() do
		CheckForTool(instance, child)
	end
end


const function onBackpackAdded(backpack: Backpack)
	CreateToolAddedConnection(backpack)
	FindTool(backpack)
end

Player.ChildAdded:Connect(function(child)
	if child:IsA('Backpack') then
		onBackpackAdded(child)
	end
end)


Player.CharacterAdded:Connect(function(character)
	CreateToolAddedConnection(character)
	FindTool(character)
end)

if Player.Character then
	CreateToolAddedConnection(Player.Character)
	FindTool(Player.Character)
end

if Player:FindFirstChild('Backpack') then
	onBackpackAdded(Player.Backpack)
end



return Signals