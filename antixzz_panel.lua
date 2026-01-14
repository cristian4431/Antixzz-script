-- Painel Antixzz | Final Completo Delta

local Players, UIS, RunService = game:GetService("Players"), game:GetService("UserInputService"), game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local Tween = game:GetService("TweenService")

-- === Loading Screen Animada ===
local gui = Instance.new("ScreenGui")
gui.Parent = game.CoreGui

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0,500,0,200)
frame.Position = UDim2.new(0.5,-250,0.5,-100)
frame.BackgroundColor3 = Color3.fromRGB(15,15,15)
frame.BorderSizePixel = 0
Instance.new("UICorner", frame).CornerRadius = UDim.new(0,15)

local loadingText = Instance.new("TextLabel", frame)
loadingText.Size = UDim2.new(1,0,0.6,0)
loadingText.Position = UDim2.new(0,0,0.1,0)
loadingText.Text = "Carregando"
loadingText.TextColor3 = Color3.new(1,1,1)
loadingText.Font = Enum.Font.GothamBold
loadingText.TextSize = 28
loadingText.TextTransparency = 1
loadingText.BackgroundTransparency = 1

local creditText = Instance.new("TextLabel", frame)
creditText.Size = UDim2.new(1,-20,0.3,0)
creditText.Position = UDim2.new(0,10,0.65,0)
creditText.Text = "Dono: antixzz | TikTok: scripter.antixzz__"
creditText.TextColor3 = Color3.fromRGB(180,180,180)
creditText.Font = Enum.Font.Gotham
creditText.TextSize = 14
creditText.TextXAlignment = Enum.TextXAlignment.Center
creditText.TextTransparency = 1
creditText.BackgroundTransparency = 1

Tween:Create(frame,TweenInfo.new(0.8),{BackgroundTransparency=0}):Play()
Tween:Create(loadingText,TweenInfo.new(0.8),{TextTransparency=0}):Play()
Tween:Create(creditText,TweenInfo.new(0.8),{TextTransparency=0}):Play()

-- Pontinhos animados
task.spawn(function()
    while gui.Parent do
        for i=1,3 do
            loadingText.Text = "Carregando"..string.rep(".",i)
            task.wait(0.5)
        end
    end
end)

task.wait(13) -- tempo total de carregamento (5 segundos a mais)

-- Fade out
Tween:Create(frame,TweenInfo.new(0.8),{BackgroundTransparency=1}):Play()
Tween:Create(loadingText,TweenInfo.new(0.8),{TextTransparency=1}):Play()
Tween:Create(creditText,TweenInfo.new(0.8),{TextTransparency=1}):Play()
task.wait(0.9)
gui:Destroy()

-- === Painel Antixzz ===
local gui = Instance.new("ScreenGui", game.CoreGui)
local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0,300,0,360)
frame.Position = UDim2.new(0.35,0,0.25,0)
frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
frame.Active = true
frame.Draggable = true
frame.BorderSizePixel = 0
Instance.new("UICorner", frame).CornerRadius = UDim.new(0,10)

local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1,0,0,40)
title.BackgroundColor3 = Color3.fromRGB(30,30,30)
title.Text = "Criador: antixzz | TikTok: scripter.antixzz__"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 13
title.BorderSizePixel = 0

local MinBtn = Instance.new("TextButton", frame)
MinBtn.Size = UDim2.new(0,30,0,30)
MinBtn.Position = UDim2.new(1,-35,0,5)
MinBtn.Text = "-"
MinBtn.BackgroundColor3 = Color3.fromRGB(60,60,60)
MinBtn.TextColor3 = Color3.new(1,1,1)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 18
MinBtn.BorderSizePixel = 0
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(1,0)

local Bubble = Instance.new("TextButton", gui)
Bubble.Size = UDim2.new(0,50,0,50)
Bubble.Position = UDim2.new(1,-65,0.5,-25)
Bubble.BackgroundColor3 = Color3.fromRGB(0,0,0)
Bubble.Text = ""
Bubble.Visible = false
Bubble.Active = true
Bubble.Draggable = true
Bubble.BorderSizePixel = 0
Instance.new("UICorner", Bubble).CornerRadius = UDim.new(1,0)

MinBtn.MouseButton1Click:Connect(function()
    frame.Visible = false
    Bubble.Visible = true
end)
Bubble.MouseButton1Click:Connect(function()
    frame.Visible = true
    Bubble.Visible = false
end)

-- Função criar botões
local function createButton(txt,y)
    local btn = Instance.new("TextButton", frame)
    btn.Size = UDim2.new(0.9,0,0,35)
    btn.Position = UDim2.new(0.05,0,0,y)
    btn.BackgroundColor3 = Color3.fromRGB(40,40,40)
    btn.Text = txt
    btn.TextColor3 = Color3.new(1,1,1)
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 14
    btn.BorderSizePixel = 0
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0,8)
    return btn
end

-- Botões principais
local FlyBtn = createButton("Fly",50)
local SpeedBtn = createButton("Speed",95)
local JumpBtn = createButton("Jump",140)
local InfJumpBtn = createButton("Infinite Jump ON/OFF",185)
local NoclipBtn = createButton("NoClip ON/OFF",230)
local TPBtn = createButton("Teletransportar Players",275)

-- Lista jogadores (abre ao clicar no TPBtn)
local listFrame = Instance.new("Frame", frame)
listFrame.Size = UDim2.new(0.9,0,0,110)
listFrame.Position = UDim2.new(0.05,0,0,310)
listFrame.BackgroundColor3 = Color3.fromRGB(25,25,25)
listFrame.BorderSizePixel = 0
listFrame.Visible = false
Instance.new("UICorner", listFrame).CornerRadius = UDim.new(0,8)

local scroll = Instance.new("ScrollingFrame", listFrame)
scroll.Size = UDim2.new(1,-6,1,-6)
scroll.Position = UDim2.new(0,3,0,3)
scroll.BackgroundTransparency = 1
scroll.BorderSizePixel = 0
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
local layout = Instance.new("UIListLayout", scroll)
layout.Padding = UDim.new(0,4)

-- Função Teleport
local function tpToPlayer(plr)
    if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        LocalPlayer.Character.HumanoidRootPart.CFrame = plr.Character.HumanoidRootPart.CFrame * CFrame.new(0,0,2)
    end
end

-- Atualizar lista jogadores
local function refreshList()
    for _,v in pairs(scroll:GetChildren()) do if v:IsA("TextButton") then v:Destroy() end end
    for _,plr in pairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer then
            local btn = Instance.new("TextButton", scroll)
            btn.Size = UDim2.new(1,0,0,28)
            btn.BackgroundColor3 = Color3.fromRGB(40,40,40)
            btn.Text = plr.Name
            btn.TextColor3 = Color3.new(1,1,1)
            btn.Font = Enum.Font.Gotham
            btn.TextSize = 13
            btn.BorderSizePixel = 0
            Instance.new("UICorner", btn).CornerRadius = UDim.new(0,6)
            btn.MouseButton1Click:Connect(function() tpToPlayer(plr) end)
        end
    end
end
Players.PlayerAdded:Connect(refreshList)
Players.PlayerRemoving:Connect(refreshList)

TPBtn.MouseButton1Click:Connect(function()
    listFrame.Visible = not listFrame.Visible
    if listFrame.Visible then refreshList() end
end)

-- === Funções Botões ===
FlyBtn.MouseButton1Click:Connect(function()
    loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-fly-45749"))()
end)

SpeedBtn.MouseButton1Click:Connect(function()
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = 50 end
end)

JumpBtn.MouseButton1Click:Connect(function()
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.JumpPower = 100 end
end)

-- Infinite Jump
local infJump = false
InfJumpBtn.MouseButton1Click:Connect(function() infJump = not infJump end)
UIS.JumpRequest:Connect(function()
    if infJump and LocalPlayer.Character then
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

-- Noclip
local noclip = false
NoclipBtn.MouseButton1Click:Connect(function() noclip = not noclip end)
RunService.Stepped:Connect(function()
    if noclip and LocalPlayer.Character then
        for _,v in pairs(LocalPlayer.Character:GetDescendants()) do
            if v:IsA("BasePart") then v.CanCollide = false end
        end
    end
end)

-- ESP simples
local espEnabled = true
local function createESP(plr)
    if plr.Character and plr.Character:FindFirstChild("Head") then
        local bill = Instance.new("BillboardGui", plr.Character.Head)
        bill.Size = UDim2.new(0,100,0,40)
        bill.AlwaysOnTop = true
        local label = Instance.new("TextLabel", bill)
        label.Size = UDim2.new(1,0,1,0)
        label.BackgroundTransparency = 1
        label.Text = plr.Name
        label.TextColor3 = Color3.new(1,1,1)
        label.Font = Enum.Font.Gotham
        label.TextSize = 14
    end
end
for _,plr in pairs(Players:GetPlayers()) do if plr~=LocalPlayer then createESP(plr) end end
Players.PlayerAdded:Connect(function(plr) if plr~=LocalPlayer and espEnabled then createESP(plr) end end)
