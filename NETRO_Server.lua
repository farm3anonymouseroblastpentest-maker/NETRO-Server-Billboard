-- NETRO_Server.lua
-- Install as a normal Script in ServerScriptService in an experience
-- you own or are authorized to edit. No RemoteEvent is required.
--
-- By default, this displays NETRO above EVERY player's character.
-- To show it above only one player, set TARGET_USER_ID to their numeric
-- Roblox UserId below.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local TARGET_USER_ID = nil -- Example: 123456789; nil = every player
local BILLBOARD_NAME = "NETRO_Billboard"

local function addNETRO(character)
    local head = character:WaitForChild("Head", 15)
    if not head or not head:IsA("BasePart") then
        warn("[NETRO] Character has no Head:", character:GetFullName())
        return
    end

    -- Avoid duplicate billboards if the character is re-initialized.
    local previous = head:FindFirstChild(BILLBOARD_NAME)
    if previous then
        previous:Destroy()
    end

    local billboard = Instance.new("BillboardGui")
    billboard.Name = BILLBOARD_NAME
    billboard.Adornee = head
    billboard.AlwaysOnTop = true
    billboard.LightInfluence = 0
    billboard.Size = UDim2.fromOffset(190, 52)
    billboard.StudsOffsetWorldSpace = Vector3.new(0, 2.8, 0)
    billboard.MaxDistance = 200
    billboard.Enabled = true
    billboard.Parent = head

    local label = Instance.new("TextLabel")
    label.Name = "NETRO_Text"
    label.BackgroundTransparency = 1
    label.BorderSizePixel = 0
    label.Size = UDim2.fromScale(1, 1)
    label.Font = Enum.Font.GothamBlack
    label.Text = "NETRO"
    label.TextScaled = true
    label.TextColor3 = Color3.fromRGB(100, 210, 255)
    label.TextStrokeColor3 = Color3.fromRGB(0, 25, 100)
    label.TextStrokeTransparency = 0.08
    label.Parent = billboard

    local gradient = Instance.new("UIGradient")
    gradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(0, 65, 255)),
        ColorSequenceKeypoint.new(0.30, Color3.fromRGB(0, 190, 255)),
        ColorSequenceKeypoint.new(0.55, Color3.fromRGB(165, 245, 255)),
        ColorSequenceKeypoint.new(0.78, Color3.fromRGB(0, 125, 255)),
        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(0, 65, 255))
    })
    gradient.Rotation = 0
    gradient.Parent = label

    local tween = TweenService:Create(
        gradient,
        TweenInfo.new(3, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1),
        { Rotation = 360 }
    )
    tween:Play()

    -- Stop the animation when this character is removed.
    character.AncestryChanged:Connect(function(_, parent)
        if parent == nil then
            tween:Cancel()
        end
    end)
end

local function setupPlayer(player)
    if TARGET_USER_ID and player.UserId ~= TARGET_USER_ID then
        return
    end

    player.CharacterAdded:Connect(function(character)
        task.spawn(addNETRO, character)
    end)

    if player.Character then
        task.spawn(addNETRO, player.Character)
    end
end

Players.PlayerAdded:Connect(setupPlayer)

for _, player in ipairs(Players:GetPlayers()) do
    setupPlayer(player)
end

print("[NETRO] Server billboard system loaded.")
