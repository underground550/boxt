# boxt
```lua
--[[
    Interface UI Moderna - Auto Farm Universal
    Limpa, funcional e sem erros!
]]

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
if not player then return end

-- REMOVER GUI ANTIGA PRIMEIRO
if player.PlayerGui:FindFirstChild("PremiumSettingsUI") then
    player.PlayerGui.PremiumSettingsUI:Destroy()
end

local mouse = player:GetMouse()
if not mouse then return end

-- Variáveis
local autoFarmEnabled = false
local isFarming = false
local selectedNPC = nil
local npcList = {}

-- Criar ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "PremiumSettingsUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = player.PlayerGui

-- Blur Effect
local blurEffect = Instance.new("BlurEffect")
blurEffect.Name = "UIModernBlur"
blurEffect.Size = 0
blurEffect.Parent = Lighting

-- ============ PAINEL PRINCIPAL ============
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainPanel"
mainFrame.Size = UDim2.new(0, 400, 0, 350)
mainFrame.Position = UDim2.new(0.5, -200, 0.5, -175)
mainFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
mainFrame.BackgroundTransparency = 0.15
mainFrame.BorderSizePixel = 0
mainFrame.Visible = false
mainFrame.ClipsDescendants = true
mainFrame.Parent = screenGui

local cornerMain = Instance.new("UICorner")
cornerMain.CornerRadius = UDim.new(0, 20)
cornerMain.Parent = mainFrame

-- Sombra
local shadowFrame = Instance.new("Frame")
shadowFrame.Name = "Shadow"
shadowFrame.Size = UDim2.new(1, 20, 1, 20)
shadowFrame.Position = UDim2.new(0, -10, 0, -10)
shadowFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
shadowFrame.BackgroundTransparency = 0.8
shadowFrame.BorderSizePixel = 0
shadowFrame.Parent = mainFrame

local cornerShadow = Instance.new("UICorner")
cornerShadow.CornerRadius = UDim.new(0, 25)
cornerShadow.Parent = shadowFrame

-- Borda Neon
local borderFrame = Instance.new("Frame")
borderFrame.Name = "NeonBorder"
borderFrame.Size = UDim2.new(1, 4, 1, 4)
borderFrame.Position = UDim2.new(0, -2, 0, -2)
borderFrame.BackgroundColor3 = Color3.fromRGB(120, 80, 255)
borderFrame.BackgroundTransparency = 0.3
borderFrame.BorderSizePixel = 0
borderFrame.Parent = mainFrame

local cornerBorder = Instance.new("UICorner")
cornerBorder.CornerRadius = UDim.new(0, 22)
cornerBorder.Parent = borderFrame

-- Título
local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "Title"
titleLabel.Size = UDim2.new(1, 0, 0, 50)
titleLabel.Position = UDim2.new(0, 0, 0, 10)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "⚡ AUTO FARM"
titleLabel.TextColor3 = Color3.fromRGB(180, 140, 255)
titleLabel.TextScaled = true
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextXAlignment = Enum.TextXAlignment.Center
titleLabel.Parent = mainFrame

-- Linha divisória
local dividerLine = Instance.new("Frame")
dividerLine.Name = "Divider"
dividerLine.Size = UDim2.new(0.8, 0, 0, 2)
dividerLine.Position = UDim2.new(0.1, 0, 0, 65)
dividerLine.BackgroundColor3 = Color3.fromRGB(120, 80, 255)
dividerLine.BackgroundTransparency = 0.5
dividerLine.BorderSizePixel = 0
dividerLine.Parent = mainFrame

local cornerDivider = Instance.new("UICorner")
cornerDivider.CornerRadius = UDim.new(1, 0)
cornerDivider.Parent = dividerLine

-- ============ STATUS DO FARM ============
local statusFrame = Instance.new("Frame")
statusFrame.Name = "StatusFrame"
statusFrame.Size = UDim2.new(0.85, 0, 0, 50)
statusFrame.Position = UDim2.new(0.075, 0, 0, 80)
statusFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
statusFrame.BackgroundTransparency = 0.4
statusFrame.BorderSizePixel = 0
statusFrame.Parent = mainFrame

local cornerStatus = Instance.new("UICorner")
cornerStatus.CornerRadius = UDim.new(0, 12)
cornerStatus.Parent = statusFrame

local statusLabel = Instance.new("TextLabel")
statusLabel.Name = "Label"
statusLabel.Size = UDim2.new(1, 0, 1, 0)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "🔴 Desativado"
statusLabel.TextColor3 = Color3.fromRGB(200, 80, 80)
statusLabel.TextSize = 18
statusLabel.Font = Enum.Font.GothamMedium
statusLabel.TextXAlignment = Enum.TextXAlignment.Center
statusLabel.Parent = statusFrame

-- ============ BOTÃO AUTO FARM ============
local autoFarmFrame = Instance.new("Frame")
autoFarmFrame.Name = "AutoFarmFrame"
autoFarmFrame.Size = UDim2.new(0.85, 0, 0, 70)
autoFarmFrame.Position = UDim2.new(0.075, 0, 0, 145)
autoFarmFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
autoFarmFrame.BackgroundTransparency = 0.4
autoFarmFrame.BorderSizePixel = 0
autoFarmFrame.Parent = mainFrame

local cornerAutoFarm = Instance.new("UICorner")
cornerAutoFarm.CornerRadius = UDim.new(0, 12)
cornerAutoFarm.Parent = autoFarmFrame

local autoFarmLabel = Instance.new("TextLabel")
autoFarmLabel.Name = "Label"
autoFarmLabel.Size = UDim2.new(0.5, 0, 1, 0)
autoFarmLabel.Position = UDim2.new(0.05, 0, 0, 0)
autoFarmLabel.BackgroundTransparency = 1
autoFarmLabel.Text = "🤖 Auto Farm"
autoFarmLabel.TextColor3 = Color3.fromRGB(200, 200, 220)
autoFarmLabel.TextSize = 18
autoFarmLabel.Font = Enum.Font.GothamMedium
autoFarmLabel.TextXAlignment = Enum.TextXAlignment.Left
autoFarmLabel.Parent = autoFarmFrame

local autoFarmButton = Instance.new("TextButton")
autoFarmButton.Name = "AutoFarmButton"
autoFarmButton.Size = UDim2.new(0, 80, 0, 40)
autoFarmButton.Position = UDim2.new(0.65, 0, 0.5, -20)
autoFarmButton.BackgroundColor3 = Color3.fromRGB(80, 40, 180)
autoFarmButton.BackgroundTransparency = 0.1
autoFarmButton.BorderSizePixel = 0
autoFarmButton.Text = "ATIVAR"
autoFarmButton.TextColor3 = Color3.fromRGB(255, 255, 255)
autoFarmButton.TextSize = 16
autoFarmButton.Font = Enum.Font.GothamBold
autoFarmButton.Parent = autoFarmFrame

local cornerAutoFarmButton = Instance.new("UICorner")
cornerAutoFarmButton.CornerRadius = UDim.new(1, 0)
cornerAutoFarmButton.Parent = autoFarmButton

-- ============ SELECT NPC ============
local selectFrame = Instance.new("Frame")
selectFrame.Name = "SelectFrame"
selectFrame.Size = UDim2.new(0.85, 0, 0, 50)
selectFrame.Position = UDim2.new(0.075, 0, 0, 230)
selectFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
selectFrame.BackgroundTransparency = 0.4
selectFrame.BorderSizePixel = 0
selectFrame.Parent = mainFrame

local cornerSelect = Instance.new("UICorner")
cornerSelect.CornerRadius = UDim.new(0, 12)
cornerSelect.Parent = selectFrame

local selectLabel = Instance.new("TextLabel")
selectLabel.Name = "Label"
selectLabel.Size = UDim2.new(0.4, 0, 1, 0)
selectLabel.Position = UDim2.new(0.05, 0, 0, 0)
selectLabel.BackgroundTransparency = 1
selectLabel.Text = "🎯 Alvo:"
selectLabel.TextColor3 = Color3.fromRGB(200, 200, 220)
selectLabel.TextSize = 16
selectLabel.Font = Enum.Font.GothamMedium
selectLabel.TextXAlignment = Enum.TextXAlignment.Left
selectLabel.Parent = selectFrame

local npcDropdown = Instance.new("TextButton")
npcDropdown.Name = "NPCDropdown"
npcDropdown.Size = UDim2.new(0.4, 0, 0, 35)
npcDropdown.Position = UDim2.new(0.45, 0, 0.5, -17.5)
npcDropdown.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
npcDropdown.BackgroundTransparency = 0.2
npcDropdown.BorderSizePixel = 0
npcDropdown.Text = "Selecionar NPC"
npcDropdown.TextColor3 = Color3.fromRGB(180, 140, 255)
npcDropdown.TextSize = 14
npcDropdown.Font = Enum.Font.GothamMedium
npcDropdown.Parent = selectFrame

local cornerDropdown = Instance.new("UICorner")
cornerDropdown.CornerRadius = UDim.new(0, 8)
cornerDropdown.Parent = npcDropdown

-- ============ FECHAR ============
local closeButton = Instance.new("TextButton")
closeButton.Name = "CloseButton"
closeButton.Size = UDim2.new(0, 35, 0, 35)
closeButton.Position = UDim2.new(1, -45, 0, 10)
closeButton.BackgroundColor3 = Color3.fromRGB(40, 20, 30)
closeButton.BackgroundTransparency = 0.3
closeButton.BorderSizePixel = 0
closeButton.Text = "✕"
closeButton.TextColor3 = Color3.fromRGB(255, 100, 100)
closeButton.TextSize = 20
closeButton.Font = Enum.Font.GothamBold
closeButton.Parent = mainFrame

local cornerClose = Instance.new("UICorner")
cornerClose.CornerRadius = UDim.new(1, 0)
cornerClose.Parent = closeButton

-- ============ BOTÃO ABRIR ============
local openButton = Instance.new("ImageButton")
openButton.Name = "OpenButton"
openButton.Size = UDim2.new(0, 50, 0, 50)
openButton.Position = UDim2.new(1, -65, 0, 20)
openButton.BackgroundColor3 = Color3.fromRGB(20, 10, 40)
openButton.BackgroundTransparency = 0.2
openButton.BorderSizePixel = 0
openButton.Image = "rbxassetid://6031090997"
openButton.ImageColor3 = Color3.fromRGB(180, 140, 255)
openButton.Parent = screenGui

local cornerOpen = Instance.new("UICorner")
cornerOpen.CornerRadius = UDim.new(1, 0)
cornerOpen.Parent = openButton

-- ============ ANIMAÇÕES ============
local tweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

local function animateButton(button, scale, transparency)
    if not button then return end
    local tween = TweenService:Create(button, tweenInfo, {
        BackgroundTransparency = transparency,
        Size = UDim2.new(button.Size.X.Scale, button.Size.X.Offset * scale, 
                         button.Size.Y.Scale, button.Size.Y.Offset * scale)
    })
    tween:Play()
end

-- ============ FUNÇÕES ============
local function togglePanel(open)
    mainFrame.Visible = true
    local targetTransparency = open and 0.15 or 1
    local targetScale = open and 1 or 0.8
    
    local tween = TweenService:Create(mainFrame, tweenInfo, {
        BackgroundTransparency = targetTransparency,
        Size = UDim2.new(0, 400 * targetScale, 0, 350 * targetScale)
    })
    tween:Play()
    
    tween.Completed:Connect(function()
        if not open then
            mainFrame.Visible = false
            mainFrame.Size = UDim2.new(0, 400, 0, 350)
        end
    end)
    
    local blurTween = TweenService:Create(blurEffect, tweenInfo, {
        Size = open and 12 or 0
    })
    blurTween:Play()
    
    openButton.Visible = not open
end

-- Função para encontrar NPCs
local function findNPCs()
    local npcs = {}
    
    for _, obj in pairs(Workspace:GetChildren()) do
        if obj:IsA("Model") and obj:FindFirstChild("Humanoid") then
            local isPlayer = false
            for _, p in pairs(Players:GetPlayers()) do
                if p.Character == obj then
                    isPlayer = true
                    break
                end
            end
            if not isPlayer then
                table.insert(npcs, obj)
            end
        end
    end
    
    return npcs
end

-- Atualizar lista de NPCs
local function updateNPCList()
    npcList = findNPCs()
    
    if #npcList > 0 then
        npcDropdown.Text = npcList[1].Name
        selectedNPC = npcList[1]
    else
        npcDropdown.Text = "Nenhum NPC"
        selectedNPC = nil
    end
end

-- Função para farmar
local function startFarming()
    if isFarming then 
        print("⏳ Já está farmando!")
        return 
    end
    
    if not selectedNPC then
        print("⚠️ Selecione um NPC primeiro!")
        return
    end
    
    isFarming = true
    autoFarmButton.Text = "🔄 FARMANDO"
    autoFarmButton.BackgroundColor3 = Color3.fromRGB(200, 150, 50)
    statusLabel.Text = "🟡 Farmando..."
    statusLabel.TextColor3 = Color3.fromRGB(255, 200, 50)
    
    print("🤖 Iniciando Auto Farm no NPC: " .. selectedNPC.Name)
    
    local character = player.Character
    if not character then 
        isFarming = false
        autoFarmButton.Text = "ATIVAR"
        autoFarmButton.BackgroundColor3 = Color3.fromRGB(80, 40, 180)
        statusLabel.Text = "🔴 Desativado"
        statusLabel.TextColor3 = Color3.fromRGB(200, 80, 80)
        return 
    end
    
    local humanoid = character:FindFirstChild("Humanoid")
    if not humanoid then 
        isFarming = false
        autoFarmButton.Text = "ATIVAR"
        autoFarmButton.BackgroundColor3 = Color3.fromRGB(80, 40, 180)
        statusLabel.Text = "🔴 Desativado"
        statusLabel.TextColor3 = Color3.fromRGB(200, 80, 80)
        return 
    end
    
    -- Loop de farm
    task.spawn(function()
        while isFarming and autoFarmEnabled do
            -- Verifica se o NPC ainda existe e está vivo
            if not selectedNPC or not selectedNPC.Parent then
                print("⚠️ NPC não encontrado! Procurando outro...")
                updateNPCList()
                if #npcList > 0 then
                    selectedNPC = npcList[1]
                    npcDropdown.Text = selectedNPC.Name
                else
                    print("❌ Nenhum NPC disponível!")
                    break
                end
            end
            
            local npcHumanoid = selectedNPC:FindFirstChild("Humanoid")
            if not npcHumanoid or npcHumanoid.Health <= 0 then
                print("✅ NPC derrotado! Procurando próximo...")
                updateNPCList()
                if #npcList > 0 then
                    selectedNPC = npcList[1]
                    npcDropdown.Text = selectedNPC.Name
                else
                    print("❌ Nenhum NPC disponível!")
                    break
                end
                continue
            end
            
            -- Move até o NPC
            local npcPos = selectedNPC.PrimaryPart.Position
            local charPos = character.PrimaryPart.Position
            local distance = (npcPos - charPos).Magnitude
            
            if distance > 10 then
                -- Voa até o NPC
                local flyTween = TweenService:Create(character.PrimaryPart, TweenInfo.new(1, Enum.EasingStyle.Quad), {
                    Position = npcPos + Vector3.new(0, 5, 0)
                })
                flyTween:Play()
                flyTween.Completed:Wait()
            end
            
            -- Ataca o NPC (tenta de várias formas)
            print("⚔️ Atacando " .. selectedNPC.Name)
            
            -- Tenta método 1: Reduzir vida diretamente (se funcionar)
            local success, err = pcall(function()
                if npcHumanoid.Health then
                    npcHumanoid.Health = npcHumanoid.Health - 10
                end
            end)
            
            -- Tenta método 2: Usar RemoteEvent se existir
            local remoteEvent = ReplicatedStorage:FindFirstChild("AttackNPC")
            if remoteEvent then
                pcall(function()
                    remoteEvent:FireServer(selectedNPC)
                end)
            end
            
            -- Tenta método 3: Usar ferramenta
            local tool = character:FindFirstChildOfClass("Tool")
            if tool then
                pcall(function()
                    tool:Activate()
                end)
            end
            
            task.wait(0.5)
        end
        
        -- Finaliza farm
        isFarming = false
        autoFarmButton.Text = "ATIVAR"
        autoFarmButton.BackgroundColor3 = Color3.fromRGB(80, 40, 180)
        statusLabel.Text = "🔴 Desativado"
        statusLabel.TextColor3 = Color3.fromRGB(200, 80, 80)
        print("🤖 Auto Farm finalizado!")
    end)
end

-- ============ EVENTOS DOS BOTÕES ============

-- Abrir/Fechar
openButton.MouseButton1Click:Connect(function()
    togglePanel(true)
    updateNPCList()
end)

closeButton.MouseButton1Click:Connect(function()
    togglePanel(false)
end)

-- Hover dos botões
for _, button in pairs({closeButton, openButton, autoFarmButton, npcDropdown}) do
    if button then
        button.MouseEnter:Connect(function()
            animateButton(button, 1.05, 0.1)
        end)
        
        button.MouseLeave:Connect(function()
            animateButton(button, 1, 0.3)
        end)
        
        button.MouseButton1Down:Connect(function()
            animateButton(button, 0.95, 0.4)
        end)
        
        button.MouseButton1Up:Connect(function()
            animateButton(button, 1.05, 0.1)
        end)
    end
end

-- Auto Farm
autoFarmButton.MouseButton1Click:Connect(function()
    autoFarmEnabled = not autoFarmEnabled
    
    if autoFarmEnabled then
        if not selectedNPC then
            updateNPCList()
            if not selectedNPC then
                print("❌ Nenhum NPC disponível!")
                autoFarmEnabled = false
                return
            end
        end
        
        autoFarmButton.Text = "🔄 INICIANDO..."
        autoFarmButton.BackgroundColor3 = Color3.fromRGB(200, 150, 50)
        statusLabel.Text = "🟡 Iniciando..."
        statusLabel.TextColor3 = Color3.fromRGB(255, 200, 50)
        
        startFarming()
    else
        isFarming = false
        autoFarmButton.Text = "ATIVAR"
        autoFarmButton.BackgroundColor3 = Color3.fromRGB(80, 40, 180)
        statusLabel.Text = "🔴 Desativado"
        statusLabel.TextColor3 = Color3.fromRGB(200, 80, 80)
        print("🛑 Auto Farm desativado")
    end
end)

-- Selecionar NPC (roda a lista)
npcDropdown.MouseButton1Click:Connect(function()
    updateNPCList()
    
    if #npcList > 1 then
        -- Roda para o próximo NPC
        local currentIndex = 1
        for i, npc in pairs(npcList) do
            if npc.Name == npcDropdown.Text then
                currentIndex = i
                break
            end
        end
        
        local nextIndex = currentIndex % #npcList + 1
        selectedNPC = npcList[nextIndex]
        npcDropdown.Text = selectedNPC.Name
        print("🎯 Alvo alterado para: " .. selectedNPC.Name)
    elseif #npcList == 1 then
        selectedNPC = npcList[1]
        npcDropdown.Text = selectedNPC.Name
    end
end)

-- Atualizar NPCs periodicamente
task.spawn(function()
    while true do
        task.wait(5)
        if mainFrame.Visible then
            local newNPCs = findNPCs()
            if #newNPCs ~= #npcList then
                updateNPCList()
            end
        end
    end
end)

-- Inicializar
togglePanel(false)
updateNPCList()
print("✅ Auto Farm UI carregada com sucesso!")
print("📋 Clique no botão de engrenagem para abrir!")
