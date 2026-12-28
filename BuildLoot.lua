local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local flying = false
local speed = 60
local connection

local gui = Instance.new("ScreenGui")
gui.Name = "FlyMenu"
gui.Parent = player:WaitForChild("PlayerGui")

local button = Instance.new("TextButton")
button.Size = UDim2.new(0, 150, 0, 45)
button.Position = UDim2.new(0, 20, 0, 200)
button.Text = "FLY: OFF"
button.TextScaled = true
button.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
button.TextColor3 = Color3.new(1, 1, 1)
button.Parent = gui

local function stopFly()
    flying = false
    if connection then
        connection:Disconnect()
        connection = nil
    end
    local char = player.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum.PlatformStand = false end
    end
    button.Text = "FLY: OFF"
end

local function startFly()
    local char = player.Character
    if not char then return end

    local hum = char:FindFirstChildOfClass("Humanoid")
    local root = char:FindFirstChild("HumanoidRootPart")
    if not hum or not root then return end

    flying = true
    hum.PlatformStand = true
    button.Text = "FLY: ON"

    connection = RunService.RenderStepped:Connect(function()
        if not flying or not root.Parent then return end

        local camera = workspace.CurrentCamera
        local direction = hum.MoveDirection

        root.AssemblyLinearVelocity =
            direction * speed + Vector3.new(0, 10, 0)
    end)
end

button.MouseButton1Click:Connect(function()
    if flying then
        stopFly()
    else
        startFly()
    end
end)

player.CharacterAdded:Connect(function()
    stopFly()
end)
