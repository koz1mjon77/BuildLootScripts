local Players = game:GetService("Players")
local player = Players.LocalPlayer

local savedPosition
local enabled = true

local gui = Instance.new("ScreenGui")
gui.Name = "CustomTeleport"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(190, 160)
frame.Position = UDim2.new(0, 20, 0.5, -80)
frame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
frame.Parent = gui

local function makeButton(text, y)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -20, 0, 35)
    button.Position = UDim2.fromOffset(10, y)
    button.Text = text
    button.TextScaled = true
    button.Parent = frame
    return button
end

local setButton = makeButton("SET POSITION", 10)
local teleportButton = makeButton("TELEPORT", 55)
local toggleButton = makeButton("ON / OFF", 100)

setButton.MouseButton1Click:Connect(function()
    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if root then
        savedPosition = root.CFrame
        setButton.Text = "SAVED!"
    end
end)

teleportButton.MouseButton1Click:Connect(function()
    if not enabled or not savedPosition then return end

    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if root then
        root.CFrame = savedPosition + Vector3.new(0, 3, 0)
    end
end)

toggleButton.MouseButton1Click:Connect(function()
    enabled = not enabled
    toggleButton.Text = enabled and "ON" or "OFF"
end)
