
const Players = game:GetService("Players")


export type StringValueName = "climb" | "fall" | "idle" | "jump" | "run" | "sit" | "toolnone" | "walk"

export type AnimationName = "ClimbAnim" | "FallAnim" | "Animation1" | "Animation2" | "JumpAnim" | "RunAnim" | "SitAnim" | "ToolNoneAnim" | "WalkAnim"


const Player = Players.LocalPlayer


const ANIMATE_SCRIPT_NAME = "Animate"
const ANIMATION_WEIGHT_NAME = "Weight"


local function getAnimateScript(): LocalScript?
	const character = Player.Character
	const animateScript = character and character:WaitForChild(ANIMATE_SCRIPT_NAME,5) :: LocalScript

	if not animateScript then
		warn(`{character} character has no {ANIMATE_SCRIPT_NAME} script`)
		return
	else
		return animateScript
	end
end

local function createWeightValue(value: number): NumberValue
	const numberValue = Instance.new("NumberValue")
	numberValue.Name = ANIMATION_WEIGHT_NAME
	numberValue.Value = value
	return numberValue
end

local function createStringValue(name: StringValueName, animations: {Animation}): StringValue
	const stringValue = Instance.new("StringValue")
	stringValue.Name = name

	for _, animation in animations do
		animation.Parent = stringValue
	end

	return stringValue
end

local function createAnimationClone(animation: Animation, animationName: AnimationName, weight: number?): Animation
	const animationClone = animation:Clone()
	animationClone.Name = animationName

	if weight then
		const weightValue = createWeightValue(weight)
		weightValue.Parent = animationClone
	end

	return animationClone
end

local function deleteExistingAnimationConfig(animationConfigName: StringValueName)
	const animateScript = getAnimateScript()
	const existingStringValue = animateScript and animateScript:FindFirstChild(animationConfigName)

	if existingStringValue then
		existingStringValue:Destroy()
	end
end

local function parentNewStringValue(newStringValue: StringValue)
	const animateScript = getAnimateScript()

	if not animateScript then
		newStringValue:Destroy()
		return
	else
		newStringValue.Parent = animateScript
	end
end

local function updateAnimateScriptValue(name: StringValueName,animations: {Animation})
	deleteExistingAnimationConfig(name)

	const newStringValue = createStringValue(name, animations)
	parentNewStringValue(newStringValue)
end


local function ChangeClimb(newAnimation: Animation, weight: number?)
	const animation = createAnimationClone(newAnimation,"ClimbAnim",weight)
	updateAnimateScriptValue("climb", {animation})
end

local function ChangeFall(newAnimation: Animation, weight: number?)
	const animation = createAnimationClone(newAnimation,"FallAnim",weight)
	updateAnimateScriptValue("fall", {animation})
end

local function ChangeIdle(newAnimations: {Animation}, weights: {number}?)
	assert(newAnimations[1])
	const weight1 = weights and weights[1] or 9
	const weight2 = weights and weights[2] or 1
	const newAnimation1 = newAnimations[1]
	const newAnimation2 = newAnimations[2] or newAnimation1

	const animation1 = createAnimationClone(newAnimation1,"Animation1",weight1)
	const animation2 = createAnimationClone(newAnimation2,"Animation2",weight2)
	updateAnimateScriptValue("idle", {animation1, animation2})
end

local function ChangeJump(newAnimation: Animation, weight: number?)
	const animation = createAnimationClone(newAnimation,"JumpAnim",weight)
	updateAnimateScriptValue("jump", {animation})
end

local function ChangeRun(newAnimation: Animation, weight: number?)
	const animation = createAnimationClone(newAnimation,"RunAnim",weight)
	updateAnimateScriptValue("run", {animation})
end

local function ChangeSit(newAnimation: Animation, weight: number?)
	const animation = createAnimationClone(newAnimation,"SitAnim",weight)
	updateAnimateScriptValue("sit", {animation})
end

local function ChangeToolnone(newAnimation: Animation, weight: number?)
	const animation = createAnimationClone(newAnimation,"ToolNoneAnim",weight)
	updateAnimateScriptValue("toolnone", {animation})
end

local function ChangeWalk(newAnimation: Animation, weight: number?)
	const animation = createAnimationClone(newAnimation,"WalkAnim",weight)
	updateAnimateScriptValue("walk", {animation})
end

return {
	Climb = ChangeClimb,
	Fall = ChangeFall,
	Idle = ChangeIdle,
	Jump = ChangeJump,
	Run = ChangeRun,
	Sit = ChangeSit,
	Toolnone = ChangeToolnone,
	Walk = ChangeWalk,
	Reset = deleteExistingAnimationConfig,
}