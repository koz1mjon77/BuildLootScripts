
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local event = ReplicatedStorage:WaitForChild("BuildLootEvent")

local anti = false
local noclip = false
local lucky = false

local gui = Instance.new("ScreenGui")
gui.Name = "BuildLootMenu"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local open = Instance.new("TextButton")
open.Size = UDim2.fromOffset(65, 45)
open.Position = UDim2.new(1, -75, 0.5, 0)
open.Text = "MENU"
open.Parent = gui

local panel = Instance.new("Frame")
panel.Size = UDim2.fromOffset(230, 280)
panel.Position = UDim2.new(1, -240, 0.5, -140)
panel.BackgroundColor3 = Color3.fromRGB(25,25,25)
panel.Visible = false
panel.Parent = gui

open.MouseButton1Click:Connect(function()
    panel.Visible = not panel.Visible
end)

local function button(name, y, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(210, 40)
    b.Position = UDim2.fromOffset(10, y)
    b.Text = name .. ": OFF"
    b.Parent = panel

    b.MouseButton1Click:Connect(function()
        local state = callback()
        b.Text = name .. ": " .. (state and "ON" or "OFF")
    end)
end

button("Anti Knockback", 10, function()
    anti = not anti
    event:FireServer("AntiKnockback", anti)
    return anti
end)

button("No Clip", 60, function()
    noclip = not noclip
    return noclip
end)

button("Lucky Block Control", 110, function()
    lucky = not lucky
    return lucky
end)

local rewards = {"Rare", "Epic", "Legendary"}

for i, reward in ipairs(rewards) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(210, 35)
    b.Position = UDim2.fromOffset(10, 160 + (i-1)*38)
    b.Text = reward
    b.Parent = panel

    b.MouseButton1Click:Connect(function()
        if lucky then
            event:FireServer("ChooseReward", reward)
        end
    end)
end

RunService.Stepped:Connect(function()
    if not noclip then return end

    local character = player.Character
    if not character then return end

    for _, part in ipairs(character:GetDescendants()) do
        if part:IsA("BasePart") then
            part.CanCollide = false
        end
    end
end)
