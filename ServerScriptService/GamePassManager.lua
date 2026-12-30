-- Cached GamePass checker and purchase handler
local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")

local GamePassManager = {}
local cache: {[number]: {[number]: boolean}} = {}

function GamePassManager.OwnsPass(player: Player, passId: number): boolean
	local userId = player.UserId
	cache[userId] = cache[userId] or {}

	if cache[userId][passId] ~= nil then
		return cache[userId][passId]
	end

	local ok, owns = pcall(function()
		return MarketplaceService:UserOwnsGamePassAsync(userId, passId)
	end)

	local result = ok and owns or false
	cache[userId][passId] = result
	return result
end

MarketplaceService.PromptGamePassPurchaseFinished:Connect(function(player, passId, wasPurchased)
	if not wasPurchased then return end
	local userId = player.UserId
	cache[userId] = cache[userId] or {}
	cache[userId][passId] = true
end)

Players.PlayerRemoving:Connect(function(player)
	cache[player.UserId] = nil
end)

return GamePassManager
