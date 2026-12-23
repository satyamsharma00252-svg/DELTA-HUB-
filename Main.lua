-- GS BOUNTY HUNT V1
-- DELTA HUB PREMIUM
-- For your own Roblox Studio game

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "GSBountyHunt"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(560, 380)
main.Position = UDim2.new(0.5, -280, 0.5, -190)
main.BackgroundColor3 = Color3.fromRGB(13, 13, 18)
main.Parent = gui

Instance.new("UICorner", main).CornerRadius =
    UDim.new(0, 16)

local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(255, 25, 50)
stroke.Thickness = 2

-- HEADER
local header = Instance.new("TextLabel")
header.Size = UDim2.new(1, 0, 0, 55)
header.BackgroundColor3 = Color3.fromRGB(45, 8, 18)
header.Text = "👑 GS BOUNTY HUNT V1"
header.TextColor3 = Color3.fromRGB(255, 35, 55)
header.TextSize = 22
header.Font = Enum.Font.GothamBold
header.Parent = main

-- DRAG SUPPORT
local dragging = false
local dragStart
local startPosition

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- SIDEBAR
local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0, 145, 1, -65)
sidebar.Position = UDim2.fromOffset(5, 60)
sidebar.BackgroundColor3 = Color3.fromRGB(22, 22, 29)
sidebar.Parent = main

Instance.new("UICorner", sidebar).CornerRadius =
    UDim.new(0, 10)

local content = Instance.new("Frame")
content.Size = UDim2.new(1, -165, 1, -70)
content.Position = UDim2.fromOffset(155, 65)
content.BackgroundTransparency = 1
content.Parent = main

local info = Instance.new("TextLabel")
info.Size = UDim2.new(1, 0, 1, 0)
info.BackgroundColor3 = Color3.fromRGB(25, 25, 33)
info.TextColor3 = Color3.new(1, 1, 1)
info.TextSize = 17
info.TextWrapped = true
info.Font = Enum.Font.GothamBold
info.Text = "WELCOME TO GS BOUNTY HUNT\n\nSelect a tab."
info.Parent = content

Instance.new("UICorner", info).CornerRadius =
    UDim.new(0, 12)

-- BUTTON SYSTEM
local function makeButton(parent, name, y)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -10, 0, 38)
    b.Position = UDim2.fromOffset(5, y)
    b.BackgroundColor3 = Color3.fromRGB(55, 13, 25)
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Text = name
    b.TextSize = 13
    b.Font = Enum.Font.GothamBold
    b.Parent = parent

    Instance.new("UICorner", b).CornerRadius =
        UDim.new(0, 8)

    return b
end

local tabs = {
    {"HOME", 5},
    {"TARGET", 48},
    {"QUEST", 91},
    {"STATS", 134},
    {"SETTINGS", 177},
}

for _, data in ipairs(tabs) do
    local b = makeButton(sidebar, data[1], data[2])

    b.MouseButton1Click:Connect(function()
        if data[1] == "HOME" then
            info.Text = "GS BOUNTY HUNT V1\n\nDELTA HUB PREMIUM\n\nStatus: Ready"
        elseif data[1] == "TARGET" then
            info.Text = "TARGET PANEL\n\nUse Scan Nearest NPC to inspect NPCs in your own game."
        elseif data[1] == "QUEST" then
            info.Text = "QUEST TRACKER\n\nQuest tracking panel ready."
        elseif data[1] == "STATS" then
            local char = player.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            info.Text = "PLAYER STATS\n\nName: "
                .. player.Name
                .. "\nHealth: "
                .. (hum and math.floor(hum.Health) or "N/A")
        elseif data[1] == "SETTINGS" then
            info.Text = "SETTINGS\n\nTheme: Red + Black\nMobile: Enabled\nVersion: V1"
        end
    end)
end

-- TARGET SCAN
local scan = makeButton(content, "SCAN NEAREST NPC", 10)
scan.Size = UDim2.new(0.8, 0, 0, 42)
scan.Position = UDim2.new(0.1, 0, 0.8, 0)

scan.MouseButton1Click:Connect(function()
    local folder = workspace:FindFirstChild("NPCs")
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")

    if not folder or not root then
        info.Text = "TARGET SCAN\n\nNPCs folder or player character not found."
        return
    end

    local nearest
    local shortest = math.huge

    for _, npc in ipairs(folder:GetChildren()) do
        local hum = npc:FindFirstChildOfClass("Humanoid")
        local part = npc:FindFirstChild("HumanoidRootPart")

        if hum and part and hum.Health > 0 then
            local distance = (root.Position - part.Position).Magnitude

            if distance < shortest then
                shortest = distance
                nearest = npc
            end
        end
    end

    if nearest then
        local hum = nearest:FindFirstChildOfClass("Humanoid")
        info.Text = "NEAREST NPC\n\nName: "
            .. nearest.Name
            .. "\nHealth: "
            .. math.floor(hum.Health)
            .. "\nDistance: "
            .. math.floor(shortest)
    else
        info.Text = "No living NPC found."
    end
end)

-- HIDE BUTTON
local hide = Instance.new("TextButton")
hide.Size = UDim2.fromOffset(70, 35)
hide.Position = UDim2.new(1, -75, 0, 5)
hide.Text = "HIDE"
hide.BackgroundColor3 = Color3.fromRGB(120, 15, 30)
hide.TextColor3 = Color3.new(1, 1, 1)
hide.Parent = main

hide.MouseButton1Click:Connect(function()
    main.Visible = false
end)

local open = Instance.new("TextButton")
open.Size = UDim2.fromOffset(90, 45)
open.Position = UDim2.new(0, 10, 0.5, 0)
open.Text = "GS HUB"
open.BackgroundColor3 = Color3.fromRGB(160, 15, 35)
open.TextColor3 = Color3.new(1, 1, 1)
open.Visible = false
open.Parent = gui

hide.MouseButton1Click:Connect(function()
    open.Visible = true
end)

open.MouseButton1Click:Connect(function()
    main.Visible = true
    open.Visible = false
end)

print("GS BOUNTY HUNT V1 LOADED")
