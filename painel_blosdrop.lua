-- PAINEL COMPLETO: FLY + TP + SPEED + NOCLIP
-- RightShift = Mostrar / Esconder

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer
local char, hrp, humanoid

-- CONFIG
local UP_SPEED = 2
local FLY_SPEED = 50

-- FLAGS
local noclip = false
local climb = false
local fly = false

-- CHAR
local function loadChar()
    char = player.Character or player.CharacterAdded:Wait()
    hrp = char:WaitForChild("HumanoidRootPart")
    humanoid = char:WaitForChild("Humanoid")
end
loadChar()
player.CharacterAdded:Connect(loadChar)

-- GUI
local gui = Instance.new("ScreenGui", CoreGui)
gui.Name = "TowerPanel"
gui.ResetOnSpawn = false

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 320, 0, 320)
frame.Position = UDim2.new(0.5, -160, 0.5, -160)
frame.BackgroundColor3 = Color3.fromRGB(25,25,25)
frame.Active = true
frame.Draggable = true

local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1,0,0,40)
title.Text = "⬆️ Tower Panel"
title.TextScaled = true
title.TextColor3 = Color3.new(1,1,1)
title.BackgroundColor3 = Color3.fromRGB(40,40,40)

local function btn(text,y)
    local b = Instance.new("TextButton", frame)
    b.Size = UDim2.new(1,-20,0,40)
    b.Position = UDim2.new(0,10,0,y)
    b.Text = text
    b.TextScaled = true
    b.BackgroundColor3 = Color3.fromRGB(60,60,60)
    b.TextColor3 = Color3.new(1,1,1)
    return b
end

local bTP    = btn("⬆️ TP PRA CIMA", 50)
local bClimb = btn("🚀 SUBIR RÁPIDO [OFF]", 100)
local bFly   = btn("🕊️ FLY [OFF]", 150)
local bClip  = btn("👻 NOCLIP [OFF]", 200)
local bClose = btn("❌ FECHAR", 250)

-- FUNÇÕES
bTP.MouseButton1Click:Connect(function()
    if hrp then
        hrp.CFrame = hrp.CFrame + Vector3.new(0, 30, 0)
    end
end)

bClimb.MouseButton1Click:Connect(function()
    climb = not climb
    bClimb.Text = "🚀 SUBIR RÁPIDO ["..(climb and "ON" or "OFF").."]"
end)

bFly.MouseButton1Click:Connect(function()
    fly = not fly
    bFly.Text = "🕊️ FLY ["..(fly and "ON" or "OFF").."]"
    humanoid.PlatformStand = fly
end)

bClip.MouseButton1Click:Connect(function()
    noclip = not noclip
    bClip.Text = "👻 NOCLIP ["..(noclip and "ON" or "OFF").."]"
end)

bClose.MouseButton1Click:Connect(function()
    gui.Enabled = false
end)

-- LOOPS
RunService.Stepped:Connect(function()
    if noclip and char then
        for _,v in pairs(char:GetDescendants()) do
            if v:IsA("BasePart") then
                v.CanCollide = false
            end
        end
    end
end)

RunService.Heartbeat:Connect(function()
    if climb and hrp then
        hrp.CFrame = hrp.CFrame + Vector3.new(0, UP_SPEED * 0.1, 0)
    end
    if fly and hrp then
        hrp.Velocity = workspace.CurrentCamera.CFrame.LookVector * FLY_SPEED
    end
end)

-- KEYBIND
UIS.InputBegan:Connect(function(input,gpe)
    if gpe then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        gui.Enabled = not gui.Enabled
    end
end)
