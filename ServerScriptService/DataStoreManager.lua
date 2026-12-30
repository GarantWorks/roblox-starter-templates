-- Simple Auto-Saving DataStore Module for Roblox Studio
local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")

local PlayerDataStore = DataStoreService:GetDataStore("PlayerSaveData_v1")

local function loadData(player)
	local leaderstats = player:WaitForChild("leaderstats", 10)
	if not leaderstats then return end

	local coins = leaderstats:WaitForChild("Coins", 5)
	if not coins then return end

	local success, savedData = pcall(function()
		return PlayerDataStore:GetAsync("Player_" .. player.UserId)
	end)

	if success and savedData then
		if savedData.Coins then
			coins.Value = savedData.Coins
		end
		print("Data loaded successfully for " .. player.Name)
	else
		print("No saved data found or error loading for " .. player.Name .. ", using default values")
	end
end

local function saveData(player)
	local leaderstats = player:FindFirstChild("leaderstats")
	if not leaderstats then return end

	local coins = leaderstats:FindFirstChild("Coins")
	if not coins then return end

	local dataToSave = {
		Coins = coins.Value
	}

	local success, err = pcall(function()
		PlayerDataStore:SetAsync("Player_" .. player.UserId, dataToSave)
	end)

	if success then
		print("Data saved successfully for " .. player.Name)
	else
		warn("Failed to save data for " .. player.Name .. ": " .. tostring(err))
	end
end

Players.PlayerAdded:Connect(loadData)
Players.PlayerRemoving:Connect(saveData)

-- Save data if game/server crashes or closes unexpectedly
game:BindToClose(function()
	for _, player in ipairs(Players:GetPlayers()) do
		saveData(player)
	end
end)
