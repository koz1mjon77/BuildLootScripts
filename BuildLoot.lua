
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local event = Instance.new("RemoteEvent")
event.Name = "BuildLootEvent"
event.Parent = ReplicatedStorage

local rewards = {"Rare", "Epic", "Legendary"}

Players.PlayerAdded:Connect(function(player)
    player:SetAttribute("AntiKnockback", false)
end)

event.OnServerEvent:Connect(function(player, action, value)
    if action == "AntiKnockback" then
        player:SetAttribute("AntiKnockback", value == true)

    elseif action == "ChooseReward" then
        if table.find(rewards, value) then
            player:SetAttribute("SelectedReward", value)
            print(player.Name, "tanladi:", value)
        end
    end
end)
