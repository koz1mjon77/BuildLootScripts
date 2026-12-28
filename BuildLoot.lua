
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local event = Instance.new("RemoteEvent")
event.Name = "InvisibleEvent"
event.Parent = ReplicatedStorage

local saved = {}

local function setInvisible(player, enabled)
	local character = player.Character
	if not character then return end

	if enabled then
		saved[player] = {}

		for _, obj in ipairs(character:GetDescendants()) do
			if obj:IsA("BasePart") or obj:IsA("Decal") then
				saved[player][obj] = obj.Transparency
				obj.Transparency = 1
			elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") then
				saved[player][obj] = obj.Enabled
				obj.Enabled = false
			end
		end
	else
		if saved[player] then
			for obj, value in pairs(saved[player]) do
				if obj and obj.Parent then
					if obj:IsA("BasePart") or obj:IsA("Decal") then
						obj.Transparency = value
					elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") then
						obj.Enabled = value
					end
				end
			end
		end
		saved[player] = nil
	end
end

event.OnServerEvent:Connect(function(player, enabled)
	if typeof(enabled) ~= "boolean" then return end
	setInvisible(player, enabled)
end)

Players.PlayerRemoving:Connect(function(player)
	saved[player] = nil
end)
