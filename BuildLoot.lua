local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local event = Instance.new("RemoteEvent")
event.Name = "CustomTeleportEvent"
event.Parent = ReplicatedStorage

local savedPositions = {}
local cooldown = {}

event.OnServerEvent:Connect(function(player, action)
    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")

    if not root then return end

    if action == "SET" then
        savedPositions[player] = root.CFrame
        event:FireClient(player, "SAVED")

    elseif action == "TELEPORT" then
        if not savedPositions[player] then return end
        if cooldown[player] then return end

        cooldown[player] = true

        character:PivotTo(
            savedPositions[player] + Vector3.new(0, 3, 0)
        )

        task.delay(2, function()
            cooldown[player] = nil
        end)
    end
end)

Players.PlayerRemoving:Connect(function(player)
    savedPositions[player] = nil
    cooldown[player] = nil
end)
