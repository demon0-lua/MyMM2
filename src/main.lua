local Phoenix={}
local UIS=game:GetService("UserInputService")
local RunService=game:GetService("RunService")
local TweenService=game:GetService("TweenService")
local player=game.Players.LocalPlayer
local Settings={WalkSpeed=16,JumpPower=50,ESP=false,AutoFarm=false,SilentAim=false,Fly=false}
function Phoenix:CreateUI()
local ScreenGui=Instance.new("ScreenGui",game.CoreGui)
ScreenGui.Name="PhoenixHubPro"
local Main=Instance.new("Frame",ScreenGui)
Main.Size=UDim2.new(0,500,0,350)
Main.Position=UDim2.new(0.5,-250,0.5,-175)
Main.BackgroundColor3=Color3.fromRGB(25,25,30)
Main.BorderSizePixel=0
Main.Active=true
Main.Draggable=true
Instance.new("UICorner",Main).CornerRadius=UDim.new(0,12)
local Shadow=Instance.new("ImageLabel",Main)
Shadow.Size=UDim2.new(1,40,1,40)
Shadow.Position=UDim2.new(0,-20,0,-20)
Shadow.BackgroundTransparency=1
Shadow.Image="rbxassetid://5554236805"
Shadow.ScaleType=Enum.ScaleType.Slice
Shadow.SliceCenter=Rect.new(23,23,277,277)
Shadow.ImageColor3=Color3.fromRGB(0,0,0)
Shadow.ImageTransparency=0.5
local Title=Instance.new("TextLabel",Main)
Title.Size=UDim2.new(1,0,0,45)
Title.BackgroundColor3=Color3.fromRGB(35,35,40)
Title.Text="  Phoenix Hub Pro"
Title.TextXAlignment=Enum.TextXAlignment.Left
Title.TextColor3=Color3.fromRGB(255,110,60)
Title.Font=Enum.Font.GothamBold
Title.TextSize=18
Instance.new("UICorner",Title).CornerRadius=UDim.new(0,12)
local CloseBtn=Instance.new("TextButton",Title)
CloseBtn.Size=UDim2.new(0,25,0,25)
CloseBtn.Position=UDim2.new(1,-35,0,10)
CloseBtn.BackgroundColor3=Color3.fromRGB(200,50,50)
CloseBtn.Text="X"
CloseBtn.TextColor3=Color3.fromRGB(255,255,255)
CloseBtn.Font=Enum.Font.GothamBold
CloseBtn.TextSize=14
Instance.new("UICorner",CloseBtn).CornerRadius=UDim.new(1,0)
CloseBtn.MouseButton1Click:Connect(function() Main.Visible=false end)
local TabFrame=Instance.new("Frame",Main)
TabFrame.Size=UDim2.new(0,140,1,-60)
TabFrame.Position=UDim2.new(0,10,0,55)
TabFrame.BackgroundColor3=Color3.fromRGB(30,30,35)
TabFrame.BorderSizePixel=0
Instance.new("UICorner",TabFrame).CornerRadius=UDim.new(0,8)
local Content=Instance.new("Frame",Main)
Content.Size=UDim2.new(1,-170,1,-60)
Content.Position=UDim2.new(0,160,0,55)
Content.BackgroundColor3=Color3.fromRGB(30,30,35)
Content.BorderSizePixel=0
Instance.new("UICorner",Content).CornerRadius=UDim.new(0,8)
local Pages={}
local function CreateTab(name,yPos,pageName)
local btn=Instance.new("TextButton",TabFrame)
btn.Size=UDim2.new(1,-20,0,35)
btn.Position=UDim2.new(0,10,0,yPos)
btn.BackgroundColor3=Color3.fromRGB(40,40,45)
btn.Text=name
btn.TextColor3=Color3.fromRGB(200,200,200)
btn.Font=Enum.Font.GothamBold
btn.TextSize=14
Instance.new("UICorner",btn).CornerRadius=UDim.new(0,6)
local page=Instance.new("Frame",Content)
page.Size=UDim2.new(1,-20,1,-20)
page.Position=UDim2.new(0,10,0,10)
page.BackgroundTransparency=1
page.Visible=false
Pages[pageName]=page
btn.MouseButton1Click:Connect(function()
for _,p in pairs(Pages) do p.Visible=false end
page.Visible=true
end)
end
CreateTab("Combat",10,"Combat")
CreateTab("Player",55,"Player")
CreateTab("Visuals",100,"Visuals")
CreateTab("AutoFarm",145,"AutoFarm")
Pages["Combat"].Visible=true
end
local function CreateToggle(parent,text,yPos,settingName,callback)
local btn=Instance.new("TextButton",parent)
btn.Size=UDim2.new(1,0,0,30)
btn.Position=UDim2.new(0,0,0,yPos)
btn.BackgroundColor3=Color3.fromRGB(100,40,40)
btn.Text=text.." [OFF]"
btn.TextColor3=Color3.fromRGB(255,255,255)
btn.Font=Enum.Font.Gotham
Instance.new("UICorner",btn).CornerRadius=UDim.new(0,5)
btn.MouseButton1Click:Connect(function()
Settings[settingName]=not Settings[settingName]
if Settings[settingName] then
btn.BackgroundColor3=Color3.fromRGB(40,150,40)
btn.Text=text.." [ON]"
else
btn.BackgroundColor3=Color3.fromRGB(100,40,40)
btn.Text=text.." [OFF]"
end
if callback then callback() end
end)
end
CreateToggle(Pages["Combat"],"Silent Aim (Gun)",0,"SilentAim",function() Settings.AimMode="Gun" end)
CreateToggle(Pages["Combat"],"Silent Aim (Knife)",40,"SilentAim",function() Settings.AimMode="Knife" end)
CreateToggle(Pages["Player"],"Fly",0,"Fly")
CreateToggle(Pages["Player"],"Speed (60)",40,"SpeedToggle",function() Settings.WalkSpeed=60 end)
CreateToggle(Pages["Visuals"],"Role ESP",0,"ESP")
CreateToggle(Pages["AutoFarm"],"AutoFarm Coins",0,"AutoFarm")
UIS.InputBegan:Connect(function(input,gp)
if not gp and input.KeyCode==Enum.KeyCode.G then Main.Visible=not Main.Visible end
end)
UIS.InputBegan:Connect(function(input,gp)
if not gp and input.UserInputType==Enum.UserInputType.MouseButton1 and Settings.SilentAim then
for _,p in pairs(game.Players:GetPlayers()) do
if p~=player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
if Settings.AimMode=="Knife" then
player.Character.HumanoidRootPart.CFrame=p.Character.HumanoidRootPart.CFrame*CFrame.new(0,0,2)
elseif Settings.AimMode=="Gun" then
workspace.CurrentCamera.CFrame=CFrame.new(workspace.CurrentCamera.CFrame.Position,p.Character.Head.Position)
end
break
end
end
end
end)
RunService.RenderStepped:Connect(function()
if player.Character and player.Character:FindFirstChild("Humanoid") then
player.Character.Humanoid.WalkSpeed=Settings.WalkSpeed
if Settings.Fly then
local move=player.Character.Humanoid.MoveDirection
if move.Magnitude>0 then player.Character.HumanoidRootPart.CFrame=player.Character.HumanoidRootPart.CFrame+move*1.5 end
end
if Settings.ESP then
for _,p in pairs(game.Players:GetPlayers()) do
if p~=player and p.Character and not p.Character:FindFirstChild("Highlight") then
local h=Instance.new("Highlight",p.Character)
h.FillColor=Color3.fromRGB(255,0,0)
end
end
end
end
end)
task.spawn(function()
while task.wait(0.5) do
if Settings.AutoFarm and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
for _,i in pairs(workspace:GetDescendants()) do
if i.Name=="Coin" or i.Name=="Money" then player.Character.HumanoidRootPart.CFrame=i.CFrame end
end
end
end
end)
Phoenix:CreateUI()
