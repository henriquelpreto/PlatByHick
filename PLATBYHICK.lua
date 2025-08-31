local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")

-- GUI principal
local gui = Instance.new("ScreenGui")
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- 🔵 Bolinha flutuante
local ball = Instance.new("ImageButton")
ball.Size = UDim2.new(0, 50, 0, 50)
ball.Position = UDim2.new(0.1, 0, 0.3, 0)
ball.Image = "rbxassetid://136247391555556"
ball.BackgroundTransparency = 1
ball.Parent = gui
ball.Active = true
ball.Draggable = true
local ballCorner = Instance.new("UICorner")
ballCorner.CornerRadius = UDim.new(0, 25)
ballCorner.Parent = ball

-- 📦 Menu principal
local menu = Instance.new("Frame")
menu.Size = UDim2.new(0, 200, 0, 130)
menu.Position = UDim2.new(0.5, -100, 0.5, -65)
menu.BackgroundColor3 = Color3.fromRGB(20,30,70)
menu.BorderSizePixel = 2
menu.BorderColor3 = Color3.fromRGB(100,180,255)
menu.Visible = false
menu.Parent = gui
local round = Instance.new("UICorner", menu)
round.CornerRadius = UDim.new(0,12)
menu.Active = true
menu.Draggable = true

-- Título
local titulo = Instance.new("TextLabel")
titulo.Size = UDim2.new(1, -80, 0, 40)
titulo.Position = UDim2.new(0,5,0,0)
titulo.Text = "PlatByHick"
titulo.TextColor3 = Color3.fromRGB(200,220,255)
titulo.Font = Enum.Font.GothamBold
titulo.TextScaled = true
titulo.BackgroundTransparency = 1
titulo.TextXAlignment = Enum.TextXAlignment.Left
titulo.Parent = menu

-- Botões X e -
local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 30, 0, 30)
closeButton.Position = UDim2.new(1, -35, 0, 5)
closeButton.Text = "X"
closeButton.TextColor3 = Color3.fromRGB(255,255,255)
closeButton.BackgroundTransparency = 1
closeButton.Font = Enum.Font.GothamBold
closeButton.TextScaled = true
closeButton.Parent = menu

local minimizeButton = Instance.new("TextButton")
minimizeButton.Size = UDim2.new(0, 30, 0, 30)
minimizeButton.Position = UDim2.new(1, -70, 0, 5)
minimizeButton.Text = "-"
minimizeButton.TextColor3 = Color3.fromRGB(255,255,255)
minimizeButton.BackgroundTransparency = 1
minimizeButton.Font = Enum.Font.GothamBold
minimizeButton.TextScaled = true
minimizeButton.Parent = menu

-- Função criadora de botões
local function criarBotao(txt, cor, ordem)
	local botao = Instance.new("TextButton")
	botao.Size = UDim2.new(0.9,0,0,40)
	botao.Position = UDim2.new(0.05,0,0,40 + (ordem-1)*45)
	botao.Text = txt
	botao.Font = Enum.Font.GothamBold
	botao.TextScaled = true
	botao.TextColor3 = Color3.fromRGB(255,255,255)
	botao.BackgroundColor3 = cor
	botao.Parent = menu
	local corner = Instance.new("UICorner", botao)
	corner.CornerRadius = UDim.new(0,8)
	return botao
end

-- Toggle para abrir/fechar painel de plataforma
local togglePlataforma = criarBotao("ABRIR PAINEL DE PLATAFORMA", Color3.fromRGB(70,130,200), 1)
local toggleAtivo = false

-- Toggle PLAYER ESP
local toggleESP = criarBotao("PLAYER ESP", Color3.fromRGB(70,130,200), 2)
local espAtivo = false

-- ⚡ Plataforma
local plataforma = Instance.new("Part")
plataforma.Size = Vector3.new(10, 1, 10)
plataforma.Anchored = true
plataforma.Color = Color3.fromRGB(100, 255, 100)
plataforma.CanCollide = true
plataforma.Transparency = 0
plataforma.Parent = workspace
plataforma.Position = Vector3.new(0, -1000, 0)
local plataformaAtiva = false

-- Segundo GUI flutuante com switch
local switchGUI = Instance.new("Frame")
switchGUI.Size = UDim2.new(0, 180, 0, 80)
switchGUI.Position = UDim2.new(0.5,-90,0.7,-40)
switchGUI.BackgroundColor3 = Color3.fromRGB(25,50,100)
switchGUI.Visible = false
switchGUI.Parent = gui
local switchRound = Instance.new("UICorner", switchGUI)
switchRound.CornerRadius = UDim.new(0,10)
switchGUI.Active = true
switchGUI.Draggable = true

-- Texto do switch
local switchLabel = Instance.new("TextLabel")
switchLabel.Size = UDim2.new(1,0,0.5,0)
switchLabel.Text = "Plataforma"
switchLabel.TextColor3 = Color3.fromRGB(255,255,255)
switchLabel.BackgroundTransparency = 1
switchLabel.TextScaled = true
switchLabel.Font = Enum.Font.GothamBold
switchLabel.Parent = switchGUI

-- Botão toggle do switch GUI
local switchButton = Instance.new("TextButton")
switchButton.Size = UDim2.new(0.8,0,0.4,0)
switchButton.Position = UDim2.new(0.1,0,0.55,0)
switchButton.Text = "OFF"
switchButton.BackgroundColor3 = Color3.fromRGB(70,130,200)
switchButton.TextColor3 = Color3.fromRGB(255,255,255)
switchButton.Font = Enum.Font.GothamBold
switchButton.TextScaled = true
switchButton.Parent = switchGUI
local switchCorner = Instance.new("UICorner", switchButton)
switchCorner.CornerRadius = UDim.new(0,8)

-- Lógica do switch da plataforma
switchButton.MouseButton1Click:Connect(function()
	plataformaAtiva = not plataformaAtiva
	if plataformaAtiva then
		switchButton.Text = "ON"
		switchButton.BackgroundColor3 = Color3.fromRGB(0,180,255)
	else
		switchButton.Text = "OFF"
		switchButton.BackgroundColor3 = Color3.fromRGB(70,130,200)
		plataforma.Position = Vector3.new(0, -1000, 0)
	end
end)

-- Atualizar plataforma e ESP
local hue = 0
RunService.RenderStepped:Connect(function()
	if plataformaAtiva and character and humanoidRootPart then
		plataforma.Position = humanoidRootPart.Position - Vector3.new(0, humanoidRootPart.Size.Y/2 + 3, 0)
		hue = (hue + 10) % 360
		plataforma.Color = Color3.fromHSV(hue/360, 1, 1)
	end

	-- PLAYER ESP
	if espAtivo then
		for _, p in pairs(Players:GetPlayers()) do
			if p ~= player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
				local hrp = p.Character.HumanoidRootPart
				if not hrp:FindFirstChild("ESPLabel") then
					local boxGui = Instance.new("BillboardGui")
					boxGui.Name = "ESPLabel"
					boxGui.Size = UDim2.new(0, 50, 0, 20)
					boxGui.Adornee = hrp
					boxGui.AlwaysOnTop = true
					boxGui.Parent = hrp

					local label = Instance.new("TextLabel")
					label.Size = UDim2.new(1,0,1,0)
					label.Text = p.Name
					label.TextColor3 = Color3.fromRGB(0,170,255)
					label.BackgroundTransparency = 1
					label.TextScaled = true
					label.Font = Enum.Font.GothamBold
					label.Parent = boxGui
				end
				for _, part in pairs(p.Character:GetChildren()) do
					if part:IsA("BasePart") and not part:FindFirstChild("ESPBox") then
						local adorn = Instance.new("BoxHandleAdornment")
						adorn.Name = "ESPBox"
						adorn.Adornee = part
						adorn.AlwaysOnTop = true
						adorn.ZIndex = 10
						adorn.Size = part.Size
						adorn.Color3 = Color3.fromRGB(0,170,255)
						adorn.Transparency = 0.5
						adorn.Parent = part
					end
				end
			end
		end
	else
		for _, p in pairs(Players:GetPlayers()) do
			if p.Character then
				for _, part in pairs(p.Character:GetChildren()) do
					local label = part:FindFirstChild("ESPLabel")
					if label then label:Destroy() end
					local box = part:FindFirstChild("ESPBox")
					if box then box:Destroy() end
				end
			end
		end
	end
end)

-- Abrir/fechar menu com bolinha
local aberto = false
ball.MouseButton1Click:Connect(function()
	if aberto then
		local tween = TweenService:Create(menu, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(0,200,0,0)})
		tween:Play()
		tween.Completed:Connect(function() menu.Visible = false end)
	else
		menu.Visible = true
		menu.Size = UDim2.new(0,200,0,130)
	end
	aberto = not aberto
end)

-- Toggle menu e ESP
togglePlataforma.MouseButton1Click:Connect(function()
	toggleAtivo = not toggleAtivo
	switchGUI.Visible = toggleAtivo
	if toggleAtivo then
		togglePlataforma.Text = "FECHAR PAINEL"
		togglePlataforma.BackgroundColor3 = Color3.fromRGB(0,180,255)
	else
		togglePlataforma.Text = "ABRIR PAINEL DE PLATAFORMA"
		togglePlataforma.BackgroundColor3 = Color3.fromRGB(70,130,200)
	end
end)

toggleESP.MouseButton1Click:Connect(function()
	espAtivo = not espAtivo
	if espAtivo then
		toggleESP.BackgroundColor3 = Color3.fromRGB(0,180,255)
	else
		toggleESP.BackgroundColor3 = Color3.fromRGB(70,130,200)
	end
end)

-- Minimize
minimizeButton.MouseButton1Click:Connect(function()
	local tween = TweenService:Create(menu, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(0,200,0,0)})
	tween:Play()
	tween.Completed:Connect(function() menu.Visible = false end)
	aberto = false
end)

-- Fechar com confirmação
closeButton.MouseButton1Click:Connect(function()
	local confirmFrame = Instance.new("Frame")
	confirmFrame.Size = UDim2.new(0,200,0,100)
	confirmFrame.Position = UDim2.new(0.5,-100,0.5,-50)
	confirmFrame.BackgroundColor3 = Color3.fromRGB(20,40,70)
	confirmFrame.Parent = gui
	local confirmCorner = Instance.new("UICorner", confirmFrame)
	confirmCorner.CornerRadius = UDim.new(0,10)

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1,0,0.5,0)
	label.Position = UDim2.new(0,0,0,10)
	label.Text = "Deseja realmente fechar o menu?"
	label.TextColor3 = Color3.fromRGB(255,255,255)
	label.BackgroundTransparency = 1
	label.TextScaled = true
	label.Font = Enum.Font.GothamBold
	label.Parent = confirmFrame

	local yesButton = Instance.new("TextButton")
	yesButton.Size = UDim2.new(0.4,0,0.3,0)
	yesButton.Position = UDim2.new(0.05,0,0.6,0)
	yesButton.Text = "Sim"
	yesButton.TextColor3 = Color3.fromRGB(255,255,255)
	yesButton.BackgroundColor3 = Color3.fromRGB(0,150,0)
	yesButton.Font = Enum.Font.GothamBold
	yesButton.TextScaled = true
	yesButton.Parent = confirmFrame
	local yesCorner = Instance.new("UICorner", yesButton)
	yesCorner.CornerRadius = UDim.new(0,5)

	local noButton = Instance.new("TextButton")
	noButton.Size = UDim2.new(0.4,0,0.3,0)
	noButton.Position = UDim2.new(0.55,0,0.6,0)
	noButton.Text = "Não"
	noButton.TextColor3 = Color3.fromRGB(255,255,255)
	noButton.BackgroundColor3 = Color3.fromRGB(70,130,200)
	noButton.Font = Enum.Font.GothamBold
	noButton.TextScaled = true
	noButton.Parent = confirmFrame
	local noCorner = Instance.new("UICorner", noButton)
	noCorner.CornerRadius = UDim.new(0,5)

	yesButton.MouseButton1Click:Connect(function()
		menu:Destroy()
		switchGUI:Destroy()
		ball:Destroy()
		confirmFrame:Destroy()
	end)

	noButton.MouseButton1Click:Connect(function()
		confirmFrame:Destroy()
	end)
end),255)

	noButton.BackgroundColor3 = Color3.fromRGB(150,0,0)

	noButton.Font = Enum.Font.GothamBold

	noButton.TextScaled = true

	noButton.Parent = confirmFrame

	local noCorner = Instance.new("UICorner", noButton)

	noCorner.CornerRadius = UDim.new(0,5)

	yesButton.MouseButton1Click:Connect(function()

		menu:Destroy()

		switchGUI:Destroy()

		ball:Destroy()

		confirmFrame:Destroy()

	end)

	noButton.MouseButton1Click:Connect(function()

		confirmFrame:Destroy()

	end)

end)