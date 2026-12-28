local Players = game:GetService("Players")
local DataStoreService = game:GetService("DataStoreService")

local Store = DataStoreService:GetDataStore("AnimeCoins_V2")

local function createPlayer(player)
    local stats = Instance.new("Folder")
    stats.Name = "leaderstats"
    stats.Parent = player

    local coins = Instance.new("IntValue")
    coins.Name = "Coins"
    coins.Value = 0
    coins.Parent = stats

    local success, data = pcall(function()
        return Store:GetAsync("User_" .. player.UserId)
    end)

    if success then
        if typeof(data) == "number" then
            coins.Value = data
        end
    else
        warn("Coin yuklanmadi: " .. tostring(data))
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

local function savePlayer(player)
    local stats = player:FindFirstChild("leaderstats")
    local coins = stats and stats:FindFirstChild("Coins")

    if not coins then return end

    local success, err = pcall(function()
        Store:UpdateAsync("User_" .. player.UserId, function(oldValue)
            return coins.Value
        end)
    end)

    if not success then
        warn("Coin saqlash xatosi: " .. tostring(err))
    end
end

Players.PlayerAdded:Connect(createPlayer)
Players.PlayerRemoving:Connect(savePlayer)

game:BindToClose(function()
    for _, player in ipairs(Players:GetPlayers()) do
        savePlayer(player)
    end
end)
