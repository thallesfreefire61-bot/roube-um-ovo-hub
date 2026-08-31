-- ============================================
-- ECLIPSE HUB - ROUBE UM OVO v2.0
-- ============================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")

-- ============================================
-- CONFIGURAÇÕES
-- ============================================
local Config = {
    speed = 100,
    menuOpen = true,
    selectedEgg = nil,
    collectingEgg = false
}

-- ============================================
-- CRIAR GUI DO MENU
-- ============================================
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "EclipseHubMenu"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

-- Frame Principal (pequeno e compacto)
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 350, 0, 450)
mainFrame.Position = UDim2.new(1, -370, 0.5, -225)
mainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

-- Adicionar cantos arredondados
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 15)
corner.Parent = mainFrame

-- Border estilo Eclipse
local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(138, 43, 226)
stroke.Thickness = 2
stroke.Parent = mainFrame

-- Header do Menu (Roxo Eclipse)
local headerFrame = Instance.new("Frame")
headerFrame.Name = "Header"
headerFrame.Size = UDim2.new(1, 0, 0, 60)
headerFrame.BackgroundColor3 = Color3.fromRGB(30, 15, 50)
headerFrame.BorderSizePixel = 0
headerFrame.Parent = mainFrame

local headerStroke = Instance.new("UIStroke")
headerStroke.Color = Color3.fromRGB(138, 43, 226)
headerStroke.Thickness = 1
headerStroke.Parent = headerFrame

-- Logo Eclipse
local logoLabel = Instance.new("TextLabel")
logoLabel.Name = "Logo"
logoLabel.Size = UDim2.new(0.7, 0, 1, 0)
logoLabel.BackgroundTransparency = 1
logoLabel.TextColor3 = Color3.fromRGB(138, 43, 226)
logoLabel.TextSize = 18
logoLabel.Font = Enum.Font.GothamBold
logoLabel.Text = "⚡ ECLIPSE HUB"
logoLabel.TextXAlignment = Enum.TextXAlignment.Left
logoLabel.Parent = headerFrame

-- Botão Ocultar/Minimizar
local hideButton = Instance.new("TextButton")
hideButton.Name = "HideButton"
hideButton.Size = UDim2.new(0, 45, 0, 45)
hideButton.Position = UDim2.new(0.75, 0, 0.075, 0)
hideButton.BackgroundColor3 = Color3.fromRGB(138, 43, 226)
hideButton.TextColor3 = Color3.fromRGB(255, 255, 255)
hideButton.TextSize = 20
hideButton.Font = Enum.Font.GothamBold
hideButton.Text = "−"
hideButton.BorderSizePixel = 0
hideButton.Parent = headerFrame

local hideCorner = Instance.new("UICorner")
hideCorner.CornerRadius = UDim.new(0, 8)
hideCorner.Parent = hideButton

-- Botão Fechar
local closeButton = Instance.new("TextButton")
closeButton.Name = "CloseButton"
closeButton.Size = UDim2.new(0, 45, 0, 45)
closeButton.Position = UDim2.new(0.87, 0, 0.075, 0)
closeButton.BackgroundColor3 = Color3.fromRGB(220, 20, 60)
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.TextSize = 20
closeButton.Font = Enum.Font.GothamBold
closeButton.Text = "✕"
closeButton.BorderSizePixel = 0
closeButton.Parent = headerFrame

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 8)
closeCorner.Parent = closeButton

-- Content Frame
local contentFrame = Instance.new("Frame")
contentFrame.Name = "Content"
contentFrame.Size = UDim2.new(1, 0, 1, -60)
contentFrame.Position = UDim2.new(0, 0, 0, 60)
contentFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 35)
contentFrame.BorderSizePixel = 0
contentFrame.Parent = mainFrame
contentFrame.Visible = true

-- ScrollingFrame para Top 5
local scrolling = Instance.new("ScrollingFrame")
scrolling.Name = "ScrollingFrame"
scrolling.Size = UDim2.new(1, -15, 0.65, -15)
scrolling.Position = UDim2.new(0, 7.5, 0, 10)
scrolling.BackgroundColor3 = Color3.fromRGB(25, 15, 45)
scrolling.BorderSizePixel = 0
scrolling.CanvasSize = UDim2.new(0, 0, 0, 0)
scrolling.ScrollBarThickness = 5
scrolling.ScrollBarImageColor3 = Color3.fromRGB(138, 43, 226)
scrolling.Parent = contentFrame

local scrollCorner = Instance.new("UICorner")
scrollCorner.CornerRadius = UDim.new(0, 10)
scrollCorner.Parent = scrolling

local scrollStroke = Instance.new("UIStroke")
scrollStroke.Color = Color3.fromRGB(138, 43, 226)
scrollStroke.Thickness = 1
scrollStroke.Parent = scrolling

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 8)
listLayout.Parent = scrolling

-- Botão "Go to Egg"
local goButton = Instance.new("TextButton")
goButton.Name = "GoButton"
goButton.Size = UDim2.new(0.95, 0, 0, 50)
goButton.Position = UDim2.new(0.025, 0, 0.72, 0)
goButton.BackgroundColor3 = Color3.fromRGB(138, 43, 226)
goButton.TextColor3 = Color3.fromRGB(255, 255, 255)
goButton.TextSize = 14
goButton.Font = Enum.Font.GothamBold
goButton.Text = "GO TO EGG ➜"
goButton.BorderSizePixel = 0
goButton.Parent = contentFrame

local goCorner = Instance.new("UICorner")
goCorner.CornerRadius = UDim.new(0, 10)
goCorner.Parent = goButton

-- ============================================
-- BOLA GIRATÓRIA MINIMIZADA
-- ============================================
local miniFrame = Instance.new("Frame")
miniFrame.Name = "MiniFrame"
miniFrame.Size = UDim2.new(0, 80, 0, 80)
miniFrame.Position = UDim2.new(1, -100, 0.5, -40)
miniFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
miniFrame.BorderSizePixel = 0
miniFrame.Parent = screenGui
miniFrame.Visible = false

local miniCorner = Instance.new("UICorner")
miniCorner.CornerRadius = UDim.new(0, 15)
miniCorner.Parent = miniFrame

local miniStroke = Instance.new("UIStroke")
miniStroke.Color = Color3.fromRGB(138, 43, 226)
miniStroke.Thickness = 2
miniStroke.Parent = miniFrame

-- Imagem da bola (emoji ou símbolo)
local miniLabel = Instance.new("TextLabel")
miniLabel.Name = "MiniLabel"
miniLabel.Size = UDim2.new(1, 0, 1, 0)
miniLabel.BackgroundTransparency = 1
miniLabel.TextColor3 = Color3.fromRGB(138, 43, 226)
miniLabel.TextSize = 40
miniLabel.Font = Enum.Font.GothamBold
miniLabel.Text = "⚡"
miniLabel.Parent = miniFrame

-- Animação de rotação
local rotating = false
local function rotateEclipse()
    rotating = true
    while rotating and miniFrame.Visible do
        miniLabel.Rotation = (miniLabel.Rotation + 10) % 360
        wait(0.05)
    end
end

-- ============================================
-- FUNÇÕES DE INTERFACE
-- ============================================

-- Função para tornar o menu arrastável
local dragging = false
local dragStart = nil
local startPos = nil

headerFrame.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
    end
end)

UserInputService.InputChanged:Connect(function(input, gameProcessed)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

UserInputService.InputEnded:Connect(function(input, gameProcessed)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- Botão Ocultar/Minimizar
hideButton.MouseButton1Click:Connect(function()
    if contentFrame.Visible then
        -- Minimizar
        contentFrame.Visible = false
        mainFrame.Size = UDim2.new(0, 350, 0, 60)
        hideButton.Text = "+"
        miniFrame.Visible = true
        rotateEclipse()
    else
        -- Maximizar
        contentFrame.Visible = true
        mainFrame.Size = UDim2.new(0, 350, 0, 450)
        hideButton.Text = "−"
        miniFrame.Visible = false
        rotating = false
    end
end)

-- Botão Fechar
closeButton.MouseButton1Click:Connect(function()
    rotating = false
    screenGui:Destroy()
end)

-- Clicar na bola para expandir
miniFrame.InputBegan:Connect(function(input, gameProcessed)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        contentFrame.Visible = true
        mainFrame.Size = UDim2.new(0, 350, 0, 450)
        hideButton.Text = "−"
        miniFrame.Visible = false
        rotating = false
    end
end)

-- ============================================
-- DETECTAR OVOS NO JOGO
-- ============================================
local function findTopEggs()
    local eggs = {}
    
    for _, obj in pairs(Workspace:GetDescendants()) do
        if obj:IsA("Model") or obj:IsA("Part") then
            local name = obj.Name:lower()
            if name:find("egg") or name:find("ovo") or name:find("basket") then
                if obj:FindFirstChild("HumanoidRootPart") or obj:IsA("Part") then
                    local distance = (obj.Position - humanoidRootPart.Position).Magnitude
                    table.insert(eggs, {
                        obj = obj,
                        distance = distance,
                        name = obj.Name
                    })
                end
            end
        end
    end
    
    table.sort(eggs, function(a, b) return a.distance < b.distance end)
    
    local topEggs = {}
    for i = 1, math.min(5, #eggs) do
        table.insert(topEggs, eggs[i])
    end
    
    return topEggs
end

-- ============================================
-- ATUALIZAR LISTA DE OVOS NO MENU
-- ============================================
local function updateEggList()
    for _, child in pairs(scrolling:GetChildren()) do
        if child:IsA("Frame") then
            child:Destroy()
        end
    end
    
    local topEggs = findTopEggs()
    
    for index, eggData in pairs(topEggs) do
        local eggButton = Instance.new("TextButton")
        eggButton.Name = "EggButton_" .. index
        eggButton.Size = UDim2.new(1, -10, 0, 55)
        eggButton.BackgroundColor3 = Config.selectedEgg == eggData.obj and Color3.fromRGB(138, 43, 226) or Color3.fromRGB(35, 20, 60)
        eggButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        eggButton.TextSize = 11
        eggButton.Font = Enum.Font.Gotham
        eggButton.BorderSizePixel = 0
        eggButton.Parent = scrolling
        
        local eggCorner = Instance.new("UICorner")
        eggCorner.CornerRadius = UDim.new(0, 8)
        eggCorner.Parent = eggButton
        
        local eggStroke = Instance.new("UIStroke")
        eggStroke.Color = Color3.fromRGB(138, 43, 226)
        eggStroke.Thickness = 1
        eggStroke.Parent = eggButton
        
        local distance = math.floor(eggData.distance)
        eggButton.Text = "#" .. index .. " - " .. eggData.name .. "\n📍 " .. distance .. "m away"
        
        eggButton.MouseButton1Click:Connect(function()
            Config.selectedEgg = eggData.obj
            updateEggList()
        end)
    end
    
    scrolling.CanvasSize = UDim2.new(0, 0, 0, math.max(10, #scrolling:GetChildren() * 63))
end

-- ============================================
-- COLETAR OVO AUTOMATICAMENTE
-- ============================================
local function collectEgg(eggObj)
    if Config.collectingEgg then return end
    Config.collectingEgg = true
    
    goButton.Text = "COLETANDO... ⏳"
    goButton.BackgroundColor3 = Color3.fromRGB(255, 150, 0)
    
    local targetPos = eggObj.Position
    local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
    
    if not humanoidRootPart then
        Config.collectingEgg = false
        return
    end
    
    -- Teleportar em alta velocidade
    for i = 0, 1, 0.05 do
        if not humanoidRootPart.Parent then break end
        humanoidRootPart.CFrame = humanoidRootPart.CFrame:Lerp(CFrame.new(targetPos), 0.3)
        wait(0.01)
    end
    
    wait(0.5)
    
    -- Subir nas costas
    if humanoidRootPart.Parent then
        humanoidRootPart.CFrame = humanoidRootPart.CFrame * CFrame.new(0, 2, 0)
    end
    
    wait(0.3)
    
    -- Retornar à base
    local basePos = Vector3.new(0, 20, 0)
    for i = 0, 1, 0.05 do
        if not humanoidRootPart.Parent then break end
        humanoidRootPart.CFrame = humanoidRootPart.CFrame:Lerp(CFrame.new(basePos), 0.2)
        wait(0.01)
    end
    
    goButton.Text = "GO TO EGG ➜"
    goButton.BackgroundColor3 = Color3.fromRGB(138, 43, 226)
    Config.collectingEgg = false
    
    wait(1)
    updateEggList()
end

-- ============================================
-- BOTÃO GO TO EGG
-- ============================================
goButton.MouseButton1Click:Connect(function()
    if Config.selectedEgg and Config.selectedEgg.Parent then
        collectEgg(Config.selectedEgg)
    else
        goButton.Text = "SELECIONE UM OVO!"
        goButton.BackgroundColor3 = Color3.fromRGB(220, 20, 60)
        wait(2)
        goButton.Text = "GO TO EGG ➜"
        goButton.BackgroundColor3 = Color3.fromRGB(138, 43, 226)
    end
end)

-- ============================================
-- ATUALIZAR LISTA A CADA SEGUNDO
-- ============================================
while true do
    wait(1)
    if screenGui.Parent then
        updateEggList()
    end
end