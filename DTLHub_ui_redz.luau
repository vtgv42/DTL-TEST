-- DTLHub_ui_redz.luau (1:1 RealKid Hub UI Clone built from realkid_ui_dump_v2.txt)
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")

local function getGuiParent()
	local ok, hg = pcall(function() return gethui and gethui() end)
	if ok and hg then return hg end
	local ok2, rg = pcall(function() return CoreGui:FindFirstChild("RobloxGui") end)
	if ok2 and rg then return rg end
	local ok3 = pcall(function() return CoreGui.Name end)
	if ok3 then return CoreGui end
	local lp = Players.LocalPlayer
	return lp and lp:FindFirstChild("PlayerGui")
end

local RedzLib = {
	Options = {},
	Tabs = {},
	Icons = {},
	Save = { Theme = "Darker", UISize = UDim2.fromOffset(629, 359), TabSize = 162 },
}

local _iconWaiters = {}
task.spawn(function()
	local ok, raw = pcall(function()
		return game:HttpGet("https://raw.githubusercontent.com/tlredz/Library/refs/heads/main/redz-V5-remake/Utils/Icons.lua")
	end)
	if ok and type(raw) == "string" and #raw > 100 then
		local fn = loadstring(raw)
		if fn then
			local ok2, tbl = pcall(fn)
			if ok2 and type(tbl) == "table" then
				RedzLib.Icons = tbl
				for _, w in ipairs(_iconWaiters) do
					local img = tbl[w.key]
					if img and w.lbl and w.lbl.Parent then
						w.lbl.Image = img
					end
				end
			end
		end
	end
end)

local ICON_FALLBACK = {
	info = "rbxassetid://117194610053749",
	discord = "rbxassetid://117194610053749",
	server = "rbxassetid://138696307419367",
	home = "rbxassetid://125776467998184",
	farm = "rbxassetid://125776467998184",
	sword = "rbxassetid://89815227241465",
	swords = "rbxassetid://89401908547230",
	shield = "rbxassetid://89401908547230",
	gift = "rbxassetid://10734964600",
	puzzle = "rbxassetid://138696307419367",
	fish = "rbxassetid://117368273793473",
	eye = "rbxassetid://139722329189430",
	apple = "rbxassetid://130832753420629",
	cherry = "rbxassetid://130832753420629",
	compass = "rbxassetid://125776467998184",
	["bar-chart"] = "rbxassetid://138696307419367",
	["bar-chart-2"] = "rbxassetid://138696307419367",
	settings = "rbxassetid://138696307419367",
	bell = "rbxassetid://10734964600",
	layers = "rbxassetid://138696307419367",
	bone = "rbxassetid://89815227241465",
	skull = "rbxassetid://89401908547230",
	scroll = "rbxassetid://89815227241465",
	["book-open"] = "rbxassetid://139722329189430",
	["map-pin"] = "rbxassetid://125776467998184",
	zap = "rbxassetid://89815227241465",
}

local function resolveIcon(icon, imgLbl)
	if type(icon) ~= "string" or icon == "" then return ICON_FALLBACK.home end
	if icon:find("rbxassetid://") or icon:find("rbxthumb://") then return icon end
	local clean = icon:lower():gsub("^lucide%-", "")
	if RedzLib.Icons and RedzLib.Icons[clean] then return RedzLib.Icons[clean] end
	if RedzLib.Icons and RedzLib.Icons["lucide-" .. clean] then return RedzLib.Icons["lucide-" .. clean] end
	if imgLbl then
		table.insert(_iconWaiters, { key = clean, lbl = imgLbl })
	end
	return ICON_FALLBACK[clean] or ICON_FALLBACK.sword
end

local function create(cls, props, children)
	local inst = Instance.new(cls)
	if props then
		for k, v in pairs(props) do
			if k ~= "Parent" then inst[k] = v end
		end
		if props.Parent then inst.Parent = props.Parent end
	end
	if children then
		for _, ch in ipairs(children) do
			ch.Parent = inst
		end
	end
	return inst
end

local function tween(inst, t, props)
	local tw = TweenService:Create(inst, TweenInfo.new(t, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props)
	tw:Play()
	return tw
end

-- Exact RealKid Palette (from realkid_ui_dump_v2.txt)
local C = {
	WindowBG = Color3.fromRGB(27, 30, 36),
	SidebarBG = Color3.fromRGB(33, 37, 44),
	SectionBG = Color3.fromRGB(38, 43, 51),
	ItemBG = Color3.fromRGB(48, 54, 64),
	ItemHover = Color3.fromRGB(56, 63, 75),
	Stroke = Color3.fromRGB(88, 98, 114),
	Accent = Color3.fromRGB(58, 192, 108), -- Christmas Pine Green accent
	XmasRed = Color3.fromRGB(224, 68, 78), -- Christmas Red accent
	XmasGreen = Color3.fromRGB(58, 192, 108),
	TrackOff = Color3.fromRGB(69, 77, 91),
	TextMain = Color3.fromRGB(248, 249, 252),
	TextSub = Color3.fromRGB(205, 210, 222),
	PillBG = Color3.fromRGB(27, 30, 36),
	IconClose = "rbxassetid://73070135088117",
	IconButton = "rbxassetid://126507964682213",
	IconDrop = "rbxassetid://95086910949405",
	IconResize = "rbxassetid://120997033468887",
}

function RedzLib:MakeWindow(cfg)
	cfg = cfg or {}
	local titleText = cfg.Title or cfg[1] or "DTL HUB"
	local subText = cfg.SubTitle or cfg[2] or "Blox Fruits"
	subText = tostring(subText):gsub("^:%s*", "")

	local parentGui = getGuiParent()
	local old = parentGui and parentGui:FindFirstChild("DTLHub_RealKidUI")
	if old then old:Destroy() end

	local ScreenGui = create("ScreenGui", {
		Name = "DTLHub_RealKidUI",
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		IgnoreGuiInset = true,
		Parent = parentGui,
	})

	local WindowFrame = create("Frame", {
		Name = "Window",
		Position = UDim2.new(0.5, 0, 0.5, 0),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.fromOffset(629, 359),
		BackgroundColor3 = C.WindowBG,
		BackgroundTransparency = 0.10,
		ClipsDescendants = true,
		Parent = ScreenGui,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, 12) }),
		create("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 1.2, Transparency = 0.25 }, {
			create("UIGradient", {
				Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0.0, C.XmasRed),
					ColorSequenceKeypoint.new(0.5, C.Stroke),
					ColorSequenceKeypoint.new(1.0, C.XmasGreen),
				}),
			}),
		}),
	})

	-- Responsive UIScale for mobile & small screens
	local uiScale = create("UIScale", { Scale = 1, Parent = WindowFrame })
	local function updateScale()
		local cam = workspace.CurrentCamera
		local vp = (cam and cam.ViewportSize and cam.ViewportSize.Y > 10) and cam.ViewportSize or Vector2.new(1280, 720)
		local s = math.min(vp.X / 720, vp.Y / 440)
		uiScale.Scale = math.clamp(s, 0.65, 1.05)
	end
	updateScale()
	if workspace.CurrentCamera then
		workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale)
	end

	local Body = create("Frame", {
		Name = "Body",
		Position = UDim2.new(0.5, 0, 0.5, 0),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ZIndex = 2,
		Parent = WindowFrame,
	})

	-- Christmas Falling Snow + Top Red/Green Garland Accent (Effects layer)
	local Effects = create("Frame", {
		Name = "Effects",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		ZIndex = 4,
		Parent = WindowFrame,
	})
	local Garland = create("Frame", {
		Size = UDim2.new(1, 0, 0, 2),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		ZIndex = 5,
		Parent = Effects,
	}, {
		create("UIGradient", {
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0.0, C.XmasRed),
				ColorSequenceKeypoint.new(0.33, C.XmasGreen),
				ColorSequenceKeypoint.new(0.66, Color3.fromRGB(248, 249, 252)),
				ColorSequenceKeypoint.new(1.0, C.XmasRed),
			}),
		}),
	})
	task.spawn(function()
		local flakes = {}
		for i = 1, 24 do
			local sz = math.random(10, 16)
			local f = create("TextLabel", {
				Size = UDim2.fromOffset(sz, sz),
				Position = UDim2.fromScale(math.random() * 0.96 + 0.02, math.random()),
				BackgroundTransparency = 1,
				Text = (i % 3 == 0) and "•" or "❄",
				TextColor3 = Color3.fromRGB(235, 245, 255),
				TextTransparency = 0.40 + math.random() * 0.30,
				TextSize = sz,
				Font = Enum.Font.Gotham,
				ZIndex = 4,
				Parent = Effects,
			})
			table.insert(flakes, { lbl = f, x = f.Position.X.Scale, y = f.Position.Y.Scale, spd = 0.06 + math.random() * 0.09, drift = (math.random() - 0.5) * 0.03 })
		end
		while ScreenGui.Parent do
			local dt = task.wait(0.05)
			if WindowFrame.Visible then
				for _, fl in ipairs(flakes) do
					fl.y = fl.y + fl.spd * dt
					fl.x = fl.x + fl.drift * dt
					if fl.y > 1.05 then
						fl.y = -0.05
						fl.x = math.random() * 0.96 + 0.02
					end
					fl.lbl.Position = UDim2.fromScale(fl.x, fl.y)
				end
			else
				task.wait(0.35)
			end
		end
	end)

	-- Topbar (46px)
	local Topbar = create("Frame", {
		Name = "Topbar",
		Size = UDim2.new(1, 0, 0, 46),
		BackgroundTransparency = 1,
		Parent = Body,
	})

	-- Avatar circle (24x24)
	local AvatarBox = create("Frame", {
		Position = UDim2.new(0, 14, 0.5, -12),
		Size = UDim2.fromOffset(24, 24),
		BackgroundColor3 = C.Accent,
		BackgroundTransparency = 0,
		Parent = Topbar,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, 999) }),
	})
	local AvatarImg = create("ImageLabel", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Image = "rbxthumb://type=Asset&id=97262127120425&w=420&h=420",
		Parent = AvatarBox,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, 999) }),
	})

	-- Title + Subtitle Pill
	local TitleRow = create("Frame", {
		Position = UDim2.new(0, 48, 0, 0),
		Size = UDim2.new(1, -246, 1, 0),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Parent = Topbar,
	}, {
		create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 8),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
	})

	local TitleLbl = create("TextLabel", {
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.fromOffset(0, 20),
		BackgroundTransparency = 1,
		Text = titleText,
		TextColor3 = C.TextMain,
		TextSize = 15,
		Font = Enum.Font.GothamBold,
		TextXAlignment = Enum.TextXAlignment.Left,
		LayoutOrder = 1,
		Parent = TitleRow,
	})

	local SubPill = create("Frame", {
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.fromOffset(0, 18),
		BackgroundColor3 = C.XmasRed,
		BackgroundTransparency = 0.72,
		LayoutOrder = 2,
		Parent = TitleRow,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, 5) }),
		create("UIStroke", { Color = C.XmasRed, Thickness = 1, Transparency = 0.35 }),
		create("UIPadding", { PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6) }),
		create("TextLabel", {
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.fromOffset(0, 18),
			BackgroundTransparency = 1,
			Text = subText,
			TextColor3 = C.TextSub,
			TextSize = 10,
			Font = Enum.Font.Gotham,
			TextXAlignment = Enum.TextXAlignment.Left,
		}),
	})

	-- FunctionSearch (140x26)
	local SearchBox = create("TextBox", {
		Name = "FunctionSearch",
		Position = UDim2.new(1, -190, 0.5, -13),
		Size = UDim2.fromOffset(140, 26),
		BackgroundColor3 = C.ItemBG,
		BackgroundTransparency = 0,
		Text = "",
		PlaceholderText = "Search functions...",
		PlaceholderColor3 = C.TextSub,
		TextColor3 = C.TextMain,
		TextSize = 12,
		Font = Enum.Font.Gotham,
		ClearTextOnFocus = false,
		Parent = Topbar,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, 6) }),
		create("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }),
	})

	-- Close Button (28x28)
	local RightBtns = create("Frame", {
		Position = UDim2.new(1, -12, 0.5, 0),
		AnchorPoint = Vector2.new(1, 0.5),
		Size = UDim2.fromOffset(28, 28),
		BackgroundTransparency = 1,
		Parent = Topbar,
	})
	local CloseBtn = create("TextButton", {
		Size = UDim2.fromOffset(28, 28),
		BackgroundColor3 = C.ItemBG,
		BackgroundTransparency = 0.65,
		Text = "",
		AutoButtonColor = false,
		Parent = RightBtns,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, 7) }),
		create("ImageLabel", {
			Position = UDim2.fromScale(0.5, 0.5),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Size = UDim2.fromOffset(16, 16),
			BackgroundTransparency = 1,
			Image = C.IconClose,
			ImageColor3 = C.TextSub,
		}),
	})

	-- Topbar bottom divider (1px)
	create("Frame", {
		Position = UDim2.fromOffset(0, 46),
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundColor3 = C.Stroke,
		BackgroundTransparency = 0.35,
		BorderSizePixel = 0,
		Parent = Body,
	})

	-- Sidebar (162px wide)
	local Sidebar = create("Frame", {
		Name = "Sidebar",
		Position = UDim2.fromOffset(0, 47),
		Size = UDim2.new(0, 162, 1, -47),
		BackgroundColor3 = C.SidebarBG,
		BackgroundTransparency = 0.15,
		ClipsDescendants = true,
		Parent = Body,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, 12) }),
	})

	local TabScroll = create("ScrollingFrame", {
		Size = UDim2.new(1, 0, 1, -28),
		BackgroundTransparency = 1,
		ScrollBarThickness = 0,
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		Parent = Sidebar,
	}, {
		create("UIPadding", { PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }),
		create("UIListLayout", { FillDirection = Enum.FillDirection.Vertical, Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }),
	})

	create("TextLabel", {
		Position = UDim2.new(0, 12, 1, -8),
		AnchorPoint = Vector2.new(0, 1),
		Size = UDim2.new(1, -24, 0, 14),
		BackgroundTransparency = 1,
		Text = "LeftControl to toggle",
		TextColor3 = C.TextSub,
		TextSize = 10,
		Font = Enum.Font.Gotham,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = Sidebar,
	})

	-- Sidebar vertical divider (1px)
	create("Frame", {
		Position = UDim2.fromOffset(162, 47),
		Size = UDim2.new(0, 1, 1, -47),
		BackgroundColor3 = C.Stroke,
		BackgroundTransparency = 0.35,
		BorderSizePixel = 0,
		Parent = Body,
	})

	-- Content area
	local Content = create("Frame", {
		Name = "Content",
		Position = UDim2.fromOffset(163, 47),
		Size = UDim2.new(1, -163, 1, -47),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Parent = Body,
	})

	-- SearchResults overlay
	local SearchResults = create("ScrollingFrame", {
		Name = "SearchResults",
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = C.SectionBG,
		BackgroundTransparency = 0,
		Visible = false,
		ScrollBarThickness = 3,
		ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		ZIndex = 10,
		Parent = Content,
	}, {
		create("UIPadding", { PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }),
		create("UIListLayout", { FillDirection = Enum.FillDirection.Vertical, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }),
	})

	-- Dragging on Topbar
	do
		local dragging, dragStart, startPos = false, nil, nil
		Topbar.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragging = true
				dragStart = input.Position
				startPos = WindowFrame.Position
				input.Changed:Connect(function()
					if input.UserInputState == Enum.UserInputState.End then dragging = false end
				end)
			end
		end)
		UserInputService.InputChanged:Connect(function(input)
			if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
				local delta = input.Position - dragStart
				WindowFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
			end
		end)
	end

	local WindowObj = {
		Visible = true,
		ScreenGui = ScreenGui,
		WindowFrame = WindowFrame,
		Topbar = Topbar,
		_tabs = {},
		_searchable = {},
		_minimizerKey = Enum.KeyCode.LeftControl,
	}

	function WindowObj:Minimize()
		self.Visible = not self.Visible
		WindowFrame.Visible = self.Visible
	end

	CloseBtn.Activated:Connect(function()
		WindowObj:Minimize()
	end)

	UserInputService.InputBegan:Connect(function(input, gp)
		if not gp and input.KeyCode == WindowObj._minimizerKey then
			WindowObj:Minimize()
		end
	end)

	function WindowObj:NewMinimizer(mcfg)
		if type(mcfg) == "table" and mcfg.KeyCode then
			WindowObj._minimizerKey = mcfg.KeyCode
		end
		return {
			CreateMobileMinimizer = function()
				local dummy = Instance.new("Frame")
				dummy.Visible = false
				return dummy
			end,
		}
	end

	function WindowObj:SelectTab(idx)
		for i, t in ipairs(self._tabs) do
			local active = (i == idx)
			t._scroll.Visible = active
			t._indicator.Visible = active
			tween(t._btn, 0.15, { BackgroundTransparency = active and 0.25 or 1 })
			tween(t._lbl, 0.15, { TextColor3 = active and C.TextMain or C.TextSub })
			tween(t._ico, 0.15, { ImageColor3 = active and C.Accent or C.TextSub })
		end
	end

	-- Search filter
	SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
		local q = SearchBox.Text:lower():gsub("^%s+", ""):gsub("%s+$", "")
		for _, c in ipairs(SearchResults:GetChildren()) do
			if c:IsA("Frame") or c:IsA("TextButton") then c:Destroy() end
		end
		if q == "" then
			SearchResults.Visible = false
			return
		end
		SearchResults.Visible = true
		for _, entry in ipairs(WindowObj._searchable) do
			if entry.text:lower():find(q, 1, true) then
				local row = create("TextButton", {
					Size = UDim2.new(1, 0, 0, 38),
					BackgroundColor3 = C.ItemBG,
					BackgroundTransparency = 0.35,
					Text = "",
					AutoButtonColor = false,
					Parent = SearchResults,
				}, {
					create("UICorner", { CornerRadius = UDim.new(0, 8) }),
					create("UIStroke", { Color = C.Stroke, Thickness = 1, Transparency = 0.65 }),
					create("TextLabel", {
						Position = UDim2.fromOffset(12, 0),
						Size = UDim2.new(1, -24, 1, 0),
						BackgroundTransparency = 1,
						Text = entry.tabTitle .. "  >  " .. entry.title,
						TextColor3 = C.TextMain,
						TextSize = 12,
						Font = Enum.Font.Gotham,
						TextXAlignment = Enum.TextXAlignment.Left,
					}),
				})
				row.Activated:Connect(function()
					SearchBox.Text = ""
					SearchResults.Visible = false
					WindowObj:SelectTab(entry.tabIndex)
				end)
			end
		end
	end)

	function WindowObj:Dialog(dcfg)
		dcfg = dcfg or {}
		local overlay = create("Frame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = Color3.new(0, 0, 0),
			BackgroundTransparency = 0.45,
			ZIndex = 50,
			Parent = WindowFrame,
		})
		local box = create("Frame", {
			Position = UDim2.fromScale(0.5, 0.5),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Size = UDim2.fromOffset(320, 140),
			BackgroundColor3 = C.SectionBG,
			ZIndex = 51,
			Parent = overlay,
		}, {
			create("UICorner", { CornerRadius = UDim.new(0, 10) }),
			create("UIStroke", { Color = C.Stroke, Thickness = 1, Transparency = 0.25 }),
			create("UIPadding", { PaddingTop = UDim.new(0, 12), PaddingBottom = UDim.new(0, 12), PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14) }),
		})
		create("TextLabel", {
			Size = UDim2.new(1, 0, 0, 20),
			BackgroundTransparency = 1,
			Text = dcfg.Title or "Confirm",
			TextColor3 = C.TextMain,
			TextSize = 14,
			Font = Enum.Font.GothamBold,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 52,
			Parent = box,
		})
		create("TextLabel", {
			Position = UDim2.fromOffset(0, 24),
			Size = UDim2.new(1, 0, 0, 50),
			BackgroundTransparency = 1,
			Text = dcfg.Text or "",
			TextColor3 = C.TextSub,
			TextSize = 12,
			Font = Enum.Font.Gotham,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Top,
			ZIndex = 52,
			Parent = box,
		})
		local btnBar = create("Frame", {
			Position = UDim2.new(0, 0, 1, -30),
			Size = UDim2.new(1, 0, 0, 30),
			BackgroundTransparency = 1,
			ZIndex = 52,
			Parent = box,
		}, {
			create("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Right, Padding = UDim.new(0, 8) }),
		})
		for _, opt in ipairs(dcfg.Options or { { Name = "OK" } }) do
			local b = create("TextButton", {
				Size = UDim2.fromOffset(90, 28),
				BackgroundColor3 = C.ItemBG,
				Text = opt.Name or opt[1] or "OK",
				TextColor3 = C.TextMain,
				TextSize = 12,
				Font = Enum.Font.GothamBold,
				ZIndex = 53,
				Parent = btnBar,
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 6) }),
				create("UIStroke", { Color = C.Stroke, Thickness = 1, Transparency = 0.4 }),
			})
			b.Activated:Connect(function()
				overlay:Destroy()
				local cb = opt.Callback or opt[2]
				if type(cb) == "function" then task.spawn(cb) end
			end)
		end
	end

	function WindowObj:MakeTab(tcfg)
		tcfg = tcfg or {}
		local tabTitle = tcfg.Title or tcfg[1] or "Tab"
		local tabIcon = resolveIcon(tcfg.Icon or tcfg[2] or "")
		local tabIdx = #WindowObj._tabs + 1

		local btn = create("TextButton", {
			Size = UDim2.new(1, 0, 0, 32),
			BackgroundColor3 = C.ItemBG,
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			LayoutOrder = tabIdx,
			Parent = TabScroll,
		}, {
			create("UICorner", { CornerRadius = UDim.new(0, 7) }),
		})

		local indicator = create("Frame", {
			Position = UDim2.new(0, 0, 0.5, -7),
			Size = UDim2.fromOffset(3, 14),
			BackgroundColor3 = C.Accent,
			Visible = false,
			Parent = btn,
		}, {
			create("UICorner", { CornerRadius = UDim.new(0, 2) }),
		})

		local ico = create("ImageLabel", {
			Position = UDim2.new(0, 10, 0.5, -9),
			Size = UDim2.fromOffset(18, 18),
			BackgroundTransparency = 1,
			Image = "",
			ImageColor3 = C.TextSub,
			Parent = btn,
		})
		ico.Image = resolveIcon(tcfg.Icon or tcfg[2] or "", ico)

		local lbl = create("TextLabel", {
			Position = UDim2.fromOffset(34, 0),
			Size = UDim2.new(1, -40, 1, 0),
			BackgroundTransparency = 1,
			Text = tabTitle,
			TextColor3 = C.TextSub,
			TextSize = 13,
			Font = Enum.Font.Gotham,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Parent = btn,
		})

		local scroll = create("ScrollingFrame", {
			Name = tabTitle,
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Visible = false,
			ScrollBarThickness = 3,
			ScrollBarImageColor3 = C.Accent,
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			CanvasSize = UDim2.new(0, 0, 0, 0),
			Parent = Content,
		}, {
			create("UIPadding", { PaddingTop = UDim.new(0, 12), PaddingBottom = UDim.new(0, 12), PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }),
			create("UIListLayout", { FillDirection = Enum.FillDirection.Vertical, Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }),
		})

		local TabObj = {
			_scroll = scroll,
			_btn = btn,
			_lbl = lbl,
			_ico = ico,
			_indicator = indicator,
			_currentCard = nil,
			_order = 0,
		}
		table.insert(WindowObj._tabs, TabObj)
		table.insert(RedzLib.Tabs, TabObj)

		btn.Activated:Connect(function()
			WindowObj:SelectTab(tabIdx)
		end)

		if tabIdx == 1 then
			WindowObj:SelectTab(1)
		end

		local function getContainer()
			return TabObj._currentCard or TabObj._scroll
		end

		local function nextOrder()
			TabObj._order = TabObj._order + 1
			return TabObj._order
		end

		local function regSearch(title, desc)
			table.insert(WindowObj._searchable, {
				tabIndex = tabIdx,
				tabTitle = tabTitle,
				title = title or "",
				text = (title or "") .. " " .. (desc or ""),
			})
		end

		function TabObj:AddSection(secTitle)
			secTitle = tostring(secTitle or "")
			local card = create("Frame", {
				AutomaticSize = Enum.AutomaticSize.Y,
				Size = UDim2.new(1, 0, 0, 0),
				BackgroundColor3 = C.SectionBG,
				BackgroundTransparency = 0.15,
				LayoutOrder = nextOrder(),
				Parent = TabObj._scroll,
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 10) }),
				create("UIStroke", { Color = C.Stroke, Thickness = 1, Transparency = 0.35 }),
				create("UIPadding", { PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10), PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }),
				create("UIListLayout", { FillDirection = Enum.FillDirection.Vertical, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }),
			})
			local header = create("Frame", {
				Size = UDim2.new(1, 0, 0, 18),
				BackgroundTransparency = 1,
				LayoutOrder = 0,
				Parent = card,
			}, {
				create("TextLabel", {
					Position = UDim2.fromOffset(2, 0),
					Size = UDim2.new(1, -4, 1, 0),
					BackgroundTransparency = 1,
					Text = string.upper(secTitle),
					TextColor3 = C.TextSub,
					TextSize = 11,
					Font = Enum.Font.GothamBold,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
				}),
			})
			TabObj._currentCard = card
			return {
				Title = secTitle,
				Set = function(_, newTitle)
					local lblH = header:FindFirstChildOfClass("TextLabel")
					if lblH then lblH.Text = string.upper(tostring(newTitle)) end
				end,
			}
		end

		function TabObj:AddParagraph(a1, a2)
			local title, desc
			if type(a1) == "table" then
				title = a1.Title or a1.Name or a1[1] or ""
				desc = a1.Desc or a1.Content or a1.Description or a1[2] or ""
			else
				title = tostring(a1 or "")
				desc = tostring(a2 or "")
			end
			local frame = create("Frame", {
				AutomaticSize = Enum.AutomaticSize.Y,
				Size = UDim2.new(1, 0, 0, 0),
				BackgroundColor3 = C.ItemBG,
				BackgroundTransparency = 0.35,
				LayoutOrder = nextOrder(),
				Parent = getContainer(),
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 8) }),
				create("UIStroke", { Color = C.Stroke, Thickness = 1, Transparency = 0.65 }),
				create("UIPadding", { PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }),
				create("UIListLayout", { FillDirection = Enum.FillDirection.Vertical, Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }),
			})
			local tLbl = create("TextLabel", {
				Size = UDim2.new(1, 0, 0, 16),
				BackgroundTransparency = 1,
				Text = title,
				TextColor3 = C.TextMain,
				TextSize = 13,
				Font = Enum.Font.GothamBold,
				TextXAlignment = Enum.TextXAlignment.Left,
				LayoutOrder = 1,
				Parent = frame,
			})
			local dLbl = create("TextLabel", {
				Name = "ParagraphBody",
				AutomaticSize = Enum.AutomaticSize.Y,
				Size = UDim2.new(1, 0, 0, 0),
				BackgroundTransparency = 1,
				Text = desc,
				TextColor3 = C.TextSub,
				TextSize = 12,
				Font = Enum.Font.Gotham,
				TextWrapped = true,
				RichText = true,
				TextXAlignment = Enum.TextXAlignment.Left,
				LayoutOrder = 2,
				Parent = frame,
			})
			return {
				Set = function(_, p1, p2)
					if type(p1) == "table" then
						if p1.Title ~= nil then tLbl.Text = tostring(p1.Title) end
						local nd = p1.Desc or p1.Content or p1.Description
						if nd ~= nil then dLbl.Text = tostring(nd) end
					else
						if p1 ~= nil then tLbl.Text = tostring(p1) end
						if p2 ~= nil then dLbl.Text = tostring(p2) end
					end
				end,
				SetDesc = function(_, nd) dLbl.Text = tostring(nd or "") end,
				SetTitle = function(_, nt) tLbl.Text = tostring(nt or "") end,
			}
		end

		function TabObj:AddButton(bcfg)
			bcfg = bcfg or {}
			local name = bcfg.Name or bcfg.Title or bcfg[1] or "Button"
			local desc = bcfg.Description or bcfg.Desc or ""
			local cb = bcfg.Callback or bcfg[2] or function() end
			regSearch(name, desc)

			local hasDesc = (desc ~= "")
			local frame = create("Frame", {
				Size = UDim2.new(1, 0, 0, hasDesc and 50 or 38),
				BackgroundColor3 = C.ItemBG,
				BackgroundTransparency = 0.35,
				LayoutOrder = nextOrder(),
				Parent = getContainer(),
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 8) }),
				create("UIStroke", { Color = C.Stroke, Thickness = 1, Transparency = 0.65 }),
			})

			local click = create("TextButton", {
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Text = "",
				Parent = frame,
			})

			create("TextLabel", {
				Position = hasDesc and UDim2.fromOffset(12, 7) or UDim2.fromOffset(12, 0),
				Size = hasDesc and UDim2.new(1, -40, 0, 17) or UDim2.new(1, -40, 1, 0),
				BackgroundTransparency = 1,
				Text = name,
				TextColor3 = C.TextMain,
				TextSize = 13,
				Font = Enum.Font.Gotham,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				Parent = frame,
			})

			if hasDesc then
				create("TextLabel", {
					Position = UDim2.fromOffset(12, 26),
					Size = UDim2.new(1, -40, 0, 14),
					BackgroundTransparency = 1,
					Text = desc,
					TextColor3 = C.TextSub,
					TextSize = 11,
					Font = Enum.Font.Gotham,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
					Parent = frame,
				})
			end

			create("ImageLabel", {
				Position = UDim2.new(1, -12, 0.5, 0),
				AnchorPoint = Vector2.new(1, 0.5),
				Size = UDim2.fromOffset(14, 14),
				BackgroundTransparency = 1,
				Image = C.IconButton,
				ImageColor3 = C.TextSub,
				Parent = frame,
			})

			click.Activated:Connect(function()
				tween(frame, 0.1, { BackgroundColor3 = C.ItemHover })
				task.delay(0.12, function() tween(frame, 0.15, { BackgroundColor3 = C.ItemBG }) end)
				task.spawn(cb)
			end)
			return { Frame = frame }
		end

		function TabObj:AddToggle(tcfg)
			tcfg = tcfg or {}
			local name = tcfg.Name or tcfg.Title or tcfg[1] or "Toggle"
			local desc = tcfg.Description or tcfg.Desc or ""
			local val = (tcfg.Default ~= nil) and tcfg.Default or (tcfg[2] == true)
			local flag = tcfg.Flag or tcfg[4]
			local cb = tcfg.Callback or tcfg[3] or function() end
			regSearch(name, desc)

			local hasDesc = (desc ~= "")
			local frame = create("Frame", {
				Size = UDim2.new(1, 0, 0, hasDesc and 50 or 40),
				BackgroundColor3 = C.ItemBG,
				BackgroundTransparency = 0.35,
				LayoutOrder = nextOrder(),
				Parent = getContainer(),
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 8) }),
				create("UIStroke", { Color = C.Stroke, Thickness = 1, Transparency = 0.65 }),
			})

			create("TextLabel", {
				Position = hasDesc and UDim2.fromOffset(12, 7) or UDim2.fromOffset(12, 0),
				Size = hasDesc and UDim2.new(1, -64, 0, 17) or UDim2.new(1, -64, 1, 0),
				BackgroundTransparency = 1,
				Text = name,
				TextColor3 = C.TextMain,
				TextSize = 13,
				Font = Enum.Font.Gotham,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				Parent = frame,
			})

			if hasDesc then
				create("TextLabel", {
					Name = "Description",
					Position = UDim2.fromOffset(12, 26),
					Size = UDim2.new(1, -64, 0, 14),
					BackgroundTransparency = 1,
					Text = desc,
					TextColor3 = C.TextSub,
					TextSize = 11,
					Font = Enum.Font.Gotham,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
					Parent = frame,
				})
			end

			local track = create("Frame", {
				Position = UDim2.new(1, -12, 0.5, 0),
				AnchorPoint = Vector2.new(1, 0.5),
				Size = UDim2.fromOffset(36, 20),
				BackgroundColor3 = val and C.Accent or C.TrackOff,
				Parent = frame,
			}, {
				create("UICorner", { CornerRadius = UDim.new(1, 0) }),
			})

			local knob = create("Frame", {
				Position = val and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7),
				Size = UDim2.fromOffset(14, 14),
				BackgroundColor3 = C.TextMain,
				Parent = track,
			}, {
				create("UICorner", { CornerRadius = UDim.new(1, 0) }),
			})

			local hit = create("TextButton", {
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Text = "",
				Parent = frame,
			})

			local obj = { Value = val, Frame = frame }
			function obj:SetValue(nv)
				nv = not not nv
				self.Value = nv
				tween(track, 0.18, { BackgroundColor3 = nv and C.Accent or C.TrackOff })
				tween(knob, 0.18, { Position = nv and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7) })
				task.spawn(cb, nv)
			end
			obj.Set = obj.SetValue

			hit.Activated:Connect(function()
				obj:SetValue(not obj.Value)
			end)

			if flag then RedzLib.Options[flag] = obj end
			if val then task.spawn(cb, true) end
			return obj
		end

		function TabObj:AddDropdown(dcfg)
			dcfg = dcfg or {}
			local name = dcfg.Name or dcfg.Title or "Dropdown"
			local options = dcfg.Options or {}
			local multi = dcfg.MultiSelect == true
			local val = dcfg.Default
			local flag = dcfg.Flag
			local cb = dcfg.Callback or function() end
			regSearch(name, "")

			local open = false
			local frame = create("Frame", {
				Size = UDim2.new(1, 0, 0, 38),
				BackgroundColor3 = C.ItemBG,
				BackgroundTransparency = 0.35,
				ClipsDescendants = true,
				LayoutOrder = nextOrder(),
				Parent = getContainer(),
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 8) }),
				create("UIStroke", { Color = C.Stroke, Thickness = 1, Transparency = 0.65 }),
			})

			local topBtn = create("TextButton", {
				Size = UDim2.new(1, 0, 0, 38),
				BackgroundTransparency = 1,
				Text = "",
				Parent = frame,
			})

			create("TextLabel", {
				Position = UDim2.fromOffset(12, 0),
				Size = UDim2.new(0.5, -12, 0, 38),
				BackgroundTransparency = 1,
				Text = name,
				TextColor3 = C.TextMain,
				TextSize = 13,
				Font = Enum.Font.Gotham,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				Parent = frame,
			})

			local valLbl = create("TextLabel", {
				Position = UDim2.new(1, -32, 0, 0),
				AnchorPoint = Vector2.new(1, 0),
				Size = UDim2.new(0.5, -32, 0, 38),
				BackgroundTransparency = 1,
				Text = type(val) == "table" and table.concat(val, ", ") or tostring(val or (options[1] or "Select...")),
				TextColor3 = C.TextSub,
				TextSize = 12,
				Font = Enum.Font.Gotham,
				TextXAlignment = Enum.TextXAlignment.Right,
				TextTruncate = Enum.TextTruncate.AtEnd,
				Parent = frame,
			})

			local arrow = create("ImageLabel", {
				Position = UDim2.new(1, -18, 0, 19),
				AnchorPoint = Vector2.new(0.5, 0.5),
				Size = UDim2.fromOffset(12, 12),
				BackgroundTransparency = 1,
				Image = C.IconDrop,
				ImageColor3 = C.TextSub,
				Parent = frame,
			})

			local list = create("ScrollingFrame", {
				Position = UDim2.fromOffset(6, 42),
				Size = UDim2.new(1, -12, 1, -48),
				BackgroundTransparency = 1,
				ScrollBarThickness = 2,
				ScrollBarImageColor3 = C.Accent,
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				CanvasSize = UDim2.new(0, 0, 0, 0),
				Parent = frame,
			}, {
				create("UIListLayout", { FillDirection = Enum.FillDirection.Vertical, Padding = UDim.new(0, 4) }),
			})

			local selected = multi and (type(val) == "table" and val or {}) or val
			local obj = { Value = selected }

			local function rebuild()
				for _, ch in ipairs(list:GetChildren()) do
					if ch:IsA("TextButton") then ch:Destroy() end
				end
				for _, opt in ipairs(options) do
					local optStr = tostring(opt)
					local isSel = multi and table.find(selected, opt) ~= nil or (selected == opt)
					local b = create("TextButton", {
						Size = UDim2.new(1, 0, 0, 26),
						BackgroundColor3 = isSel and C.Accent or C.WindowBG,
						BackgroundTransparency = isSel and 0.75 or 0.35,
						Text = "  " .. optStr,
						TextColor3 = isSel and C.TextMain or C.TextSub,
						TextSize = 12,
						Font = Enum.Font.Gotham,
						TextXAlignment = Enum.TextXAlignment.Left,
						Parent = list,
					}, {
						create("UICorner", { CornerRadius = UDim.new(0, 6) }),
					})
					b.Activated:Connect(function()
						if multi then
							local idx = table.find(selected, opt)
							if idx then table.remove(selected, idx) else table.insert(selected, opt) end
							valLbl.Text = #selected > 0 and table.concat(selected, ", ") or "None"
							obj.Value = selected
							rebuild()
							task.spawn(cb, selected)
						else
							selected = opt
							valLbl.Text = optStr
							obj.Value = selected
							open = false
							tween(frame, 0.18, { Size = UDim2.new(1, 0, 0, 38) })
							tween(arrow, 0.18, { Rotation = 0 })
							rebuild()
							task.spawn(cb, selected)
						end
					end)
				end
			end

			function obj:Set(nv)
				selected = nv
				self.Value = nv
				valLbl.Text = type(nv) == "table" and table.concat(nv, ", ") or tostring(nv or "")
				rebuild()
				task.spawn(cb, nv)
			end
			function obj:Refresh(newOpts)
				options = newOpts or {}
				rebuild()
			end

			topBtn.Activated:Connect(function()
				open = not open
				local targetH = open and math.min(38 + 10 + (#options * 30), 190) or 38
				tween(frame, 0.18, { Size = UDim2.new(1, 0, 0, targetH) })
				tween(arrow, 0.18, { Rotation = open and 180 or 0 })
			end)

			rebuild()
			if flag then RedzLib.Options[flag] = obj end
			if val ~= nil then task.spawn(cb, val) end
			return obj
		end

		function TabObj:AddSlider(scfg)
			scfg = scfg or {}
			local name = scfg.Name or scfg.Title or "Slider"
			local minV = scfg.Min or 0
			local maxV = scfg.Max or 100
			local inc = scfg.Increase or 1
			local val = scfg.Default or minV
			local flag = scfg.Flag
			local cb = scfg.Callback or function() end
			regSearch(name, "")

			local frame = create("Frame", {
				Size = UDim2.new(1, 0, 0, 54),
				BackgroundColor3 = C.ItemBG,
				BackgroundTransparency = 0.35,
				LayoutOrder = nextOrder(),
				Parent = getContainer(),
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 8) }),
				create("UIStroke", { Color = C.Stroke, Thickness = 1, Transparency = 0.65 }),
			})

			create("TextLabel", {
				Position = UDim2.fromOffset(12, 8),
				Size = UDim2.new(1, -84, 0, 18),
				BackgroundTransparency = 1,
				Text = name,
				TextColor3 = C.TextMain,
				TextSize = 13,
				Font = Enum.Font.Gotham,
				TextXAlignment = Enum.TextXAlignment.Left,
				Parent = frame,
			})

			local pill = create("Frame", {
				Position = UDim2.new(1, -12, 0, 7),
				AnchorPoint = Vector2.new(1, 0),
				Size = UDim2.fromOffset(58, 20),
				BackgroundColor3 = C.PillBG,
				BackgroundTransparency = 0.20,
				Parent = frame,
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 5) }),
			})
			local valLbl = create("TextLabel", {
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Text = tostring(val),
				TextColor3 = C.TextMain,
				TextSize = 11,
				Font = Enum.Font.Gotham,
				Parent = pill,
			})

			local bar = create("Frame", {
				Position = UDim2.fromOffset(12, 38),
				Size = UDim2.new(1, -24, 0, 4),
				BackgroundColor3 = C.TrackOff,
				Parent = frame,
			}, {
				create("UICorner", { CornerRadius = UDim.new(1, 0) }),
			})

			local fill = create("Frame", {
				Size = UDim2.new(math.clamp((val - minV) / math.max(1e-5, maxV - minV), 0, 1), 0, 1, 0),
				BackgroundColor3 = C.Accent,
				Parent = bar,
			}, {
				create("UICorner", { CornerRadius = UDim.new(1, 0) }),
			})

			local hit = create("TextButton", {
				Position = UDim2.fromOffset(6, 26),
				Size = UDim2.new(1, -12, 0, 26),
				BackgroundTransparency = 1,
				Text = "",
				Parent = frame,
			})

			local obj = { Value = val }
			function obj:Set(nv)
				nv = math.clamp(math.floor((nv / inc) + 0.5) * inc, minV, maxV)
				self.Value = nv
				valLbl.Text = tostring(nv)
				fill.Size = UDim2.new(math.clamp((nv - minV) / math.max(1e-5, maxV - minV), 0, 1), 0, 1, 0)
				task.spawn(cb, nv)
			end

			local dragging = false
			local function applyX(x)
				local rel = math.clamp((x - bar.AbsolutePosition.X) / math.max(1, bar.AbsoluteSize.X), 0, 1)
				obj:Set(minV + rel * (maxV - minV))
			end
			hit.InputBegan:Connect(function(inp)
				if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
					dragging = true
					applyX(inp.Position.X)
				end
			end)
			UserInputService.InputEnded:Connect(function(inp)
				if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
					dragging = false
				end
			end)
			UserInputService.InputChanged:Connect(function(inp)
				if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
					applyX(inp.Position.X)
				end
			end)

			if flag then RedzLib.Options[flag] = obj end
			task.spawn(cb, val)
			return obj
		end

		function TabObj:AddTextBox(tbc)
			tbc = tbc or {}
			local name = tbc.Name or tbc.Title or "Input"
			local cb = tbc.Callback or function() end
			local frame = create("Frame", {
				Size = UDim2.new(1, 0, 0, 42),
				BackgroundColor3 = C.ItemBG,
				BackgroundTransparency = 0.35,
				LayoutOrder = nextOrder(),
				Parent = getContainer(),
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 8) }),
				create("UIStroke", { Color = C.Stroke, Thickness = 1, Transparency = 0.65 }),
			})
			create("TextLabel", {
				Position = UDim2.fromOffset(12, 0),
				Size = UDim2.new(0.45, -12, 1, 0),
				BackgroundTransparency = 1,
				Text = name,
				TextColor3 = C.TextMain,
				TextSize = 13,
				Font = Enum.Font.Gotham,
				TextXAlignment = Enum.TextXAlignment.Left,
				Parent = frame,
			})
			local tb = create("TextBox", {
				Position = UDim2.new(1, -12, 0.5, 0),
				AnchorPoint = Vector2.new(1, 0.5),
				Size = UDim2.new(0.5, -12, 0, 26),
				BackgroundColor3 = C.PillBG,
				BackgroundTransparency = 0.20,
				Text = tbc.Default or "",
				PlaceholderText = tbc.PlaceholderText or "...",
				PlaceholderColor3 = C.TextSub,
				TextColor3 = C.TextMain,
				TextSize = 12,
				Font = Enum.Font.Gotham,
				ClearTextOnFocus = false,
				Parent = frame,
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 6) }),
			})
			tb.FocusLost:Connect(function() task.spawn(cb, tb.Text) end)
			return { Frame = frame, Box = tb }
		end

		function TabObj:AddKeyBind(kbc)
			kbc = kbc or {}
			local name = kbc.Name or "KeyBind"
			local cur = kbc.Default or Enum.KeyCode.RightShift
			local cb = kbc.Callback or function() end
			local frame = create("Frame", {
				Size = UDim2.new(1, 0, 0, 38),
				BackgroundColor3 = C.ItemBG,
				BackgroundTransparency = 0.35,
				LayoutOrder = nextOrder(),
				Parent = getContainer(),
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 8) }),
				create("UIStroke", { Color = C.Stroke, Thickness = 1, Transparency = 0.65 }),
			})
			create("TextLabel", {
				Position = UDim2.fromOffset(12, 0),
				Size = UDim2.new(0.6, -12, 1, 0),
				BackgroundTransparency = 1,
				Text = name,
				TextColor3 = C.TextMain,
				TextSize = 13,
				Font = Enum.Font.Gotham,
				TextXAlignment = Enum.TextXAlignment.Left,
				Parent = frame,
			})
			local btn = create("TextButton", {
				Position = UDim2.new(1, -12, 0.5, 0),
				AnchorPoint = Vector2.new(1, 0.5),
				Size = UDim2.fromOffset(80, 24),
				BackgroundColor3 = C.PillBG,
				BackgroundTransparency = 0.20,
				Text = cur.Name or tostring(cur),
				TextColor3 = C.TextMain,
				TextSize = 11,
				Font = Enum.Font.Gotham,
				Parent = frame,
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 5) }),
			})
			local listening = false
			btn.Activated:Connect(function()
				listening = true
				btn.Text = "..."
			end)
			UserInputService.InputBegan:Connect(function(inp, gp)
				if listening and inp.UserInputType == Enum.UserInputType.Keyboard then
					listening = false
					cur = inp.KeyCode
					btn.Text = cur.Name
				elseif not gp and inp.KeyCode == cur then
					task.spawn(cb)
				end
			end)
			return { Frame = frame }
		end

		function TabObj:AddDiscordInvite(dcfg)
			dcfg = dcfg or {}
			local name = dcfg.Name or dcfg.Title or "Discord"
			local desc = dcfg.Description or dcfg.Desc or "Join our Discord server"
			local inv = dcfg.Invite or dcfg.Link or ""
			local logo = resolveIcon(dcfg.Logo or "")
			local frame = create("Frame", {
				Size = UDim2.new(1, 0, 0, 62),
				BackgroundColor3 = C.ItemBG,
				BackgroundTransparency = 0.35,
				LayoutOrder = nextOrder(),
				Parent = getContainer(),
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 8) }),
				create("UIStroke", { Color = C.Stroke, Thickness = 1, Transparency = 0.65 }),
			})
			if logo ~= "" then
				create("ImageLabel", {
					Position = UDim2.fromOffset(12, 11),
					Size = UDim2.fromOffset(40, 40),
					BackgroundTransparency = 1,
					Image = logo,
					Parent = frame,
				}, { create("UICorner", { CornerRadius = UDim.new(0, 8) }) })
			end
			local xOff = (logo ~= "") and 62 or 12
			create("TextLabel", {
				Position = UDim2.fromOffset(xOff, 11),
				Size = UDim2.new(1, -(xOff + 86), 0, 18),
				BackgroundTransparency = 1,
				Text = name,
				TextColor3 = C.TextMain,
				TextSize = 13,
				Font = Enum.Font.GothamBold,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				Parent = frame,
			})
			create("TextLabel", {
				Position = UDim2.fromOffset(xOff, 31),
				Size = UDim2.new(1, -(xOff + 86), 0, 18),
				BackgroundTransparency = 1,
				Text = desc,
				TextColor3 = C.TextSub,
				TextSize = 11,
				Font = Enum.Font.Gotham,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				Parent = frame,
			})
			local joinBtn = create("TextButton", {
				Position = UDim2.new(1, -12, 0.5, 0),
				AnchorPoint = Vector2.new(1, 0.5),
				Size = UDim2.fromOffset(66, 28),
				BackgroundColor3 = C.XmasGreen,
				Text = "Join",
				TextColor3 = C.TextMain,
				TextSize = 12,
				Font = Enum.Font.GothamBold,
				Parent = frame,
			}, { create("UICorner", { CornerRadius = UDim.new(0, 6) }) })
			joinBtn.Activated:Connect(function()
				if setclipboard and inv ~= "" then
					pcall(setclipboard, tostring(inv))
					joinBtn.Text = "Copied!"
					task.delay(1.5, function() if joinBtn.Parent then joinBtn.Text = "Join" end end)
				end
			end)
			return { Frame = frame }
		end

		function TabObj:GetNoSelfCall(mname)
			local fn = self[mname]
			return function(...)
				return fn(self, ...)
			end
		end

		return TabObj
	end

	return WindowObj
end

return RedzLib
