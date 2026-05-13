-- 🔥 TUNGLINH | FPS BOOST MENU v3 🔥

-- Toggle Menu + Stats | Ultra Light | Delta / Mobile Safe

local Players = game:GetService("Players")

local RunService = game:GetService("RunService")

local Lighting = game:GetService("Lighting")

local LP = Players.LocalPlayer

-- GUI

local gui = Instance.new("ScreenGui", LP.PlayerGui)

gui.Name = "TUNGLINH_FPS_V3"

-- Toggle Button

local toggleBtn = Instance.new("TextButton", gui)

toggleBtn.Size = UDim2.new(0, 60, 0, 30)

toggleBtn.Position = UDim2.new(0.02, 0, 0.15, 0)

toggleBtn.Text = "TUNGLINH"

toggleBtn.BackgroundColor3 = Color3.fromRGB(30,30,30)

toggleBtn.TextColor3 = Color3.new(1,1,1)

toggleBtn.Font = Enum.Font.GothamBold

toggleBtn.TextSize = 12

Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(0,8)

-- Main Frame

local frame = Instance.new("Frame", gui)

frame.Size = UDim2.new(0, 240, 0, 220)

frame.Position = UDim2.new(0.05, 0, 0.3, 0)

frame.BackgroundColor3 = Color3.fromRGB(20,20,20)

frame.BorderSizePixel = 0

frame.Active = true

frame.Draggable = true

Instance.new("UICorner", frame).CornerRadius = UDim.new(0,12)

local title = Instance.new("TextLabel", frame)

title.Size = UDim2.new(1,0,0,35)

title.Text = "🔥 TUNGLINH FPS BOOST"

title.TextColor3 = Color3.new(1,1,1)

title.BackgroundTransparency = 1

title.Font = Enum.Font.GothamBold

title.TextSize = 14

-- Button creator

local function createBtn(text, posY)

	local btn = Instance.new("TextButton", frame)	btn.Size = UDim2.new(0.9,0,0,32)

	btn.Position = UDim2.new(0.05,0,0,posY)

	btn.Text = text

	btn.BackgroundColor3 = Color3.fromRGB(35,35,35)

	btn.TextColor3 = Color3.new(1,1,1)

	btn.Font = Enum.Font.Gotham

	btn.TextSize = 13

	Instance.new("UICorner", btn).CornerRadius = UDim.new(0,8)

	return btn

end

-- Buttons

local fpsBtn   = createBtn("🚀 Giảm Lag / Tăng FPS NHỚ CHƯA CU", 60)

local lowBtn   = createBtn("🎮 Đồ họa thấp cực độ đc chưa cu", 85)

local clearBtn = createBtn("🧹 Xóa hiệu ứng map dc chưa cu", 130)

-- Stats

local stats = Instance.new("TextLabel", frame)

stats.Size = UDim2.new(0.9,0,0,30)

stats.Position = UDim2.new(0.05,0,0,170)

stats.BackgroundTransparency = 1

stats.TextColor3 = Color3.fromRGB(0,255,150)

stats.Font = Enum.Font.Gotham

stats.TextSize = 12

stats.Text = "FPS: ... | Players: ..."

-- Toggle menu

toggleBtn.MouseButton1Click:Connect(function()

	frame.Visible = not frame.Visible

end)

-- FPS Counter

local fps = 0

local last = tick()

RunService.RenderStepped:Connect(function()

	fps += 1

	if tick() - last >= 1 then

		stats.Text = "FPS: "..fps.." | Players: "..#Players:GetPlayers()

		fps = 0

		last = tick()

	end

end)

-- Functions

fpsBtn.MouseButton1Click:Connect(function()

	for _,v in pairs(workspace:GetDescendants()) do

		if v:IsA("BasePart") then

			v.Material = Enum.Material.SmoothPlastic

			v.Reflectance = 0

		elseif v:IsA("Decal") or v:IsA("Texture") then

			v:Destroy()

		elseif v:IsA("ParticleEmitter") or v:IsA("Trail") then

			v.Enabled = false

		end

	end

end)

lowBtn.MouseButton1Click:Connect(function()

	Lighting.GlobalShadows = false

	Lighting.FogEnd = 9e9

	settings().Rendering.QualityLevel = 1

end)

clearBtn.MouseButton1Click:Connect(function()

	for _,v in pairs(workspace:GetDescendants()) do

		if v:IsA("") or v:IsA("Sky") or v:IsA("BlurEffect") or v:IsA("BloomEffect") or v:IsA("SunRaysEffect") then

        v:Destroy()

		end

	end

end)
