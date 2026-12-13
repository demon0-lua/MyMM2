local Hub = {}
local UIS = game:GetService("UserInputService")
local player = game.Players.LocalPlayer
local isAiming = false
local aimMode = ""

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
    KnifeBtn.Text = "Включить режим Нож"
    KnifeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    
    local GunBtn = Instance.new("TextButton")
    GunBtn.Parent = Frame
    GunBtn.Size = UDim2.new(0.9, 0, 0, 30)
    GunBtn.Position = UDim2.new(0.05, 0, 0, 80)
    GunBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
    GunBtn.Text = "Включить режим Пистолет"
    GunBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    
    local SpeedBtn = Instance.new("TextButton")
    SpeedBtn.Parent = Frame
    SpeedBtn.Size = UDim2.new(0.9, 0, 0, 30)
    SpeedBtn.Position = UDim2.new(0.05, 0, 0, 120)
    SpeedBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
    SpeedBtn.Text = "Speed Hack"
    SpeedBtn.TextColor3 = Color3.fromRGB(255, 255, 255)

    -- Привязка кнопок
    KnifeBtn.MouseButton1Click:Connect(function() aimMode = "Knife" print("Режим: Нож") end)
    GunBtn.MouseButton1Click:Connect(function() aimMode = "Gun" print("Режим: Пистолет") end)
    SpeedBtn.MouseButton1Click:Connect(function() Hub:SpeedHack() end)

    -- Скрытие по G
    local isOpen = true
    UIS.InputBegan:Connect(function(input, gameProcessed)
        if not gameProcessed and input.KeyCode == Enum.KeyCode.G then
            isOpen = not isOpen
            Frame.Visible = isOpen
        end
    end)
end

-- Отслеживание зажатия ЛКМ
UIS.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed and input.UserInputType == Enum.UserInputType.MouseButton1 then
        if aimMode == "Knife" or aimMode == "Gun" then
            isAiming = true
        end
    end
end)

UIS.InputEnded:Connect(function(input, gameProcessed)
    if not gameProcessed and input.UserInputType == Enum.UserInputType.MouseButton1 then
        isAiming = false
    end
end)

-- Логика работы прицела (выполняется каждый кадр)
game:GetService("RunService").RenderStepped:Connect(function()
    if isAiming then
        for _, p in pairs(game.Players:GetPlayers()) do
            if p ~= player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                if aimMode == "Knife" then
                    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                        player.Character.HumanoidRootPart.CFrame = p.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 2)
                    end
                elseif aimMode == "Gun" then
                    local head = p.Character:FindFirstChild("Head")
                    if head then
                        workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, head.Position)
                    end
                end
                break
            end
        end
    end
end)

function Hub:SpeedHack()
    task.spawn(function()
        while task.wait(0.1) do
            if player.Character and player.Character:FindFirstChild("Humanoid") then
                player.Character.Humanoid.WalkSpeed = 60
            end
        end
    end)
end

Hub:LoadUI()
