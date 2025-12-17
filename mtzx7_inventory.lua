--[[
    mtzx7 - Inventory Viewer
    Abrir/Fechar com tecla H
    Script independente
]]

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

-- =========================
-- GUI
-- =========================
local Gui = Instance.new("ScreenGui")
Gui.Name = "mtzx7Inventory"
Gui.Parent = game.CoreGui
Gui.Enabled = false

local Main = Instance.new("Frame", Gui)
Main.Size = UDim2.new(0, 500, 0, 320)
Main.Position = UDim2.new(0.5, -250, 0.5, -160)
Main.BackgroundColor3 = Color3.fromRGB(18,18,18)
Main.Active = true
Main.Draggable = true

-- Top bar
local Top = Instance.new("Frame", Main)
Top.Size = UDim2.new(1,0,0,45)
Top.BackgroundColor3 = Color3.fromRGB(25,25,25)

local Title = Instance.new("TextLabel", Top)
Title.Size = UDim2.new(1,0,1,0)
Title.BackgroundTransparency = 1
Title.Text = "mtzx7 • Inventory Viewer"
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18
Title.TextColor3 = Color3.new(1,1,1)

-- Players frame
local PlayersFrame = Instance.new("Frame", Main)
PlayersFrame.Position = UDim2.new(0,10,0,55)
PlayersFrame.Size = UDim2.new(0,200,1,-65)
PlayersFrame.BackgroundColor3 = Color3.fromRGB(28,28,28)

local PFTitle = Instance.new("TextLabel", PlayersFrame)
PFTitle.Size = UDim2.new(1,0,0,30)
PFTitle.BackgroundTransparency = 1
PFTitle.Text = "Jogadores"
PFTitle.Font = Enum.Font.GothamBold
PFTitle.TextSize = 14
PFTitle.TextColor3 = Color3.new(1,1,1)

local PlayerList = Instance.new("ScrollingFrame", PlayersFrame)
PlayerList.Position = UDim2.new(0,5,0,35)
PlayerList.Size = UDim2.new(1,-10,1,-40)
PlayerList.CanvasSize = UDim2.new(0,0,0,0)
PlayerList.ScrollBarImageTransparency = 0.2
PlayerList.BackgroundTransparency = 1

local PLLayout = Instance.new("UIListLayout", PlayerList)
PLLayout.Padding = UDim.new(0,6)

-- Inventory frame
local InvFrame = Instance.new("Frame", Main)
InvFrame.Position = UDim2.new(0,220,0,55)
InvFrame.Size = UDim2.new(1,-230,1,-65)
InvFrame.BackgroundColor3 = Color3.fromRGB(28,28,28)

local IFTitle = Instance.new("TextLabel", InvFrame)
IFTitle.Size = UDim2.new(1,0,0,30)
IFTitle.BackgroundTransparency = 1
IFTitle.Text = "Inventário"
IFTitle.Font = Enum.Font.GothamBold
IFTitle.TextSize = 14
IFTitle.TextColor3 = Color3.new(1,1,1)

local InvList = Instance.new("ScrollingFrame", InvFrame)
InvList.Position = UDim2.new(0,5,0,35)
InvList.Size = UDim2.new(1,-10,1,-40)
InvList.CanvasSize = UDim2.new(0,0,0,0)
InvList.ScrollBarImageTransparency = 0.2
InvList.BackgroundTransparency = 1

local ILLayout = Instance.new("UIListLayout", InvList)
ILLayout.Padding = UDim.new(0,6)

-- Activate button
local Activate = Instance.new("TextButton", Gui)
Activate.Size = UDim2.new(0,220,0,45)
Activate.Position = UDim2.new(0.5,-110,1,-60)
Activate.BackgroundColor3 = Color3.fromRGB(45,120,255)
Activate.Text = "ATIVAR VISUALIZAÇÃO"
Activate.Font = Enum.Font.GothamBold
Activate.TextSize = 15
Activate.TextColor3 = Color3.new(1,1,1)
Activate.BorderSizePixel = 0

-- =========================
-- LOGIC
-- =========================
local Enabled = false

local function ClearInv()
	for _, v in pairs(InvList:GetChildren()) do
		if v:IsA("TextLabel") then
			v:Destroy()
		end
	end
end

local function AddInvItem(text)
	local Item = Instance.new("TextLabel", InvList)
	Item.Size = UDim2.new(1,0,0,28)
	Item.BackgroundColor3 = Color3.fromRGB(40,40,40)
	Item.Text = text
	Item.Font = Enum.Font.Gotham
	Item.TextSize = 13
	Item.TextColor3 = Color3.new(1,1,1)
	Item.BorderSizePixel = 0
end

local function UpdateCanvas(frame, layout)
	task.wait()
	frame.CanvasSize = UDim2.new(0,0,0,layout.AbsoluteContentSize.Y + 10)
end

local function ShowInventory(plr)
	if not Enabled then return end

	ClearInv()
	IFTitle.Text = "Inventário • "..plr.Name

	if plr:FindFirstChild("Backpack") then
		for _, t in pairs(plr.Backpack:GetChildren()) do
			if t:IsA("Tool") then
				AddInvItem("🎒 "..t.Name)
			end
		end
	end

	if plr.Character then
		for _, t in pairs(plr.Character:GetChildren()) do
			if t:IsA("Tool") then
				AddInvItem("✋ "..t.Name.." (equipado)")
			end
		end
	end

	UpdateCanvas(InvList, ILLayout)
end

local function RefreshPlayers()
	for _, v in pairs(PlayerList:GetChildren()) do
		if v:IsA("TextButton") then
			v:Destroy()
		end
	end

	for _, plr in pairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer then
			local Btn = Instance.new("TextButton", PlayerList)
			Btn.Size = UDim2.new(1,0,0,30)
			Btn.BackgroundColor3 = Color3.fromRGB(40,40,40)
			Btn.Text = plr.Name
			Btn.Font = Enum.Font.Gotham
			Btn.TextSize = 13
			Btn.TextColor3 = Color3.new(1,1,1)
			Btn.BorderSizePixel = 0

			Btn.MouseButton1Click:Connect(function()
				ShowInventory(plr)
			end)
		end
	end

	UpdateCanvas(PlayerList, PLLayout)
end

Activate.MouseButton1Click:Connect(function()
	Enabled = not Enabled
	Activate.Text = Enabled and "VISUALIZAÇÃO ATIVADA" or "ATIVAR VISUALIZAÇÃO"
	Activate.BackgroundColor3 = Enabled and Color3.fromRGB(70,200,120) or Color3.fromRGB(45,120,255)
	ClearInv()
	IFTitle.Text = "Inventário"
end)

-- =========================
-- TECLA H (ABRIR / FECHAR)
-- =========================
UserInputService.InputBegan:Connect(function(input, gpe)
	if gpe then return end
	if input.KeyCode == Enum.KeyCode.H then
		Gui.Enabled = not Gui.Enabled
	end
end)

Players.PlayerAdded:Connect(RefreshPlayers)
Players.PlayerRemoving:Connect(RefreshPlayers)
RefreshPlayers()
