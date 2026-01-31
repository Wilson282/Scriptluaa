# Scriptluaa
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Crear ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "LagFPSButton"
screenGui.Parent = playerGui
screenGui.ResetOnSpawn = false

-- Frame principal para el botón (opcional, para estilo)
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 220, 0, 60)
mainFrame.Position = UDim2.new(0, 20, 0, 20)
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = mainFrame

-- Botón FPS
local fpsButton = Instance.new("TextButton")
fpsButton.Size = UDim2.new(1, -20, 1, -10)
fpsButton.Position = UDim2.new(0, 10, 0, 5)
fpsButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
fpsButton.Text = "FPS"
fpsButton.TextColor3 = Color3.new(1,1,1)
fpsButton.TextScaled = true
fpsButton.Font = Enum.Font.GothamBold
fpsButton.BorderSizePixel = 0
fpsButton.Parent = mainFrame

local buttonCorner = Instance.new("UICorner")
buttonCorner.CornerRadius = UDim.new(0, 8)
buttonCorner.Parent = fpsButton

-- Efecto hover/tween para que se vea cool
local tweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local hoverTween = TweenService:Create(fpsButton, tweenInfo, {BackgroundColor3 = Color3.fromRGB(255, 100, 100)})
local normalTween = TweenService:Create(fpsButton, tweenInfo, {BackgroundColor3 = Color3.fromRGB(255, 50, 50)})

fpsButton.MouseEnter:Connect(function()
    hoverTween:Play()
end)

fpsButton.MouseLeave:Connect(function()
    normalTween:Play()
end)

-- FUNCIÓN LAG MASIVO 🔥
local function causarLag()
    -- Desactivar botón para evitar spam
    fpsButton.Text = "LAGGING..."
    fpsButton.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
    fpsButton.Active = false
    
    -- LAG 1: SPAM DE PARTÍCULAS INSANO (replica al server)
    spawn(function()
        local lagPart = Instance.new("Part")
        lagPart.Name = "LagPart_" .. tick()
        lagPart.Anchored = true
        lagPart.CanCollide = false
        lagPart.Size = Vector3.new(1, 1, 1)
        lagPart.Position = Vector3.new(0, 999999, 0)
        lagPart.Transparency = 1
        lagPart.Parent = workspace
        
        for i = 1, 1000 do  -- 1000 emisores = LAG EXTREMO
            local attachment = Instance.new("Attachment")
            attachment.Parent = lagPart
            
            local particleEmitter = Instance.new("ParticleEmitter")
            particleEmitter.Parent = attachment
            particleEmitter.Texture = "rbxasset://textures/particles/sparkles_main.dds"
            particleEmitter.Lifetime = NumberRange.new(0.3, 1.5)
            particleEmitter.Rate = 50000  -- Rate máximo para lag
            particleEmitter.SpreadAngle = Vector2.new(360, 360)
            particleEmitter.Speed = NumberRange.new(50)
            particleEmitter.Color = ColorSequence.new(Color3.new(1,0,0))
            
            -- Activar todos de golpe
            wait(0.01)
        end
    end)
    
    -- LAG 2: SPAM DE PARTES CON FÍSICA (crasha física del server)
    spawn(function()
        for i = 1, 5000 do
            local part = Instance.new("Part")
            part.Name = "LagPart_" .. i
            part.Size = Vector3.new(math.random(1,5), math.random(1,5), math.random(1,5))
            part.Position = player.Character.HumanoidRootPart.Position + Vector3.new(
                math.random(-100,100),
                math.random(50,200),
                math.random(-100,100)
            )
            part.Anchored = false
            part.CanCollide = true
            part.BrickColor = BrickColor.Random()
            part.Material = Enum.Material.Neon
            part.Parent = workspace
            
            -- Añadir BodyVelocity para movimiento caótico
            local bodyVelocity = Instance.new("BodyVelocity")
            bodyVelocity.MaxForce = Vector3.new(4000, 4000, 4000)
            bodyVelocity.Velocity = Vector3.new(
                math.random(-200,200),
                math.random(100,300),
                math.random(-200,200)
            )
            bodyVelocity.Parent = part
            
            -- Loop infinito de sonidos para audio lag
            spawn(function()
                for j = 1, 50 do
                    local sound = Instance.new("Sound")
                    sound.SoundId = "rbxasset://sounds/impact_water.mp3"
                    sound.Volume = 10
                    sound.Parent = part
                    sound:Play()
                end
            end)
