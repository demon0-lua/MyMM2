local Hub = {}

function Hub:LoadUI()
    local ScreenGui = Instance.new("ScreenGui")
    local Frame = Instance.new("Frame")
    
    ScreenGui.Parent = game.CoreGui
    Frame.Parent = ScreenGui
    Frame.Size = UDim2.new(0, 220, 0, 190)
    Frame.Position = UDim2.new(0.5, -110, 0.5, -95)
    Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    
    local Title = Instance.new("TextLabel")
    Title.Parent = Frame
    Title.Size = UDim2.new(1, 0, 0, 30)
    Title.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    Title.Text = "MyMM2 Hub"
    Title.TextColor3 = Color3.fromRGB(255, 255, 255)
    
    local KnifeBtn = Instance.new("TextButton")
    KnifeBtn.Parent = Frame
    KnifeBtn.Size = UDim2.new(0.9, 0, 0, 30)
    KnifeBtn.Position = UDim2.new(0.05, 0, 0, 40)
    KnifeBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
    KnifeBtn.Text = "Silent Aim (Knife)"
    KnifeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    
    local GunBtn = Instance.new("TextButton")
    GunBtn.Parent = Frame
    GunBtn.Size = UDim2.new(0.9, 0, 0, 30)
    GunBtn.Position = UDim2.new(0.05, 0, 0, 80)
    GunBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
    GunBtn.Text = "Silent Aim (Gun)"
    GunBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    
    local SpeedBtn = Instance.new("TextButton")
    SpeedBtn.Parent = Frame
    SpeedBtn.Size = UDim2.new(0.9, 0, 0, 30)
    SpeedBtn.Position = UDim2.new(0.05, 0, 0, 120)
    SpeedBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
    SpeedBtn.Text = "Speed Hack"
    SpeedBtn.TextColor3 = Color3.fromRGB(255, 255, 255)

    KnifeBtn.MouseButton1Click:Connect(function() Hub:KnifeAim() end)
    GunBtn.MouseButton1Click:Connect(function() Hub:GunAim() end)
    SpeedBtn.MouseButton1Click:Connect(function() Hub:SpeedHack() end)
end

function Hub:KnifeAim()
    local UIS = game:GetService("UserInputService")
    local player = game.Players.LocalPlayer
    UIS.InputBegan:Connect(function(input)
        if input.KeyCode == Enum.KeyCode.Q then
            for _, p in pairs(game.Players:GetPlayers()) do
                if p ~= player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                        player.Character.HumanoidRootPart.CFrame = p.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
                    end
                    break
                end
            end
        end
    end)
end

function Hub:GunAim()
    local player = game.Players.LocalPlayer
    local camera = workspace.CurrentCamera
    game:GetService("RunService").RenderStepped:Connect(function()
        for _, p in pairs(game.Players:GetPlayers()) do
            if p ~= player and p.Character and p.Character:FindFirstChild("Head") then
                camera.CFrame = CFrame.new(camera.CFrame.Position, p.Character.Head.Position)
                break
            end
        end
    end)
end

function Hub:SpeedHack()
    local player = game.Players.LocalPlayer
    task.spawn(function()
        while task.wait(0.1) do
            if player.Character and player.Character:FindFirstChild("Humanoid") then
                player.Character.Humanoid.WalkSpeed = 60
            end
        end
    end)
end

Hub:LoadUI()
