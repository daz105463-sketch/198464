-- DAZ / Moondiety UI - مثل الفيديو بالضبط - صغير
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local GuiParent = (gethui and gethui()) or player:WaitForChild("PlayerGui")

for _, v in pairs(GuiParent:GetChildren()) do
	if v.Name == "DAZ_UI" then v:Destroy() end
end

local Gui = Instance.new("ScreenGui")
Gui.Name = "DAZ_UI"
Gui.ResetOnSpawn = false
Gui.IgnoreGuiInset = true
Gui.DisplayOrder = 998
Gui.Parent = GuiParent

local function playSound(id, vol)
	pcall(function()
		local s = Instance.new("Sound")
		s.SoundId = "rbxassetid://"..id
		s.Volume = vol or 0.2
		s.Parent = Gui
		s:Play()
		game:GetService("Debris"):AddItem(s, 1)
	end)
end
local function clickSound() playSound(6895079853, 0.15) end
local function slideSound() playSound(138081500, 0.22) end
local function navSound() playSound(6895079853, 0.1) end

local function tween(obj, time, props, style)
	pcall(function() TweenService:Create(obj, TweenInfo.new(time, style or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play() end)
end
local function corner(obj, r)
	local c = Instance.new("UICorner", obj) c.CornerRadius = UDim.new(0, r or 12) return c
end
local function stroke(obj, color, thick, trans)
	local s = Instance.new("UIStroke", obj) s.Color = color s.Thickness = thick or 1 s.Transparency = trans or 0.6 return s
end

-- ===== فريمات / بنق / لاعبين - على جنب فوق يمين، مو بنص =====
local StatsPill = Instance.new("Frame")
StatsPill.AnchorPoint = Vector2.new(1,0)
StatsPill.Position = UDim2.new(1,-12,0,12)
StatsPill.Size = UDim2.new(0,265,0,26)
StatsPill.BackgroundColor3 = Color3.fromRGB(15,3,8)
StatsPill.BackgroundTransparency = 0.25
StatsPill.ZIndex = 50
StatsPill.Parent = Gui
corner(StatsPill, 13)
stroke(StatsPill, Color3.fromRGB(255,45,95), 1, 0.8)

local PingL = Instance.new("TextLabel")
PingL.Position = UDim2.new(0,10,0,0) PingL.Size = UDim2.new(0,85,1,0)
PingL.BackgroundTransparency = 1 PingL.Text = "📶  152 ms"
PingL.Font = Enum.Font.GothamBold PingL.TextSize = 11 PingL.TextColor3 = Color3.fromRGB(255,255,255) PingL.ZIndex = 51 PingL.Parent = StatsPill
local FpsL = Instance.new("TextLabel")
FpsL.Position = UDim2.new(0,95,0,0) FpsL.Size = UDim2.new(0,75,1,0)
FpsL.BackgroundTransparency = 1 FpsL.Text = "🎞️  60 fps"
FpsL.Font = Enum.Font.GothamBold FpsL.TextSize = 11 FpsL.TextColor3 = Color3.fromRGB(255,255,255) FpsL.ZIndex = 51 FpsL.Parent = StatsPill
local PlayersL = Instance.new("TextLabel")
PlayersL.Position = UDim2.new(0,172,0,0) PlayersL.Size = UDim2.new(0,85,1,0)
PlayersL.BackgroundTransparency = 1 PlayersL.Text = "👥  3 players"
PlayersL.Font = Enum.Font.GothamBold PlayersL.TextSize = 11 PlayersL.TextColor3 = Color3.fromRGB(255,255,255) PlayersL.ZIndex = 51 PlayersL.Parent = StatsPill

task.spawn(function()
	while Gui.Parent do
		pcall(function()
			PingL.Text = "📶  "..math.random(140,160).." ms"
			FpsL.Text = "🎞️  "..math.random(58,60).." fps"
			PlayersL.Text = "👥  "..#Players:GetPlayers().." players"
		end)
		task.wait(2)
	end
end)

-- ===== الواجهة الكبيرة - اصغر - مثل الفيديو =====
local Main = Instance.new("Frame")
Main.AnchorPoint = Vector2.new(0,0.5)
Main.Position = UDim2.new(0.03,0,-0.8,0) -- تدخل من فوق
Main.Size = UDim2.new(0,520,0,340)
Main.BackgroundColor3 = Color3.fromRGB(12,2,6)
Main.BackgroundTransparency = 0.08
Main.BorderSizePixel = 0
Main.ZIndex = 10
Main.Parent = Gui
corner(Main, 16)
stroke(Main, Color3.fromRGB(255,30,80), 1.5, 0.5)
Main.ClipsDescendants = true

local TopGlow = Instance.new("Frame")
TopGlow.Size = UDim2.new(1,0,0,2)
TopGlow.BackgroundColor3 = Color3.fromRGB(255,45,95)
TopGlow.BackgroundTransparency = 0.2
TopGlow.BorderSizePixel = 0
TopGlow.ZIndex = 11
TopGlow.Parent = Main

-- الهيدر
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1,0,0,48)
Header.BackgroundTransparency = 1
Header.ZIndex = 12
Header.Parent = Main

-- شعار Moondiety فوق يسار
local LogoMini = Instance.new("TextLabel")
LogoMini.Position = UDim2.new(0,12,0,8)
LogoMini.Size = UDim2.new(0,32,0,32)
LogoMini.BackgroundColor3 = Color3.fromRGB(255,30,80)
LogoMini.Text = "🌙"
LogoMini.Font = Enum.Font.GothamBold
LogoMini.TextSize = 16
LogoMini.TextColor3 = Color3.fromRGB(255,255,255)
LogoMini.ZIndex = 13
LogoMini.Parent = Header
corner(LogoMini, 16)

local HeadTitle = Instance.new("TextLabel")
HeadTitle.Position = UDim2.new(0,50,0,6)
HeadTitle.Size = UDim2.new(0,150,0,18)
HeadTitle.BackgroundTransparency = 1
HeadTitle.Text = "Moondiety"
HeadTitle.Font = Enum.Font.GothamBlack
HeadTitle.TextSize = 16
HeadTitle.TextColor3 = Color3.fromRGB(255,255,255)
HeadTitle.TextXAlignment = Enum.TextXAlignment.Left
HeadTitle.ZIndex = 13
HeadTitle.Parent = Header

local HeadSub = Instance.new("TextLabel")
HeadSub.Position = UDim2.new(0,50,0,24)
HeadSub.Size = UDim2.new(0,150,0,14)
HeadSub.BackgroundTransparency = 1
HeadSub.Text = "MADE BY JIGGYXPFMC"
HeadSub.Font = Enum.Font.GothamBold
HeadSub.TextSize = 8
HeadSub.TextColor3 = Color3.fromRGB(255,45,95)
HeadSub.TextXAlignment = Enum.TextXAlignment.Left
HeadSub.ZIndex = 13
HeadSub.Parent = Header

-- بحث + PREMIUM + X فوق يمين
local SearchBox = Instance.new("TextBox")
SearchBox.Position = UDim2.new(1,-245,0,10)
SearchBox.Size = UDim2.new(0,120,0,26)
SearchBox.BackgroundColor3 = Color3.fromRGB(25,5,12)
SearchBox.PlaceholderText = "🔍  Search..."
SearchBox.PlaceholderColor3 = Color3.fromRGB(150,150,150)
SearchBox.Text = ""
SearchBox.Font = Enum.Font.Gotham
SearchBox.TextSize = 11
SearchBox.TextColor3 = Color3.fromRGB(255,255,255)
SearchBox.ZIndex = 13
SearchBox.Parent = Header
corner(SearchBox, 13)
stroke(SearchBox, Color3.fromRGB(255,45,95), 1, 0.85)

local PremiumBtn = Instance.new("TextButton")
PremiumBtn.Position = UDim2.new(1,-115,0,10)
PremiumBtn.Size = UDim2.new(0,78,0,26)
PremiumBtn.BackgroundColor3 = Color3.fromRGB(255,30,80)
PremiumBtn.Text = "👑 PREMIUM"
PremiumBtn.Font = Enum.Font.GothamBold
PremiumBtn.TextSize = 10
PremiumBtn.TextColor3 = Color3.fromRGB(255,255,255)
PremiumBtn.ZIndex = 13
PremiumBtn.Parent = Header
corner(PremiumBtn, 13)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Position = UDim2.new(1,-30,0,10)
CloseBtn.Size = UDim2.new(0,24,0,26)
CloseBtn.BackgroundColor3 = Color3.fromRGB(35,8,15)
CloseBtn.Text = "x"
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 12
CloseBtn.TextColor3 = Color3.fromRGB(255,255,255)
CloseBtn.ZIndex = 13
CloseBtn.Parent = Header
corner(CloseBtn, 8)

-- ===== القائمة الجانبية - 5 ازرار مثل الفيديو =====
local SideBar = Instance.new("Frame")
SideBar.Position = UDim2.new(0,10,0,55)
SideBar.Size = UDim2.new(0,118,0,275)
SideBar.BackgroundColor3 = Color3.fromRGB(18,4,9)
SideBar.BackgroundTransparency = 0.2
SideBar.ZIndex = 12
SideBar.Parent = Main
corner(SideBar, 12)

local MenuData = {
	{"⚔️", "Combat"},
	{"✨", "Auras"},
	{"🎯", "Target"},
	{"🌐", "Server"},
	{"🛡️", "Invincibility"},
}
local ContentHolder = Instance.new("Frame")
ContentHolder.Position = UDim2.new(0,135,0,55)
ContentHolder.Size = UDim2.new(0,375,0,275)
ContentHolder.BackgroundTransparency = 1
ContentHolder.ZIndex = 12
ContentHolder.Parent = Main
ContentHolder.ClipsDescendants = true

local MenuButtons = {}
local CurrentPage = nil

local function makeToggle(parent, label, y)
	local row = Instance.new("Frame")
	row.Position = UDim2.new(0,8,0,y)
	row.Size = UDim2.new(1,-16,0,32)
	row.BackgroundColor3 = Color3.fromRGB(22,5,12)
	row.ZIndex = 14
	row.Parent = parent
	corner(row, 9)
	local lt = Instance.new("TextLabel")
	lt.Position = UDim2.new(0,10,0,0) lt.Size = UDim2.new(1,-60,1,0)
	lt.BackgroundTransparency = 1 lt.Text = label
	lt.Font = Enum.Font.GothamBold lt.TextSize = 11 lt.TextColor3 = Color3.fromRGB(255,255,255) lt.TextXAlignment = Enum.TextXAlignment.Left lt.ZIndex = 15 lt.Parent = row
	local sw = Instance.new("TextButton")
	sw.Position = UDim2.new(1,-42,0,6) sw.Size = UDim2.new(0,34,0,20)
	sw.BackgroundColor3 = Color3.fromRGB(50,10,20) sw.Text = ""
	sw.ZIndex = 15 sw.Parent = row corner(sw, 10)
	local knob = Instance.new("Frame")
	knob.Position = UDim2.new(0,2,0,2) knob.Size = UDim2.new(0,16,0,16)
	knob.BackgroundColor3 = Color3.fromRGB(255,255,255) knob.ZIndex = 16 knob.Parent = sw corner(knob, 8)
	local on = false
	sw.MouseButton1Click:Connect(function()
		clickSound() on = not on
		tween(sw, 0.2, {BackgroundColor3 = on and Color3.fromRGB(255,30,80) or Color3.fromRGB(50,10,20)})
		tween(knob, 0.2, {Position = on and UDim2.new(1,-18,0,2) or UDim2.new(0,2,0,2)})
	end)
	return row
end

local function showPage(name)
	navSound()
	if CurrentPage then pcall(function() CurrentPage:Destroy() end) end
	local Page = Instance.new("Frame")
	Page.Position = UDim2.new(1,0,0,0)
	Page.Size = UDim2.new(1,0,1,0)
	Page.BackgroundTransparency = 1
	Page.ZIndex = 13
	Page.Parent = ContentHolder
	CurrentPage = Page
	tween(Page, 0.3, {Position = UDim2.new(0,0,0,0)})

	if name == "Combat" then
		local function section(x, title)
			local s = Instance.new("Frame")
			s.Position = UDim2.new(0,x,0,0) s.Size = UDim2.new(0,180,1,0)
			s.BackgroundTransparency = 1 s.ZIndex = 14 s.Parent = Page
			local t = Instance.new("TextLabel")
			t.Position = UDim2.new(0,0,0,0) t.Size = UDim2.new(1,0,0,18)
			t.BackgroundTransparency = 1 t.Text = "❙ "..title
			t.Font = Enum.Font.GothamBold t.TextSize = 11 t.TextColor3 = Color3.fromRGB(255,255,255) t.TextXAlignment = Enum.TextXAlignment.Left t.ZIndex = 15 t.Parent = s
			return s
		end
		local left = section(0, "Strength")
		makeToggle(left, "Super Strength", 24)
		-- سلايدر Strength
		local sliderBox = Instance.new("Frame")
		sliderBox.Position = UDim2.new(0,8,0,64) sliderBox.Size = UDim2.new(1,-16,0,36)
		sliderBox.BackgroundColor3 = Color3.fromRGB(22,5,12) sliderBox.ZIndex = 14 sliderBox.Parent = left corner(sliderBox, 9)
		local st = Instance.new("TextLabel")
		st.Position = UDim2.new(0,10,0,4) st.Size = UDim2.new(1,-20,0,16)
		st.BackgroundTransparency = 1 st.Text = "Strength    400  +"
		st.Font = Enum.Font.GothamBold st.TextSize = 11 st.TextColor3 = Color3.fromRGB(255,255,255) st.TextXAlignment = Enum.TextXAlignment.Left st.ZIndex = 15 st.Parent = sliderBox
		local bar = Instance.new("Frame")
		bar.Position = UDim2.new(0,10,0,24) bar.Size = UDim2.new(1,-20,0,5)
		bar.BackgroundColor3 = Color3.fromRGB(50,10,20) bar.ZIndex = 15 bar.Parent = sliderBox corner(bar, 2)
		local fill = Instance.new("Frame")
		fill.Size = UDim2.new(0.6,0,1,0) fill.BackgroundColor3 = Color3.fromRGB(255,30,80) fill.ZIndex = 16 fill.Parent = bar corner(fill, 2)

		local left2 = section(0, "Others")
		left2.Position = UDim2.new(0,0,0,112)
		makeToggle(left2, "Burn Grab", 24)
		makeToggle(left2, "Ragdoll Grab", 60)

		local right = section(190, "Remove Limbs")
		makeToggle(right, "Remove Limb", 24)
		-- دروب داون Select Limb
		local dd = Instance.new("TextButton")
		dd.Position = UDim2.new(0,8,0,64) dd.Size = UDim2.new(1,-16,0,32)
		dd.BackgroundColor3 = Color3.fromRGB(22,5,12) dd.Text = "Select Limb     Right Arm  ⌄"
		dd.Font = Enum.Font.GothamBold dd.TextSize = 11 dd.TextColor3 = Color3.fromRGB(255,255,255) dd.ZIndex = 14 dd.Parent = right corner(dd, 9)
		dd.MouseButton1Click:Connect(function() clickSound() end)
		local right2 = section(190, "Perspective")
		right2.Position = UDim2.new(0,190,0,112)
		makeToggle(right2, "Perspective Grab", 24)
		-- سلايدر Speed
		local spBox = Instance.new("Frame")
		spBox.Position = UDim2.new(0,8,0,64) spBox.Size = UDim2.new(1,-16,0,36)
		spBox.BackgroundColor3 = Color3.fromRGB(22,5,12) spBox.ZIndex = 14 spBox.Parent = right2 corner(spBox, 9)
		local spt = Instance.new("TextLabel")
		spt.Position = UDim2.new(0,10,0,4) spt.Size = UDim2.new(1,-20,0,16)
		spt.BackgroundTransparency = 1 spt.Text = "Speed    50  +"
		spt.Font = Enum.Font.GothamBold spt.TextSize = 11 spt.TextColor3 = Color3.fromRGB(255,255,255) spt.TextXAlignment = Enum.TextXAlignment.Left spt.ZIndex = 15 spt.Parent = spBox
		local sbar = Instance.new("Frame")
		sbar.Position = UDim2.new(0,10,0,24) sbar.Size = UDim2.new(1,-20,0,5)
		sbar.BackgroundColor3 = Color3.fromRGB(50,10,20) sbar.ZIndex = 15 sbar.Parent = spBox corner(sbar, 2)
		local sfill = Instance.new("Frame")
		sfill.Size = UDim2.new(0.4,0,1,0) sfill.BackgroundColor3 = Color3.fromRGB(255,30,80) sfill.ZIndex = 16 sfill.Parent = sbar corner(sfill, 2)

	elseif name == "Auras" then
		local t = Instance.new("TextLabel")
		t.Position = UDim2.new(0,10,0,10) t.Size = UDim2.new(1,-20,0,22)
		t.BackgroundTransparency = 1 t.Text = "❙ Auras"
		t.Font = Enum.Font.GothamBold t.TextSize = 13 t.TextColor3 = Color3.fromRGB(255,255,255) t.TextXAlignment = Enum.TextXAlignment.Left t.ZIndex = 14 t.Parent = Page
		for i, n in ipairs({"Slap Aura","Strength Aura","Attack Aura","Anti-Kick Aura"}) do makeToggle(Page, n, 40 + (i-1)*38) end
	elseif name == "Target" then
		local t = Instance.new("TextLabel")
		t.Position = UDim2.new(0,10,0,10) t.Size = UDim2.new(1,-20,0,22)
		t.BackgroundTransparency = 1 t.Text = "❙ Target"
		t.Font = Enum.Font.GothamBold t.TextSize = 13 t.TextColor3 = Color3.fromRGB(255,255,255) t.TextXAlignment = Enum.TextXAlignment.Left t.ZIndex = 14 t.Parent = Page
		makeToggle(Page, "Teleport", 40)
		makeToggle(Page, "View", 78)
		makeToggle(Page, "Bring Once", 116)
		makeToggle(Page, "Bring Loop", 154)
		makeToggle(Page, "Fling", 192)
	else
		local t = Instance.new("TextLabel")
		t.Position = UDim2.new(0,10,0,10) t.Size = UDim2.new(1,-20,0,22)
		t.BackgroundTransparency = 1 t.Text = "❙ "..name
		t.Font = Enum.Font.GothamBold t.TextSize = 13 t.TextColor3 = Color3.fromRGB(255,255,255) t.TextXAlignment = Enum.TextXAlignment.Left t.ZIndex = 14 t.Parent = Page
		makeToggle(Page, name.." Option 1", 40)
		makeToggle(Page, name.." Option 2", 78)
	end
end

for i, data in ipairs(MenuData) do
	local b = Instance.new("TextButton")
	b.Position = UDim2.new(0,6,0,6 + (i-1)*50)
	b.Size = UDim2.new(1,-12,0,44)
	b.BackgroundColor3 = Color3.fromRGB(25,6,13)
	b.Text = ""
	b.ZIndex = 13
	b.Parent = SideBar
	corner(b, 10)
	MenuButtons[i] = b
	local icon = Instance.new("TextLabel")
	icon.Position = UDim2.new(0,8,0,0) icon.Size = UDim2.new(0,28,1,0)
	icon.BackgroundTransparency = 1 icon.Text = data[1]
	icon.Font = Enum.Font.GothamBold icon.TextSize = 14 icon.ZIndex = 14 icon.Parent = b
	local txt = Instance.new("TextLabel")
	txt.Position = UDim2.new(0,36,0,0) txt.Size = UDim2.new(1,-40,1,0)
	txt.BackgroundTransparency = 1 txt.Text = data[2]
	txt.Font = Enum.Font.GothamBold txt.TextSize = 12 txt.TextColor3 = Color3.fromRGB(255,255,255) txt.TextXAlignment = Enum.TextXAlignment.Left txt.ZIndex = 14 txt.Parent = b
	b.MouseButton1Click:Connect(function()
		for _, ob in pairs(MenuButtons) do tween(ob, 0.25, {BackgroundColor3 = Color3.fromRGB(25,6,13)}) pcall(function() ob:FindFirstChildOfClass("UIStroke"):Destroy() end) end
		tween(b, 0.25, {BackgroundColor3 = Color3.fromRGB(255,30,80)})
		stroke(b, Color3.fromRGB(255,120,160), 1.5, 0.1)
		showPage(data[2])
	end)
end
task.spawn(function()
	task.wait(0.1)
	tween(MenuButtons[1], 0.25, {BackgroundColor3 = Color3.fromRGB(255,30,80)})
	stroke(MenuButtons[1], Color3.fromRGB(255,120,160), 1.5, 0.1)
	showPage("Combat")
end)

-- ===== زر الفتح و التسكير - على شعارنا - لاصق على طرف الواجهة =====
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.AnchorPoint = Vector2.new(0,0.5)
ToggleBtn.Position = UDim2.new(0,-18,0.5,0) -- لاصق على اليسار، نصه برا و نصه جوا مثل الفيديو
ToggleBtn.Size = UDim2.new(0,42,0,42)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(20,4,10)
ToggleBtn.Text = "🌙"
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.TextSize = 18
ToggleBtn.TextColor3 = Color3.fromRGB(255,255,255)
ToggleBtn.ZIndex = 30
ToggleBtn.Parent = Main
corner(ToggleBtn, 21) -- حواف مدورة حلوة
stroke(ToggleBtn, Color3.fromRGB(255,45,95), 2, 0.2)

-- لمعة خفيفة على زر الشعار
task.spawn(function()
	while Gui.Parent do
		pcall(function() TweenService:Create(ToggleBtn, TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, false, true), {Size = UDim2.new(0,46,0,46)}):Play() end)
		task.wait(1.6)
	end
end)

-- ===== النوافذ الصغيرة فوق يمين الواجهة - تتحرك معها =====
local function makePopup(y, title, sub, num)
	local p = Instance.new("Frame")
	p.AnchorPoint = Vector2.new(1,0)
	p.Position = UDim2.new(1,10,y,0)
	p.Size = UDim2.new(0,220,0, num and 44 or 62)
	p.BackgroundColor3 = Color3.fromRGB(18,4,10)
	p.ZIndex = 25
	p.Parent = Main
	corner(p, 12)
	stroke(p, Color3.fromRGB(255,45,95), 1, 0.6)
	local t = Instance.new("TextLabel")
	t.Position = UDim2.new(0,10,0,6) t.Size = UDim2.new(1,-40,0,18)
	t.BackgroundTransparency = 1 t.Text = title
	t.Font = Enum.Font.GothamBold t.TextSize = 12 t.TextColor3 = Color3.fromRGB(255,255,255) t.TextXAlignment = Enum.TextXAlignment.Left t.ZIndex = 26 t.Parent = p
	if sub then
		local s = Instance.new("TextLabel")
		s.Position = UDim2.new(0,10,0,26) s.Size = UDim2.new(1,-20,0,28)
		s.BackgroundTransparency = 1 s.Text = sub
		s.Font = Enum.Font.Gotham s.TextSize = 10 s.TextColor3 = Color3.fromRGB(180,180,180) s.TextXAlignment = Enum.TextXAlignment.Left s.ZIndex = 26 s.Parent = p
	end
	if num then
		local n = Instance.new("TextLabel")
		n.Position = UDim2.new(1,-45,0,0) n.Size = UDim2.new(0,35,1,0)
		n.BackgroundTransparency = 1 n.Text = num
		n.Font = Enum.Font.GothamBlack n.TextSize = 13 n.TextColor3 = Color3.fromRGB(255,45,95) n.ZIndex = 26 n.Parent = p
	end
	local x = Instance.new("TextButton")
	x.Position = UDim2.new(1,-24,0,6) x.Size = UDim2.new(0,18,0,18)
	x.BackgroundColor3 = Color3.fromRGB(40,10,18) x.Text = "x"
	x.Font = Enum.Font.GothamBold x.TextSize = 10 x.TextColor3 = Color3.fromRGB(255,255,255) x.ZIndex = 27 x.Parent = p corner(x, 9)
	x.MouseButton1Click:Connect(function() clickSound() tween(p, 0.3, {Position = UDim2.new(1,10,-0.4,0)}) task.wait(0.3) p.Visible = false end)
	return p
end
local Popup1 = makePopup(-0.22, "⚠️  AUTO PANIC MODE", "Activated! Ping exceeded the safety threshold. All active toggles have been disabled.")
local Popup2 = makePopup(-0.02, "🎯  Active Keybinds", nil, "0")
Popup1.Position = UDim2.new(1,10,-0.5,0)
Popup2.Position = UDim2.new(1,10,-0.4,0)
task.spawn(function()
	task.wait(1)
	slideSound()
	tween(Popup1, 0.5, {Position = UDim2.new(1,10,-0.22,0)})
	task.wait(0.2)
	tween(Popup2, 0.5, {Position = UDim2.new(1,10,-0.02,0)})
end)

-- ===== النافذة المصغرة - صغيرة بنص - زرين بس =====
local Mini = Instance.new("Frame")
Mini.AnchorPoint = Vector2.new(0.5,0.5)
Mini.Position = UDim2.new(0.5,0,0.5,0)
Mini.Size = UDim2.new(0,250,0,205)
Mini.BackgroundColor3 = Color3.fromRGB(12,2,6)
Mini.BackgroundTransparency = 0.08
Mini.Visible = false
Mini.ZIndex = 20
Mini.Parent = Gui
corner(Mini, 16)
stroke(Mini, Color3.fromRGB(255,30,80), 1.5, 0.5)

local MiniAvatar = Instance.new("ImageLabel")
MiniAvatar.Position = UDim2.new(0,12,0,12)
MiniAvatar.Size = UDim2.new(0,42,0,42)
MiniAvatar.BackgroundColor3 = Color3.fromRGB(40,10,18)
MiniAvatar.Image = "https://www.roblox.com/headshot-thumbnail/image?userId="..player.UserId.."\u0026width=150\u0026height=150\u0026format=png"
MiniAvatar.ZIndex = 21
MiniAvatar.Parent = Mini
corner(MiniAvatar, 21)

local MiniName = Instance.new("TextLabel")
MiniName.Position = UDim2.new(0,62,0,12)
MiniName.Size = UDim2.new(1,-70,0,20)
MiniName.BackgroundTransparency = 1
MiniName.Text = player.DisplayName or player.Name
MiniName.Font = Enum.Font.GothamBlack
MiniName.TextSize = 14
MiniName.TextColor3 = Color3.fromRGB(255,255,255)
MiniName.TextXAlignment = Enum.TextXAlignment.Left
MiniName.ZIndex = 21
MiniName.Parent = Mini

local MiniUser = Instance.new("TextLabel")
MiniUser.Position = UDim2.new(0,62,0,32)
MiniUser.Size = UDim2.new(1,-70,0,16)
MiniUser.BackgroundTransparency = 1
MiniUser.Text = "@"..player.Name.." • Delta"
MiniUser.Font = Enum.Font.Gotham
MiniUser.TextSize = 10
MiniUser.TextColor3 = Color3.fromRGB(150,150,150)
MiniUser.TextXAlignment = Enum.TextXAlignment.Left
MiniUser.ZIndex = 21
MiniUser.Parent = Mini

local miniStats = {{"FPS","60"},{"Ping","152 ms"},{"Players","3"},{"Online","1482"}}
for i, s in ipairs(miniStats) do
	local box = Instance.new("Frame")
	box.Position = UDim2.new(0,12 + ((i-1)%2)*112,0,62 + math.floor((i-1)/2)*38)
	box.Size = UDim2.new(0,106,0,32)
	box.BackgroundColor3 = Color3.fromRGB(22,5,12)
	box.ZIndex = 21
	box.Parent = Mini
	corner(box, 9)
	local lt = Instance.new("TextLabel")
	lt.Position = UDim2.new(0,8,0,2) lt.Size = UDim2.new(1,-16,0,12)
	lt.BackgroundTransparency = 1 lt.Text = s[1]
	lt.Font = Enum.Font.Gotham lt.TextSize = 9 lt.TextColor3 = Color3.fromRGB(150,150,150) lt.TextXAlignment = Enum.TextXAlignment.Left lt.ZIndex = 22 lt.Parent = box
	local vt = Instance.new("TextLabel")
	vt.Position = UDim2.new(0,8,0,14) vt.Size = UDim2.new(1,-16,0,14)
	vt.BackgroundTransparency = 1 vt.Text = s[2]
	vt.Font = Enum.Font.GothamBold vt.TextSize = 11 vt.TextColor3 = Color3.fromRGB(255,255,255) vt.TextXAlignment = Enum.TextXAlignment.Left vt.ZIndex = 22 vt.Parent = box
end

-- زرين بس - وحدة تفتح الاساسية و وحدة تفتح المابات
local MoreBtn = Instance.new("TextButton")
MoreBtn.Position = UDim2.new(0,12,0,142)
MoreBtn.Size = UDim2.new(1,-24,0,26)
MoreBtn.BackgroundColor3 = Color3.fromRGB(25,6,13)
MoreBtn.Text = "More about Moondiety"
MoreBtn.Font = Enum.Font.GothamBold
MoreBtn.TextSize = 11
MoreBtn.TextColor3 = Color3.fromRGB(255,255,255)
MoreBtn.ZIndex = 21
MoreBtn.Parent = Mini
corner(MoreBtn, 13)

local RestoreBtn = Instance.new("TextButton")
RestoreBtn.Position = UDim2.new(0,12,0,172)
RestoreBtn.Size = UDim2.new(1,-24,0,26)
RestoreBtn.BackgroundColor3 = Color3.fromRGB(255,30,80)
RestoreBtn.Text = "\u003e  Restore Window"
RestoreBtn.Font = Enum.Font.GothamBold
RestoreBtn.TextSize = 11
RestoreBtn.TextColor3 = Color3.fromRGB(255,255,255)
RestoreBtn.ZIndex = 21
RestoreBtn.Parent = Mini
corner(RestoreBtn, 13)

-- ===== واجهة المابات - صغيرة و فوق =====
local MapsGui = Instance.new("Frame")
MapsGui.AnchorPoint = Vector2.new(0.5,0)
MapsGui.Position = UDim2.new(0.5,0,-1,0) -- تبدا فوق الشاشة
MapsGui.Size = UDim2.new(0,380,0,440)
MapsGui.BackgroundColor3 = Color3.fromRGB(12,2,6)
MapsGui.BackgroundTransparency = 0.08
MapsGui.Visible = false
MapsGui.ZIndex = 40
MapsGui.Parent = Gui
corner(MapsGui, 16)
stroke(MapsGui, Color3.fromRGB(255,30,80), 1.5, 0.5)
MapsGui.ClipsDescendants = true

local MapsHeader = Instance.new("Frame")
MapsHeader.Size = UDim2.new(1,0,0,58)
MapsHeader.BackgroundTransparency = 1
MapsHeader.ZIndex = 41
MapsHeader.Parent = MapsGui
local MapsAvatar = Instance.new("ImageLabel")
MapsAvatar.Position = UDim2.new(0,12,0,10) MapsAvatar.Size = UDim2.new(0,38,0,38)
MapsAvatar.BackgroundColor3 = Color3.fromRGB(40,10,18)
MapsAvatar.Image = "https://www.roblox.com/headshot-thumbnail/image?userId="..player.UserId.."\u0026width=150\u0026height=150\u0026format=png"
MapsAvatar.ZIndex = 42 MapsAvatar.Parent = MapsHeader corner(MapsAvatar, 19)
local MapsName = Instance.new("TextLabel")
MapsName.Position = UDim2.new(0,58,0,10) MapsName.Size = UDim2.new(0,180,0,18)
MapsName.BackgroundTransparency = 1 MapsName.Text = player.DisplayName or player.Name
MapsName.Font = Enum.Font.GothamBlack MapsName.TextSize = 14 MapsName.TextColor3 = Color3.fromRGB(255,255,255) MapsName.TextXAlignment = Enum.TextXAlignment.Left MapsName.ZIndex = 42 MapsName.Parent = MapsHeader
local MapsSub = Instance.new("TextLabel")
MapsSub.Position = UDim2.new(0,58,0,28) MapsSub.Size = UDim2.new(0,180,0,14)
MapsSub.BackgroundTransparency = 1 MapsSub.Text = "@"..player.Name
MapsSub.Font = Enum.Font.Gotham MapsSub.TextSize = 10 MapsSub.TextColor3 = Color3.fromRGB(150,150,150) MapsSub.TextXAlignment = Enum.TextXAlignment.Left MapsSub.ZIndex = 42 MapsSub.Parent = MapsHeader
local MapsVip = Instance.new("TextLabel")
MapsVip.Position = UDim2.new(0,58,0,42) MapsVip.Size = UDim2.new(0,120,0,12)
MapsVip.BackgroundTransparency = 1 MapsVip.Text = "LIFETIME VIP"
MapsVip.Font = Enum.Font.GothamBold MapsVip.TextSize = 9 MapsVip.TextColor3 = Color3.fromRGB(255,45,95) MapsVip.TextXAlignment = Enum.TextXAlignment.Left MapsVip.ZIndex = 42 MapsVip.Parent = MapsHeader
local MapsClose = Instance.new("TextButton")
MapsClose.Position = UDim2.new(1,-36,0,10) MapsClose.Size = UDim2.new(0,26,0,26)
MapsClose.BackgroundColor3 = Color3.fromRGB(35,8,15) MapsClose.Text = "x"
MapsClose.Font = Enum.Font.GothamBold MapsClose.TextSize = 12 MapsClose.TextColor3 = Color3.fromRGB(255,255,255) MapsClose.ZIndex = 42 MapsClose.Parent = MapsHeader corner(MapsClose, 8)
MapsClose.MouseButton1Click:Connect(function() clickSound() tween(MapsGui, 0.4, {Position = UDim2.new(0.5,0,-1,0)}) task.wait(0.4) MapsGui.Visible = false end)

local function copyRow(y, title, sub)
	local box = Instance.new("Frame")
	box.Position = UDim2.new(0,12,0,y) box.Size = UDim2.new(1,-24,0,44)
	box.BackgroundColor3 = Color3.fromRGB(22,5,12) box.ZIndex = 41 box.Parent = MapsGui corner(box, 10)
	local t = Instance.new("TextLabel")
	t.Position = UDim2.new(0,10,0,6) t.Size = UDim2.new(1,-70,0,16)
	t.BackgroundTransparency = 1 t.Text = title
	t.Font = Enum.Font.GothamBold t.TextSize = 11 t.TextColor3 = Color3.fromRGB(255,255,255) t.TextXAlignment = Enum.TextXAlignment.Left t.ZIndex = 42 t.Parent = box
	local s = Instance.new("TextLabel")
	s.Position = UDim2.new(0,10,0,22) s.Size = UDim2.new(1,-70,0,14)
	s.BackgroundTransparency = 1 s.Text = sub
	s.Font = Enum.Font.Gotham s.TextSize = 9 s.TextColor3 = Color3.fromRGB(150,150,150) s.TextXAlignment = Enum.TextXAlignment.Left s.ZIndex = 42 s.Parent = box
	local cp = Instance.new("TextButton")
	cp.Position = UDim2.new(1,-48,0,10) cp.Size = UDim2.new(0,38,0,24)
	cp.BackgroundColor3 = Color3.fromRGB(255,30,80) cp.Text = "Copy"
	cp.Font = Enum.Font.GothamBold cp.TextSize = 10 cp.TextColor3 = Color3.fromRGB(255,255,255) cp.ZIndex = 42 cp.Parent = box corner(cp, 8)
	cp.MouseButton1Click:Connect(function() clickSound() pcall(function() setclipboard(sub) end) cp.Text = "✓" task.wait(0.7) cp.Text = "Copy" end)
end
copyRow(66, "Official Discord", "discord.gg/moondiety")
copyRow(114, "Official Website", "moondiety.com")

local GamesTitle = Instance.new("TextLabel")
GamesTitle.Position = UDim2.new(0,12,0,166) GamesTitle.Size = UDim2.new(0,200,0,18)
GamesTitle.BackgroundTransparency = 1 GamesTitle.Text = "🎮  Supported Games (24)"
GamesTitle.Font = Enum.Font.GothamBlack GamesTitle.TextSize = 12 GamesTitle.TextColor3 = Color3.fromRGB(255,255,255) GamesTitle.TextXAlignment = Enum.TextXAlignment.Left GamesTitle.ZIndex = 41 GamesTitle.Parent = MapsGui
local GamesSearch = Instance.new("TextBox")
GamesSearch.Position = UDim2.new(0,12,0,188) GamesSearch.Size = UDim2.new(1,-24,0,26)
GamesSearch.BackgroundColor3 = Color3.fromRGB(25,5,12) GamesSearch.PlaceholderText = "🔍  Filter supported games..."
GamesSearch.PlaceholderColor3 = Color3.fromRGB(150,150,150) GamesSearch.Text = ""
GamesSearch.Font = Enum.Font.Gotham GamesSearch.TextSize = 11 GamesSearch.TextColor3 = Color3.fromRGB(255,255,255) GamesSearch.ZIndex = 41 GamesSearch.Parent = MapsGui corner(GamesSearch, 9)
local GamesScroll = Instance.new("ScrollingFrame")
GamesScroll.Position = UDim2.new(0,12,0,220) GamesScroll.Size = UDim2.new(1,-24,0,130)
GamesScroll.BackgroundTransparency = 1 GamesScroll.BorderSizePixel = 0 GamesScroll.ScrollBarThickness = 3 GamesScroll.ZIndex = 41 GamesScroll.Parent = MapsGui
local gl = Instance.new("UIListLayout", GamesScroll) gl.Padding = UDim.new(0,5)
local gamesList = {
	{"Dead Rails","17.0K playing","💀"},{"Steal A Brainrot","49.2K playing","🧠"},{"Bloxstrike","15.0K playing","🔫"},
	{"Plant vs Brainrot","5.4K playing","🌱"},{"Escape Tsunami","8.1K playing","🌊"},{"Grow A Garden","120K playing","🌷"},
	{"Adopt Me","32K playing","🐾"},{"Blox Fruits","27.5K playing","🍎"},{"The Strongest Battlegrounds","18K playing","💪"},
}
local GameFrames = {}
for _, g in ipairs(gamesList) do
	local row = Instance.new("Frame")
	row.Size = UDim2.new(1,-4,0,38) row.BackgroundColor3 = Color3.fromRGB(22,5,12) row.ZIndex = 42 row.Parent = GamesScroll corner(row, 9)
	table.insert(GameFrames, row)
	local img = Instance.new("TextLabel")
	img.Position = UDim2.new(0,6,0,5) img.Size = UDim2.new(0,28,0,28)
	img.BackgroundColor3 = Color3.fromRGB(35,8,15) img.Text = g[3] img.Font = Enum.Font.GothamBold img.TextSize = 13 img.ZIndex = 43 img.Parent = row corner(img, 8)
	local nt = Instance.new("TextLabel")
	nt.Position = UDim2.new(0,40,0,4) nt.Size = UDim2.new(1,-50,0,16)
	nt.BackgroundTransparency = 1 nt.Text = g[1] nt.Font = Enum.Font.GothamBold nt.TextSize = 11 nt.TextColor3 = Color3.fromRGB(255,255,255) nt.TextXAlignment = Enum.TextXAlignment.Left nt.ZIndex = 43 nt.Parent = row
	local ct = Instance.new("TextLabel")
	ct.Position = UDim2.new(0,40,0,20) ct.Size = UDim2.new(1,-50,0,12)
	ct.BackgroundTransparency = 1 ct.Text = "🟢 "..g[2] ct.Font = Enum.Font.Gotham ct.TextSize = 9 ct.TextColor3 = Color3.fromRGB(255,45,95) ct.TextXAlignment = Enum.TextXAlignment.Left ct.ZIndex = 43 ct.Parent = row
end
GamesScroll.CanvasSize = UDim2.new(0,0,0,#gamesList*43)
GamesSearch:GetPropertyChangedSignal("Text"):Connect(function()
	local q = string.lower(GamesSearch.Text)
	for _, row in ipairs(GameFrames) do
		local found = false
		for _, ch in pairs(row:GetChildren()) do if ch:IsA("TextLabel") and string.find(string.lower(ch.Text), q) then found = true end end
		row.Visible = (q == "" or found)
	end
end)
local ServerBox = Instance.new("Frame")
ServerBox.Position = UDim2.new(0,12,0,356) ServerBox.Size = UDim2.new(1,-24,0,36)
ServerBox.BackgroundColor3 = Color3.fromRGB(22,5,12) ServerBox.ZIndex = 41 ServerBox.Parent = MapsGui corner(ServerBox, 10)
local ServerT = Instance.new("TextLabel")
ServerT.Position = UDim2.new(0,10,0,6) ServerT.Size = UDim2.new(1,-110,0,14)
ServerT.BackgroundTransparency = 1 ServerT.Text = "Game \u0026 Server Details"
ServerT.Font = Enum.Font.GothamBold ServerT.TextSize = 10 ServerT.TextColor3 = Color3.fromRGB(255,255,255) ServerT.TextXAlignment = Enum.TextXAlignment.Left ServerT.ZIndex = 42 ServerT.Parent = ServerBox
local ServerS = Instance.new("TextLabel")
ServerS.Position = UDim2.new(0,10,0,20) ServerS.Size = UDim2.new(1,-110,0,12)
ServerS.BackgroundTransparency = 1 ServerS.Text = "Place: "..game.PlaceId.."  •  "..#Players:GetPlayers().." Players"
ServerS.Font = Enum.Font.Gotham ServerS.TextSize = 9 ServerS.TextColor3 = Color3.fromRGB(150,150,150) ServerS.TextXAlignment = Enum.TextXAlignment.Left ServerS.ZIndex = 42 ServerS.Parent = ServerBox
local JobBtn = Instance.new("TextButton")
JobBtn.Position = UDim2.new(1,-92,0,6) JobBtn.Size = UDim2.new(0,84,0,24)
JobBtn.BackgroundColor3 = Color3.fromRGB(255,30,80) JobBtn.Text = "Copy Job ID"
JobBtn.Font = Enum.Font.GothamBold JobBtn.TextSize = 10 JobBtn.TextColor3 = Color3.fromRGB(255,255,255) JobBtn.ZIndex = 42 JobBtn.Parent = ServerBox corner(JobBtn, 8)
JobBtn.MouseButton1Click:Connect(function() clickSound() pcall(function() setclipboard(game.JobId) end) JobBtn.Text = "✓ Copied" task.wait(0.7) JobBtn.Text = "Copy Job ID" end)
local perf = {{"Ping","146 ms"},{"FPS","60"},{"Memory","1475 MB"},{"Executor","Delta"}}
for i, p in ipairs(perf) do
	local box = Instance.new("Frame")
	box.Position = UDim2.new(0,12 + (i-1)*86,0,398) box.Size = UDim2.new(0,80,0,32)
	box.BackgroundColor3 = Color3.fromRGB(22,5,12) box.ZIndex = 41 box.Parent = MapsGui corner(box, 8)
	local lt = Instance.new("TextLabel")
	lt.Position = UDim2.new(0,0,0,3) lt.Size = UDim2.new(1,0,0,11)
	lt.BackgroundTransparency = 1 lt.Text = p[1] lt.Font = Enum.Font.Gotham lt.TextSize = 9 lt.TextColor3 = Color3.fromRGB(150,150,150) lt.ZIndex = 42 lt.Parent = box
	local vt = Instance.new("TextLabel")
	vt.Position = UDim2.new(0,0,0,15) vt.Size = UDim2.new(1,0,0,14)
	vt.BackgroundTransparency = 1 vt.Text = p[2] vt.Font = Enum.Font.GothamBold vt.TextSize = 11 vt.TextColor3 = Color3.fromRGB(255,255,255) vt.ZIndex = 42 vt.Parent = box
end

-- ===== الفتح و التسكير =====
local isOpen = true
local function openMain()
	slideSound()
	Main.Visible = true Mini.Visible = false isOpen = true
	Main.Position = UDim2.new(0.03,0,-0.8,0)
	Main.Size = UDim2.new(0,460,0,300)
	tween(Main, 0.5, {Position = UDim2.new(0.03,0,0.5,0), Size = UDim2.new(0,520,0,340)}, Enum.EasingStyle.Back)
end
local function closeToMini()
	slideSound()
	tween(Main, 0.4, {Size = UDim2.new(0,200,0,150)}, Enum.EasingStyle.Quad)
	task.wait(0.4)
	Main.Visible = false
	Mini.Visible = true
	Mini.Size = UDim2.new(0,200,0,160)
	tween(Mini, 0.4, {Size = UDim2.new(0,250,0,205)}, Enum.EasingStyle.Back)
	isOpen = false
end
local function openMaps()
	clickSound()
	MapsGui.Visible = true
	MapsGui.Position = UDim2.new(0.5,0,-1,0)
	tween(MapsGui, 0.5, {Position = UDim2.new(0.5,0,0.02,0)}, Enum.EasingStyle.Back)
end

ToggleBtn.MouseButton1Click:Connect(function() clickSound() if isOpen then closeToMini() else openMain() end end)
CloseBtn.MouseButton1Click:Connect(function() closeToMini() end)
PremiumBtn.MouseButton1Click:Connect(function() clickSound() end)
RestoreBtn.MouseButton1Click:Connect(function() openMain() end)
MoreBtn.MouseButton1Click:Connect(function() openMaps() end)

-- سحب الواجهة
local dragging, dragStart, startPos
Header.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = true dragStart = input.Position startPos = Main.Position end
end)
game:GetService("UserInputService").InputChanged:Connect(function(input)
	if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		local d = input.Position - dragStart
		Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
	end
end)
game:GetService("UserInputService").InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
end)

-- دخول من فوق
task.spawn(function()
	task.wait(0.3)
	slideSound()
	tween(Main, 0.7, {Position = UDim2.new(0.03,0,0.5,0)}, Enum.EasingStyle.Back)
end)
