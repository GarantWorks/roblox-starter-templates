-- Lightweight cooldown tracker
local CooldownManager = {}
local lastUsed: {[any]: number} = {}

function CooldownManager.IsReady(key: any, cooldownSeconds: number): boolean
	local now = os.clock()
	local prev = lastUsed[key]
	if prev and (now - prev) < cooldownSeconds then
		return false
	end
	return true
end

function CooldownManager.Consume(key: any, cooldownSeconds: number): boolean
	if not CooldownManager.IsReady(key, cooldownSeconds) then
		return false
	end
	lastUsed[key] = os.clock()
	return true
end

function CooldownManager.Clear(key: any)
	lastUsed[key] = nil
end

return CooldownManager
