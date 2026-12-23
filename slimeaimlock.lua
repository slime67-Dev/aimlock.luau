
-- slime nigger aimlock boi
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local Gui = script.Parent

-- settings like a goodboy rajapendek is gay
local Enabled = false
local Mode = "Nearest"
local SelectedPlayer = nil
local Smoothness = 0.15

local Highlight = nil
local Connections = {}

-- Colors of raja dih
local GREEN = Color3.fromRGB(50, 255, 110)
local DARK = Color3.fromRGB(13, 30, 20)
local PANEL = Color3.fromRGB(24, 55, 35)
local WHITE = Color3.fromRGB(220, 255, 225)

-- raja is gay creating da frame for my gui Boi

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromOffset(310, 390)
Main.Position = UDim2.new(0.5, -155, 0.5, -195)
Main.BackgroundColor3 = DARK
Main.BorderSizePixel = 0
Main.Parent = Gui

Instance.new("UICorner", Main).CornerRadius =
    UDim.new(0, 16)

local Stroke = Instance.new("UIStroke")
Stroke.Color = GREEN
Stroke.Thickness = 2
Stroke.Parent = Main

-- make raja dick dragable

local Dragging = false
local DragStart
local StartPosition

Main.InputBegan:Connect(function(Input)

    if Input.UserInputType == Enum.UserInputType.MouseButton1
        or Input.UserInputType == Enum.UserInputType.Touch then

        Dragging = true
        DragStart = Input.Position
        StartPosition = Main.Position

    end

end)

UserInputService.InputChanged:Connect(function(Input)

    if not Dragging then return end

    if Input.UserInputType == Enum.UserInputType.MouseMovement
        or Input.UserInputType == Enum.UserInputType.Touch then

        local Delta = Input.Position - DragStart

        Main.Position = UDim2.new(
            StartPosition.X.Scale,
            StartPosition.X.Offset + Delta.X,
            StartPosition.Y.Scale,
            StartPosition.Y.Offset + Delta.Y
        )

    end

end)

UserInputService.InputEnded:Connect(function(Input)

    if Input.UserInputType == Enum.UserInputType.MouseButton1
        or Input.UserInputType == Enum.UserInputType.Touch then

        Dragging = false

    end

end)

-- creator of UI agarvvvvvvvvvalt owner of raja which have small dick 

local function CreateButton(Name, Text, Position, Size)

    local Button = Instance.new("TextButton")

    Button.Name = Name
    Button.Text = Text
    Button.Size = Size
    Button.Position = Position
    Button.BackgroundColor3 = PANEL
    Button.TextColor3 = WHITE
    Button.TextSize = 14
    Button.Font = Enum.Font.GothamBold
    Button.BorderSizePixel = 0
    Button.Parent = Main

    Instance.new("UICorner", Button).CornerRadius =
        UDim.new(0, 9)

    return Button

end

-- title of My Turkey 😎 

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 48)
Title.BackgroundTransparency = 1
Title.Text = "🟢 SLIME AIM LOCK"
Title.TextColor3 = GREEN
Title.TextSize = 20
Title.Font = Enum.Font.GothamBlack
Title.Parent = Main

-- button a bit down syndrome Maji love dick

local AimToggle = CreateButton(
    "AimToggle",
    "AIM LOCK: OFF",
    UDim2.fromOffset(15, 60),
    UDim2.new(1, -30, 0, 40)
)

local Nearest = CreateButton(
    "Nearest",
    "NEAREST MODE",
    UDim2.fromOffset(15, 110),
    UDim2.new(0.5, -20, 0, 38)
)

local Farthest = CreateButton(
    "Farthest",
    "FARTHEST MODE",
    UDim2.new(0.5, 5, 0, 110),
    UDim2.new(0.5, -20, 0, 38)
)

local PlayerListButton = CreateButton(
    "PlayerList",
    "PLAYER LIST ▼",
    UDim2.fromOffset(15, 158),
    UDim2.new(1, -30, 0, 38)
)

-- player list lol bro if arcane a skid he would say leaderboard like a dumb ass bitch NIGGER LEADERBOARD IS FUCKING LEADERSTATS YOU MAKE A NEW INSTANCE CALL FOLDER BITCH 

local Search = Instance.new("TextBox")
Search.Size = UDim2.new(1, -30, 0, 32)
Search.Position = UDim2.fromOffset(15, 204)
Search.PlaceholderText = "Search players..."
Search.Text = ""
Search.TextColor3 = WHITE
Search.PlaceholderColor3 = GREEN
Search.BackgroundColor3 = PANEL
Search.Font = Enum.Font.Gotham
Search.TextSize = 13
Search.Parent = Main

Instance.new("UICorner", Search).CornerRadius =
    UDim.new(0, 8)

local List = Instance.new("ScrollingFrame")
List.Size = UDim2.new(1, -30, 0, 125)
List.Position = UDim2.fromOffset(15, 245)
List.BackgroundColor3 = PANEL
List.BorderSizePixel = 0
List.ScrollBarThickness = 4
List.CanvasSize = UDim2.new()
List.Parent = Main

Instance.new("UICorner", List).CornerRadius =
    UDim.new(0, 8)

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0, 5)
Layout.Parent = List

local Padding = Instance.new("UIPadding")
Padding.PaddingTop = UDim.new(0, 5)
Padding.PaddingLeft = UDim.new(0, 5)
Padding.PaddingRight = UDim.new(0, 5)
Padding.Parent = List

--HIGH LIGHT RAJA PUSIO

local function UpdateHighlight(Target)

    if Highlight then
        Highlight:Destroy()
        Highlight = nil
    end

    if not Target or not Target.Character then
        return
    end

    Highlight = Instance.new("Highlight")
    Highlight.Name = "SlimeHighlight"
    Highlight.FillColor = GREEN
    Highlight.OutlineColor = WHITE
    Highlight.FillTransparency = 0.75
    Highlight.Adornee = Target.Character
    Highlight.Parent = workspace

end

-- select player duh don't select raja he is my husband duh

local function SelectPlayer(Target)

    if Target == Player then return end

    SelectedPlayer = Target
    UpdateHighlight(Target)

end

-- refresh MY marriage with my GF IM CRINE SHE BROKE UP WITH ME I HAVE 10 FUCKING EX NOW 😭 

local function RefreshList()

    for _, Child in ipairs(List:GetChildren()) do

        if Child:IsA("TextButton") then
            Child:Destroy()
        end

    end

    for _, Target in ipairs(Players:GetPlayers()) do

        if Target ~= Player then

            if string.find(
                string.lower(Target.Name),
                string.lower(Search.Text),
                1,
                true
            ) then

                local Button = Instance.new("TextButton")

                Button.Size = UDim2.new(1, -5, 0, 30)
                Button.BackgroundColor3 =
                    SelectedPlayer == Target and GREEN or DARK

                Button.TextColor3 =
                    SelectedPlayer == Target and DARK or WHITE

                Button.Text = Target.DisplayName ..
                    " (@" .. Target.Name .. ")"

                Button.Font = Enum.Font.GothamBold
                Button.TextSize = 12
                Button.Parent = List

                Instance.new("UICorner", Button).CornerRadius =
                    UDim.new(0, 6)

                Button.MouseButton1Click:Connect(function()

                    SelectPlayer(Target)
                    RefreshList()

                end)

            end

        end

    end

    task.wait()

    List.CanvasSize = UDim2.fromOffset(
        0,
        Layout.AbsoluteContentSize.Y + 10
    )

end

-- uh nearest and farthest DONT FUCKING ASK BITCH NIGGER JUST USE HUMANOIDROOTPART BITCH TO FIND PLAYERS SKIDDER ARCANE

local function FindTarget()

    local Character = Player.Character
    if not Character then return nil end

    local Root = Character:FindFirstChild("HumanoidRootPart")
    if not Root then return nil end

    local BestTarget = nil
    local BestDistance = nil

    for _, Target in ipairs(Players:GetPlayers()) do

        if Target ~= Player and Target.Character then

            local TargetRoot =
                Target.Character:FindFirstChild("HumanoidRootPart")

            local Humanoid =
                Target.Character:FindFirstChildOfClass("Humanoid")

            if TargetRoot and Humanoid and Humanoid.Health > 0 then

                local Distance =
                    (Root.Position - TargetRoot.Position).Magnitude

                if not BestDistance then

                    BestDistance = Distance
                    BestTarget = Target

                elseif Mode == "Nearest" and Distance < BestDistance then

                    BestDistance = Distance
                    BestTarget = Target

                elseif Mode == "Farthest" and Distance > BestDistance then

                    BestDistance = Distance
                    BestTarget = Target

                end

            end

        end

    end

    return BestTarget

end

-- making A fucking modes bitch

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

    List.Visible = not List.Visible
    Search.Visible = List.Visible

end)

Search:GetPropertyChangedSignal("Text"):Connect(RefreshList)

-- toggle raja dih hard

AimToggle.MouseButton1Click:Connect(function()

    Enabled = not Enabled

    AimToggle.Text = Enabled and
        "AIM LOCK: ON" or "AIM LOCK: OFF"

    AimToggle.BackgroundColor3 =
        Enabled and GREEN or PANEL

    AimToggle.TextColor3 =
        Enabled and DARK or WHITE

    if not Enabled then
        Camera.CameraType = Enum.CameraType.Custom
    end

end)

-- uh idk I forgot it Like RunService heartbreak heart beat shit OH I REMEMBER IT THE LOCK CAMERA OMG IM DUMB I'm just joking I know everything 

RunService:BindToRenderStep(
    "SlimeCamera",
    Enum.RenderPriority.Camera.Value + 1,
    function()

        if not Enabled then return end

        local Target

        if Mode == "Player List" then
            Target = SelectedPlayer
        else
            Target = FindTarget()
        end

        if not Target or not Target.Character then
            return
        end

        local Root =
            Target.Character:FindFirstChild("HumanoidRootPart")

        if not Root then return end

        Camera.CameraType = Enum.CameraType.Scriptable

        local Goal = CFrame.lookAt(
            Camera.CFrame.Position,
            Root.Position
        )

        Camera.CFrame = Camera.CFrame:Lerp(
            Goal,
            Smoothness
        )

    end
)

-- understand the codes and quit skid GNG IT PLAYER EVENT NIGGER 

Players.PlayerAdded:Connect(RefreshList)

Players.PlayerRemoving:Connect(function(Target)

    if SelectedPlayer == Target then

        SelectedPlayer = nil
        UpdateHighlight(nil)

    end

    RefreshList()

end)

-- raja got the small dick so it invisible here da list 😎 

List.Visible = false
Search.Visible = false

RefreshList()

print("🟢 SLIME AIM LOCK v2.0 LOADED")
