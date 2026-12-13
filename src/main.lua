local Phoenix = {}
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local player = game.Players.LocalPlayer

local Settings = { WalkSpeed = 16, JumpPower = 50, ESP = false, AutoFarm = false, SilentAim = false, Fly = false }

function Phoenix:CreateUI()
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Parent = game.CoreGui
    ScreenGui.Name = "PhoenixHubMega"
    
    local Main = Instance.new("Frame")
    Main.Size = UDim2.new(0, 500, 0, 350)
    Main.Position = UDim2.new(0.5, -250, 0.5, -175)
    Main.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
    Main.BorderSizePixel = 0
    Main.Active = true
    Main.Draggable = true
    Main.Parent = ScreenGui
    Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 10)

    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, 0, 0, 40)
    Title.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
    Title.Text = "Phoenix Hub v2.0 | Mega Script"
    Title.TextColor3 = Color3.fromRGB(255, 100, 50)
    Title.Font = Enum.Font.GothamBold
    Title.TextSize = 16
    Title.Parent = Main
    Instance.new("UICorner", Title).CornerRadius = UDim.new(0, 10)

    local TabFrame = Instance.new("Frame")
    TabFrame.Size = UDim2.new(0, 120, 1, -50)
    TabFrame.Position = UDim2.new(0, 10, 0, 50)
    TabFrame.BackgroundTransparency = 1
    TabFrame.Parent = Main

    local Content = Instance.new("Frame")
    Content.Size = UDim2.new(1, -150, 1, -60)
    Content.Position = UDim2.new(0, 140, 0, 50)
    Content.BackgroundTransparency = 1
    Content.Parent = Main

    local Pages = {}
    local function CreateTab(name, yPos, pageName)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1, 0, 0, 30)
        btn.Position = UDim2.new(0, 0, 0, yPos)
        btn.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
        btn.Text = name
        btn.TextColor3 = Color3.fromRGB(200, 200, 200)
        btn.Font = Enum.Font.Gotham
        btn.Parent = TabFrame
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
        
        local page = Instance.new("Frame")
        page.Size = UDim2.new(1, 0, 1, 0)
        page.BackgroundTransparency = 1
        page.Visible = false
        page.Parent = Content
        Pages[pageName] = page
        
        btn.MouseButton1Click:Connect(function()
            for _, p in pairs(Pages) do p.Visible = false end
            page.Visible = true
        end)
    end
    CreateTab("Combat", 0, "Combat")
CreateTab("Player", 40, "Player")
CreateTab("Visuals", 80, "Visuals")
CreateTab("AutoFarm", 120, "AutoFarm")
CreateTab("Settings", 160, "Settings")
Pages["Combat"].Visible = true

local function CreateBtn(parent, text, yPos, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 30)
    btn.Position = UDim2.new(0, 0, 0, yPos)
    btn.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.Gotham
    btn.Parent = parent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
    btn.MouseButton1Click:Connect(callback)
    return btn
end

CreateBtn(Pages["Combat"], "Aim (Gun)", 0, function() Settings.SilentAim = true; Settings.AimMode = "Gun" end)
CreateBtn(Pages["Combat"], "Aim (Knife)", 35, function() Settings.SilentAim = true; Settings.AimMode = "Knife" end)
CreateBtn(Pages["Combat"], "Auto Kill", 70, function()
    for _, p in pairs(game.Players:GetPlayers()) do
        if p ~= player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            player.Character.HumanoidRootPart.CFrame = p.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 2)
            break
        end
    end
end)
CreateBtn(Pages["Player"], "Speed (60)", 0, function() Settings.WalkSpeed = 60 end)
CreateBtn(Pages["Player"], "Jump (150)", 35, function() Settings.JumpPower = 150 end)
CreateBtn(Pages["Player"], "Fly [Toggle]", 70, function() Settings.Fly = not Settings.Fly end)
CreateBtn(Pages["Visuals"], "ESP [Toggle]", 0, function() Settings.ESP = not Settings.ESP end)
CreateBtn(Pages["AutoFarm"], "Farm Coins", 0, function() Settings.AutoFarm = not Settings.AutoFarm end)
CreateBtn(Pages["Settings"], "Info (G)", 0, function() print("Нажми G") end)
    local CloseBtn = Instance.new("TextButton")
    CloseBtn.Size = UDim2.new(0, 20, 0, 20)
    CloseBtn.Position = UDim2.new(1, -25, 0, 10)
    CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    CloseBtn.Text = "X"
    CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    CloseBtn.Parent = Main
    Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(1, 0)

    UIS.InputBegan:Connect(function(input, gameProcessed)
        if not gameProcessed and input.KeyCode == Enum.KeyCode.G then
            Main.Visible = not Main.Visible
        end
    end)
    CloseBtn.MouseButton1Click:Connect(function() Main.Visible = false end)
end
UIS.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed and input.UserInputType == Enum.UserInputType.MouseButton1 and Settings.SilentAim then
        for _, p in pairs(game.Players:GetPlayers()) do
            if p ~= player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                if Settings.AimMode == "Knife" then
                    player.Character.HumanoidRootPart.CFrame = p.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 2)
                elseif Settings.AimMode == "Gun" then
                    workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, p.Character.Head.Position)
                end
                break
            end
        end
    end
end)

RunService.RenderStepped:Connect(function()
    if player.Character and player.Character:FindFirstChild("Humanoid") then
        player.Character.Humanoid.WalkSpeed = Settings.WalkSpeed
        player.Character.Humanoid.JumpPower = Settings.JumpPower
        
        if Settings.Fly then
            local moveDir = player.Character.Humanoid.MoveDirection
            if moveDir.Magnitude > 0 then
                player.Character.HumanoidRootPart.CFrame = player.Character.HumanoidRootPart.CFrame + moveDir * 1.5
            end
        end
        
        if Settings.ESP then
            for _, p in pairs(game.Players:GetPlayers()) do
                if p ~= player and p.Character and not p.Character:FindFirstChild("Highlight") then
                    local h = Instance.new("Highlight", p.Character)
                    h.FillColor = Color3.fromRGB(255, 0, 0)
                end
            end
        end
    end
end)

task.spawn(function()
    while task.wait(0.5) do
        if Settings.AutoFarm and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            for _, item in pairs(workspace:GetDescendants()) do
                if item.Name == "Coin" or item.Name == "Money" then
                    player.Character.HumanoidRootPart.CFrame = item.CFrame
                end
            end
        end
    end
end)

Phoenix:CreateUI()
print("Phoenix v2.0 загружен успешно!")
