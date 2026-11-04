--==================================================
-- PG ADMIN V2 | CHRISTMAS EDITION 🎄
-- COMPLETE MOBILE-FRIENDLY GUI
-- FIXED CUSTOM SPEED & JUMP INPUT
--==================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local GuiService = game:GetService("GuiService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- SETTINGS
local RED = Color3.fromRGB(185,35,45)
local GREEN = Color3.fromRGB(23,107,56)
local DARK = Color3.fromRGB(19,29,24)
local PANEL = Color3.fromRGB(30,43,35)
local WHITE = Color3.fromRGB(255,255,255)

local DiscordInvite = "https://discord.gg/4WMhDgFCz"

local SpeedValue = 16
local JumpValue = 50
local SavedTransparency = {}

-- REMOVE OLD GUI
local Old = PlayerGui:FindFirstChild("PG_ADMIN_V2")
if Old then Old:Destroy() end

-- SCREEN GUI
local Gui = Instance.new("ScreenGui")
Gui.Name = "PG_ADMIN_V2"
Gui.ResetOnSpawn = false
Gui.DisplayOrder = 100
Gui.Parent = PlayerGui

-- MAIN FRAME
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0.92,0,0.75,0)
Main.Position = UDim2.new(0.5,0,0.5,0)
Main.AnchorPoint = Vector2.new(0.5,0.5)
Main.BackgroundColor3 = DARK
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Parent = Gui

Instance.new("UICorner",Main).CornerRadius = UDim.new(0,14)

local Stroke = Instance.new("UIStroke")
Stroke.Color = GREEN
Stroke.Thickness = 2
Stroke.Parent = Main

local Constraint = Instance.new("UISizeConstraint")
Constraint.MinSize = Vector2.new(280,350)
Constraint.MaxSize = Vector2.new(650,650)
Constraint.Parent = Main

-- HEADER
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1,0,0,65)
Header.BackgroundColor3 = GREEN
Header.BorderSizePixel = 0
Header.ZIndex = 5
Header.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0.7,0,0,32)
Title.Position = UDim2.new(0,12,0,5)
Title.BackgroundTransparency = 1
Title.Text = "PG ADMIN V2 🎄"
Title.TextColor3 = WHITE
Title.TextSize = 21
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.ZIndex = 6
Title.Parent = Header

local Subtitle = Instance.new("TextLabel")
Subtitle.Size = UDim2.new(0.7,0,0,20)
Subtitle.Position = UDim2.new(0,13,0,35)
Subtitle.BackgroundTransparency = 1
Subtitle.Text = "CHRISTMAS EDITION ❄"
Subtitle.TextColor3 = WHITE
Subtitle.TextSize = 10
Subtitle.Font = Enum.Font.Gotham
Subtitle.TextXAlignment = Enum.TextXAlignment.Left
Subtitle.ZIndex = 6
Subtitle.Parent = Header

-- MINIMIZE
local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.fromOffset(42,38)
Minimize.Position = UDim2.new(1,-52,0,13)
Minimize.BackgroundColor3 = RED
Minimize.Text = "—"
Minimize.TextColor3 = WHITE
Minimize.TextSize = 25
Minimize.Font = Enum.Font.GothamBold
Minimize.ZIndex = 7
Minimize.Parent = Header

Instance.new("UICorner",Minimize).CornerRadius = UDim.new(0,8)

local Reopen = Instance.new("TextButton")
Reopen.Size = UDim2.fromOffset(55,55)
Reopen.Position = UDim2.new(0,15,0.5,0)
Reopen.AnchorPoint = Vector2.new(0,0.5)
Reopen.BackgroundColor3 = GREEN
Reopen.Text = "PG"
Reopen.TextColor3 = WHITE
Reopen.TextSize = 20
Reopen.Font = Enum.Font.GothamBold
Reopen.Visible = false
Reopen.ZIndex = 20
Reopen.Parent = Gui

Instance.new("UICorner",Reopen).CornerRadius = UDim.new(0,12)

Minimize.MouseButton1Click:Connect(function()
    Main.Visible = false
    Reopen.Visible = true
end)

Reopen.MouseButton1Click:Connect(function()
    Main.Visible = true
    Reopen.Visible = false
end)

-- CONTENT
local Body = Instance.new("Frame")
Body.Size = UDim2.new(1,0,1,-115)
Body.Position = UDim2.new(0,0,0,115)
Body.BackgroundColor3 = DARK
Body.ClipsDescendants = true
Body.Parent = Main

-- SNOW EFFECT
for i = 1,18 do
    local Snow = Instance.new("TextLabel")
    Snow.Size = UDim2.fromOffset(18,18)
    Snow.Position = UDim2.new(math.random(),0,math.random(),0)
    Snow.BackgroundTransparency = 1
    Snow.Text = "❄"
    Snow.TextColor3 = WHITE
    Snow.TextTransparency = 0.35
    Snow.TextSize = math.random(10,18)
    Snow.ZIndex = 1
    Snow.Parent = Body

    task.spawn(function()
        while Snow.Parent do
            if Main.Visible then
                Snow.Position = UDim2.new(math.random(),0,-0.1,0)

                local T = TweenService:Create(
                    Snow,
                    TweenInfo.new(math.random(5,9),Enum.EasingStyle.Linear),
                    {Position = UDim2.new(math.random(),0,1.1,0)}
                )

                T:Play()
                T.Completed:Wait()
            else
                task.wait(1)
            end
        end
    end)
end

-- TAB BAR
local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(1,0,0,50)
TabBar.Position = UDim2.new(0,0,0,65)
TabBar.BackgroundColor3 = PANEL
TabBar.BorderSizePixel = 0
TabBar.ZIndex = 7
TabBar.Parent = Main

local TabNames = {"MAIN","SPEED","JUMP","INFO"}
local Pages = {}
local TabButtons = {}

local function CreatePage(Name)
    local Page = Instance.new("ScrollingFrame")
    Page.Name = Name
    Page.Size = UDim2.new(1,-16,1,-12)
    Page.Position = UDim2.new(0,8,0,6)
    Page.BackgroundTransparency = 1
    Page.BorderSizePixel = 0
    Page.ScrollBarThickness = 5
    Page.ScrollBarImageColor3 = GREEN
    Page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    Page.CanvasSize = UDim2.new(0,0,0,0)
    Page.Visible = false
    Page.ZIndex = 2
    Page.Parent = Body

    local Layout = Instance.new("UIListLayout")
    Layout.Padding = UDim.new(0,9)
    Layout.SortOrder = Enum.SortOrder.LayoutOrder
    Layout.Parent = Page

    local Padding = Instance.new("UIPadding")
    Padding.PaddingTop = UDim.new(0,8)
    Padding.PaddingBottom = UDim.new(0,15)
    Padding.PaddingLeft = UDim.new(0,5)
    Padding.PaddingRight = UDim.new(0,5)
    Padding.Parent = Page

    Pages[Name] = Page
    return Page
end

for i,Name in ipairs(TabNames) do
    local B = Instance.new("TextButton")
    B.Size = UDim2.new(0.25,-4,1,-8)
    B.Position = UDim2.new((i-1)*0.25,4,0,4)
    B.BackgroundColor3 = PANEL
    B.Text = Name
    B.TextColor3 = WHITE
    B.TextSize = 12
    B.Font = Enum.Font.GothamBold
    B.ZIndex = 8
    B.Parent = TabBar

    Instance.new("UICorner",B).CornerRadius = UDim.new(0,7)

    TabButtons[Name] = B
    CreatePage(Name)
end

-- TAB SWITCHING
local function SwitchTab(Name)
    for Tab,Page in pairs(Pages) do
        Page.Visible = Tab == Name
    end

    for Tab,B in pairs(TabButtons) do
        B.BackgroundColor3 = Tab == Name and RED or PANEL
    end
end

for Name,B in pairs(TabButtons) do
    B.MouseButton1Click:Connect(function()
        SwitchTab(Name)
    end)
end

-- UI HELPERS
local function Label(Page,Text)
    local L = Instance.new("TextLabel")
    L.Size = UDim2.new(1,-8,0,35)
    L.BackgroundTransparency = 1
    L.Text = Text
    L.TextColor3 = WHITE
    L.TextSize = 14
    L.Font = Enum.Font.GothamBold
    L.TextXAlignment = Enum.TextXAlignment.Left
    L.ZIndex = 3
    L.Parent = Page
    return L
end

local function Button(Page,Text,Callback,Color)
    local B = Instance.new("TextButton")
    B.Size = UDim2.new(1,-8,0,44)
    B.BackgroundColor3 = Color or GREEN
    B.Text = Text
    B.TextColor3 = WHITE
    B.TextSize = 14
    B.Font = Enum.Font.GothamBold
    B.ZIndex = 3
    B.Parent = Page

    Instance.new("UICorner",B).CornerRadius = UDim.new(0,8)

    B.MouseButton1Click:Connect(Callback)
    return B
end

local function GetHumanoid()
    local C = Player.Character
    return C and C:FindFirstChildOfClass("Humanoid")
end

--==================================================
-- MAIN TAB
--==================================================

local MainPage = Pages.MAIN
Label(MainPage,"MAIN CONTROLS")

Button(MainPage,"HEAL",function()
    local H = GetHumanoid()
    if H then H.Health = H.MaxHealth end
end)

Button(MainPage,"RESET CHARACTER",function()
    local H = GetHumanoid()
    if H then H.Health = 0 end
end,RED)

Button(MainPage,"RESPAWN",function()
    Player:LoadCharacter()
end)

local function SetInvisible(State)
    local C = Player.Character
    if not C then return end

    for _,Obj in ipairs(C:GetDescendants()) do
        if Obj:IsA("BasePart") or Obj:IsA("Decal") then
            if State then
                if SavedTransparency[Obj] == nil then
                    SavedTransparency[Obj] = Obj.Transparency
                end
                Obj.Transparency = 1
            elseif SavedTransparency[Obj] ~= nil then
                Obj.Transparency = SavedTransparency[Obj]
            end
        end
    end

    if not State then
        table.clear(SavedTransparency)
    end
end

Button(MainPage,"INVISIBLE",function()
    SetInvisible(true)
end,RED)

Button(MainPage,"VISIBLE",function()
    SetInvisible(false)
end)

--==================================================
-- SPEED TAB | FIXED CUSTOM INPUT
--==================================================

local SpeedPage = Pages.SPEED

Label(SpeedPage,"SPEED SETTINGS")
local SpeedDisplay = Label(SpeedPage,"WalkSpeed: 16")

local SpeedBox = Instance.new("TextBox")
SpeedBox.Name = "CustomSpeedInput"
SpeedBox.Size = UDim2.new(1,-8,0,45)
SpeedBox.BackgroundColor3 = PANEL
SpeedBox.TextColor3 = WHITE
SpeedBox.PlaceholderColor3 = WHITE
SpeedBox.Text = "16"
SpeedBox.PlaceholderText = "Enter speed (16-200)"
SpeedBox.TextSize = 16
SpeedBox.Font = Enum.Font.GothamBold
SpeedBox.ClearTextOnFocus = false
SpeedBox.MultiLine = false
SpeedBox.TextEditable = true
SpeedBox.Active = true
SpeedBox.Selectable = true
SpeedBox.ZIndex = 10
SpeedBox.Parent = SpeedPage

Instance.new("UICorner",SpeedBox).CornerRadius = UDim.new(0,8)

local function ApplySpeed()
    local V = tonumber(SpeedBox.Text)

    if not V then
        SpeedDisplay.Text = "Enter a valid number!"
        return
    end

    SpeedValue = math.clamp(V,16,200)
    SpeedBox.Text = tostring(SpeedValue)

    local H = GetHumanoid()

    if H then
        H.WalkSpeed = SpeedValue
    end

    SpeedDisplay.Text = "WalkSpeed: "..SpeedValue
end

SpeedBox.FocusLost:Connect(function(EnterPressed)
    if EnterPressed then
        ApplySpeed()
    end
end)

Button(SpeedPage,"APPLY SPEED",ApplySpeed)

Button(SpeedPage,"RESET SPEED",function()
    SpeedValue = 16
    SpeedBox.Text = "16"

    local H = GetHumanoid()
    if H then
        H.WalkSpeed = 16
    end

    SpeedDisplay.Text = "WalkSpeed: 16"
end,RED)

--==================================================
-- JUMP TAB | FIXED CUSTOM INPUT
--==================================================

local JumpPage = Pages.JUMP

Label(JumpPage,"JUMP SETTINGS")
local JumpDisplay = Label(JumpPage,"JumpPower: 50")

local JumpBox = Instance.new("TextBox")
JumpBox.Name = "CustomJumpInput"
JumpBox.Size = UDim2.new(1,-8,0,45)
JumpBox.BackgroundColor3 = PANEL
JumpBox.TextColor3 = WHITE
JumpBox.PlaceholderColor3 = WHITE
JumpBox.Text = "50"
JumpBox.PlaceholderText = "Enter jump power (0-200)"
JumpBox.TextSize = 16
JumpBox.Font = Enum.Font.GothamBold
JumpBox.ClearTextOnFocus = false
JumpBox.MultiLine = false
JumpBox.TextEditable = true
JumpBox.Active = true
JumpBox.Selectable = true
JumpBox.ZIndex = 10
JumpBox.Parent = JumpPage

Instance.new("UICorner",JumpBox).CornerRadius = UDim.new(0,8)

local function ApplyJump()
    local V = tonumber(JumpBox.Text)

    if not V then
        JumpDisplay.Text = "Enter a valid number!"
        return
    end

    JumpValue = math.clamp(V,0,200)
    JumpBox.Text = tostring(JumpValue)

    local H = GetHumanoid()

    if H then
        H.UseJumpPower = true
        H.JumpPower = JumpValue
    end

    JumpDisplay.Text = "JumpPower: "..JumpValue
end

JumpBox.FocusLost:Connect(function(EnterPressed)
    if EnterPressed then
        ApplyJump()
    end
end)

Button(JumpPage,"APPLY JUMP",ApplyJump)

Button(JumpPage,"RESET JUMP",function()
    JumpValue = 50
    JumpBox.Text = "50"

    local H = GetHumanoid()

    if H then
        H.UseJumpPower = true
        H.JumpPower = 50
    end

    JumpDisplay.Text = "JumpPower: 50"
end,RED)

--==================================================
-- INFO TAB
--==================================================

local InfoPage = Pages.INFO

Label(InfoPage,"PLAYER INFORMATION")

local InfoLabels = {}

local function InfoLine(Name)
    local L = Label(InfoPage,Name)
    L.TextSize = 12
    InfoLabels[Name] = L
end

InfoLine("Username")
InfoLine("Display Name")
InfoLine("User ID")
InfoLine("Account Age")
InfoLine("Health")
InfoLine("WalkSpeed")
InfoLine("JumpPower")

local function UpdateInfo()
    local H = GetHumanoid()

    InfoLabels["Username"].Text =
        "Username: "..Player.Name

    InfoLabels["Display Name"].Text =
        "Display Name: "..Player.DisplayName

    InfoLabels["User ID"].Text =
        "User ID: "..Player.UserId

    InfoLabels["Account Age"].Text =
        "Account Age: "..Player.AccountAge.." days"

    if H then
        InfoLabels["Health"].Text =
            "Health: "..math.floor(H.Health)

        InfoLabels["WalkSpeed"].Text =
            "WalkSpeed: "..H.WalkSpeed

        InfoLabels["JumpPower"].Text =
            "JumpPower: "..H.JumpPower
    end
end

-- DISCORD SUPPORT
Label(InfoPage,"SUPPORT")

local SupportStatus = Label(
    InfoPage,
    "If support is needed, join this server:"
)

SupportStatus.TextWrapped = true

local SupportButton

SupportButton = Button(
    InfoPage,
    "JOIN SUPPORT SERVER",
    function()
        local Success = pcall(function()
            GuiService:OpenBrowserWindow(DiscordInvite)
        end)

        if not Success then
            SupportButton.Text = "OPENING NOT SUPPORTED"

            task.delay(2,function()
                if SupportButton.Parent then
                    SupportButton.Text = "JOIN SUPPORT SERVER"
                end
            end)
        end
    end,
    RED
)

local DiscordText = Label(InfoPage,DiscordInvite)
DiscordText.TextColor3 = Color3.fromRGB(100,180,255)
DiscordText.TextWrapped = true
DiscordText.TextSize = 12

-- COPY FALLBACK
Button(InfoPage,"COPY DISCORD INVITE",function()
    if typeof(setclipboard) == "function" then
        local Success = pcall(setclipboard,DiscordInvite)

        if Success then
            SupportButton.Text = "INVITE COPIED!"

            task.delay(2,function()
                if SupportButton.Parent then
                    SupportButton.Text = "JOIN SUPPORT SERVER"
                end
            end)
        end
    end
end)

Label(InfoPage,"PG ADMIN V2 CHRISTMAS EDITION 🎄")

--==================================================
-- CHARACTER RESPAWN SUPPORT
--==================================================

Player.CharacterAdded:Connect(function(Character)
    task.wait(0.5)

    local H = Character:WaitForChild("Humanoid")

    H.WalkSpeed = SpeedValue
    H.UseJumpPower = true
    H.JumpPower = JumpValue

    table.clear(SavedTransparency)
    UpdateInfo()
end)

--==================================================
-- LIVE INFO UPDATE
--==================================================

task.spawn(function()
    while Gui.Parent do
        UpdateInfo()
        task.wait(1)
    end
end)

--==================================================
-- INITIALIZE
--==================================================

SwitchTab("MAIN")
UpdateInfo()

print("PG ADMIN V2 CHRISTMAS EDITION LOADED 🎄")
