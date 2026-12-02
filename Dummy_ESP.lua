-- DUMMY ESP | BLACK & RED UI
-- ESP somente em NPCs chamados "Dummy"

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local CoreGui = game:GetService("CoreGui")

local gui = Instance.new("ScreenGui")
gui.Name = "DummyESP_UI"
gui.ResetOnSpawn = false
gui.Parent = CoreGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 220, 0, 135)
frame.Position = UDim2.new(0.5, -110, 0.5, -67)
frame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = frame

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(255, 0, 0)
stroke.Thickness = 2
stroke.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -40, 0, 35)
title.Position = UDim2.new(0, 10, 0, 0)
title.BackgroundTransparency = 1
title.Text = "DUMMY | ESP"
title.TextColor3 = Color3.fromRGB(255, 0, 0)
title.Font = Enum.Font.GothamBold
title.TextSize = 17
title.Parent = frame

local close = Instance.new("TextButton")
close.Size = UDim2.new(0, 30, 0, 30)
close.Position = UDim2.new(1, -35, 0, 3)
close.BackgroundTransparency = 1
close.Text = "X"
close.TextColor3 = Color3.new(1, 1, 1)
close.TextSize = 18
close.Parent = frame

local toggle = Instance.new("TextButton")
toggle.Size = UDim2.new(0, 180, 0, 40)
toggle.Position = UDim2.new(0.5, -90, 0, 55)
toggle.BackgroundColor3 = Color3.fromRGB(130, 0, 0)
toggle.Text = "ESP: OFF"
toggle.TextColor3 = Color3.new(1, 1, 1)
toggle.Font = Enum.Font.GothamBold
toggle.TextSize = 16
toggle.Parent = frame

local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(0, 8)
toggleCorner.Parent = toggle

local enabled = false
local objects = {}

local function removeESP(npc)
    if objects[npc] then
        objects[npc]:Destroy()
        objects[npc] = nil
    end
end

local function addESP(npc)
    if not enabled then return end
    if not npc:IsA("Model") then return end
    if npc.Name:lower() ~= "dummy" then return end
    if Players:GetPlayerFromCharacter(npc) then return end
    if objects[npc] then return end

    local folder = Instance.new("Folder")
    folder.Name = "DummyESP"
    folder.Parent = gui
    objects[npc] = folder

    local highlight = Instance.new("Highlight")
    highlight.FillColor = Color3.fromRGB(255, 0, 0)
    highlight.OutlineColor = Color3.new(1, 1, 1)
    highlight.FillTransparency = 0.5
    highlight.OutlineTransparency = 0
    highlight.Adornee = npc
    highlight.Parent = folder

    local billboard = Instance.new("BillboardGui")
    billboard.Size = UDim2.new(0, 120, 0, 35)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.AlwaysOnTop = true
    billboard.Adornee = npc:FindFirstChild("Head")
        or npc:FindFirstChild("HumanoidRootPart")
    billboard.Parent = folder

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = "DUMMY"
    label.TextColor3 = Color3.fromRGB(255, 0, 0)
    label.TextStrokeTransparency = 0
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Parent = billboard
end

local function update()
    for npc in pairs(objects) do
        removeESP(npc)
    end

    if enabled then
        for _, obj in ipairs(Workspace:GetDescendants()) do
            addESP(obj)
        end
    end
end

toggle.MouseButton1Click:Connect(function()
    enabled = not enabled
    toggle.Text = enabled and "ESP: ON" or "ESP: OFF"
    toggle.BackgroundColor3 = enabled
        and Color3.fromRGB(0, 130, 50)
        or Color3.fromRGB(130, 0, 0)
    update()
end)

Workspace.DescendantAdded:Connect(function(obj)
    task.wait(0.2)
    if enabled then
        addESP(obj)
    end
end)

Workspace.DescendantRemoving:Connect(function(obj)
    removeESP(obj)
end)

local openButton = Instance.new("TextButton")
openButton.Size = UDim2.new(0, 90, 0, 35)
openButton.Position = UDim2.new(0, 15, 0.5, 0)
openButton.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
openButton.Text = "DUMMY ESP"
openButton.TextColor3 = Color3.fromRGB(255, 0, 0)
openButton.Font = Enum.Font.GothamBold
openButton.TextSize = 13
openButton.Visible = false
openButton.Parent = gui

close.MouseButton1Click:Connect(function()
    frame.Visible = false
    openButton.Visible = true
end)

openButton.MouseButton1Click:Connect(function()
    frame.Visible = true
    openButton.Visible = false
end)
