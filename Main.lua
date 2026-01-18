--// === TELEPOR AX FINAL + MENU + SONIDOS === //--

if game.CoreGui:FindFirstChild("TeleporAXMenu") then
    game.CoreGui.TeleporAXMenu:Destroy()
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")

local player = Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hrp = char:WaitForChild("HumanoidRootPart")

local savedPos = nil
local noclipActive = false

-- 🔊 SONIDOS
local ClickSound = Instance.new("Sound")
ClickSound.SoundId = "rbxassetid://12222216"
ClickSound.Volume = 1
ClickSound.Parent = SoundService

local HoverSound = Instance.new("Sound")
HoverSound.SoundId = "rbxassetid://9118823101"
HoverSound.Volume = 0.6
HoverSound.Parent = SoundService

local function AddButtonSounds(btn)
	if not btn:IsA("TextButton") then return end

	btn.MouseEnter:Connect(function()
		HoverSound:Play()
	end)

	btn.MouseButton1Click:Connect(function()
		ClickSound:Play()
	end)
end

-- GUI
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.Name = "TeleporAXMenu"
ScreenGui.ResetOnSpawn = false

-- BOTÓN ABRIR
local OpenBtn = Instance.new("TextButton", ScreenGui)
OpenBtn.Size = UDim2.new(0, 60, 0, 60)
OpenBtn.Position = UDim2.new(0.05, 0, 0.4, 0)
OpenBtn.Text = "AX"
OpenBtn.Font = Enum.Font.FredokaOne
OpenBtn.TextScaled = true
OpenBtn.TextColor3 = Color3.fromRGB(255, 0, 255)
OpenBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
OpenBtn.BorderSizePixel = 0
OpenBtn.Active = true
OpenBtn.Draggable = true

-- MENÚ
local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 260, 0, 260)
Main.Position = UDim2.new(0.5, -130, 0.5, -130)
Main.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Main.BorderSizePixel = 0
Main.Visible = false
Main.Active = true
Main.Draggable = true

local Stroke = Instance.new("UIStroke", Main)
Stroke.Thickness = 3
Stroke.Color = Color3.new(0,0,0)

-- TÍTULO
local Title = Instance.new("TextLabel", Main)
Title.Size = UDim2.new(1, 0, 0, 45)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.FredokaOne
Title.TextScaled = true
Title.Text = "TELEPOR AX"

task.spawn(function()
	while true do
		for i = 0, 1, 0.01 do
			Title.TextColor3 = Color3.fromHSV(i, 1, 0.9)
			task.wait(0.03)
		end
	end
end)

-- BOTONES
local SaveBtn = Instance.new("TextButton", Main)
SaveBtn.Size = UDim2.new(0.45, 0, 0, 40)
SaveBtn.Position = UDim2.new(0.05, 0, 0.23, 0)
SaveBtn.Text = "Guardar 🌌"
SaveBtn.Font = Enum.Font.GothamBold
SaveBtn.TextScaled = true
SaveBtn.TextColor3 = Color3.new(1,1,1)
SaveBtn.BackgroundColor3 = Color3.fromRGB(60,60,90)

local TPBtn = Instance.new("TextButton", Main)
TPBtn.Size = UDim2.new(0.45, 0, 0, 40)
TPBtn.Position = UDim2.new(0.5, 0, 0.23, 0)
TPBtn.Text = "TP ✔️"
TPBtn.Font = Enum.Font.GothamBold
TPBtn.TextScaled = true
TPBtn.TextColor3 = Color3.new(1,1,1)
TPBtn.BackgroundColor3 = Color3.fromRGB(40,90,40)

local NoclipBtn = Instance.new("TextButton", Main)
NoclipBtn.Size = UDim2.new(0.9, 0, 0, 40)
NoclipBtn.Position = UDim2.new(0.05, 0, 0.50, 0)
NoclipBtn.Text = "Noclip For Steal"
NoclipBtn.Font = Enum.Font.GothamBold
NoclipBtn.TextScaled = true
NoclipBtn.TextColor3 = Color3.new(1,1,1)
NoclipBtn.BackgroundColor3 = Color3.fromRGB(100,40,40)

local ExitBtn = Instance.new("TextButton", Main)
ExitBtn.Size = UDim2.new(0.9, 0, 0, 40)
ExitBtn.Position = UDim2.new(0.05, 0, 0.72, 0)
ExitBtn.Text = "Salir Auto"
ExitBtn.Font = Enum.Font.GothamBold
ExitBtn.TextScaled = true
ExitBtn.TextColor3 = Color3.new(1,1,1)
ExitBtn.BackgroundColor3 = Color3.fromRGB(150,20,20)

-- ABRIR / CERRAR
OpenBtn.MouseButton1Click:Connect(function()
	Main.Visible = not Main.Visible
end)

-- NOCLIP
RunService.Stepped:Connect(function()
	if noclipActive and char then
		for _, v in pairs(char:GetDescendants()) do
			if v:IsA("BasePart") then
				v.CanCollide = false
			end
		end
	end
end)

-- FUNCIONES
SaveBtn.MouseButton1Click:Connect(function()
	savedPos = hrp.CFrame
end)

NoclipBtn.MouseButton1Click:Connect(function()
	noclipActive = not noclipActive
	NoclipBtn.Text = noclipActive and "Noclip: ON" or "Noclip For Steal"
end)

TPBtn.MouseButton1Click:Connect(function()
	if not savedPos then return end

	local old = noclipActive
	noclipActive = true
	NoclipBtn.Text = "Noclip: ON"

	hrp.CFrame = CFrame.new(hrp.Position.X, hrp.Position.Y + 200, hrp.Position.Z)

	for i = 1, 120 do
		hrp.CFrame = hrp.CFrame:Lerp(savedPos + Vector3.new(0,5,0), 0.07)
		task.wait(0.02)
	end

	hrp.CFrame = savedPos + Vector3.new(0,3,0)
	noclipActive = old
	NoclipBtn.Text = old and "Noclip: ON" or "Noclip For Steal"
end)

ExitBtn.MouseButton1Click:Connect(function()
	game:Shutdown()
end)

-- APLICAR SONIDOS
for _, v in pairs(Main:GetChildren()) do
	if v:IsA("TextButton") then
		AddButtonSounds(v)
	end
end
AddButtonSounds(OpenBtn)
