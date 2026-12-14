export type AnimationID = string | number
export type KeyframeCallback = (markerName: string) -> ()

export type AnimationData = {
	Connection: RBXScriptConnection?,
	AnimationTrack: AnimationTrack,
	Animator: Animator,
}

export type AnimationAddress = {
	[string]: AnimationData
}

const ANIMATION_EXTENSION = "rbxassetid://"
const NO_CATEGORY = "None"
const CHILD_WAIT_TIMEOUT = 10

const Animations: {
	[Model]: {
		[string]: AnimationAddress
	}
} = {}

const Connections: { [Model]: RBXScriptConnection } = {}

local RemoveAll: (character: Model) -> ()

-- Helpers

local function sanitizeAnimationID(data: AnimationID): string
	if typeof(data) == "number" then
		return `{ANIMATION_EXTENSION}{data}`
	end
	return data
end

local function getAnimator(character: Model): Animator?
	const humanoid = character:FindFirstChildWhichIsA("Humanoid") or character:WaitForChild("Humanoid", CHILD_WAIT_TIMEOUT)
	if not humanoid then
		warn(`{script.Name} {character} has no Humanoid`)
		return nil
	end

	const animator = humanoid:FindFirstChildWhichIsA("Animator") or humanoid:WaitForChild("Animator", CHILD_WAIT_TIMEOUT)
	assert(animator, `{script.Name} {character} has no Animator object`)
	return animator :: Animator
end

local function getAnimation(animationID: string): Animation
	const animation = Instance.new("Animation")
	animation.AnimationId = animationID
	return animation
end

local function watchCharacter(character: Model)
	Connections[character] = character.AncestryChanged:Connect(function()
		if not character:IsDescendantOf(game) then
			RemoveAll(character)
		end
	end)
end

local function getAnimationAddress(character: Model, category: string): AnimationAddress
	if not Animations[character] then
		Animations[character] = {}
		watchCharacter(character)
	end
	Animations[character][category] = Animations[character][category] or {}
	return Animations[character][category]
end

local function findAnimationAddress(character: Model, category: string): AnimationAddress?
	const characterData = Animations[character]
	return if characterData then characterData[category] else nil
end

local function destroyAnimationData(data: AnimationData)
	if data.Connection then
		data.Connection:Disconnect()
	end
	data.AnimationTrack:Stop()
	data.AnimationTrack:Destroy()
end

local function findAnimationTrack(character: Model, category: string, animationID: AnimationID): AnimationTrack?
	const animationAddress = findAnimationAddress(character, category)
	if not animationAddress then return nil end

	const animationData = animationAddress[sanitizeAnimationID(animationID)]
	return if animationData then animationData.AnimationTrack else nil
end

--[[
	Loads an animation onto `character` and caches it under `category`.
	Optionally connects a `keyframeCallback` to `KeyframeReached`.
	Returns the loaded AnimationTrack, or nil if the character has no Humanoid.
	Sets up a one-time AncestryChanged watcher on the first load to auto-cleanup on removal.
]]
local function LoadAnimation(character: Model, animationID: AnimationID, category: string?, keyframeCallback: KeyframeCallback?): AnimationTrack?
	const resolvedCategory = category or NO_CATEGORY
	const resolvedID = sanitizeAnimationID(animationID)

	const cachedTrack = findAnimationTrack(character, resolvedCategory, resolvedID)
	if cachedTrack then return cachedTrack end

	const animator = getAnimator(character)
	if not animator then return nil end

	const loadedDuringWait = findAnimationTrack(character, resolvedCategory, resolvedID)
	if loadedDuringWait then return loadedDuringWait end

	const animation = getAnimation(resolvedID)
	const animationTrack = animator:LoadAnimation(animation)
	animation:Destroy()

	local keyframeConnection: RBXScriptConnection? = nil
	if keyframeCallback then
		keyframeConnection = animationTrack.KeyframeReached:Connect(keyframeCallback)
	end

	getAnimationAddress(character, resolvedCategory)[resolvedID] = {
		Connection = keyframeConnection,
		AnimationTrack = animationTrack,
		Animator = animator,
	}

	return animationTrack
end

--[[
	Plays a cached or newly loaded animation on `character`.
	Accepts optional `fadeTime`, `weight`, and `speed` parameters passed to `AnimationTrack:Play`.
]]
local function PlayAnimation(character: Model, animationID: AnimationID, category: string?, fadeTime: number?, weight: number?, speed: number?)
	const animationTrack = LoadAnimation(character, animationID, category)
	if animationTrack then
		animationTrack:Play(fadeTime, weight, speed)
	end
end

--[[
	Stops a cached animation on `character` without removing it from the cache.
	Use `Remove` instead if you want the track fully destroyed and cleaned up.
]]
local function StopAnimation(character: Model, animationID: AnimationID, category: string?)
	const track = findAnimationTrack(character, category or NO_CATEGORY, animationID)
	if track then
		track:Stop()
	end
end

--[[
	Disconnects the KeyframeReached connection for a specific animation, if one exists.
]]
local function DisconnectKeyframeConnection(character: Model, animationID: AnimationID, category: string?)
	const address = findAnimationAddress(character, category or NO_CATEGORY)
	if not address then return end

	const data = address[sanitizeAnimationID(animationID)]
	if data and data.Connection then
		data.Connection:Disconnect()
		data.Connection = nil
	end
end

--[[
	Returns the cached AnimationTrack for `character`, or nil if it hasn't been loaded yet.
]]
local function GetAnimationTrack(character: Model, animationID: AnimationID, category: string?): AnimationTrack?
	return findAnimationTrack(character, category or NO_CATEGORY, animationID)
end

--[[
	Returns all live AnimationTracks cached under `category` for `character`.
	Dead tracks (Animator removed) are pruned and their connections disconnected during this call.
]]
local function GetAnimationTrackList(character: Model, category: string?): {AnimationTrack}
	const tracks = {}
	const address = findAnimationAddress(character, category or NO_CATEGORY)
	if not address then return tracks end

	for id, data in address do
		if data.Animator:IsDescendantOf(game) then
			table.insert(tracks, data.AnimationTrack)
		else
			if data.Connection then -- FIX: disconnect before pruning
				data.Connection:Disconnect()
			end
			address[id] = nil
		end
	end
	return tracks
end

--[[
	Stops and destroys a single cached animation, disconnecting any keyframe connection.
]]
local function RemoveAnimation(character: Model, animationID: AnimationID, category: string?)
	const address = findAnimationAddress(character, category or NO_CATEGORY)
	if not address then return end

	const resolvedID = sanitizeAnimationID(animationID)
	const data = address[resolvedID]
	if not data then return end

	destroyAnimationData(data)
	address[resolvedID] = nil
end

--[[
	Stops and destroys all animations cached under `category` for `character`.
]]
local function RemoveAnimationInCategory(character: Model, category: string)
	const characterData = Animations[character]
	if not characterData then return end

	const address = characterData[category]
	if not address then return end

	for _, data in address do
		destroyAnimationData(data)
	end

	characterData[category] = nil
end

--[[
	Stops and destroys all animations across all categories for `character`,
	and removes the character entry from the cache entirely.
	Also disconnects the AncestryChanged watcher set up on first load.
]]
RemoveAll = function(character: Model)
	const characterData = Animations[character]
	if not characterData then return end

	for category in characterData do
		RemoveAnimationInCategory(character, category)
	end

	Animations[character] = nil

	if Connections[character] then
		Connections[character]:Disconnect()
		Connections[character] = nil
	end
end

return {
	Load             = LoadAnimation,
	Play             = PlayAnimation,
	Stop             = StopAnimation,

	DisconnectKeyframe = DisconnectKeyframeConnection,

	GetTrack         = GetAnimationTrack,
	GetList          = GetAnimationTrackList,

	Remove           = RemoveAnimation,
	RemoveInCategory = RemoveAnimationInCategory,
	RemoveAll        = RemoveAll,
}