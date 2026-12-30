
-- BUILD LOOT SERVER
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local function setup(player)
    local function characterAdded(char)
        local hum = char:WaitForChild("Humanoid")

        hum.HealthChanged:Connect(function()
            if player:GetAttribute("GodMode") and hum.Health > 0 then
                hum.Health = hum.MaxHealth
            end
        end)
    end

    player.CharacterAdded:Connect(characterAdded)
    if player.Character then
        task.spawn(characterAdded, player.Character)
    end
end

Players.PlayerAdded:Connect(setup)
for _, p in ipairs(Players:GetPlayers()) do
    task.spawn(setup, p)
end
