-- ============================================
-- ROUBE UM OVO - SCRIPT AUTOMATICO v1.0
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
screenGui.Name = "EggHubMenu"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

-- Frame Principal (arrastável)
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 400, 0, 500)
mainFrame.Position = UDim2.new(0.5, -200, 0.5, -250)
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

-- Adicionar cantos arredondados
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = mainFrame

-- Header do Menu
local headerFrame = Instance.new("Frame")
headerFrame.Name = "Header"
headerFrame.Size = UDim2.new(1, 0, 0, 40)
headerFrame.BackgroundColor3 = Color3.fromRGB(0, 120, 215)
headerFrame.BorderSizePixel = 0
headerFrame.Parent = mainFrame

local headerCorner = Instance.new("UICorner")
headerCorner.CornerRadius = UDim.new(0, 10)
headerCorner.Parent = headerFrame

local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "Title"
titleLabel.Size = UDim2.new(0.7, 0, 1, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextSize = 16
titleLabel.Font = Enum.Font.GothamBold
titleLabel.Text = "🥚 ROUBE UM OVO"
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = headerFrame

-- Botão Ocultar
local hideButton = Instance.new("TextButton")
hideButton.Name = "HideButton"
hideButton.Size = UDim2.new(0, 40, 1, 0)
hideButton.Position = UDim2.new(0.6, 0, 0, 0)
hideButton.BackgroundColor3 = Color3.fromRGB(0, 100, 180)
hideButton.TextColor3 = Color3.fromRGB(255, 255, 255)
hideButton.TextSize = 14
hideButton.Font = Enum.Font.GothamBold
hideButton.Text = "−"
hideButton.BorderSizePixel = 0
hideButton.Parent = headerFrame

-- Botão Fechar
local closeButton = Instance.new("TextButton")
closeButton.Name = "CloseButton"
closeButton.Size = UDim2.new(0, 40, 1, 0)
closeButton.Position = UDim2.new(0.9, 0, 0, 0)
closeButton.BackgroundColor3 = Color3.fromRGB(220, 20, 20)
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.TextSize = 14
closeButton.Font = Enum.Font.GothamBold
closeButton.Text = "✕"
closeButton.BorderSizePixel = 0
closeButton.Parent = headerFrame

-- Content Frame (scrollável)
local contentFrame = Instance.new("Frame")
contentFrame.Name = "Content"
contentFrame.Size = UDim2.new(1, 0, 1, -40)
contentFrame.Position = UDim2.new(0, 0, 0, 40)
contentFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
contentFrame.BorderSizePixel = 0
contentFrame.Parent = mainFrame

-- ScrollingFrame para Top 5
local scrolling = Instance.new("ScrollingFrame")
scrolling.Name = "ScrollingFrame"
scrolling.Size = UDim2.new(1, -10, 0.7, -10)
scrolling.Position = UDim2.new(0, 5, 0, 5)
scrolling.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
scrolling.BorderSizePixel = 0
scrolling.CanvasSize = UDim2.new(0, 0, 0, 0)
scrolling.ScrollBarThickness = 6
scrolling.Parent = contentFrame

local scrollCorner = Instance.new("UICorner")
scrollCorner.CornerRadius = UDim.new(0, 8)
scrollCorner.Parent = scrolling

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 5)
listLayout.Parent = scrolling

-- Botão "Go to Egg"
local goButton = Instance.new("TextButton")
goButton.Name = "GoButton"
goButton.Size = UDim2.new(0.95, 0, 0, 50)
goButton.Position = UDim2.new(0.025, 0, 0.75, 0)
goButton.BackgroundColor3 = Color3.fromRGB(0, 180, 100)
goButton.TextColor3 = Color3.fromRGB(255, 255, 255)
goButton.TextSize = 14
goButton.Font = Enum.Font.GothamBold
goButton.Text = "GO TO EGG ➜"
goButton.BorderSizePixel = 0
goButton.Parent = contentFrame

local goCorner = Instance.new("UICorner")
goCorner.CornerRadius = UDim.new(0, 8)
goCorner.Parent = goButton

-- ============================================
-- FUNÇÕES DE INTERFACE
-- ============================================

-- Função para tornar o menu arrastável
local dragging = false
local dragInput = nil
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

-- Botão Ocultar
hideButton.MouseButton1Click:Connect(function()
    if contentFrame.Visible then
        contentFrame.Visible = false
        hideButton.Text = "+"
    else
        contentFrame.Visible = true
        hideButton.Text = "−"
    end
end)

-- Botão Fechar
closeButton.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

-- ============================================
-- DETECTAR OVOS NO JOGO
-- ============================================
local function findTopEggs()
    local eggs = {}
    
    -- Procurar objetos com "egg" ou "ovo" no nome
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
    
    -- Ordenar por distância e retornar top 5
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
    -- Limpar items anteriores
    for _, child in pairs(scrolling:GetChildren()) do
        if child:IsA("Frame") then
            child:Destroy()
        end
    end
    
    local topEggs = findTopEggs()
    
    for index, eggData in pairs(topEggs) do
        local eggButton = Instance.new("TextButton")
        eggButton.Name = "EggButton_" .. index
        eggButton.Size = UDim2.new(1, -10, 0, 60)
        eggButton.BackgroundColor3 = Config.selectedEgg == eggData.obj and Color3.fromRGB(0, 150, 180) or Color3.fromRGB(60, 60, 60)
        eggButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        eggButton.TextSize = 12
        eggButton.Font = Enum.Font.Gotham
        eggButton.BorderSizePixel = 0
        eggButton.Parent = scrolling
        
        local eggCorner = Instance.new("UICorner")
        eggCorner.CornerRadius = UDim.new(0, 6)
        eggCorner.Parent = eggButton
        
        local distance = math.floor(eggData.distance)
        eggButton.Text = "#" .. index .. " - " .. eggData.name .. "\n📍 " .. distance .. "m away"
        
        eggButton.MouseButton1Click:Connect(function()
            Config.selectedEgg = eggData.obj
            updateEggList()
        end)
    end
    
    scrolling.CanvasSize = UDim2.new(0, 0, 0, #scrolling:GetChildren() * 65)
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
    
    -- Simular coleta
    wait(0.5)
    
    -- Subir nas costas (simular)
    if humanoidRootPart.Parent then
        humanoidRootPart.CFrame = humanoidRootPart.CFrame * CFrame.new(0, 2, 0)
    end
    
    wait(0.3)
    
    -- Retornar à base (spawn)
    local basePos = Vector3.new(0, 20, 0) -- Ajuste conforme necessário
    for i = 0, 1, 0.05 do
        if not humanoidRootPart.Parent then break end
        humanoidRootPart.CFrame = humanoidRootPart.CFrame:Lerp(CFrame.new(basePos), 0.2)
        wait(0.01)
    end
    
    goButton.Text = "GO TO EGG ➜"
    goButton.BackgroundColor3 = Color3.fromRGB(0, 180, 100)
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
        goButton.BackgroundColor3 = Color3.fromRGB(220, 20, 20)
        wait(2)
        goButton.Text = "GO TO EGG ➜"
        goButton.BackgroundColor3 = Color3.fromRGB(0, 180, 100)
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