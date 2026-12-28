
local Players = game:GetService("Players")
local DataStoreService = game:GetService("DataStoreService")

local Store = DataStoreService:GetDataStore("AnimeCoins_V1")

local function loadCoins(player)
    local stats = Instance.new("Folder")
    stats.Name = "leaderstats"
    stats.Parent = player

    local coins = Instance.new("IntValue")
    coins.Name = "Coins"
    coins.Value = 0
    coins.Parent = stats

    local success, data = pcall(function()
        return Store:GetAsync("Player_" .. player.UserId)
    end)

    if success and type(data) == "number" then
        coins.Value = data
    elseif not success then
        warn("Coin yuklashda xato: " .. player.Name)
    end

    task.spawn(function()
        while player.Parent do
            task.wait(1)
            if player.Parent then
                coins.Value += 10
            end
        end
    end)
end

local function saveCoins(player)
    local stats = player:FindFirstChild("leaderstats")
    local coins = stats and stats:FindFirstChild("Coins")
    if not coins then return end

    local success, err = pcall(function()
        Store:UpdateAsync("Player_" .. player.UserId, function()
            return coins.Value
        end)
    end)

    if not success then
        warn("Coin saqlashda xato: " .. tostring(err))
    end
end

Players.PlayerAdded:Connect(loadCoins)
Players.PlayerRemoving:Connect(saveCoins)

game:BindToClose(function()
    for _, player in ipairs(Players:GetPlayers()) do
        saveCoins(player)
    end
end)
