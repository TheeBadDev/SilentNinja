const ReplicatedStorage = game:GetService("ReplicatedStorage")


const INIT_FUNCTION_NAME = 'Init'
const MAIN_FUNCTION_NAME = 'Main'
const REQUIRE_STAGE = 'Require'
const REQUIRE_TIMEOUT = 5
const INIT_TIMEOUT = 5
const LOG_PREFIX = '[ModuleLoader]'


-- Loaded automatically by every Fire() call, direct children only, no extension required
const SHARED_LOGIC_FOLDER = ReplicatedStorage.Shared.Logic

local hasLoadedSharedLogic = false


export type Failure = {
	Module: ModuleScript,
	Stage: string,
	Message: string,
}

type Pending = { [ModuleScript]: boolean }


local function reportFailure(failures: { Failure }, moduleScript: ModuleScript, stage: string, message: string)
	table.insert(failures, { Module = moduleScript, Stage = stage, Message = message })
	warn(`{LOG_PREFIX} {moduleScript:GetFullName()} failed in {stage}: {message}`)
end

local function hasValidExtension(moduleName: string, extension: string): boolean
	return moduleName:sub(-#extension) == extension
end

local function safeGet(result: any, key: string): (boolean, unknown)
	return pcall(function()
		return result[key]
	end)
end

local function waitForPending(pending: Pending, timeout: number)
	const deadline = os.clock() + timeout
	while next(pending) and os.clock() < deadline do
		task.wait()
	end
end

local function runProtected(failures: { Failure }, moduleScript: ModuleScript, stage: string, callback: () -> ())
	const success, message = xpcall(callback, debug.traceback)
	if not success then
		reportFailure(failures, moduleScript, stage, tostring(message))
	end
end

local function getLifecycleFunction(failures: { Failure }, moduleScript: ModuleScript, moduleResult: any, functionName: string): (() -> ())?
	const success, candidate = safeGet(moduleResult, functionName)
	if not success then
		reportFailure(failures, moduleScript, functionName, `reading {functionName} errored: {candidate}`)
		return nil
	end
	if candidate == nil then return nil end
	if typeof(candidate) ~= "function" then
		reportFailure(failures, moduleScript, functionName, `{functionName} is a {typeof(candidate)}, expected a function`)
		return nil
	end
	return candidate :: () -> ()
end

local function getMainFunction(failures: { Failure }, moduleScript: ModuleScript, moduleResult: unknown): (() -> ())?
	if typeof(moduleResult) == "function" then
		return moduleResult :: () -> ()
	end
	if typeof(moduleResult) ~= "table" then return nil end
	return getLifecycleFunction(failures, moduleScript, moduleResult, MAIN_FUNCTION_NAME)
end

local function collectModules(folder: Instance, extension: string?): { ModuleScript }
	const moduleScripts = {}

	if extension then
		for _, moduleScript in folder:QueryDescendants('ModuleScript') do
			if hasValidExtension(moduleScript.Name, extension) then
				table.insert(moduleScripts, moduleScript)
			end
		end
	else
		for _, child in folder:GetChildren() do
			if child:IsA('ModuleScript') then
				table.insert(moduleScripts, child)
			end
		end
	end

	return moduleScripts
end

local function requireModules(failures: { Failure }, moduleScripts: { ModuleScript }): { [ModuleScript]: unknown }
	const results: { [ModuleScript]: unknown } = {}
	const pending: Pending = {}
	local closed = false

	for _, moduleScript in moduleScripts do
		pending[moduleScript] = true

		task.spawn(function()
			const success, result = xpcall(require, debug.traceback, moduleScript)
			pending[moduleScript] = nil

			if not success then
				reportFailure(failures, moduleScript, REQUIRE_STAGE, tostring(result))
				return
			end
			if closed then
				warn(`{LOG_PREFIX} {moduleScript:GetFullName()} finished loading after the timeout, so its Init and Main were skipped`)
				return
			end

			results[moduleScript] = result
		end)
	end

	waitForPending(pending, REQUIRE_TIMEOUT)
	closed = true

	for moduleScript in pending do
		reportFailure(failures, moduleScript, REQUIRE_STAGE, `still loading after {REQUIRE_TIMEOUT}s (it, or a module it requires, yields too long)`)
	end

	return results
end

local function ExecuteInitFunctions(failures: { Failure }, results: { [ModuleScript]: unknown })
	const pending: Pending = {}

	for moduleScript, moduleResult in results do
		if typeof(moduleResult) ~= "table" then continue end

		const init = getLifecycleFunction(failures, moduleScript, moduleResult, INIT_FUNCTION_NAME)
		if not init then continue end

		pending[moduleScript] = true
		task.spawn(function()
			runProtected(failures, moduleScript, INIT_FUNCTION_NAME, init)
			pending[moduleScript] = nil
		end)
	end

	waitForPending(pending, INIT_TIMEOUT)

	for moduleScript in pending do
		reportFailure(failures, moduleScript, INIT_FUNCTION_NAME, `still running after {INIT_TIMEOUT}s, so Main functions started without waiting for it`)
	end
end

local function ExecuteMainFunctions(failures: { Failure }, results: { [ModuleScript]: unknown })
	for moduleScript, moduleResult in results do
		const main = getMainFunction(failures, moduleScript, moduleResult)
		if not main then continue end

		task.spawn(runProtected, failures, moduleScript, MAIN_FUNCTION_NAME, main)
	end
end


return {
	Fire = function(folder: Instance, extension: string?): { Failure }
		assert(typeof(folder) == "Instance", `{LOG_PREFIX} folder must be an Instance, got {typeof(folder)}`)
		assert(extension == nil or typeof(extension) == "string", `{LOG_PREFIX} extension must be a string or nil, got {typeof(extension)}`)

		const failures: { Failure } = {}
		const moduleScripts = collectModules(folder, extension)

		if not hasLoadedSharedLogic and folder ~= SHARED_LOGIC_FOLDER then
			hasLoadedSharedLogic = true
			for _, moduleScript in collectModules(SHARED_LOGIC_FOLDER, nil) do
				table.insert(moduleScripts, moduleScript)
			end
		end

		const results = requireModules(failures, moduleScripts)

		ExecuteInitFunctions(failures, results)
		ExecuteMainFunctions(failures, results)

		return failures
	end,
}
