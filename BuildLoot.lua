local Players = game:GetService("Players")

local function setInvisible(character, state)
	for _, obj in ipairs(character:GetDescendants()) do
		if obj:IsA("BasePart") then
			obj.Transparency = state and 1 or 0
		elseif obj:IsA("Decal") then
			obj.Transparency = state and 1 or 0
	end
	end
end

Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function(character)
		task.wait(1)
		setInvisible(character, false)
	end)
end)

local remote = Instance.new("RemoteEvent")
remote.Name = "InvisibleEvent"
remote.Parent = game.ReplicatedStorage

remote.OnServerEvent:Connect(function(player, state)
	if typeof(state) ~= "boolean" then return end
	if player.Character then
		setInvisible(player.Character, state)
	end
end)
