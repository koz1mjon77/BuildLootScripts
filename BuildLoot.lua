local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")

local event = RS:FindFirstChild("TeleportEvent")

if not event then
    event = Instance.new("RemoteEvent")
    event.Name = "TeleportEvent"
    event.Parent = RS
end

local positions = {}
local cooldown = {}

event.OnServerEvent:Connect(function(player, action)
    if action == "SET" then
        local char = player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")

        if root then
            positions[player] = root.CFrame
            event:FireClient(player, "SAVED")
        end

    elseif action == "TP" then
        if cooldown[player] or not positions[player] then return end

        local char = player.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")

        if not char or not hum or hum.Health <= 0 then return end

        cooldown[player] = true
        char:PivotTo(positions[player] + Vector3.new(0, 4, 0))

        task.delay(2, function()
            cooldown[player] = nil
        end)
    end
end)

Players.PlayerRemoving:Connect(function(player)
    positions[player] = nil
    cooldown[player] = nil
end)
