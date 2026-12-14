
const StarterPlayer = game:GetService("StarterPlayer")


const PlayerModule = StarterPlayer:WaitForChild('PlayerModule')
const CameraModule = require(PlayerModule:WaitForChild('CameraModule'))

const controller = CameraModule.activeMouseLockController

local isForced = false


-- While forced on, undo any toggle that would turn it back off
controller:GetBindableToggleEvent():Connect(function()
    if isForced and not controller:GetIsMouseLocked() then
        controller:SetMouseLocked(true)
    end
end)

local function EnableShiftlock()
    isForced = false
    controller:EnableMouseLock(true)
    controller:SetMouseLocked(true)
end

local function DisableShiftlock()
    isForced = false
    controller:SetForceEnabled(false)
    controller:EnableMouseLock(false)
end

-- Can not be turned off my user, need to manually disable
local function ForceEnableShiftLock()
    isForced = true
    controller:SetForceEnabled(true)
    controller:EnableMouseLock(true)
    controller:SetMouseLocked(true)
end


return {
    Enable = EnableShiftlock,
    Disable = DisableShiftlock,
    ForceEnable = ForceEnableShiftLock,
}