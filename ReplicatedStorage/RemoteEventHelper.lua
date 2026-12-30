-- Safe RemoteEvent registry for ReplicatedStorage
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local RemoteEventHelper = {}
local FOLDER_NAME = "Remotes"

local function getOrCreateFolder()
	local folder = ReplicatedStorage:FindFirstChild(FOLDER_NAME)
	if not folder and RunService:IsServer() then
		folder = Instance.new("Folder")
		folder.Name = FOLDER_NAME
		folder.Parent = ReplicatedStorage
	end
	return folder
end

function RemoteEventHelper.GetEvent(name: string): RemoteEvent?
	local folder = getOrCreateFolder()
	if RunService:IsServer() then
		if not folder then return nil end
		local remote = folder:FindFirstChild(name)
		if not remote then
			remote = Instance.new("RemoteEvent")
			remote.Name = name
			remote.Parent = folder
		end
		return remote :: RemoteEvent
	else
		local targetFolder = folder or ReplicatedStorage:WaitForChild(FOLDER_NAME, 10)
		if not targetFolder then return nil end
		return targetFolder:WaitForChild(name, 10) :: RemoteEvent?
	end
end

return RemoteEventHelper
