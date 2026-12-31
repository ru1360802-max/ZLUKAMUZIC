-- ZLUKA MUSIC
-- Version 1.0

local Players = game:GetService("Players")
local SoundService = game:GetService("SoundService")

local player = Players.LocalPlayer
local sound = Instance.new("Sound")
sound.Name = "ZLUKA_MUSIC"
sound.Volume = 0.5
sound.Looped = true
sound.Parent = SoundService

local gui = Instance.new("ScreenGui")
gui.Name = "ZLUKA_MUSIC"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 300, 0, 190)
main.Position = UDim2.new(0.5, -150, 0.5, -95)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundTransparency = 1
title.Text = "ZLUKA MUSIC"
title.TextColor3 = Color3.fromRGB(180, 120, 220)
title.TextSize = 25
title.Font = Enum.Font.GothamBold
title.Parent = main

local input = Instance.new("TextBox")
input.Size = UDim2.new(0.85, 0, 0, 35)
input.Position = UDim2.new(0.075, 0, 0, 55)
input.PlaceholderText = "Enter Audio ID"
input.Text = ""
input.TextColor3 = Color3.new(1, 1, 1)
input.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
input.Parent = main

local function createButton(name, position)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0.38, 0, 0, 38)
    button.Position = position
    button.Text = name
    button.TextColor3 = Color3.new(1, 1, 1)
    button.BackgroundColor3 = Color3.fromRGB(113, 79, 153)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 15
    button.Parent = main

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = button

    return button
end

local play = createButton("PLAY", UDim2.new(0.08, 0, 0, 110))
local stop = createButton("STOP", UDim2.new(0.54, 0, 0, 110))

play.MouseButton1Click:Connect(function()
    local id = input.Text:match("%d+")

    if id then
        sound:Stop()
        sound.SoundId = "rbxassetid://" .. id
        sound:Play()
    end
end)

stop.MouseButton1Click:Connect(function()
    sound:Stop()
end)
