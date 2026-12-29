local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local event = Instance.new("RemoteEvent")
event.Name = "BaseTeleportEvent"
event.Parent = ReplicatedStorage

event.OnServerEvent:Connect(function(player)
    local base = workspace:FindFirstChild("Base")
    local character = player.Character

    if not base or not character then return end

    local root = character:FindFirstChild("HumanoidRootPart")
    if not root then return end

    root.CFrame = base.CFrame * CFrame.new(0, 4, -8)
end)
