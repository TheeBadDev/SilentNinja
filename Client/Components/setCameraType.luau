const Workspace = game:GetService("Workspace")


const DEFAULT_CAMERA_TYPE = Enum.CameraType.Custom


return function(cameraType: Enum.CameraType?)
	const camera = Workspace.CurrentCamera :: Camera
	camera.CameraType = cameraType or DEFAULT_CAMERA_TYPE
end
