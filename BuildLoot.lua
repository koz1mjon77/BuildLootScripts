
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local robux = 0
local enabled = false

local gui = Instance.new("ScreenGui")
gui.Name = "RobuxMenu"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 220, 0, 150)
frame.Position = UDim2.new(0.5, -110, 0.5, -75)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 35)
title.Text = "ROBux MENU"
title.TextScaled = true
title.TextColor3 = Color3.new(1, 1, 1)
title.BackgroundTransparency = 1
title.Parent = frame

local count = Instance.new("TextLabel")
count.Size = UDim2.new(1, 0, 0, 35)
count.Position = UDim2.new(0, 0, 0, 40)
count.Text = "Demo Robux: 0"
count.TextScaled = true
count.TextColor3 = Color3.new(1, 1, 1)
count.BackgroundTransparency = 1
count.Parent = frame

local toggle = Instance.new("TextButton")
toggle.Size = UDim2.new(0.8, 0, 0, 40)
toggle.Position = UDim2.new(0.1, 0, 0, 90)
toggle.Text = "ROBux: OFF"
toggle.TextScaled = true
toggle.Parent = frame

toggle.MouseButton1Click:Connect(function()
    enabled = not enabled

    toggle.Text = enabled and "ROBux: ON" or "ROBux: OFF"

    if enabled then
        task.spawn(function()
            while enabled do
                task.wait(10)
                if enabled then
                    robux += 100
                    count.Text = "Demo Robux: " .. robux
                end
            end
        end)
    end
end)
