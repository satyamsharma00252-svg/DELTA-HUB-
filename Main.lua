-- DELTA HUB PREMIUM
-- Roblox Studio UI for your own game

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "DeltaHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(500, 330)
main.Position = UDim2.new(0.5, -250, 0.5, -165)
main.BackgroundColor3 = Color3.fromRGB(12, 12, 17)
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 14)
corner.Parent = main

local border = Instance.new("UIStroke")
border.Color = Color3.fromRGB(255, 25, 50)
border.Thickness = 2
border.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 55)
title.BackgroundColor3 = Color3.fromRGB(30, 8, 15)
title.Text = "👑 DELTA HUB PREMIUM"
title.TextColor3 = Color3.fromRGB(255, 35, 55)
title.TextSize = 23
title.Font = Enum.Font.GothamBold
title.Parent = main

local function makeButton(text, y)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 210, 0, 42)
    b.Position = UDim2.fromOffset(20, y)
    b.BackgroundColor3 = Color3.fromRGB(45, 15, 22)
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Text = text
    b.TextSize = 15
    b.Font = Enum.Font.GothamBold
    b.Parent = main

    Instance.new("UICorner", b).CornerRadius =
        UDim.new(0, 8)

    return b
end

local status = Instance.new("TextLabel")
status.Size = UDim2.fromOffset(230, 120)
status.Position = UDim2.fromOffset(250, 85)
status.BackgroundColor3 = Color3.fromRGB(25, 25, 32)
status.TextColor3 = Color3.new(1, 1, 1)
status.Text = "DELTA HUB READY\n\nNPC Target: OFF\nStats: Ready"
status.TextSize = 17
status.Font = Enum.Font.GothamBold
status.Parent = main

Instance.new("UICorner", status).CornerRadius =
    UDim.new(0, 10)

local target = makeButton("NPC TARGET: OFF", 80)
local stats = makeButton("PLAYER INFORMATION", 135)
local close = makeButton("CLOSE GUI", 190)

local active = false

target.MouseButton1Click:Connect(function()
    active = not active
    target.Text = active and "NPC TARGET: ON"
        or "NPC TARGET: OFF"

    status.Text = active
        and "DELTA HUB READY\n\nNPC Target: ON"
        or "DELTA HUB READY\n\nNPC Target: OFF"
end)

stats.MouseButton1Click:Connect(function()
    status.Text = "PLAYER INFORMATION\n\nName: "
        .. player.Name
        .. "\nLevel: Game dependent"
end)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)
