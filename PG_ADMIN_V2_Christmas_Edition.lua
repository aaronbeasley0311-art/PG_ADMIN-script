
--==================================================
-- BLUE & BLACK ADMIN | COMPLETE EDITION
-- Roblox Studio LocalScript
-- NPC aim assist: tag NPC models "TrainingNPC"
--==================================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local CollectionService = game:GetService("CollectionService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")
local KEY = "Kylonix"

local BLUE = Color3.fromRGB(0,170,255)
local DARKBLUE = Color3.fromRGB(0,65,125)
local BLACK = Color3.fromRGB(8,10,16)
local PANEL = Color3.fromRGB(15,20,30)
local WHITE = Color3.fromRGB(255,255,255)
local GREY = Color3.fromRGB(140,160,185)
local GREEN = Color3.fromRGB(45,190,90)
local RED = Color3.fromRGB(190,45,55)

local State = {
    Speed = 16,
    Jump = 50,
    Fullbright = false,
    ShowFOV = true,
    FOV = 180,
    AimAssist = false,
    Smoothness = 5
}

local OriginalLighting = {
    Ambient = Lighting.Ambient,
    OutdoorAmbient = Lighting.OutdoorAmbient,
    Brightness = Lighting.Brightness
}

local old = PlayerGui:FindFirstChild("BlueBlackAdmin")
if old then old:Destroy() end

local GUI = Instance.new("ScreenGui")
GUI.Name = "BlueBlackAdmin"
GUI.ResetOnSpawn = false
GUI.IgnoreGuiInset = true
GUI.Parent = PlayerGui

local function create(class, props, parent)
    local obj = Instance.new(class)
    for key, value in pairs(props) do
        obj[key] = value
    end
    obj.Parent = parent
    return obj
end

local function round(obj, radius)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, radius)
    corner.Parent = obj
end

local function outline(obj, color, thickness)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Thickness = thickness
    s.Parent = obj
    return s
end

--==================================================
-- MOBILE SCALING
--==================================================

local Scale = create("UIScale", {}, GUI)

local function updateScale()
    local camera = workspace.CurrentCamera
    if not camera then return end

    local size = camera.ViewportSize
    Scale.Scale = math.clamp(
        math.min(size.X / 520, size.Y / 620),
        0.65,
        1
    )
end

updateScale()

workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
    task.wait()
    updateScale()
end)

if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale)
end

--==================================================
-- KEY SCREEN
--==================================================

local KeyFrame = create("Frame", {
    Size = UDim2.fromOffset(340,220),
    Position = UDim2.fromScale(0.5,0.5),
    AnchorPoint = Vector2.new(0.5,0.5),
    BackgroundColor3 = BLACK,
    BorderSizePixel = 0
}, GUI)

round(KeyFrame,12)
outline(KeyFrame,BLUE,2)

create("TextLabel", {
    Size = UDim2.new(1,0,0,55),
    BackgroundTransparency = 1,
    Text = "BLUE & BLACK ADMIN",
    TextColor3 = BLUE,
    Font = Enum.Font.GothamBold,
    TextSize = 20
}, KeyFrame)

local KeyBox = create("TextBox", {
    Size = UDim2.new(1,-40,0,42),
    Position = UDim2.fromOffset(20,70),
    BackgroundColor3 = PANEL,
    Text = "",
    PlaceholderText = "Enter access key",
    TextColor3 = WHITE,
    PlaceholderColor3 = GREY,
    Font = Enum.Font.Gotham,
    TextSize = 15,
    ClearTextOnFocus = false
}, KeyFrame)
round(KeyBox,8)

local Unlock = create("TextButton", {
    Size = UDim2.new(1,-40,0,40),
    Position = UDim2.fromOffset(20,125),
    BackgroundColor3 = DARKBLUE,
    Text = "UNLOCK",
    TextColor3 = WHITE,
    Font = Enum.Font.GothamBold,
    TextSize = 15
}, KeyFrame)
round(Unlock,8)

local KeyStatus = create("TextLabel", {
    Size = UDim2.new(1,-20,0,25),
    Position = UDim2.fromOffset(10,180),
    BackgroundTransparency = 1,
    Text = "",
    TextColor3 = RED,
    Font = Enum.Font.Gotham,
    TextSize = 12
}, KeyFrame)

--==================================================
-- MAIN PANEL
--==================================================

local Main = create("Frame", {
    Size = UDim2.fromOffset(500,550),
    Position = UDim2.fromScale(0.5,0.5),
    AnchorPoint = Vector2.new(0.5,0.5),
    BackgroundColor3 = BLACK,
    BorderSizePixel = 0,
    Visible = false
}, GUI)

round(Main,12)
outline(Main,BLUE,2)

local Header = create("Frame", {
    Size = UDim2.new(1,0,0,52),
    BackgroundColor3 = PANEL,
    BorderSizePixel = 0
}, Main)
round(Header,12)

create("TextLabel", {
    Size = UDim2.new(1,-110,1,0),
    Position = UDim2.fromOffset(16,0),
    BackgroundTransparency = 1,
    Text = "◆ BLUE & BLACK ADMIN",
    TextColor3 = BLUE,
    Font = Enum.Font.GothamBold,
    TextSize = 18,
    TextXAlignment = Enum.TextXAlignment.Left
}, Header)

local Minimize = create("TextButton", {
    Size = UDim2.fromOffset(34,34),
    Position = UDim2.new(1,-82,0,9),
    BackgroundColor3 = DARKBLUE,
    Text = "-",
    TextColor3 = WHITE,
    Font = Enum.Font.GothamBold,
    TextSize = 22
}, Header)
round(Minimize,7)

local Close = create("TextButton", {
    Size = UDim2.fromOffset(34,34),
    Position = UDim2.new(1,-42,0,9),
    BackgroundColor3 = RED,
    Text = "X",
    TextColor3 = WHITE,
    Font = Enum.Font.GothamBold,
    TextSize = 16
}, Header)
round(Close,7)

local Reopen = create("TextButton", {
    Size = UDim2.fromOffset(55,55),
    Position = UDim2.new(0,15,0.5,-27),
    BackgroundColor3 = BLACK,
    Text = "◆",
    TextColor3 = BLUE,
    Font = Enum.Font.GothamBold,
    TextSize = 25,
    Visible = false
}, GUI)
round(Reopen,14)
outline(Reopen,BLUE,2)

Minimize.MouseButton1Click:Connect(function()
    Main.Visible = false
    Reopen.Visible = true
end)

Reopen.MouseButton1Click:Connect(function()
    Main.Visible = true
    Reopen.Visible = false
end)

-- Drag panel with mouse or touch
local dragging = false
local dragStart
local startPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

--==================================================
-- SCROLLING MENU
--==================================================

local Body = create("ScrollingFrame", {
    Size = UDim2.new(1,-20,1,-68),
    Position = UDim2.fromOffset(10,60),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 4,
    ScrollBarImageColor3 = BLUE,
    CanvasSize = UDim2.new(0,0,0,0)
}, Main)

local Layout = create("UIListLayout", {
    Padding = UDim.new(0,8),
    SortOrder = Enum.SortOrder.LayoutOrder
}, Body)

Layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    Body.CanvasSize = UDim2.new(0,0,0,Layout.AbsoluteContentSize.Y+15)
end)

local function section(text)
    create("TextLabel", {
        Size = UDim2.new(1,-8,0,28),
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = BLUE,
        Font = Enum.Font.GothamBold,
        TextSize = 14,
        TextXAlignment = Enum.TextXAlignment.Left
    }, Body)
end

local function buttonRow(name, initialText, callback)
    local row = create("Frame", {
        Size = UDim2.new(1,-8,0,42),
        BackgroundColor3 = PANEL,
        BorderSizePixel = 0
    }, Body)
    round(row,8)

    create("TextLabel", {
        Size = UDim2.new(1,-100,1,0),
        Position = UDim2.fromOffset(12,0),
        BackgroundTransparency = 1,
        Text = name,
        TextColor3 = WHITE,
        Font = Enum.Font.Gotham,
        TextSize = 14,
        TextXAlignment = Enum.TextXAlignment.Left
    }, row)

    local btn = create("TextButton", {
        Size = UDim2.fromOffset(70,28),
        Position = UDim2.new(1,-82,0.5,-14),
        BackgroundColor3 = DARKBLUE,
        Text = initialText,
        TextColor3 = WHITE,
        Font = Enum.Font.GothamBold,
        TextSize = 12
    }, row)
    round(btn,6)

    btn.MouseButton1Click:Connect(callback)
    return btn
end

local function valueRow(name, value, step, minimum, maximum, callback)
    local row = create("Frame", {
        Size = UDim2.new(1,-8,0,48),
        BackgroundColor3 = PANEL,
        BorderSizePixel = 0
    }, Body)
    round(row,8)

    create("TextLabel", {
        Size = UDim2.new(1,-150,1,0),
        Position = UDim2.fromOffset(12,0),
        BackgroundTransparency = 1,
        Text = name,
        TextColor3 = WHITE,
        Font = Enum.Font.Gotham,
        TextSize = 14,
        TextXAlignment = Enum.TextXAlignment.Left
    }, row)

    local display = create("TextLabel", {
        Size = UDim2.fromOffset(45,30),
        Position = UDim2.new(1,-77,0.5,-15),
        BackgroundTransparency = 1,
        Text = tostring(value),
        TextColor3 = BLUE,
        Font = Enum.Font.GothamBold,
        TextSize = 14
    }, row)

    local minus = create("TextButton", {
        Size = UDim2.fromOffset(30,30),
        Position = UDim2.new(1,-112,0.5,-15),
        BackgroundColor3 = DARKBLUE,
        Text = "-",
        TextColor3 = WHITE,
        Font = Enum.Font.GothamBold,
        TextSize = 18
    }, row)
    round(minus,6)

    local plus = create("TextButton", {
        Size = UDim2.fromOffset(30,30),
        Position = UDim2.new(1,-34,0.5,-15),
        BackgroundColor3 = DARKBLUE,
        Text = "+",
        TextColor3 = WHITE,
        Font = Enum.Font.GothamBold,
        TextSize = 18
    }, row)
    round(plus,6)

    local current = value

    local function change(amount)
        current = math.clamp(current + amount, minimum, maximum)
        display.Text = tostring(current)
        callback(current)
    end

    minus.MouseButton1Click:Connect(function()
        change(-step)
    end)

    plus.MouseButton1Click:Connect(function()
        change(step)
    end)
end

--==================================================
-- MOVEMENT SETTINGS
--==================================================

local function getHumanoid()
    local char = Player.Character
    return char and char:FindFirstChildOfClass("Humanoid")
end

local function applySpeed()
    local hum = getHumanoid()
    if hum then hum.WalkSpeed = State.Speed end
end

local function applyJump()
    local hum = getHumanoid()
    if hum then
        hum.UseJumpPower = true
        hum.JumpPower = State.Jump
    end
end

Player.CharacterAdded:Connect(function()
    task.wait(0.5)
    applySpeed()
    applyJump()
end)

section("MOVEMENT")

valueRow("Walk Speed",State.Speed,2,0,100,function(v)
    State.Speed = v
    applySpeed()
end)

valueRow("Jump Power",State.Jump,5,0,200,function(v)
    State.Jump = v
    applyJump()
end)

--==================================================
-- VISUAL SETTINGS
--==================================================

section("VISUAL SETTINGS")

local fullbrightButton

fullbrightButton = buttonRow("Fullbright","OFF",function()
    State.Fullbright = not State.Fullbright

    if State.Fullbright then
        Lighting.Ambient = Color3.new(1,1,1)
        Lighting.OutdoorAmbient = Color3.new(1,1,1)
        Lighting.Brightness = 2
        fullbrightButton.Text = "ON"
    else
        Lighting.Ambient = OriginalLighting.Ambient
        Lighting.OutdoorAmbient = OriginalLighting.OutdoorAmbient
        Lighting.Brightness = OriginalLighting.Brightness
        fullbrightButton.Text = "OFF"
    end
end)

--==================================================
-- FOV CIRCLE
--==================================================

local Circle = create("Frame", {
    Name = "BlueFOVCircle",
    Size = UDim2.fromOffset(State.FOV,State.FOV),
    Position = UDim2.fromScale(0.5,0.5),
    AnchorPoint = Vector2.new(0.5,0.5),
    BackgroundTransparency = 1,
    Visible = State.ShowFOV,
    ZIndex = 10
}, GUI)

round(Circle,300)

local CircleStroke = outline(Circle,BLUE,2)
CircleStroke.Transparency = 0.1

section("AIM DISPLAY")

local fovButton

fovButton = buttonRow("Show FOV Circle","ON",function()
    State.ShowFOV = not State.ShowFOV
    Circle.Visible = State.ShowFOV
    fovButton.Text = State.ShowFOV and "ON" or "OFF"
end)

valueRow("FOV Circle Size",State.FOV,10,50,600,function(v)
    State.FOV = v
    Circle.Size = UDim2.fromOffset(v,v)
end)

--==================================================
-- NPC-ONLY AIM ASSIST
-- Tag NPC models with "TrainingNPC"
-- using CollectionService in Studio.
--==================================================

section("NPC TRAINING")

local aimButton

local function getNPCPart(model)
    return model:FindFirstChild("Head")
        or model:FindFirstChild("HumanoidRootPart")
end

local function findNPC()
    local camera = workspace.CurrentCamera
    if not camera then return nil end

    local bestPart
    local bestDistance = State.FOV/2
    local center = camera.ViewportSize/2

    for _, npc in ipairs(CollectionService:GetTagged("TrainingNPC")) do
        if npc:IsA("Model") then
            local hum = npc:FindFirstChildOfClass("Humanoid")
            local part = getNPCPart(npc)

            if hum and hum.Health > 0 and part then
                local point, visible = camera:WorldToViewportPoint(part.Position)

                if visible and point.Z > 0 then
                    local distance = (
                        Vector2.new(point.X,point.Y)-center
                    ).Magnitude

                    if distance < bestDistance then
                        bestDistance = distance
                        bestPart = part
                    end
                end
            end
        end
    end

    return bestPart
end

aimButton = buttonRow("NPC Aim Assist","OFF",function()
    State.AimAssist = not State.AimAssist
    aimButton.Text = State.AimAssist and "ON" or "OFF"
end)

valueRow("Aim Smoothness",State.Smoothness,1,1,10,function(v)
    State.Smoothness = v
end)

local aimConnection = RunService.RenderStepped:Connect(function(dt)
    if not State.AimAssist then return end

    local camera = workspace.CurrentCamera
    if not camera then return end

    local target = findNPC()

    if target then
        local current = camera.CFrame
        local desired = CFrame.lookAt(
            current.Position,
            target.Position
        )

        local alpha = math.clamp(
            dt * State.Smoothness * 3,
            0,
            1
        )

        camera.CFrame = current:Lerp(desired,alpha)
    end
end)

--==================================================
-- KEY VALIDATION
--==================================================

local function unlock()
    if KeyBox.Text == KEY then
        KeyStatus.TextColor3 = GREEN
        KeyStatus.Text = "Access granted!"

        task.wait(0.4)

        KeyFrame:Destroy()
        Main.Visible = true
    else
        KeyStatus.TextColor3 = RED
        KeyStatus.Text = "Invalid key."
        KeyBox.Text = ""
    end
end

Unlock.MouseButton1Click:Connect(unlock)

KeyBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        unlock()
    end
end)

--==================================================
-- CLEANUP
--==================================================

GUI.Destroying:Connect(function()
    if aimConnection then
        aimConnection:Disconnect()
    end

    Lighting.Ambient = OriginalLighting.Ambient
    Lighting.OutdoorAmbient = OriginalLighting.OutdoorAmbient
    Lighting.Brightness = OriginalLighting.Brightness
end)

print("[BlueBlackAdmin] Loaded successfully.")
