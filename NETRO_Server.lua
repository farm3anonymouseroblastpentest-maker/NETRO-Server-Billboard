-- NETRO_Server.lua
-- Install this Script in ServerScriptService in an experience you own
-- or are authorized to edit. Server-created BillboardGui replicates to all players.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local BILLBOARD_NAME = "NETRO_Billboard"

local function addNETRO(character)
    local head = character:WaitForChild("Head", 10)
    if not head then return end

    local old = character:FindFirstChild(BILLBOARD_NAME)
    if old then old:Destroy() end

    local billboard = Instance.new("BillboardGui")
    billboard.Name = BILLBOARD_NAME
    billboard.Adornee = head
    billboard.AlwaysOnTop = true
    billboard.Size = UDim2.fromOffset(180, 48)
    billboard.StudsOffset = Vector3.new(0, 2.6, 0)
    billboard.MaxDistance = 150
    billboard.Parent = character

    local label = Instance.new("TextLabel")
    label.Name = "NETRO_Text"
    label.BackgroundTransparency = 1
    label.Size = UDim2.fromScale(1, 1)
    label.Font = Enum.Font.GothamBlack
    label.Text = "NETRO"
    label.TextScaled = true
    label.TextColor3 = Color3.fromRGB(105, 220, 255)
    label.TextStrokeColor3 = Color3.fromRGB(0, 35, 110)
    label.TextStrokeTransparency = 0.12
    label.Parent = billboard

    local gradient = Instance.new("UIGradient")
    gradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 75, 255)),
        ColorSequenceKeypoint.new(0.45, Color3.fromRGB(70, 225, 255)),
        ColorSequenceKeypoint.new(0.72, Color3.fromRGB(0, 125, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(150, 245, 255))
    })
    gradient.Parent = label

    TweenService:Create(
        gradient,
        TweenInfo.new(2.4, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1),
        { Rotation = 360 }
    ):Play()
end

local function onPlayer(player)
    player.CharacterAdded:Connect(addNETRO)
    if player.Character then task.spawn(addNETRO, player.Character) end
end

Players.PlayerAdded:Connect(onPlayer)
for _, player in ipairs(Players:GetPlayers()) do onPlayer(player) end
