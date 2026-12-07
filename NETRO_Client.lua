-- NETRO_Client.lua
-- Optional preview only. Put this LocalScript in StarterPlayerScripts.
-- It is visible only to the local player. Use NETRO_Server.lua for replication.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer

local function addPreview(character)
    local head = character:WaitForChild("Head", 10)
    if not head then return end
    local previous = character:FindFirstChild("NETRO_LocalPreview")
    if previous then previous:Destroy() end

    local gui = Instance.new("BillboardGui")
    gui.Name = "NETRO_LocalPreview"
    gui.Adornee = head
    gui.AlwaysOnTop = true
    gui.Size = UDim2.fromOffset(180, 48)
    gui.StudsOffset = Vector3.new(0, 2.6, 0)
    gui.Parent = character

    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Size = UDim2.fromScale(1, 1)
    label.Font = Enum.Font.GothamBlack
    label.Text = "NETRO"
    label.TextScaled = true
    label.TextColor3 = Color3.fromRGB(100, 220, 255)
    label.TextStrokeColor3 = Color3.fromRGB(0, 35, 110)
    label.TextStrokeTransparency = 0.12
    label.Parent = gui

    local gradient = Instance.new("UIGradient")
    gradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 75, 255)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(70, 225, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 125, 255))
    })
    gradient.Parent = label

    TweenService:Create(
        gradient,
        TweenInfo.new(2.4, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1),
        { Rotation = 360 }
    ):Play()
end

player.CharacterAdded:Connect(addPreview)
if player.Character then task.spawn(addPreview, player.Character) end
