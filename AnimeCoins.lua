local Players = game:GetService("Players")

local function setup(player)
    local stats = player:FindFirstChild("leaderstats")

    if not stats then
        stats = Instance.new("Folder")
        stats.Name = "leaderstats"
        stats.Parent = player
    end

    local coins = stats:FindFirstChild("Coins")

    if not coins then
        coins = Instance.new("IntValue")
        coins.Name = "Coins"
        coins.Value = 0
        coins.Parent = stats
    end

    while player.Parent do
        task.wait(1)
        coins.Value += 100
    end
end

Players.PlayerAdded:Connect(function(player)
    task.spawn(setup, player)
end)

for _, player in ipairs(Players:GetPlayers()) do
    task.spawn(setup, player)
end
