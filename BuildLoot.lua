local Players = game:GetService("Players")
local player = Players.LocalPlayer

local speed = false
local normalSpeed = 16
local fastSpeed = 32

local gui = Instance.new("ScreenGui")
gui.Name = "SpeedMenu"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(180, 90)
frame.Position = UDim2.new(0, 20, 0.4, 0)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
frame.Active = true
frame.Parent = gui

local button = Instance.new("TextButton")
button.Size = UDim2.new(1, -20, 0, 45)
button.Position = UDim2.fromOffset(10, 35)
button.Text = "SPEED: OFF"
button.TextScaled = true
button.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 30)
title.Text = "⚡ SPEED MENU"
title.TextColor3 = Color3.new(1,1,1)
title.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
title.Parent = frame

local function updateSpeed()
    local character = player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")

    if humanoid then
        humanoid.WalkSpeed = speed and fastSpeed or normalSpeed
    end
end

button.MouseButton1Click:Connect(function()
    speed = not speed
    button.Text = speed and "SPEED: ON" or "SPEED: OFF"
    updateSpeed()
end)

player.CharacterAdded:Connect(function(character)
    character:WaitForChild("Humanoid")
    task.wait(0.2)
    updateSpeed()
end)
