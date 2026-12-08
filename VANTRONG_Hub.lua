-- ============================================================
-- VANTRONG HUB | menu tự chứa (không key, không Luarmor)
-- ============================================================
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TeleportService = game:GetService("TeleportService")
local VirtualUser = game:GetService("VirtualUser")
local HttpService = game:GetService("HttpService")

local player = Players.LocalPlayer
local env = (type(getgenv) == "function" and getgenv()) or _G
local CONFIG_DIR = "VANTRONG_HUB"

local BANNER_B64 = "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"

local function DecodeBase64(data)
	local native = (crypt and (crypt.base64decode or crypt.base64_decode)) or base64_decode
	if type(native) == "function" then
		local ok, out = pcall(native, data)
		if ok and type(out) == "string" and #out > 0 then return out end
	end
	local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
	local values = {}
	for i = 1, #alphabet do values[alphabet:sub(i, i)] = i - 1 end
	local out = {}
	for i = 1, #data, 4 do
		local c3, c4 = data:sub(i + 2, i + 2), data:sub(i + 3, i + 3)
		local n = (values[data:sub(i, i)] or 0) * 262144 + (values[data:sub(i + 1, i + 1)] or 0) * 4096
			+ (values[c3] or 0) * 64 + (values[c4] or 0)
		out[#out + 1] = string.char(math.floor(n / 65536) % 256)
		if c3 ~= "=" and c3 ~= "" then out[#out + 1] = string.char(math.floor(n / 256) % 256) end
		if c4 ~= "=" and c4 ~= "" then out[#out + 1] = string.char(n % 256) end
	end
	return table.concat(out)
end

local function BannerAsset()
	local loader = getcustomasset or getsynasset
	if type(loader) ~= "function" or type(writefile) ~= "function" then return nil end
	local ok, asset = pcall(function()
		local path = CONFIG_DIR .. "/banner.png"
		if not (type(isfile) == "function" and isfile(path)) then
			if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder(CONFIG_DIR) then
				makefolder(CONFIG_DIR)
			end
			writefile(path, DecodeBase64(BANNER_B64))
		end
		return loader(path)
	end)
	return ok and type(asset) == "string" and asset ~= "" and asset or nil
end
local BANNER_ASSET = BannerAsset()

for _, k in ipairs({ "RJR_LOADER_GUI", "RJR_LOADER_BLUR", "VANTRONG_LOADER_GUI", "VANTRONG_LOADER_BLUR", "VANTRONG_GUI", "VANTRONG_BLUR" }) do
	if env[k] then
		pcall(function() env[k]:Destroy() end)
		env[k] = nil
	end
end

local WHITE = Color3.new(1, 1, 1)
local C = {
	bg = Color3.fromRGB(13, 15, 22),
	panel = Color3.fromRGB(22, 25, 34),
	card = Color3.fromRGB(28, 32, 43),
	text = Color3.fromRGB(236, 240, 248),
	sub = Color3.fromRGB(148, 156, 172),
	dim = Color3.fromRGB(98, 106, 122),
	accent = Color3.fromRGB(96, 160, 255),
	accent2 = Color3.fromRGB(170, 125, 255),
	good = Color3.fromRGB(70, 210, 155),
	bad = Color3.fromRGB(245, 110, 110),
	off = Color3.fromRGB(44, 49, 62),
}

local function New(class, props, children)
	local o = Instance.new(class)
	for k, v in pairs(props or {}) do o[k] = v end
	for _, c in ipairs(children or {}) do c.Parent = o end
	return o
end
local function Tween(o, t, props, style, dir)
	local tw = TweenService:Create(o, TweenInfo.new(t, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props)
	tw:Play()
	return tw
end
local function corner(r) return New("UICorner", { CornerRadius = UDim.new(0, r) }) end
local function stroke(c, t)
	return New("UIStroke", { Color = c or WHITE, Transparency = t or 0.9, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
end
local function label(props)
	props.BackgroundTransparency = props.BackgroundTransparency or 1
	props.TextColor3 = props.TextColor3 or C.text
	props.TextXAlignment = props.TextXAlignment or Enum.TextXAlignment.Left
	props.Font = props.Font or Enum.Font.GothamMedium
	return New("TextLabel", props)
end

-- ================= features state =================
local F = {
	speed = 40,
	jump = 50,
	fly = false,
	noclip = false,
	infjump = false,
	antiafk = true,
	farm = false,
	fastattack = false,
	autostat = false,
	stat = "Melee",
	espP = false,
	espE = false,
	espC = false,
	fullbright = false,
	clicktp = false,
	autoclick = false,
}

local alive = true
local conns = {}
local closeHub

local function addConn(c)
	table.insert(conns, c)
	return c
end

local function getChar()
	return player.Character
end
local function getHum()
	local c = getChar()
	return c and c:FindFirstChildOfClass("Humanoid")
end
local function getRoot()
	local c = getChar()
	return c and c:FindFirstChild("HumanoidRootPart")
end
local function getTool()
	local c = getChar()
	if not c then return nil end
	local tool = c:FindFirstChildOfClass("Tool")
	if tool then return tool end
	local pack = player:FindFirstChild("Backpack")
	if pack then
		for _, t in ipairs(pack:GetChildren()) do
			if t:IsA("Tool") then
				pcall(function() t.Parent = c end)
				return t
			end
		end
	end
	return nil
end

local function applyStats()
	local h = getHum()
	if h then
		h.UseJumpPower = true
		h.WalkSpeed = F.speed
		h.JumpPower = F.jump
	end
end

-- fly
local flyBV, flyBG, flyConn
local function stopFly()
	if flyBV then flyBV:Destroy() end
	if flyBG then flyBG:Destroy() end
	if flyConn then flyConn:Disconnect() end
	flyBV, flyBG, flyConn = nil, nil, nil
	local h = getHum()
	if h then h.PlatformStand = false end
end
local function startFly()
	stopFly()
	local root, h = getRoot(), getHum()
	if not root or not h then return end
	h.PlatformStand = true
	local bv = Instance.new("BodyVelocity")
	bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
	bv.Velocity = Vector3.zero
	bv.Parent = root
	local bg = Instance.new("BodyGyro")
	bg.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
	bg.P = 3000
	bg.CFrame = root.CFrame
	bg.Parent = root
	flyBV, flyBG = bv, bg
	flyConn = RunService.Heartbeat:Connect(function()
		local r = getRoot()
		if not r or not flyBV then return end
		local cam = workspace.CurrentCamera
		if not cam then return end
		local dir = Vector3.zero
		if UIS:IsKeyDown(Enum.KeyCode.W) then dir = dir + cam.CFrame.LookVector end
		if UIS:IsKeyDown(Enum.KeyCode.S) then dir = dir - cam.CFrame.LookVector end
		if UIS:IsKeyDown(Enum.KeyCode.A) then dir = dir - cam.CFrame.RightVector end
		if UIS:IsKeyDown(Enum.KeyCode.D) then dir = dir + cam.CFrame.RightVector end
		if UIS:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0, 1, 0) end
		if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then dir = dir - Vector3.new(0, 1, 0) end
		if dir.Magnitude > 0 then dir = dir.Unit * 70 end
		flyBV.Velocity = dir
		flyBG.CFrame = CFrame.new(r.Position, r.Position + cam.CFrame.LookVector)
	end)
end

-- enemies
local function nearestEnemy()
	local root = getRoot()
	local folder = workspace:FindFirstChild("Enemies")
	if not root or not folder then return nil, nil end
	local best, bestDist
	for _, m in ipairs(folder:GetChildren()) do
		local h = m:FindFirstChildOfClass("Humanoid")
		local r = m:FindFirstChild("HumanoidRootPart")
		if h and h.Health > 0 and r then
			local d = (r.Position - root.Position).Magnitude
			if not bestDist or d < bestDist then
				best, bestDist = m, d
			end
		end
	end
	return best, bestDist
end

-- server hop
local function serverHop()
	local ok, res = pcall(function()
		return game:HttpGet("https://games.roblox.com/v1/games/" .. tostring(game.PlaceId) .. "/servers/Public?sortOrder=Asc&limit=100")
	end)
	if not ok or type(res) ~= "string" then return false end
	local ok2, data = pcall(function() return HttpService:JSONDecode(res) end)
	if not ok2 or type(data) ~= "table" or type(data.data) ~= "table" then return false end
	for _, s in ipairs(data.data) do
		if type(s.playing) == "number" and type(s.maxPlayers) == "number" and s.playing < s.maxPlayers and s.id then
			local ok3 = pcall(function()
				TeleportService:TeleportToPlaceInstance(game.PlaceId, s.id, player)
			end)
			if ok3 then return true end
		end
	end
	return false
end

-- fullbright
local savedLight = {}
local function fullbright(on)
	if on then
		if not savedLight.saved then
			savedLight = {
				saved = true,
				brightness = Lighting.Brightness,
				clock = Lighting.ClockTime,
				fog = Lighting.FogEnd,
				ambient = Lighting.Ambient,
				outdoor = Lighting.OutdoorAmbient,
				shadows = Lighting.GlobalShadows,
			}
		end
		Lighting.Brightness = 3
		Lighting.ClockTime = 12
		Lighting.FogEnd = 100000
		Lighting.Ambient = Color3.new(1, 1, 1)
		Lighting.OutdoorAmbient = Color3.new(1, 1, 1)
		Lighting.GlobalShadows = false
	elseif savedLight.saved then
		Lighting.Brightness = savedLight.brightness
		Lighting.ClockTime = savedLight.clock
		Lighting.FogEnd = savedLight.fog
		Lighting.Ambient = savedLight.ambient
		Lighting.OutdoorAmbient = savedLight.outdoor
		Lighting.GlobalShadows = savedLight.shadows
		savedLight = {}
	end
end

-- esp
local espP, espE, espC = {}, {}, {}
local function clearHL(list)
	for k, v in pairs(list) do
		pcall(function() v:Destroy() end)
		list[k] = nil
	end
end
local function ensureHL(obj, color, list)
	if not obj or not obj.Parent then return end
	local old = list[obj]
	if old and old.Parent then return end
	local hl = Instance.new("Highlight")
	hl.Name = "VN_ESP"
	hl.Adornee = obj
	hl.FillColor = color
	hl.OutlineColor = WHITE
	hl.FillTransparency = 0.65
	hl.OutlineTransparency = 0
	hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	hl.Parent = obj
	list[obj] = hl
end
local function pruneHL(list)
	for k, v in pairs(list) do
		if not v or not v.Parent or not v.Adornee or not v.Adornee.Parent then
			pcall(function() if v then v:Destroy() end end)
			list[k] = nil
		end
	end
end

-- click tp
local function setCharCollide(value)
	local c = getChar()
	if c then
		for _, part in ipairs(c:GetDescendants()) do
			if part:IsA("BasePart") then part.CanCollide = value end
		end
	end
end

local function clickTeleport(pos)
	local r = getRoot()
	if r then r.CFrame = CFrame.new(pos + Vector3.new(0, 3, 0)) end
end

-- ================= GUI =================
local W, H = 590, 400
local PAD = 14
local NAV_W = 126
local BANNER_H = 96

local gui = New("ScreenGui", {
	Name = "VANTRONG_HUB",
	ResetOnSpawn = false,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	IgnoreGuiInset = true,
	DisplayOrder = 999,
})
if syn and syn.protect_gui then pcall(syn.protect_gui, gui) end
local function uiParent()
	if type(gethui) == "function" then
		local ok, h = pcall(gethui)
		if ok and h then return h end
	end
	local ok, core = pcall(function() return game:GetService("CoreGui") end)
	if ok and core then return core end
	return player:WaitForChild("PlayerGui")
end
gui.Parent = uiParent()
env.VANTRONG_GUI = gui

local blur = New("BlurEffect", { Size = 0, Name = "VN_Blur", Parent = Lighting })
env.VANTRONG_BLUR = blur

local dim = New("Frame", {
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = Color3.new(0, 0, 0),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	Parent = gui,
})

local holder = New("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(W, H),
	BackgroundTransparency = 1,
	Parent = gui,
})
local fitScale = New("UIScale", { Parent = holder })
local function Refit()
	local cam = workspace.CurrentCamera
	if not cam then return end
	local vp = cam.ViewportSize
	fitScale.Scale = math.min(1, (vp.X - 24) / W, (vp.Y - 24) / H)
end
Refit()
if workspace.CurrentCamera then
	addConn(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(Refit))
end

local win = New("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Parent = holder })
local winScale = New("UIScale", { Scale = 0.95, Parent = win })

New("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 10),
	Size = UDim2.new(1, 26, 1, 26),
	BackgroundColor3 = Color3.new(0, 0, 0),
	BackgroundTransparency = 0.55,
	BorderSizePixel = 0,
	Parent = win,
}, { corner(22) })

local panel = New("Frame", {
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = C.panel,
	BorderSizePixel = 0,
	Parent = win,
}, { corner(18), stroke(WHITE, 0.9) })

local banner = New("ImageLabel", {
	Size = UDim2.new(1, -PAD * 2, 0, BANNER_H),
	Position = UDim2.fromOffset(PAD, PAD),
	BackgroundColor3 = C.bg,
	Image = BANNER_ASSET or "",
	ScaleType = Enum.ScaleType.Crop,
	ZIndex = 2,
	Parent = panel,
}, { corner(12), stroke(WHITE, 0.92) })

if not BANNER_ASSET then
	local fb = New("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = C.bg,
		BorderSizePixel = 0,
		Parent = banner,
	}, { corner(12) })
	New("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(12, 16, 28)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(36, 24, 58)),
		}),
		Rotation = 30,
		Parent = fb,
	})
	local word = label({
		Size = UDim2.fromScale(1, 0.6),
		Position = UDim2.fromScale(0, 0.06),
		Text = "VANTRONG HUB",
		TextSize = 34,
		Font = Enum.Font.GothamBlack,
		TextXAlignment = Enum.TextXAlignment.Center,
		Parent = fb,
	})
	New("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(235, 244, 255)),
			ColorSequenceKeypoint.new(0.55, Color3.fromRGB(150, 195, 255)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(185, 140, 255)),
		}),
		Parent = word,
	})
	label({
		Size = UDim2.fromScale(1, 0.2),
		Position = UDim2.fromScale(0, 0.66),
		Text = "BLOX FRUITS  ·  MENU",
		TextSize = 11,
		TextColor3 = C.sub,
		TextXAlignment = Enum.TextXAlignment.Center,
		Parent = fb,
	})
end

local closeBtn = New("TextButton", {
	AnchorPoint = Vector2.new(1, 0),
	Size = UDim2.fromOffset(26, 26),
	Position = UDim2.new(1, -8, 0, 8),
	BackgroundColor3 = Color3.new(0, 0, 0),
	BackgroundTransparency = 0.5,
	Text = "",
	AutoButtonColor = false,
	ZIndex = 10,
	Parent = banner,
}, { New("UICorner", { CornerRadius = UDim.new(1, 0) }) })
local closeX = label({
	AnchorPoint = Vector2.new(0.5, 0.5),
	Size = UDim2.fromOffset(12, 12),
	Position = UDim2.fromScale(0.5, 0.5),
	Text = "X",
	TextSize = 14,
	TextColor3 = C.sub,
	TextXAlignment = Enum.TextXAlignment.Center,
	TextYAlignment = Enum.TextYAlignment.Center,
	ZIndex = 11,
	Parent = closeBtn,
})

do
	local dragging, dragStart, startPos
	banner.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging, dragStart, startPos = true, input.Position, holder.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then dragging = false end
			end)
		end
	end)
	addConn(UIS.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local d = (input.Position - dragStart) / fitScale.Scale
			holder.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end))
end

-- nav
local nav = New("Frame", {
	Size = UDim2.fromOffset(NAV_W, H - PAD * 2 - BANNER_H - 10 - 30),
	Position = UDim2.fromOffset(PAD, PAD + BANNER_H + 10),
	BackgroundTransparency = 1,
	Parent = panel,
})
local content = New("Frame", {
	Size = UDim2.new(1, -PAD * 2 - NAV_W - 10, 0, H - PAD * 2 - BANNER_H - 10 - 30),
	Position = UDim2.fromOffset(PAD + NAV_W + 10, PAD + BANNER_H + 10),
	BackgroundTransparency = 1,
	Parent = panel,
})

local pages = {}
local navButtons = {}
local currentPage

local function showPage(id)
	currentPage = id
	for pid, p in pairs(pages) do p.Visible = (pid == id) end
	for nid, b in pairs(navButtons) do
		local on = nid == id
		Tween(b, 0.15, { BackgroundTransparency = on and 0.9 or 1 })
		Tween(b.Label, 0.15, { TextColor3 = on and C.text or C.sub })
		Tween(b.Bar, 0.15, { BackgroundTransparency = on and 0 or 1 })
	end
end

local pageOrder = { "farm", "player", "visual", "tp", "misc" }
local pageNames = { farm = "FARM", player = "NHÂN VẬT", visual = "HÌNH ẢNH", tp = "DỊCH CHUYỂN", misc = "KHÁC" }
for i, id in ipairs(pageOrder) do
	local btn = New("TextButton", {
		Size = UDim2.new(1, 0, 0, 34),
		Position = UDim2.fromOffset(0, (i - 1) * 38),
		BackgroundColor3 = WHITE,
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		Parent = nav,
	}, { corner(9) })
	local bar = New("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Size = UDim2.fromOffset(3, 16),
		Position = UDim2.new(0, 6, 0.5, 0),
		BackgroundColor3 = C.accent,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Parent = btn,
	}, { corner(2) })
	local lab = label({
		Size = UDim2.new(1, -22, 1, 0),
		Position = UDim2.fromOffset(16, 0),
		Text = pageNames[id],
		TextSize = 13,
		TextColor3 = C.sub,
		Parent = btn,
	})
	navButtons[id] = { Btn = btn, Label = lab, Bar = bar }
	btn.MouseButton1Click:Connect(function() showPage(id) end)

	local page = New("ScrollingFrame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 0,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		Visible = false,
		Parent = content,
	}, {
		New("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }),
	})
	pages[id] = page
	label({
		Size = UDim2.new(1, -6, 0, 18),
		Text = pageNames[id],
		TextSize = 11,
		TextColor3 = C.dim,
		Font = Enum.Font.GothamBold,
		Parent = page,
	})
end

-- widget helpers
local function nextOrder(page)
	return #page:GetChildren() + 1
end

local function toggleRow(page, text, default, cb)
	local row = New("Frame", { Size = UDim2.new(1, -8, 0, 32), BackgroundTransparency = 1, LayoutOrder = nextOrder(page), Parent = page })
	label({ Size = UDim2.new(1, -54, 1, 0), Text = text, TextSize = 13, Parent = row })
	local sw = New("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 0, 0.5, 0),
		Size = UDim2.fromOffset(36, 18),
		BackgroundColor3 = C.off,
		Text = "",
		AutoButtonColor = false,
		Parent = row,
	}, { corner(9) })
	local knob = New("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.fromOffset(3, 0),
		Size = UDim2.fromOffset(12, 12),
		BackgroundColor3 = WHITE,
		Parent = sw,
	}, { corner(6) })
	local on = default and true or false
	local function paint(t)
		Tween(sw, t, { BackgroundColor3 = on and C.accent or C.off })
		Tween(knob, t, { Position = on and UDim2.new(1, -15, 0.5, 0) or UDim2.fromOffset(3, 0) })
	end
	paint(0)
	sw.MouseButton1Click:Connect(function()
		on = not on
		paint(0.15)
		if cb then cb(on) end
	end)
	return row
end

local function sliderRow(page, text, minv, maxv, default, cb)
	local row = New("Frame", { Size = UDim2.new(1, -8, 0, 42), BackgroundTransparency = 1, LayoutOrder = nextOrder(page), Parent = page })
	label({ Size = UDim2.new(1, -60, 0, 18), Text = text, TextSize = 13, Parent = row })
	local val = label({
		AnchorPoint = Vector2.new(1, 0),
		Size = UDim2.fromOffset(56, 18),
		Position = UDim2.new(1, 0, 0, 0),
		Text = tostring(default),
		TextSize = 12,
		TextColor3 = C.accent,
		TextXAlignment = Enum.TextXAlignment.Right,
		Parent = row,
	})
	local track = New("Frame", {
		Position = UDim2.fromOffset(0, 28),
		Size = UDim2.new(1, 0, 0, 6),
		BackgroundColor3 = C.off,
		BorderSizePixel = 0,
		Active = true,
		Parent = row,
	}, { corner(3) })
	local fill = New("Frame", {
		Size = UDim2.new((default - minv) / (maxv - minv), 0, 1, 0),
		BackgroundColor3 = C.accent,
		BorderSizePixel = 0,
		Parent = track,
	}, { corner(3) })
	local knob = New("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new((default - minv) / (maxv - minv), 0, 0.5, 0),
		Size = UDim2.fromOffset(12, 12),
		BackgroundColor3 = WHITE,
		BorderSizePixel = 0,
		Parent = track,
	}, { corner(6) })
	local dragging = false
	local function setValue(v, fire)
		v = math.clamp(v, minv, maxv)
		local a = (v - minv) / (maxv - minv)
		fill.Size = UDim2.new(a, 0, 1, 0)
		knob.Position = UDim2.new(a, 0, 0.5, 0)
		val.Text = tostring(math.floor(v + 0.5))
		if fire and cb then cb(math.floor(v + 0.5)) end
	end
	local function fromX(x)
		local px = track.AbsolutePosition.X
		local w = track.AbsoluteSize.X
		if w <= 0 then return end
		setValue(minv + (x - px) / w * (maxv - minv), true)
	end
	track.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			fromX(input.Position.X)
		end
	end)
	addConn(UIS.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			fromX(input.Position.X)
		end
	end))
	addConn(UIS.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end))
	if cb then cb(default) end
	return row
end

local function buttonRow(page, text, cb, accent)
	local row = New("Frame", { Size = UDim2.new(1, -8, 0, 30), BackgroundTransparency = 1, LayoutOrder = nextOrder(page), Parent = page })
	local btn = New("TextButton", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = accent or C.card,
		BackgroundTransparency = 0.15,
		Text = "",
		AutoButtonColor = false,
		Parent = row,
	}, { corner(8), stroke(WHITE, 0.92) })
	label({
		Size = UDim2.fromScale(1, 1),
		Text = text,
		TextSize = 13,
		TextColor3 = C.text,
		TextXAlignment = Enum.TextXAlignment.Center,
		Parent = btn,
	})
	btn.MouseEnter:Connect(function() Tween(btn, 0.15, { BackgroundTransparency = 0.05 }) end)
	btn.MouseLeave:Connect(function() Tween(btn, 0.2, { BackgroundTransparency = 0.15 }) end)
	btn.MouseButton1Click:Connect(function() if cb then cb() end end)
	return row
end

local function choiceRow(page, text, options, default, cb)
	local row = New("Frame", { Size = UDim2.new(1, -8, 0, 52), BackgroundTransparency = 1, LayoutOrder = nextOrder(page), Parent = page })
	label({ Size = UDim2.new(1, 0, 0, 18), Text = text, TextSize = 13, Parent = row })
	local seg = New("Frame", {
		Position = UDim2.fromOffset(0, 22),
		Size = UDim2.new(1, 0, 0, 26),
		BackgroundColor3 = Color3.new(0, 0, 0),
		BackgroundTransparency = 0.55,
		Parent = row,
	}, { corner(7) })
	local buttons = {}
	for i, opt in ipairs(options) do
		local b = New("TextButton", {
			Size = UDim2.new(1 / #options, -4, 1, -4),
			Position = UDim2.new((i - 1) / #options, 2, 0, 2),
			BackgroundColor3 = WHITE,
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			Parent = seg,
		}, { corner(5) })
		local t = label({
			Size = UDim2.fromScale(1, 1),
			Text = opt,
			TextSize = 11,
			TextColor3 = C.sub,
			TextXAlignment = Enum.TextXAlignment.Center,
			Parent = b,
		})
		buttons[i] = { Btn = b, Label = t }
		b.MouseButton1Click:Connect(function()
			for j, other in ipairs(buttons) do
				local on = j == i
				Tween(other.Btn, 0.12, { BackgroundTransparency = on and 0.85 or 1 })
				Tween(other.Label, 0.12, { TextColor3 = on and C.text or C.sub })
			end
			if cb then cb(opt) end
		end)
	end
	local di = 1
	for i, opt in ipairs(options) do if opt == default then di = i end end
	local d = buttons[di]
	if d then
		d.Btn.BackgroundTransparency = 0.85
		d.Label.TextColor3 = C.text
	end
	return row
end

-- page: farm
local farmInfo
do
	local page = pages.farm
	toggleRow(page, "Tự động farm quái (gần nhất)", false, function(v) F.farm = v end)
	toggleRow(page, "Đánh nhanh (tool)", false, function(v) F.fastattack = v end)
	toggleRow(page, "Tự cộng điểm", false, function(v) F.autostat = v end)
	choiceRow(page, "Cộng vào", { "Melee", "Defense", "Sword", "Gun", "Fruit" }, "Melee", function(opt)
		F.stat = (opt == "Fruit") and "Blox Fruit" or opt
	end)
	buttonRow(page, "TP tới quái gần nhất", function()
		local m = nearestEnemy()
		local r = getRoot()
		if m and r then
			local er = m:FindFirstChild("HumanoidRootPart")
			if er then r.CFrame = CFrame.new(er.Position + Vector3.new(0, 4, 0)) end
		end
	end)
	farmInfo = label({
		Size = UDim2.new(1, -8, 0, 24),
		Text = "Quái trong vùng: 0",
		TextSize = 12,
		TextColor3 = C.dim,
		LayoutOrder = nextOrder(page),
		Parent = page,
	})
end

-- page: player
do
	local page = pages.player
	sliderRow(page, "Tốc chạy", 16, 250, 40, function(v) F.speed = v; applyStats() end)
	sliderRow(page, "Lực nhảy", 50, 350, 50, function(v) F.jump = v; applyStats() end)
	toggleRow(page, "Bay (Fly)", false, function(v)
		F.fly = v
		if v then startFly() else stopFly() end
	end)
	toggleRow(page, "Xuyên vật thể (Noclip)", false, function(v)
		F.noclip = v
		if not v then setCharCollide(true) end
	end)
	toggleRow(page, "Nhảy vô hạn", false, function(v) F.infjump = v end)
	toggleRow(page, "Chống AFK", true, function(v) F.antiafk = v end)
end

-- page: visual
do
	local page = pages.visual
	toggleRow(page, "ESP người chơi", false, function(v)
		F.espP = v
		if not v then clearHL(espP) end
	end)
	toggleRow(page, "ESP quái", false, function(v)
		F.espE = v
		if not v then clearHL(espE) end
	end)
	toggleRow(page, "ESP rương (quét)", false, function(v)
		F.espC = v
		if not v then clearHL(espC) end
	end)
	toggleRow(page, "Ánh sáng full (Fullbright)", false, function(v)
		F.fullbright = v
		fullbright(v)
	end)
end

-- page: teleport
do
	local page = pages.tp
	local saved = nil
	buttonRow(page, "Về spawn", function()
		local r = getRoot()
		local sp = workspace:FindFirstChildOfClass("SpawnLocation")
		if r and sp then r.CFrame = sp.CFrame + Vector3.new(0, 4, 0) end
	end)
	buttonRow(page, "Lưu vị trí hiện tại", function()
		local r = getRoot()
		if r then saved = r.CFrame end
	end)
	buttonRow(page, "Tới vị trí đã lưu", function()
		local r = getRoot()
		if r and saved then r.CFrame = saved + Vector3.new(0, 3, 0) end
	end)
	toggleRow(page, "Click để dịch chuyển", false, function(v) F.clicktp = v end)
	buttonRow(page, "Đổi server (Hop)", function()
		if not serverHop() then
			pcall(function() TeleportService:Teleport(game.PlaceId, player) end)
		end
	end)
	buttonRow(page, "Vào lại server", function()
		pcall(function() TeleportService:Teleport(game.PlaceId, player) end)
	end)
end

-- page: misc
do
	local page = pages.misc
	toggleRow(page, "Auto Click", false, function(v) F.autoclick = v end)
	buttonRow(page, "Ẩn / hiện giao diện (RightShift)", function()
		gui.Enabled = not gui.Enabled
		if gui.Enabled then
			pcall(function() env.VANTRONG_GUI = gui end)
		end
	end)
	buttonRow(page, "Đóng hub", function() if closeHub then closeHub() end end, C.bad)
	label({
		Size = UDim2.new(1, -8, 0, 18),
		Text = "VANTRONG HUB v1.0  ·  tự làm, không key",
		TextSize = 11,
		TextColor3 = C.dim,
		LayoutOrder = nextOrder(page),
		Parent = page,
	})
end

showPage("farm")

-- status bar
local statusBar = label({
	Size = UDim2.new(1, -PAD * 2, 0, 22),
	Position = UDim2.new(0, PAD, 1, -PAD - 22),
	Text = "Sẵn sàng",
	TextSize = 12,
	TextColor3 = C.sub,
	TextXAlignment = Enum.TextXAlignment.Center,
	Parent = panel,
})
local statusToken = 0
local function notify(msg, color)
	statusToken = statusToken + 1
	local mine = statusToken
	Tween(statusBar, 0.12, { TextTransparency = 1 })
	task.delay(0.12, function()
		if mine ~= statusToken then return end
		statusBar.Text = msg
		statusBar.TextColor3 = color or C.sub
		Tween(statusBar, 0.2, { TextTransparency = 0 })
	end)
end

-- ================= behaviour loops =================
applyStats()

addConn(player.CharacterAdded:Connect(function()
	task.wait(0.6)
	applyStats()
	if flyBV then stopFly() end
	if F.fly then startFly() end
end))
addConn(player.CharacterRemoving:Connect(function()
	stopFly()
end))

-- noclip
addConn(RunService.Stepped:Connect(function()
	if F.noclip then
		local c = getChar()
		if c then
			for _, p in ipairs(c:GetDescendants()) do
				if p:IsA("BasePart") then p.CanCollide = false end
			end
		end
	end
end))

-- infinite jump
addConn(UIS.JumpRequest:Connect(function()
	if F.infjump then
		local h = getHum()
		if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
	end
end))

-- anti afk
addConn(player.Idled:Connect(function()
	if not F.antiafk then return end
	pcall(function()
		VirtualUser:CaptureController()
		VirtualUser:ClickButton2(Vector2.new(0, 0))
	end)
end))

-- click tp
addConn(UIS.InputBegan:Connect(function(input, processed)
	if processed or not F.clicktp then return end
	if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
	local cam = workspace.CurrentCamera
	if not cam then return end
	local ray = cam:ViewportPointToRay(input.Position.X, input.Position.Y)
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = { getChar() }
	local hit = workspace:Raycast(ray.Origin, ray.Direction * 2000, params)
	if hit then clickTeleport(hit.Position) end
end))

-- fast attack
task.spawn(function()
	while alive do
		if F.fastattack then
			local tool = getTool()
			if tool then pcall(function() tool:Activate() end) end
		end
		task.wait(0.05)
	end
end)

-- auto click
task.spawn(function()
	while alive do
		if F.autoclick then
			pcall(function()
				VirtualUser:CaptureController()
				VirtualUser:ClickButton1(Vector2.new(0, 0))
			end)
		end
		task.wait(0.05)
	end
end)

-- auto stats
local remotes = ReplicatedStorage:FindFirstChild("Remotes")
local CommF = remotes and remotes:FindFirstChild("CommF_")
task.spawn(function()
	while alive do
		if F.autostat and CommF then
			pcall(function() CommF:InvokeServer("AddPoint", F.stat, 1) end)
		end
		task.wait(0.8)
	end
end)

-- farm loop
local farmStatusToken = 0
task.spawn(function()
	while alive do
		if F.farm then
			local root = getRoot()
			if root then
				local target, dist = nearestEnemy()
				if target then
					local er = target:FindFirstChild("HumanoidRootPart")
					if er then
						root.CFrame = CFrame.new(er.Position + Vector3.new(0, 4, 0))
					end
					local tool = getTool()
					if tool then pcall(function() tool:Activate() end) end
					if farmInfo and farmInfo.Parent then
						farmStatusToken = farmStatusToken + 1
						local mine = farmStatusToken
						task.defer(function()
							if mine == farmStatusToken and farmInfo and farmInfo.Parent then
								farmInfo.Text = string.format("Đang farm: %s  ·  %d studs", target.Name, math.floor(dist or 0))
							end
						end)
					end
				end
			end
		end
		task.wait(0.2)
	end
end)

-- esp loop
task.spawn(function()
	while alive do
		if F.espP then
			for _, p in ipairs(Players:GetPlayers()) do
				if p ~= player and p.Character then ensureHL(p.Character, C.bad, espP) end
			end
			pruneHL(espP)
		end
		if F.espE then
			local folder = workspace:FindFirstChild("Enemies")
			if folder then
				for _, m in ipairs(folder:GetChildren()) do
					local h = m:FindFirstChildOfClass("Humanoid")
					if h and h.Health > 0 then ensureHL(m, C.accent, espE) end
				end
			end
			pruneHL(espE)
		end
		task.wait(1)
	end
end)

-- chest esp loop
task.spawn(function()
	while alive do
		if F.espC then
			local found = 0
			for _, d in ipairs(workspace:GetDescendants()) do
				if found >= 150 then break end
				local n = string.lower(d.Name)
				if (d:IsA("Model") or d:IsA("BasePart")) and (n:find("chest") or n:find("rương")) then
					ensureHL(d, Color3.fromRGB(255, 205, 80), espC)
					found = found + 1
				end
			end
			pruneHL(espC)
			task.wait(4)
		else
			task.wait(1)
		end
	end
end)

-- ================= close / animations =================
local closed = false
closeHub = function()
	if closed then return end
	closed = true
	alive = false
	stopFly()
	clearHL(espP)
	clearHL(espE)
	clearHL(espC)
	fullbright(false)
	setCharCollide(true)
	for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
	conns = {}
	local h = getHum()
	if h then
		h.WalkSpeed = 16
		h.JumpPower = 50
	end
	Tween(winScale, 0.22, { Scale = 0.95 }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
	Tween(dim, 0.25, { BackgroundTransparency = 1 })
	Tween(blur, 0.25, { Size = 0 })
	task.delay(0.3, function()
		pcall(function() blur:Destroy() end)
		pcall(function() gui:Destroy() end)
		env.VANTRONG_GUI, env.VANTRONG_BLUR = nil, nil
	end)
end

closeBtn.MouseButton1Click:Connect(closeHub)

addConn(UIS.InputBegan:Connect(function(input, processed)
	if processed then return end
	if input.KeyCode == Enum.KeyCode.RightShift then
		gui.Enabled = not gui.Enabled
	end
end))

Tween(blur, 0.4, { Size = 14 })
Tween(dim, 0.4, { BackgroundTransparency = 0.5 })
Tween(winScale, 0.45, { Scale = 1 })
notify("VANTRONG HUB đã sẵn sàng", C.good)
