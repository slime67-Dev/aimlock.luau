
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local Gui = script.Parent

local Mode = "Nearest"
local SelectedPlayer = nil
local Highlight = nil

local GREEN = Color3.fromRGB(50, 255, 110)
local DARK = Color3.fromRGB(13, 30, 20)
local PANEL = Color3.fromRGB(24, 55, 35)
local WHITE = Color3.fromRGB(220, 255, 225)

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromOffset(310, 390)
Main.Position = UDim2.new(0.5, -155, 0.5, -195)
Main.BackgroundColor3 = DARK
Main.BorderSizePixel = 0
Main.Parent = Gui

Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 16)

local Stroke = Instance.new("UIStroke")
Stroke.Color = GREEN
Stroke.Thickness = 2
Stroke.Parent = Main

local Dragging = false
local DragStart
local StartPosition

Main.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        Dragging = true
        DragStart = input.Position
        StartPosition = Main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if not Dragging then return end

    if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then

        local delta = input.Position - DragStart

        Main.Position = UDim2.new(
            StartPosition.X.Scale,
            StartPosition.X.Offset + delta.X,
            StartPosition.Y.Scale,
            StartPosition.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        Dragging = false
    end
end)

local function CreateButton(name, text, position, size)
    local button = Instance.new("TextButton")
    button.Name = name
    button.Text = text
    button.Size = size
    button.Position = position
    button.BackgroundColor3 = PANEL
    button.TextColor3 = WHITE
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.BorderSizePixel = 0
    button.Parent = Main

    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 9)

    return button
end

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 48)
Title.BackgroundTransparency = 1
Title.Text = "🟢 SLIME PLAYER PANEL"
Title.TextColor3 = GREEN
Title.TextSize = 18
Title.Font = Enum.Font.GothamBlack
Title.Parent = Main

local Nearest = CreateButton(
    "Nearest",
    "NEAREST MODE",
    UDim2.fromOffset(15, 60),
    UDim2.new(0.5, -20, 0, 38)
)

local Farthest = CreateButton(
    "Farthest",
    "FARTHEST MODE",
    UDim2.new(0.5, 5, 0, 60),
    UDim2.new(0.5, -20, 0, 38)
)

local PlayerListButton = CreateButton(
    "PlayerList",
    "PLAYER LIST ▼",
    UDim2.fromOffset(15, 108),
    UDim2.new(1, -30, 0, 38)
)

local Search = Instance.new("TextBox")
Search.Size = UDim2.new(1, -30, 0, 32)
Search.Position = UDim2.fromOffset(15, 154)
Search.PlaceholderText = "Search players..."
Search.Text = ""
Search.TextColor3 = WHITE
Search.PlaceholderColor3 = GREEN
Search.BackgroundColor3 = PANEL
Search.Font = Enum.Font.Gotham
Search.TextSize = 13
Search.Parent = Main

Instance.new("UICorner", Search).CornerRadius = UDim.new(0, 8)

local List = Instance.new("ScrollingFrame")
List.Size = UDim2.new(1, -30, 0, 180)
List.Position = UDim2.fromOffset(15, 195)
List.BackgroundColor3 = PANEL
List.BorderSizePixel = 0
List.ScrollBarThickness = 4
List.CanvasSize = UDim2.new()
List.AutomaticCanvasSize = Enum.AutomaticSize.Y
List.Parent = Main

Instance.new("UICorner", List).CornerRadius = UDim.new(0, 8)

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0, 5)
Layout.Parent = List

local Padding = Instance.new("UIPadding")
Padding.PaddingTop = UDim.new(0, 5)
Padding.PaddingLeft = UDim.new(0, 5)
Padding.PaddingRight = UDim.new(0, 5)
Padding.Parent = List

local function UpdateHighlight(target)
    if Highlight then
        Highlight:Destroy()
        Highlight = nil
    end

    if not target or not target.Character then
        return
    end

    Highlight = Instance.new("Highlight")
    Highlight.Name = "SlimeHighlight"
    Highlight.FillColor = GREEN
    Highlight.OutlineColor = WHITE
    Highlight.FillTransparency = 0.75
    Highlight.Adornee = target.Character
    Highlight.Parent = workspace
end

local function SelectPlayer(target)
    if target == Player then return end

    SelectedPlayer = target
    UpdateHighlight(target)
end

local function GetDistance(target)
    local character = Player.Character
    if not character then return nil end

    local root = character:FindFirstChild("HumanoidRootPart")
    if not root then return nil end

    local targetCharacter = target.Character
    if not targetCharacter then return nil end

    local targetRoot = targetCharacter:FindFirstChild("HumanoidRootPart")
    local humanoid = targetCharacter:FindFirstChildOfClass("Humanoid")

    if not targetRoot or not humanoid or humanoid.Health <= 0 then
        return nil
    end

    return (root.Position - targetRoot.Position).Magnitude
end

local function FindTarget()
    local bestTarget = nil
    local bestDistance = nil

    for _, target in ipairs(Players:GetPlayers()) do
        if target ~= Player then
            local distance = GetDistance(target)

            if distance then
                if not bestDistance then
                    bestDistance = distance
                    bestTarget = target
                elseif Mode == "Nearest" and distance < bestDistance then
                    bestDistance = distance
                    bestTarget = target
                elseif Mode == "Farthest" and distance > bestDistance then
                    bestDistance = distance
                    bestTarget = target
                end
            end
        end
    end

    return bestTarget
end

local function RefreshList()
    for _, child in ipairs(List:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end

    local query = string.lower(Search.Text)

    for _, target in ipairs(Players:GetPlayers()) do
        if target ~= Player then
            local name = string.lower(target.Name)
            local display = string.lower(target.DisplayName)

            if string.find(name, query, 1, true)
                or string.find(display, query, 1, true) then

                local button = Instance.new("TextButton")
                button.Size = UDim2.new(1, -5, 0, 30)
                button.BackgroundColor3 = SelectedPlayer == target and GREEN or DARK
                button.TextColor3 = SelectedPlayer == target and DARK or WHITE
                button.Text = target.DisplayName .. " (@" .. target.Name .. ")"
                button.Font = Enum.Font.GothamBold
                button.TextSize = 12
                button.Parent = List

                Instance.new("UICorner", button).CornerRadius = UDim.new(0, 6)

                button.MouseButton1Click:Connect(function()
                    SelectPlayer(target)
                    RefreshList()
                end)
            end
        end
    end
end

Nearest.MouseButton1Click:Connect(function()
    Mode = "Nearest"
    SelectedPlayer = nil
    UpdateHighlight(nil)
    RefreshList()
end)

Farthest.MouseButton1Click:Connect(function()
    Mode = "Farthest"
    SelectedPlayer = nil
    UpdateHighlight(nil)
    RefreshList()
end)

PlayerListButton.MouseButton1Click:Connect(function()
    local visible = not List.Visible
    List.Visible = visible
    Search.Visible = visible
    PlayerListButton.Text = visible and "PLAYER LIST ▲" or "PLAYER LIST ▼"
end)

Search:GetPropertyChangedSignal("Text"):Connect(RefreshList)

Players.PlayerAdded:Connect(RefreshList)

Players.PlayerRemoving:Connect(function(target)
    if SelectedPlayer == target then
        SelectedPlayer = nil
        UpdateHighlight(nil)
    end

    RefreshList()
end)

local function TrackCharacter(target)
    target.CharacterAdded:Connect(function()
        if SelectedPlayer == target then
            task.wait(0.2)
            UpdateHighlight(target)
        end
    end)
end

for _, target in ipairs(Players:GetPlayers()) do
    if target ~= Player then
        TrackCharacter(target)
    end
end

Players.PlayerAdded:Connect(TrackCharacter)

List.Visible = false
Search.Visible = false

RefreshList()

print("🟢 SLIME PLAYER PANEL LOADED")
