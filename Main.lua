-- 
-- ZLUKA MUSIC 2.0
-- LocalScript for your own Roblox experience

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local PURPLE = Color3.fromRGB(113, 79, 153)
local DARK = Color3.fromRGB(18, 16, 23)
local PANEL = Color3.fromRGB(34, 30, 42)
local WHITE = Color3.fromRGB(245, 240, 250)

local old = playerGui:FindFirstChild("ZLUKA_MUSIC")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "ZLUKA_MUSIC"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(320, 330)
main.Position = UDim2.new(0.5, -160, 0.5, -165)
main.BackgroundColor3 = DARK
main.BorderSizePixel = 0
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 16)
corner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = PURPLE
stroke.Thickness = 2
stroke.Parent = main

local function label(parent, text, size, position, color)
    local item = Instance.new("TextLabel")
    item.BackgroundTransparency = 1
    item.Text = text
    item.TextSize = size
    item.Position = position
    item.Size = UDim2.new(1, -24, 0, 30)
    item.TextColor3 = color or WHITE
    item.Font = Enum.Font.GothamBold
    item.TextXAlignment = Enum.TextXAlignment.Left
    item.Parent = parent
    return item
end

local function button(parent, text, position, size)
    local item = Instance.new("TextButton")
    item.Text = text
    item.Size = size
    item.Position = position
    item.BackgroundColor3 = PURPLE
    item.TextColor3 = WHITE
    item.Font = Enum.Font.GothamBold
    item.TextSize = 15
    item.BorderSizePixel = 0
    item.Parent = parent

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 9)
    c.Parent = item

    return item
end

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 48)
header.BackgroundTransparency = 1
header.Parent = main

label(header, "ZLUKA MUSIC", 21, UDim2.fromOffset(15, 9), Color3.fromRGB(190, 150, 225))

local close = button(header, "×", UDim2.new(1, -42, 0, 7), UDim2.fromOffset(32, 32))
local minimize = button(header, "−", UDim2.new(1, -82, 0, 7), UDim2.fromOffset(32, 32))

local now = Instance.new("Frame")
now.Position = UDim2.fromOffset(14, 58)
now.Size = UDim2.new(1, -28, 0, 65)
now.BackgroundColor3 = PANEL
now.BorderSizePixel = 0
now.Parent = main

Instance.new("UICorner", now).CornerRadius = UDim.new(0, 10)

label(now, "NOW PLAYING", 11, UDim2.fromOffset(12, 5), Color3.fromRGB(180, 150, 200))
local status = label(now, "Nothing playing", 15, UDim2.fromOffset(12, 29))

local input = Instance.new("TextBox")
input.Position = UDim2.fromOffset(14, 138)
input.Size = UDim2.new(1, -28, 0, 42)
input.BackgroundColor3 = PANEL
input.PlaceholderText = "Enter Audio ID"
input.PlaceholderColor3 = Color3.fromRGB(160, 150, 170)
input.Text = ""
input.TextColor3 = WHITE
input.TextSize = 15
input.Font = Enum.Font.Gotham
input.ClearTextOnFocus = false
input.BorderSizePixel = 0
input.Parent = main

Instance.new("UICorner", input).CornerRadius = UDim.new(0, 9)

local play = button(main, "PLAY", UDim2.fromOffset(14, 193), UDim2.new(0.46, -7, 0, 40))
local stop = button(main, "STOP", UDim2.new(0.54, 0, 0, 193), UDim2.new(0.46, -7, 0, 40))

local volumeLabel = label(main, "VOLUME: 50%", 13, UDim2.fromOffset(14, 244))

local slider = Instance.new("Frame")
slider.Position = UDim2.fromOffset(14, 280)
slider.Size = UDim2.new(1, -28, 0, 8)
slider.BackgroundColor3 = PANEL
slider.BorderSizePixel = 0
slider.Parent = main

Instance.new("UICorner", slider).CornerRadius = UDim.new(1, 0)

local fill = Instance.new("Frame")
fill.Size = UDim2.new(0.5, 0, 1, 0)
fill.BackgroundColor3 = PURPLE
fill.BorderSizePixel = 0
fill.Parent = slider

Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

local sound = Instance.new("Sound")
sound.Name = "ZLUKA_MUSIC"
sound.Volume = 0.5
sound.Parent = game:GetService("SoundService")

local volume = 0.5

play.MouseButton1Click:Connect(function()
    local id = input.Text:match("^%s*(%d+)%s*$")

    if not id then
        status.Text = "Invalid Audio ID"
        return
    end

    sound:Stop()
    sound.SoundId = "rbxassetid://" .. id
    status.Text = "Loading..."
    sound:Play()
end)

sound.Loaded:Connect(function()
    status.Text = "Audio loaded"
end)

sound.Ended:Connect(function()
    status.Text = "Finished"
end)

sound:GetPropertyChangedSignal("IsPlaying"):Connect(function()
    if sound.IsPlaying then
        status.Text = "Playing"
    end
end)

stop.MouseButton1Click:Connect(function()
    sound:Stop()
    status.Text = "Stopped"
end)

local dragging = false
local dragStart
local startPosition

header.InputBegan:Connect(function(inputObject)
    if inputObject.UserInputType == Enum.UserInputType.MouseButton1
    or inputObject.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = inputObject.Position
        startPosition = main.Position
    end
end)

header.InputChanged:Connect(function(inputObject)
    if dragging and (
        inputObject.UserInputType == Enum.UserInputType.MouseMovement
        or inputObject.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = inputObject.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

game:GetService("UserInputService").InputEnded:Connect(function(inputObject)
    if inputObject.UserInputType == Enum.UserInputType.MouseButton1
    or inputObject.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

local minimized = false

minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    now.Visible = not minimized
    input.Visible = not minimized
    play.Visible = not minimized
    stop.Visible = not minimized
    volumeLabel.Visible = not minimized
    slider.Visible = not minimized
    main.Size = minimized
        and UDim2.fromOffset(320, 48)
        or UDim2.fromOffset(320, 330)
end)

close.MouseButton1Click:Connect(function()
    sound:Stop()
    gui:Destroy()
    sound:Destroy()
end)

-- Volume slider interaction
local UserInputService = game:GetService("UserInputService")
local adjusting = false

local function setVolume(x)
    local percent = math.clamp(
        (x - slider.AbsolutePosition.X) / slider.AbsoluteSize.X,
        0, 1
    )
    volume = percent
    sound.Volume = volume
    fill.Size = UDim2.new(volume, 0, 1, 0)
    volumeLabel.Text = "VOLUME: " .. math.floor(volume * 100) .. "%"
end

slider.InputBegan:Connect(function(inputObject)
    if inputObject.UserInputType == Enum.UserInputType.MouseButton1
    or inputObject.UserInputType == Enum.UserInputType.Touch then
        adjusting = true
        setVolume(inputObject.Position.X)
    end
end)

UserInputService.InputChanged:Connect(function(inputObject)
    if adjusting and (
        inputObject.UserInputType == Enum.UserInputType.MouseMovement
        or inputObject.UserInputType == Enum.UserInputType.Touch
    ) then
        setVolume(inputObject.Position.X)
    end
end)

UserInputService.InputEnded:Connect(function(inputObject)
    if inputObject.UserInputType == Enum.UserInputType.MouseButton1
    or inputObject.UserInputType == Enum.UserInputType.Touch then
        adjusting = false
    end
end)

