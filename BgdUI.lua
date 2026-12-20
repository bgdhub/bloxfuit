local _0xF764 = game:GetService("Players")
local _0x3612 = game:GetService("TweenService")
local _0x9709 = game:GetService("UserInputService")
local _0xA21A = game:GetService("RunService")
local _0x2F76 = game:GetService("CoreGui")
local _0x6679 = _0xF764.LocalPlayerlocal _0x7DA2 = {
Bg = Color3.fromRGB(14, 13, 20),
_0xF7D8 = Color3.fromRGB(17, 16, 24),
Card = Color3.fromRGB(24, 22, 33),
Card2 = Color3.fromRGB(31, 28, 43),
Stroke = Color3.fromRGB(46, 41, 66),
Text = Color3.fromRGB(240, 238, 250),
_0xC725 = Color3.fromRGB(150, 145, 172),
Accent = Color3.fromRGB(150, 85, 245),
Accent2 = Color3.fromRGB(104, 58, 205),
Good = Color3.fromRGB(90, 220, 150),
Bad = Color3.fromRGB(255, 95, 110),
Warn = Color3.fromRGB(255, 190, 80),
}
local _0x1100 = TweenInfo.new(0.55, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local _0xBF63 = TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local _0x7FB5 = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local function _0xA229(_0xD222, info, props)
local _0xD2D9 = _0x3612:Create(_0xD222, info, props)
_0xD2D9:Play()
return _0xD2D9
end
local function _0xEC9E(class, props, _0xB03B)
local _0xC228 = Instance.new(class)
for k, _0x5FA1 in pairs(props or {}) do
_0xC228[k] = _0x5FA1
end
if _0xB03B then
_0xC228.Parent = _0xB03B
end
return _0xC228
end
local function _0x7482(_0x4B50, r)
return _0xEC9E("UICorner", { CornerRadius = UDim.new(0, r) }, _0x4B50)
end
local function _0x3F31(_0x4B50, _0xA1FF, th, _0x458E)
return _0xEC9E("UIStroke", {
Color = _0xA1FF or _0x7DA2.Stroke,
Thickness = th or 1,
Transparency = _0x458E or 0,
ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
}, _0x4B50)
end
local function _0xFE10(_0x4B50, l, _0xD2D9, r, _0x2CF4)
return _0xEC9E("UIPadding", {
PaddingLeft = UDim.new(0, l or 0),
PaddingTop = UDim.new(0, _0xD2D9 or 0),
PaddingRight = UDim.new(0, r or 0),
PaddingBottom = UDim.new(0, _0x2CF4 or 0),
}, _0x4B50)
end
local function _0x7795(_0xB03B, props)
local _0xB4FC = {
BackgroundTransparency = 1,
Font = Enum.Font.GothamMedium,
TextColor3 = _0x7DA2.Text,
TextSize = 13,
TextXAlignment = Enum.TextXAlignment.Left,
Text ="",
}
for k, _0x5FA1 in pairs(props or {}) do
_0xB4FC[k] = _0x5FA1
end
return _0xEC9E("TextLabel", _0xB4FC, _0xB03B)
end
local function _0x11C5(_0x4B50, a, _0x2CF4, rot)
return _0xEC9E("UIGradient", {
Color = ColorSequence.new(a, _0x2CF4),
Rotation = rot or 0,
}, _0x4B50)
end
local function _0x4E30(fn, ...)
if type(fn) ~="function"then
return
end
local _0x897A, _0x46FE = pcall(fn, ...)
if not _0x897A then
warn("[NoxUI] callback error:", _0x46FE)
end
end
local function _0x71FA(fn, ...)
local _0x1E9B = { ... }
task.spawn(function()
_0x4E30(fn, unpack(_0x1E9B))
end)
end
local function _0x21A6(gui)
local _0xB03B = _0x2F76
pcall(function()
if gethui then
_0xB03B = gethui()
elseif syn and syn.protect_gui then
syn.protect_gui(gui)
end
end)
gui.Parent = _0xB03B
endlocal _0xBCF7 = {}
_0xBCF7.Options = {}
_0xBCF7.Version ="1.0"if getgenv and getgenv().NoxUIInstance then
pcall(function()
getgenv().NoxUIInstance:Destroy()
end)
end
local _0x9F29 = _0xEC9E("ScreenGui", {
Name ="BgdGUI",
ResetOnSpawn = false,
ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
IgnoreGuiInset = true,
DisplayOrder = 999,
})
_0x21A6(_0x9F29)
if getgenv then
getgenv().NoxUIInstance = _0x9F29
endlocal _0x2380 = _0xEC9E("Frame", {
Name ="Notis",
BackgroundTransparency = 1,
AnchorPoint = Vector2.new(1, 1),
Position = UDim2.new(1, -18, 1, -18),
Size = UDim2.new(0, 300, 1, -36),
ZIndex = 50,
}, _0x9F29)
_0xEC9E("UIListLayout", {
SortOrder = Enum.SortOrder.LayoutOrder,
VerticalAlignment = Enum.VerticalAlignment.Bottom,
Padding = UDim.new(0, 8),
}, _0x2380)
function _0xBCF7.CreateNoti(_0xC228)
_0xC228 = _0xC228 or {}
local _0xE152 = _0xEC9E("Frame", {
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 0, 0),
ClipsDescendants = false,
}, _0x2380)
local _0xFEC8 = _0xEC9E("Frame", {
BackgroundColor3 = _0x7DA2.Card,
Size = UDim2.new(1, 0, 1, 0),
Position = UDim2.new(1.2, 0, 0, 0),
BorderSizePixel = 0,
}, _0xE152)
_0x7482(_0xFEC8, 12)
_0x3F31(_0xFEC8, _0x7DA2.Accent, 1, 0.55)
local _0xA4B7 = _0xEC9E("Frame", {
BackgroundColor3 = _0x7DA2.Accent,
Size = UDim2.new(0, 3, 1, -20),
Position = UDim2.new(0, 10, 0, 10),
BorderSizePixel = 0,
}, _0xFEC8)
_0x7482(_0xA4B7, 2)
_0x7795(_0xFEC8, {
Text = tostring(_0xC228.Title or"Bgd Hub"),
Font = Enum.Font.GothamBold,
TextSize = 13,
Position = UDim2.new(0, 24, 0, 9),
Size = UDim2.new(1, -34, 0, 16),
})
local _0xF4C7 = _0x7795(_0xFEC8, {
Text = tostring(_0xC228.Desc or _0xC228.Content or""),
TextColor3 = _0x7DA2.Sub,
TextSize = 12,
TextWrapped = true,
TextYAlignment = Enum.TextYAlignment.Top,
Position = UDim2.new(0, 24, 0, 27),
Size = UDim2.new(1, -34, 1, -34),
})
local _0x3607 = math.max(1, math.ceil(#_0xF4C7.Text / 44))
local _0x3D54 = 40 + _0x3607 * 14
_0xA229(_0xE152, _0x1100, { Size = UDim2.new(1, 0, 0, _0x3D54) })
_0xA229(_0xFEC8, _0x1100, { Position = UDim2.new(0, 0, 0, 0) })
local _0xD2D9 = tonumber(_0xC228.ShowTime) or 4
task.delay(_0xD2D9, function()
_0xA229(_0xFEC8, _0xBF63, { Position = UDim2.new(1.2, 0, 0, 0) })
task.wait(0.25)
_0xA229(_0xE152, _0xBF63, { Size = UDim2.new(1, 0, 0, 0) })
task.wait(0.3)
_0xE152:Destroy()
end)
endlocal function _0x400A(sec)
if sec < 0 then
sec = 0
end
local _0xB4FC = math.floor(sec / 86400)
local _0x3D54 = math.floor(sec % 86400 / 3600)
local _0x806B = math.floor(sec % 3600 / 60)
local _0x84E9 = math.floor(sec % 60)
if _0xB4FC > 0 then
return string.format("%dd %02dh %02dm %02ds", _0xB4FC, _0x3D54, _0x806B, _0x84E9)
end
return string.format("%02dh %02dm %02ds", _0x3D54, _0x806B, _0x84E9)
end
local function _0x7898(ts)
if not ts or ts <= 0 then
return"Vinh vien"end
return os.date("!%d/%m/%Y %H:%M UTC", ts)
endlocal _0xC1D3 = {
{"GENERAL", {"Dashboard","Status And Server","LocalPlayer","Shop","Setting"} },
{"FARM", {"Setting Farm","Hold and Select Skill","Farming","Stack Farming","Farming Other"} },
{"EVENTS", {"Sea Event","Volcano Event","Fruit and Raid, Dungeon","Upgrade Race","Get and Upgrade Items"} },
{"TOOLS", {"ESP","PVP","Tab Webhook"} },
}
local _0xFA04 = {
["Dashboard"] ="⌂", ["Status And Server"] ="◉", ["LocalPlayer"] ="☺", ["Shop"] ="✦", ["Setting"] ="⚙",
["Setting Farm"] ="⚒", ["Hold and Select Skill"] ="✧", ["Farming"] ="✿", ["Stack Farming"] ="☰",
["Farming Other"] ="❖", ["Sea Event"] ="⚓", ["Volcano Event"] ="▲", ["Fruit and Raid, Dungeon"] ="⚔",
["Upgrade Race"] ="↟", ["Get and Upgrade Items"] ="✚", ["ESP"] ="◎", ["PVP"] ="✖", ["Tab Webhook"] ="✉",
}
local function _0x7A6E(name)
for _, g in ipairs(_0xC1D3) do
for _, _0xCF9B in ipairs(g[2]) do
if _0xCF9B == name then
return g[1]
end
end
end
return"OTHER"end
function _0xBCF7.CreateMain(cfg)
cfg = cfg or {}
local _0x15F4 = {}
local _0x38CB = tostring(cfg.Title or"Bgd Hub")
local _0xC725 = tostring(cfg.Desc or"")
_0xC725 = _0xC725:gsub("^%s*%-%s*",""):gsub("%s*%(NoKey%)%s*$","")
local _0xEFAD, _0xD81B = 860, 520
local _0x19A4 = Enum.KeyCode.RightControllocal _0xD300 = _0xEC9E("Frame", {
Name ="Root",
BackgroundTransparency = 1,
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.5, 0, 0.5, 0),
Size = UDim2.new(0, _0xEFAD, 0, _0xD81B),
}, _0x9F29)
local _0x5D47 = _0xEC9E("UIScale", { _0x5D47 = 0.6 }, _0xD300)
local function _0x9AB3()
local _0x403E = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
return math.clamp(math.min((_0x403E.X - 40) / _0xEFAD, (_0x403E.Y - 40) / _0xD81B), 0.5, 1)
end
local _0xD57D = _0xEC9E("CanvasGroup", {
Name ="Window",
BackgroundColor3 = _0x7DA2.Bg,
Size = UDim2.new(1, 0, 1, 0),
GroupTransparency = 1,
BorderSizePixel = 0,
}, _0xD300)
_0x7482(_0xD57D, 16)
_0x3F31(_0xD57D, _0x7DA2.Stroke, 1, 0.1)local _0xF7D8 = _0xEC9E("Frame", {
BackgroundColor3 = _0x7DA2.Side,
Size = UDim2.new(0, 208, 1, 0),
BorderSizePixel = 0,
}, _0xD57D)
_0xEC9E("Frame", {
BackgroundColor3 = _0x7DA2.Stroke,
Size = UDim2.new(0, 1, 1, 0),
Position = UDim2.new(1, -1, 0, 0),
BorderSizePixel = 0,
}, _0xF7D8)
local _0x3426 = _0xEC9E("Frame", {
BackgroundColor3 = _0x7DA2.Accent,
Size = UDim2.new(0, 38, 0, 38),
Position = UDim2.new(0, 18, 0, 16),
BorderSizePixel = 0,
}, _0xF7D8)
_0x7482(_0x3426, 19)
_0x11C5(_0x3426, Color3.fromRGB(190, 120, 255), Color3.fromRGB(88, 50, 190), 45)
_0x7795(_0x3426, {
Text ="N",
Font = Enum.Font.GothamBlack,
TextSize = 21,
TextXAlignment = Enum.TextXAlignment.Center,
Size = UDim2.new(1, 0, 1, 0),
})
local _0x7441 = _0x3F31(_0x3426, _0x7DA2.Accent, 2, 0.4)
_0x7795(_0xF7D8, {
Text = _0x38CB:upper(),
Font = Enum.Font.GothamBlack,
TextSize = 17,
Position = UDim2.new(0, 64, 0, 16),
Size = UDim2.new(1, -72, 0, 20),
})
_0x7795(_0xF7D8, {
Text = _0xC725,
TextColor3 = _0x7DA2.Sub,
TextSize = 12,
Position = UDim2.new(0, 64, 0, 36),
Size = UDim2.new(1, -72, 0, 16),
})local _0x8B7B = _0xEC9E("Frame", {
BackgroundColor3 = _0x7DA2.Card,
Position = UDim2.new(0, 12, 0, 68),
Size = UDim2.new(1, -24, 0, 34),
BorderSizePixel = 0,
}, _0xF7D8)
_0x7482(_0x8B7B, 9)
_0x3F31(_0x8B7B, _0x7DA2.Stroke, 1, 0.2)
_0x7795(_0x8B7B, {
Text ="⌕",
TextSize = 16,
TextColor3 = _0x7DA2.Sub,
Position = UDim2.new(0, 10, 0, 0),
Size = UDim2.new(0, 18, 1, 0),
})
local _0x83D8 = _0xEC9E("TextBox", {
BackgroundTransparency = 1,
Font = Enum.Font.GothamMedium,
PlaceholderText ="Search tabs...",
PlaceholderColor3 = _0x7DA2.Sub,
Text ="",
TextColor3 = _0x7DA2.Text,
TextSize = 13,
TextXAlignment = Enum.TextXAlignment.Left,
ClearTextOnFocus = false,
Position = UDim2.new(0, 32, 0, 0),
Size = UDim2.new(1, -40, 1, 0),
}, _0x8B7B)
local _0x5657 = _0xEC9E("ScrollingFrame", {
BackgroundTransparency = 1,
Position = UDim2.new(0, 0, 0, 112),
Size = UDim2.new(1, 0, 1, -158),
ScrollBarThickness = 2,
ScrollBarImageColor3 = _0x7DA2.Accent,
BorderSizePixel = 0,
CanvasSize = UDim2.new(),
AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, _0xF7D8)
_0xFE10(_0x5657, 10, 0, 10, 8)
local _0xEB0E = _0xEC9E("Frame", {
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
ZIndex = 2,
}, _0x5657)
_0xEC9E("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 3) }, _0xEB0E)local _0x4C35 = _0xEC9E("Frame", {
Name ="Blob",
BackgroundColor3 = _0x7DA2.Accent2,
Size = UDim2.new(1, 0, 0, 38),
Position = UDim2.new(0, 0, 0, 0),
BackgroundTransparency = 0.25,
BorderSizePixel = 0,
ZIndex = 1,
Visible = false,
}, _0x5657)
_0x7482(_0x4C35, 10)
_0x11C5(_0x4C35, Color3.fromRGB(140, 80, 235), Color3.fromRGB(72, 42, 150), 0)
_0x3F31(_0x4C35, _0x7DA2.Accent, 1, 0.5)local _0xE61B = _0xEC9E("Frame", {
BackgroundTransparency = 1,
AnchorPoint = Vector2.new(0, 1),
Position = UDim2.new(0, 0, 1, 0),
Size = UDim2.new(1, 0, 0, 44),
}, _0xF7D8)
_0xEC9E("Frame", {
BackgroundColor3 = _0x7DA2.Stroke,
Size = UDim2.new(1, -24, 0, 1),
Position = UDim2.new(0, 12, 0, 0),
BorderSizePixel = 0,
}, _0xE61B)
local _0x71D1 = _0xEC9E("Frame", {
BackgroundColor3 = _0x7DA2.Card2,
Position = UDim2.new(0, 14, 0, 9),
Size = UDim2.new(0, 28, 0, 28),
BorderSizePixel = 0,
}, _0xE61B)
_0x7482(_0x71D1, 14)
_0x7795(_0x71D1, {
Text = string.upper(string.sub(_0x6679 and _0x6679.Name or"N", 1, 1)),
Font = Enum.Font.GothamBold,
TextXAlignment = Enum.TextXAlignment.Center,
Size = UDim2.new(1, 0, 1, 0),
})
_0x7795(_0xE61B, {
Text = _0x6679 and _0x6679.Name or"Player",
TextSize = 12,
Position = UDim2.new(0, 50, 0, 7),
Size = UDim2.new(1, -60, 0, 16),
})
local _0x29D7 = _0x7795(_0xE61B, {
Text ="Preview mode",
TextSize = 11,
TextColor3 = _0x7DA2.Sub,
Position = UDim2.new(0, 50, 0, 22),
Size = UDim2.new(1, -60, 0, 14),
})local _0x5BE5 = _0xEC9E("Frame", {
BackgroundTransparency = 1,
Position = UDim2.new(0, 208, 0, 0),
Size = UDim2.new(1, -208, 1, 0),
}, _0xD57D)
local _0x234B = _0xEC9E("Frame", {
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 0, 40),
}, _0x5BE5)
local _0xE5C4 = _0x7795(_0x234B, {
Text ="",
RichText = true,
TextSize = 12,
Position = UDim2.new(0, 26, 0, 0),
Size = UDim2.new(0.5, 0, 1, 0),
})
local _0xDA87 = _0xEC9E("TextButton", {
BackgroundTransparency = 1,
Text ="✕",
Font = Enum.Font.GothamMedium,
TextSize = 14,
TextColor3 = _0x7DA2.Sub,
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, -16, 0.5, 0),
Size = UDim2.new(0, 26, 0, 26),
AutoButtonColor = false,
}, _0x234B)
local _0x9ECA = _0xEC9E("TextButton", {
BackgroundTransparency = 1,
Text ="—",
Font = Enum.Font.GothamMedium,
TextSize = 14,
TextColor3 = _0x7DA2.Sub,
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, -44, 0.5, 0),
Size = UDim2.new(0, 26, 0, 26),
AutoButtonColor = false,
}, _0x234B)
local _0x0B1F = _0xEC9E("TextButton", {
BackgroundTransparency = 1,
Text ="Key Loader ↗",
Font = Enum.Font.GothamMedium,
TextSize = 12,
TextColor3 = Color3.fromRGB(190, 150, 255),
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, -78, 0.5, 0),
Size = UDim2.new(0, 92, 0, 26),
AutoButtonColor = false,
}, _0x234B)
for _, _0x2CF4 in ipairs({ _0xDA87, _0x9ECA }) do
_0x2CF4.MouseEnter:Connect(function()
_0xA229(_0x2CF4, _0x7FB5, { TextColor3 = _0x7DA2.Text })
end)
_0x2CF4.MouseLeave:Connect(function()
_0xA229(_0x2CF4, _0x7FB5, { TextColor3 = _0x7DA2.Sub })
end)
endlocal _0x7A53 = _0xEC9E("Frame", {
BackgroundColor3 = Color3.fromRGB(34, 20, 62),
Position = UDim2.new(0, 24, 0, 46),
Size = UDim2.new(1, -48, 0, 104),
ClipsDescendants = true,
BorderSizePixel = 0,
}, _0x5BE5)
_0x7482(_0x7A53, 14)
_0x3F31(_0x7A53, _0x7DA2.Accent, 1, 0.45)
local _0xBFFE = _0x11C5(_0x7A53, Color3.fromRGB(58, 30, 104), Color3.fromRGB(21, 13, 40), 20)local _0x597E = {}
for i = 1, 22 do
local _0x84E9 = _0xEC9E("Frame", {
BackgroundColor3 = Color3.new(1, 1, 1),
Size = UDim2.new(0, i % 4 == 0 and 3 or 2, 0, i % 4 == 0 and 3 or 2),
Position = UDim2.new(math.random(), 0, math.random() * 0.6, 0),
BackgroundTransparency = 0.5,
BorderSizePixel = 0,
ZIndex = 2,
}, _0x7A53)
_0x7482(_0x84E9, 2)
_0x597E[i] = { f = _0x84E9, _0x4B50 = math.random() * 6.28, sp = 0.8 + math.random() * 1.6 }
endlocal _0xC373 = _0xEC9E("Frame", {
BackgroundColor3 = Color3.fromRGB(190, 150, 255),
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.78, 0, 0.3, 0),
Size = UDim2.new(0, 64, 0, 64),
BackgroundTransparency = 0.8,
BorderSizePixel = 0,
ZIndex = 2,
}, _0x7A53)
_0x7482(_0xC373, 32)
local _0x9966 = _0xEC9E("Frame", {
BackgroundColor3 = Color3.fromRGB(246, 232, 255),
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.5, 0, 0.5, 0),
Size = UDim2.new(0, 34, 0, 34),
BorderSizePixel = 0,
ZIndex = 3,
}, _0xC373)
_0x7482(_0x9966, 17)local _0x8152 = {}
local _0x588C = {
{ _0xA1FF = Color3.fromRGB(70, 38, 128), _0xB766 = 0.62, size = 74, _0xCF9B = 7, _0x458E = 0.15 },
{ _0xA1FF = Color3.fromRGB(44, 24, 84), _0xB766 = 0.78, size = 62, _0xCF9B = 9, _0x458E = 0.05 },
{ _0xA1FF = Color3.fromRGB(24, 14, 46), _0xB766 = 0.94, size = 52, _0xCF9B = 11, _0x458E = 0 },
}
for li, lc in ipairs(_0x588C) do
local _0x0B4F = _0xEC9E("Frame", {
BackgroundTransparency = 1,
Size = UDim2.new(1.3, 0, 1, 0),
Position = UDim2.new(-0.15, 0, 0, 0),
ZIndex = 3 + li,
}, _0x7A53)
for i = 1, lc.n do
local _0x775F = lc.size * (0.7 + ((i * 37 + li * 11) % 10) / 16)
local _0x8CA5 = _0xEC9E("Frame", {
BackgroundColor3 = lc.col,
BackgroundTransparency = lc.tr,
AnchorPoint = Vector2.new(0.5, 0.5),
Rotation = 45,
Size = UDim2.new(0, _0x775F, 0, _0x775F),
Position = UDim2.new((i - 0.5) / lc.n, 0, lc.y, 0),
BorderSizePixel = 0,
ZIndex = 3 + li,
}, _0x0B4F)
end
_0x8152[li] = { f = _0x0B4F, amp = 5 + li * 4, sp = 0.25 + li * 0.1 }
end
_0x7795(_0x7A53, {
Text = _0x38CB:upper() .."  /  GENERAL",
RichText = false,
Font = Enum.Font.GothamBold,
TextSize = 11,
TextColor3 = Color3.fromRGB(225, 215, 250),
Position = UDim2.new(0, 20, 0, 22),
Size = UDim2.new(0.6, 0, 0, 14),
ZIndex = 12,
})
local _0xED25 = _0x7A53:FindFirstChildWhichIsA("TextLabel", false)
local _0x86E2 = _0x7795(_0x7A53, {
Text ="Dashboard",
Font = Enum.Font.GothamBlack,
TextSize = 28,
Position = UDim2.new(0, 20, 0, 38),
Size = UDim2.new(0.6, 0, 0, 36),
ZIndex = 12,
})
local _0xDD8A = nil
for _, ch in ipairs(_0x7A53:GetChildren()) do
if ch:IsA("TextLabel") and ch ~= _0x86E2 and ch.TextSize == 11 then
_0xDD8A = ch
end
endlocal _0x9AA2 = _0xEC9E("TextButton", {
BackgroundColor3 = Color3.fromRGB(22, 16, 38),
BackgroundTransparency = 0.1,
AnchorPoint = Vector2.new(1, 0),
Position = UDim2.new(1, -18, 0, 18),
Size = UDim2.new(0, 160, 0, 36),
Text ="",
AutoButtonColor = false,
ZIndex = 20,
Visible = false,
}, _0x7A53)
_0x7482(_0x9AA2, 9)
_0x3F31(_0x9AA2, Color3.fromRGB(200, 170, 255), 1, 0.35)
local _0x4BE1 = _0x7795(_0x9AA2, {
Text ="All sections",
Font = Enum.Font.GothamBold,
TextSize = 12,
Position = UDim2.new(0, 12, 0, 0),
Size = UDim2.new(1, -34, 1, 0),
ZIndex = 21,
TextTruncate = Enum.TextTruncate.AtEnd,
})
local _0x1A09 = _0x7795(_0x9AA2, {
Text ="⌄",
TextSize = 16,
TextXAlignment = Enum.TextXAlignment.Center,
Position = UDim2.new(1, -26, 0, -2),
Size = UDim2.new(0, 20, 1, 0),
ZIndex = 21,
})local _0x9D8E = _0xEC9E("Frame", {
BackgroundTransparency = 1,
Position = UDim2.new(0, 0, 0, 160),
Size = UDim2.new(1, 0, 1, -200),
ClipsDescendants = true,
}, _0x5BE5)
local _0x6842 = _0xEC9E("Frame", {
BackgroundTransparency = 1,
AnchorPoint = Vector2.new(0, 1),
Position = UDim2.new(0, 0, 1, 0),
Size = UDim2.new(1, 0, 0, 36),
}, _0x5BE5)
local _0xEEEB = _0xEC9E("Frame", {
BackgroundColor3 = _0x7DA2.Accent,
Position = UDim2.new(0, 26, 0.5, -3),
Size = UDim2.new(0, 6, 0, 6),
BorderSizePixel = 0,
}, _0x6842)
_0x7482(_0xEEEB, 3)
local _0x27B2 = _0x7795(_0x6842, {
Text ="Preview mode",
TextColor3 = _0x7DA2.Sub,
TextSize = 12,
Position = UDim2.new(0, 40, 0, 0),
Size = UDim2.new(0.5, 0, 1, 0),
})
local _0x7E00 = _0xEC9E("TextButton", {
BackgroundColor3 = _0x7DA2.Card,
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, -24, 0.5, 0),
Size = UDim2.new(0, 84, 0, 24),
Text ="Right Ctrl",
Font = Enum.Font.GothamMedium,
TextSize = 11,
TextColor3 = _0x7DA2.Sub,
AutoButtonColor = false,
}, _0x6842)
_0x7482(_0x7E00, 6)
_0x3F31(_0x7E00, _0x7DA2.Stroke, 1, 0.1)
_0x7795(_0x6842, {
Text ="Toggle menu",
TextColor3 = _0x7DA2.Sub,
TextSize = 12,
TextXAlignment = Enum.TextXAlignment.Right,
AnchorPoint = Vector2.new(1, 0),
Position = UDim2.new(1, -118, 0, 0),
Size = UDim2.new(0, 100, 1, 0),
})local _0xC547 = _0xEC9E("TextButton", {
BackgroundColor3 = _0x7DA2.Accent,
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0, 60, 0.5, 0),
Size = UDim2.new(0, 0, 0, 0),
Text ="N",
Font = Enum.Font.GothamBlack,
TextSize = 22,
TextColor3 = _0x7DA2.Text,
AutoButtonColor = false,
Visible = false,
ZIndex = 60,
}, _0x9F29)
_0x7482(_0xC547, 40)
_0x11C5(_0xC547, Color3.fromRGB(190, 120, 255), Color3.fromRGB(88, 50, 190), 45)
_0x3F31(_0xC547, Color3.fromRGB(210, 170, 255), 2, 0.3)local _0x1DE9 = false
local _0x21B7 = false
local function _0x6C88()
if _0x21B7 or _0x1DE9 then
return
end
_0x21B7 = true
_0x1DE9 = true
_0xC547.Visible = false
_0xD300.Visible = true
_0x5D47.Scale = _0x9AB3() * 0.6
_0xD57D.GroupTransparency = 1
_0xA229(_0xD57D, _0xBF63, { GroupTransparency = 0 })
local _0xD2D9 = _0xA229(_0x5D47, TweenInfo.new(0.6, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, 0, false, 0), { _0x5D47 = _0x9AB3() })
task.delay(0.35, function()
_0x21B7 = false
end)
end
local function _0x194A(toOrb)
if _0x21B7 or not _0x1DE9 then
return
end
_0x21B7 = true
_0x1DE9 = false
_0xA229(_0xD57D, _0xBF63, { GroupTransparency = 1 })
_0xA229(_0x5D47, TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.In), { _0x5D47 = 0.15 })
if toOrb then
_0xC547.Visible = true
_0xC547.Size = UDim2.new(0, 0, 0, 0)
task.delay(0.2, function()
_0xA229(_0xC547, _0x1100, { Size = UDim2.new(0, 56, 0, 56) })
end)
end
task.delay(0.34, function()
if not _0x1DE9 then
_0xD300.Visible = false
end
_0x21B7 = false
end)
end
local function _0xA931()
if _0x1DE9 then
_0x194A(true)
else
_0x6C88()
end
end
_0x15F4.Toggle = _0xA931
_0x15F4.Open = _0x6C88
_0x15F4.Close = _0x194A
_0x9ECA.MouseButton1Click:Connect(function()
_0x194A(true)
end)
_0xDA87.MouseButton1Click:Connect(function()
_0x194A(true)
_0xBCF7.CreateNoti({ _0x38CB ="Bgd Hub", Desc ="Menu da an. Nhan ".. _0x19A4.Name .." hoac bam vao vien N de mo lai.", ShowTime = 4 })
end)
_0xC547.MouseButton1Click:Connect(_0x6C88)
_0x7E00.MouseButton1Click:Connect(function()
_0xBCF7.CreateNoti({ _0x38CB ="Toggle menu", Desc ="Vao Setting > Toggle GUI de doi phim.", ShowTime = 3 })
end)do
local _0x17D5, _0xCA95, _0x3EAE
_0x234B.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
_0x17D5 = true
_0xCA95 = i.Position
_0x3EAE = _0xD300.Position
end
end)
_0x9709.InputChanged:Connect(function(i)
if _0x17D5 and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
local _0xB4FC = i.Position - _0xCA95
_0xD300.Position = UDim2.new(_0x3EAE.X.Scale, _0x3EAE.X.Offset + _0xB4FC.X, _0x3EAE.Y.Scale, _0x3EAE.Y.Offset + _0xB4FC.Y)
end
end)
_0x9709.InputEnded:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
_0x17D5 = false
end
end)local _0x0200, _0xE096, _0x4C40
_0xC547.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
_0x0200 = true
_0xE096 = i.Position
_0x4C40 = _0xC547.Position
end
end)
_0x9709.InputChanged:Connect(function(i)
if _0x0200 and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
local _0xB4FC = i.Position - _0xE096
if _0xB4FC.Magnitude > 4 then
_0xC547.Position = UDim2.new(_0x4C40.X.Scale, _0x4C40.X.Offset + _0xB4FC.X, _0x4C40.Y.Scale, _0x4C40.Y.Offset + _0xB4FC.Y)
end
end
end)
_0x9709.InputEnded:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
_0x0200 = false
end
end)
endlocal _0x7A80
local function _0xB279(k)
_0x19A4 = k
_0x7E00.Text = (k.Name:gsub("Control"," Ctrl"):gsub("([a-z])([A-Z])","%1 %2"))
end
_0xB279(_0x19A4)
_0x7A80 = _0x9709.InputBegan:Connect(function(i, gp)
if i.KeyCode == _0x19A4 and not _0x9709:GetFocusedTextBox() then
_0xA931()
end
end)
_0x15F4._setToggleKey = _0xB279local _0x63AB = tick()
local _0x9DED
_0x9DED = _0xA21A.RenderStepped:Connect(function()
if not _0x9F29.Parent then
_0x9DED:Disconnect()
return
end
if not _0x1DE9 then
return
end
local _0xD2D9 = tick() - _0x63AB
for _, _0x84E9 in ipairs(_0x597E) do
_0x84E9.f.BackgroundTransparency = 0.25 + 0.6 * (0.5 + 0.5 * math.sin(_0xD2D9 * _0x84E9.sp + _0x84E9.p))
end
_0xC373.BackgroundTransparency = 0.78 + 0.1 * math.sin(_0xD2D9 * 1.2)
_0xC373.Size = UDim2.new(0, 64 + 5 * math.sin(_0xD2D9 * 1.2), 0, 64 + 5 * math.sin(_0xD2D9 * 1.2))
_0xBFFE.Rotation = 20 + 14 * math.sin(_0xD2D9 * 0.35)
_0x7441.Transparency = 0.45 + 0.3 * math.sin(_0xD2D9 * 2)
for _, l in ipairs(_0x8152) do
l.f.Position = UDim2.new(-0.15, math.sin(_0xD2D9 * l.sp) * l.amp, 0, 0)
end
end)local _0x146D = {}
local _0xA083
local _0x233F = {}
local _0xF184 = 0
local function _0x2729(g)
for i, _0x5FA1 in ipairs(_0xC1D3) do
if _0x5FA1[1] == g then
return i
end
end
return #_0xC1D3 + 1
end
local _0xBF56 = 0
local function _0xB160(_0xD91F)
local _0x3323 = {}
for _, k in ipairs(_0xEB0E:GetChildren()) do
if k:IsA("GuiObject") and k.Visible then
table.insert(_0x3323, k)
end
end
table.sort(_0x3323, function(x, _0xB766)
return x.LayoutOrder < _0xB766.LayoutOrder
end)
local _0xB766 = 0
for _, k in ipairs(_0x3323) do
if k == _0xD91F then
return _0xB766
end
_0xB766 = _0xB766 + k.Size.Y.Offset + 3
end
return nil
end
local function _0xFF1D(_0xD91F, instant)
if not _0xD91F or not _0xD91F.Parent then
return
end
local _0x6FEA = _0xB160(_0xD91F)
if not _0x6FEA then
_0x4C35.Visible = false
return
end
_0x4C35.Visible = true
local _0x3D54 = _0xD91F.Size.Y.Offset
if instant then
_0xBF56 = _0xBF56 + 1
_0x4C35.Position = UDim2.new(0, 0, 0, _0x6FEA)
_0x4C35.Size = UDim2.new(1, 0, 0, _0x3D54)
return
end
_0xBF56 = _0xBF56 + 1
local _0x080A = _0xBF56
local _0x94BD = _0x4C35.Position.Y.Offset
local _0x94C7 = math.min(_0x94BD, _0x6FEA)
local _0x3D2B = math.max(_0x94BD, _0x6FEA) + _0x3D54_0xA229(_0x4C35, TweenInfo.new(0.17, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
Position = UDim2.new(0, 0, 0, _0x94C7),
Size = UDim2.new(1, 0, 0, _0x3D2B - _0x94C7),
})
task.delay(0.15, function()
if _0x080A ~= _0xBF56 then
return
end
_0xA229(_0x4C35, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
Position = UDim2.new(0, 0, 0, _0x6FEA),
Size = UDim2.new(1, 0, 0, _0x3D54),
})
end)
end
local function _0xB8A8(_0x8A96, which)
_0x8A96._filter = which
for _, _0x84E9 in ipairs(_0x8A96.sections) do
_0x84E9.card.Visible = (which == nil) or (_0x84E9.name == which)
end
_0x4BE1.Text = which or"All sections"end
local _0xE6F7
local function _0x27D7()
if _0xE6F7 then
local _0x806B = _0xE6F7
_0xE6F7 = nil
_0xA229(_0x806B, _0x7FB5, { Size = UDim2.new(0, 160, 0, 0), BackgroundTransparency = 1 })
_0xA229(_0x1A09, _0x7FB5, { Rotation = 0 })
task.delay(0.18, function()
_0x806B:Destroy()
end)
end
end
local function _0x2B2A(_0x8A96)
if _0xE6F7 then
_0x27D7()
return
end
local _0x62B2 = {"All sections"}
for _, _0x84E9 in ipairs(_0x8A96.sections) do
table.insert(_0x62B2, _0x84E9.name)
end
local _0x806B = _0xEC9E("ScrollingFrame", {
BackgroundColor3 = Color3.fromRGB(26, 20, 44),
AnchorPoint = Vector2.new(1, 0),
Position = UDim2.new(1, -18, 0, 58),
Size = UDim2.new(0, 160, 0, 0),
BorderSizePixel = 0,
ScrollBarThickness = 2,
CanvasSize = UDim2.new(),
AutomaticCanvasSize = Enum.AutomaticSize.Y,
ZIndex = 30,
}, _0x7A53)
_0x7482(_0x806B, 9)
_0x3F31(_0x806B, Color3.fromRGB(200, 170, 255), 1, 0.4)
_0xFE10(_0x806B, 4, 4, 4, 4)
_0xEC9E("UIListLayout", { Padding = UDim.new(0, 2) }, _0x806B)
for _, _0xCF9B in ipairs(_0x62B2) do
local _0x2CF4 = _0xEC9E("TextButton", {
BackgroundColor3 = Color3.fromRGB(60, 40, 110),
BackgroundTransparency = 1,
Size = UDim2.new(1, -2, 0, 28),
Text = _0xCF9B,
Font = Enum.Font.GothamMedium,
TextSize = 12,
TextColor3 = _0x7DA2.Text,
AutoButtonColor = false,
TextTruncate = Enum.TextTruncate.AtEnd,
ZIndex = 31,
}, _0x806B)
_0x7482(_0x2CF4, 6)
_0x2CF4.MouseEnter:Connect(function()
_0xA229(_0x2CF4, _0x7FB5, { BackgroundTransparency = 0.4 })
end)
_0x2CF4.MouseLeave:Connect(function()
_0xA229(_0x2CF4, _0x7FB5, { BackgroundTransparency = 1 })
end)
_0x2CF4.MouseButton1Click:Connect(function()
_0xB8A8(_0x8A96, _0xCF9B ~="All sections"and _0xCF9B or nil)
_0x27D7()
end)
end
_0xE6F7 = _0x806B
_0xA229(_0x806B, _0x1100, { Size = UDim2.new(0, 160, 0, math.min(#_0x62B2 * 30 + 8, 190)) })
_0xA229(_0x1A09, _0x7FB5, { Rotation = 180 })
end
_0x9AA2.MouseButton1Click:Connect(function()
if _0xA083 then
_0x2B2A(_0xA083)
end
end)
local function _0xA235(_0x8A96, instant)
if _0xA083 == _0x8A96 then
return
end
_0x27D7()
local _0x6683 = _0xA083
_0xA083 = _0x8A96
if _0x6683 then
_0x6683.scroll.Visible = false
_0x6683.btnLabelColor(false)
end
_0x8A96.btnLabelColor(true)
_0x8A96.scroll.Visible = true
_0x86E2.Text = _0x8A96.title
if _0xDD8A then
_0xDD8A.Text = _0x38CB:upper() .."  /  ".. _0x8A96.group
end
_0xE5C4.Text = string.format('<font color="#9b96b0">%s</font>   <font color="#5d5878">/</font>   <font color="#f0eefa"><b>%s</b></font>',
_0xC725 ~=""and _0xC725 or _0x38CB,
_0x8A96.name
)
_0x9AA2.Visible = #_0x8A96.sections > 1
_0xB8A8(_0x8A96, _0x8A96._filter)
if instant then
task.defer(function()
_0xA21A.RenderStepped:Wait()
_0xFF1D(_0x8A96.btn, true)
end)
else
_0xFF1D(_0x8A96.btn, false)
endif not instant then
local _0xD96C = 0
for _, _0x84E9 in ipairs(_0x8A96.sections) do
if _0x84E9.card.Visible then
_0xD96C = _0xD96C + 1
local _0xFEC8 = _0x84E9.inner
if _0xD96C <= 8 and _0xFEC8 then
local _0xA5AC = _0xFEC8:FindFirstChildOfClass("UIScale")
if _0xA5AC then
_0xA5AC.Scale = 0.93
end
_0xFEC8.BackgroundTransparency = 1
task.delay(0.045 * _0xD96C, function()
if _0xA5AC then
_0xA229(_0xA5AC, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { _0x5D47 = 1 })
end
_0xA229(_0xFEC8, _0xBF63, { BackgroundTransparency = 0 })
end)
end
end
end
end
end
local function _0x0F83()for _, _0x3D54 in pairs(_0x233F) do
_0x3D54:Destroy()
end
_0x233F = {}
local _0x1EE6 = {}
for _, _0x4B50 in ipairs(_0x146D) do
table.insert(_0x1EE6, _0x4B50)
end
table.sort(_0x1EE6, function(a, _0x2CF4)
local _0xCA0A, _0x70A6 = _0x2729(a.group), _0x2729(_0x2CF4.group)
if _0xCA0A ~= _0x70A6 then
return _0xCA0A < _0x70A6
endlocal function _0xD96C(_0x4B50)
for _, g in ipairs(_0xC1D3) do
for i, _0xCF9B in ipairs(g[2]) do
if _0xCF9B == _0x4B50.name then
return i
end
end
end
return 999 + _0x4B50.created
end
return _0xD96C(a) < _0xD96C(_0x2CF4)
end)
local _0x80DC = 0
local _0x4023
for _, _0x4B50 in ipairs(_0x1EE6) do
if _0x4B50.group ~= _0x4023 then
_0x4023 = _0x4B50.group
_0x80DC = _0x80DC + 1
local _0x3D54 = _0x7795(_0xEB0E, {
Text = _0x4B50.group,
Font = Enum.Font.GothamBold,
TextSize = 10,
TextColor3 = _0x7DA2.Sub,
Size = UDim2.new(1, 0, 0, 24),
LayoutOrder = _0x80DC,
})
_0xFE10(_0x3D54, 8, 8, 0, 0)
_0x233F[_0x4B50.group] = _0x3D54
end
_0x80DC = _0x80DC + 1
_0x4B50.btn.LayoutOrder = _0x80DC
end
if _0xA083 then
task.defer(function()
_0xFF1D(_0xA083.btn, true)
end)
end
end
local function _0xD9AD(_0x4F88)
_0x4F88 = _0x4F88:lower()
for _, _0x4B50 in ipairs(_0x146D) do
_0x4B50.btn.Visible = (_0x4F88 =="") or (_0x4B50.name:lower():find(_0x4F88, 1, true) ~= nil) or (_0x4B50.title:lower():find(_0x4F88, 1, true) ~= nil)
end
for g, _0x3D54 in pairs(_0x233F) do
local _0x8D3D = false
for _, _0x4B50 in ipairs(_0x146D) do
if _0x4B50.group == g and _0x4B50.btn.Visible then
_0x8D3D = true
end
end
_0x3D54.Visible = _0x8D3D
end
if _0xA083 then
task.defer(function()
_0xFF1D(_0xA083.btn, true)
end)
end
end
_0x83D8:GetPropertyChangedSignal("Text"):Connect(function()
_0xD9AD(_0x83D8.Text)
end)
function _0x15F4.CreatePage(_0xC228)
_0xC228 = _0xC228 or {}
local _0x8A96 = { sections = {}, name = tostring(_0xC228.Page_Name or"Page"), created = #_0x146D + 1 }
_0x8A96.title = tostring(_0xC228.Page_Title or _0x8A96.name)
_0x8A96.group = _0x7A6E(_0x8A96.name)
local _0xD91F = _0xEC9E("TextButton", {
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 0, 38),
Text ="",
AutoButtonColor = false,
ZIndex = 3,
}, _0xEB0E)
_0x7482(_0xD91F, 10)
local _0x9A91 = _0x7795(_0xD91F, {
Text = _0xFA04[_0x8A96.name] or"•",
TextSize = 15,
TextColor3 = _0x7DA2.Sub,
TextXAlignment = Enum.TextXAlignment.Center,
Position = UDim2.new(0, 10, 0, 0),
Size = UDim2.new(0, 22, 1, 0),
ZIndex = 4,
})
local _0xBBC1 = _0x7795(_0xD91F, {
Text = _0x8A96.name,
TextSize = 14,
TextColor3 = _0x7DA2.Sub,
Position = UDim2.new(0, 42, 0, 0),
Size = UDim2.new(1, -48, 1, 0),
ZIndex = 4,
TextTruncate = Enum.TextTruncate.AtEnd,
})
function _0x8A96.btnLabelColor(active)
_0xA229(_0xBBC1, _0x7FB5, { TextColor3 = active and _0x7DA2.Text or _0x7DA2.Sub })
_0xA229(_0x9A91, _0x7FB5, { TextColor3 = active and _0x7DA2.Text or _0x7DA2.Sub })
end
_0xD91F.MouseEnter:Connect(function()
if _0xA083 ~= _0x8A96 then
_0xA229(_0xBBC1, _0x7FB5, { TextColor3 = _0x7DA2.Text })
_0xA229(_0xD91F, _0x7FB5, { BackgroundTransparency = 0.88, BackgroundColor3 = _0x7DA2.Accent })
end
end)
_0xD91F.MouseLeave:Connect(function()
if _0xA083 ~= _0x8A96 then
_0xA229(_0xBBC1, _0x7FB5, { TextColor3 = _0x7DA2.Sub })
end
_0xA229(_0xD91F, _0x7FB5, { BackgroundTransparency = 1 })
end)
_0x8A96.btn = _0xD91F
local _0x9CC9 = _0xEC9E("ScrollingFrame", {
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 1, 0),
ScrollBarThickness = 3,
ScrollBarImageColor3 = _0x7DA2.Accent,
BorderSizePixel = 0,
CanvasSize = UDim2.new(),
AutomaticCanvasSize = Enum.AutomaticSize.Y,
Visible = false,
}, _0x9D8E)
_0xFE10(_0x9CC9, 24, 4, 24, 12)
_0xEC9E("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 14) }, _0x9CC9)
_0x8A96.scroll = _0x9CC9
_0xD91F.MouseButton1Click:Connect(function()
_0xA235(_0x8A96)
end)
table.insert(_0x146D, _0x8A96)
_0x0F83()
if not _0xA083 then
task.defer(function()
_0xA235(_0x8A96, true)
end)
end
function _0x8A96.CreateSection(name)
return _0xBCF7._section(_0x8A96, _0x9CC9, tostring(name or"Section"), #_0x8A96.sections + 1)
end
return _0x8A96
end
_0x15F4._showPage = function(name)
for _, _0x4B50 in ipairs(_0x146D) do
if _0x4B50.name == name then
_0xA235(_0x4B50)
return true
end
end
end
_0x0B1F.MouseButton1Click:Connect(function()
_0x15F4._showPage("Dashboard")
end)_0x83D8.Focused:Connect(function()
_0xA229(_0x8B7B, _0x7FB5, { BackgroundColor3 = _0x7DA2.Card2 })
end)
_0x83D8.FocusLost:Connect(function()
_0xA229(_0x8B7B, _0x7FB5, { BackgroundColor3 = _0x7DA2.Card })
end)
function _0x15F4.SetFooter(txt, _0xA1FF)
_0x27B2.Text = txt
_0xEEEB.BackgroundColor3 = _0xA1FF or _0x7DA2.Accent
end
function _0x15F4.SetSideFooter(txt)
_0x29D7.Text = txt
end
function _0x15F4.Destroy()
pcall(function()
_0x9F29:Destroy()
end)
end
_0xBCF7.Main = _0x15F4
_0xBCF7._setToggleKey = _0xB279
_0xBCF7._rebuildTabs = _0x0F83task.defer(function()
_0x6C88()
end)
_0xBCF7._installDashboard(_0x15F4)
return _0x15F4
endlocal function _0x9355(_0x9CC9, name, _0x1EE6)
local _0x4109 = _0xEC9E("Frame", {
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
LayoutOrder = _0x1EE6,
}, _0x9CC9)
local _0xFEC8 = _0xEC9E("Frame", {
BackgroundColor3 = _0x7DA2.Card,
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
BorderSizePixel = 0,
}, _0x4109)
_0xEC9E("UIScale", { _0x5D47 = 1 }, _0xFEC8)
_0x7482(_0xFEC8, 14)
_0x3F31(_0xFEC8, _0x7DA2.Stroke, 1, 0.25)
_0xFE10(_0xFEC8, 18, 12, 18, 12)
local _0xF517 = _0xEC9E("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 0) }, _0xFEC8)
local _0xE8B4 = _0x7795(_0xFEC8, {
Text = name:upper(),
Font = Enum.Font.GothamBold,
TextSize = 11,
TextColor3 = Color3.fromRGB(176, 140, 255),
Size = UDim2.new(1, 0, 0, 22),
LayoutOrder = 0,
})
return _0xFEC8, _0x4109
end
local function _0x03A0(_0xFEC8, _0x1EE6, height)
local _0xCB70 = _0xEC9E("Frame", {
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 0, height or 56),
LayoutOrder = _0x1EE6,
}, _0xFEC8)
_0xEC9E("Frame", {
Name ="Sep",
BackgroundColor3 = _0x7DA2.Stroke,
BackgroundTransparency = 0.45,
Size = UDim2.new(1, 0, 0, 1),
BorderSizePixel = 0,
}, _0xCB70)
return _0xCB70
end
local function _0x99A6(_0xCB70, title, _0xF4C7, rightPad)
rightPad = rightPad or 150
local _0x67DD = _0xF4C7 ~= nil and _0xF4C7 ~=""_0x7795(_0xCB70, {
Text = tostring(title),
Font = Enum.Font.GothamBold,
TextSize = 14,
Position = UDim2.new(0, 0, 0, _0x67DD and 11 or 0),
Size = UDim2.new(1, -rightPad, _0x67DD and 0 or 1, _0x67DD and 18 or 0),
TextTruncate = Enum.TextTruncate.AtEnd,
})
if _0x67DD then
_0x7795(_0xCB70, {
Text = tostring(_0xF4C7),
TextColor3 = _0x7DA2.Sub,
TextSize = 12,
Position = UDim2.new(0, 0, 0, 29),
Size = UDim2.new(1, -rightPad, 0, 16),
TextTruncate = Enum.TextTruncate.AtEnd,
})
end
end
local function _0xA27B(title, typ, _0xD222)
if title then
_0xBCF7.Options[tostring(title)] = { type = typ, FunctionCreate = _0xD222, _0x38CB = title }
end
endlocal function _0x6D59(_0xD222, a, _0x2CF4)
if a == _0xD222 then
return _0x2CF4
end
return a
end
function _0xBCF7._section(_0x8A96, _0x9CC9, name, _0x1EE6)
local _0x89A8 = {}
local _0xFEC8, _0x4109 = _0x9355(_0x9CC9, name, _0x1EE6)
local _0xCF9B = 0
table.insert(_0x8A96.sections, { name = name, _0xFEC8 = _0x4109, inner = _0xFEC8 })
local function _0xEC57()
_0xCF9B = _0xCF9B + 1
return _0xCF9B
endfunction _0x89A8.CreateToggle(_0xC228, cb)
_0xC228 = _0xC228 or {}
local _0xD222 = {}
local _0xFAF0 = _0xC228.Default and true or false
local _0xCB70 = _0x03A0(_0xFEC8, _0xEC57(), (_0xC228.Desc and _0xC228.Desc ~="") and 58 or 50)
_0x99A6(_0xCB70, _0xC228.Title, _0xC228.Desc, 70)
local _0xCF99 = _0xEC9E("TextButton", {
BackgroundColor3 = _0xFAF0 and _0x7DA2.Accent or Color3.fromRGB(58, 55, 74),
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, 0, 0.5, 0),
Size = UDim2.new(0, 44, 0, 24),
Text ="",
AutoButtonColor = false,
}, _0xCB70)
_0x7482(_0xCF99, 12)
local _0xD048 = _0xEC9E("Frame", {
BackgroundColor3 = Color3.new(1, 1, 1),
Position = _0xFAF0 and UDim2.new(1, -21, 0.5, -9) or UDim2.new(0, 3, 0.5, -9),
Size = UDim2.new(0, 18, 0, 18),
BorderSizePixel = 0,
}, _0xCF99)
_0x7482(_0xD048, 9)
local function _0x2CCD(animate)
local _0xA1FF = _0xFAF0 and _0x7DA2.Accent or Color3.fromRGB(58, 55, 74)
local _0xADA5 = _0xFAF0 and UDim2.new(1, -21, 0.5, -9) or UDim2.new(0, 3, 0.5, -9)
if not animate then
_0xCF99.BackgroundColor3 = _0xA1FF
_0xD048.Position = _0xADA5
return
end
_0xA229(_0xCF99, _0xBF63, { BackgroundColor3 = _0xA1FF })_0xA229(_0xD048, TweenInfo.new(0.12, Enum.EasingStyle.Quad), { Size = UDim2.new(0, 26, 0, 18) })
task.delay(0.1, function()
_0xA229(_0xD048, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Size = UDim2.new(0, 18, 0, 18) })
end)
local _0xB3C0 = _0xFAF0 and UDim2.new(1, -29, 0.5, -9) or UDim2.new(0, 3, 0.5, -9)
_0xA229(_0xD048, TweenInfo.new(0.14, Enum.EasingStyle.Quad), { Position = _0xB3C0 })
task.delay(0.12, function()
_0xA229(_0xD048, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = _0xADA5 })
end)
end
local function _0x7FEF(_0x5FA1, silent)
_0x5FA1 = _0x5FA1 and true or false
if _0x5FA1 == _0xFAF0 then
return
end
_0xFAF0 = _0x5FA1
_0x2CCD(true)
if not silent then
_0x71FA(cb, _0xFAF0)
end
end
_0xCF99.MouseButton1Click:Connect(function()
_0x7FEF(not _0xFAF0)
end)
function _0xD222.SetStage(a, _0x2CF4)
_0x7FEF(_0x6D59(_0xD222, a, _0x2CF4))
end
function _0xD222.SetValue(a, _0x2CF4)
_0x7FEF(_0x6D59(_0xD222, a, _0x2CF4))
end
function _0xD222.Get()
return _0xFAF0
end
_0xA27B(_0xC228.Title,"toggle", _0xD222)
if _0xFAF0 then
_0x71FA(cb, _0xFAF0)
end
return _0xD222
endfunction _0x89A8.CreateButton(_0xC228, cb)
_0xC228 = _0xC228 or {}
local _0xD222 = {}
local _0xCB70 = _0x03A0(_0xFEC8, _0xEC57(), (_0xC228.Desc and _0xC228.Desc ~="") and 58 or 50)
_0x99A6(_0xCB70, _0xC228.Title, _0xC228.Desc, 110)
local _0x2CF4 = _0xEC9E("TextButton", {
BackgroundColor3 = _0x7DA2.Accent2,
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, 0, 0.5, 0),
Size = UDim2.new(0, 86, 0, 30),
Text ="Run",
Font = Enum.Font.GothamBold,
TextSize = 12,
TextColor3 = _0x7DA2.Text,
AutoButtonColor = false,
ClipsDescendants = true,
}, _0xCB70)
_0x7482(_0x2CF4, 9)
_0x11C5(_0x2CF4, Color3.fromRGB(150, 85, 245), Color3.fromRGB(104, 58, 205), 90)
_0x2CF4.MouseEnter:Connect(function()
_0xA229(_0x2CF4, _0x7FB5, { Size = UDim2.new(0, 92, 0, 32) })
end)
_0x2CF4.MouseLeave:Connect(function()
_0xA229(_0x2CF4, _0x7FB5, { Size = UDim2.new(0, 86, 0, 30) })
end)
_0x2CF4.MouseButton1Click:Connect(function()
_0xA229(_0x2CF4, TweenInfo.new(0.08), { Size = UDim2.new(0, 76, 0, 26) })
task.delay(0.08, function()
_0xA229(_0x2CF4, TweenInfo.new(0.45, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), { Size = UDim2.new(0, 86, 0, 30) })
end)
_0x71FA(cb)
end)
function _0xD222.SetText(a, c)
_0x2CF4.Text = tostring(_0x6D59(_0xD222, a, c))
end
return _0xD222
endfunction _0x89A8.CreateLabel(_0xC228)
_0xC228 = _0xC228 or {}
local _0xD222 = {}
local _0xCB70 = _0x03A0(_0xFEC8, _0xEC57(), 34)
local _0xFF1C = _0x7795(_0xCB70, {
Text = tostring(_0xC228.Title or""),
TextSize = 13,
TextColor3 = _0x7DA2.Text,
Size = UDim2.new(1, 0, 1, 0),
TextWrapped = true,
TextTruncate = Enum.TextTruncate.AtEnd,
})
function _0xD222.SetText(a, _0x2CF4)
_0xFF1C.Text = tostring(_0x6D59(_0xD222, a, _0x2CF4))
end
function _0xD222.Set(a, _0x2CF4)
_0xFF1C.Text = tostring(_0x6D59(_0xD222, a, _0x2CF4))
end
return _0xD222
endfunction _0x89A8.CreateBox(_0xC228, cb)
_0xC228 = _0xC228 or {}
local _0xD222 = {}
local _0xCB70 = _0x03A0(_0xFEC8, _0xEC57(), 56)
_0x99A6(_0xCB70, _0xC228.Title, nil, 230)
local _0x0B4F = _0xEC9E("Frame", {
BackgroundColor3 = Color3.fromRGB(16, 15, 24),
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, 0, 0.5, 0),
Size = UDim2.new(0, 210, 0, 34),
BorderSizePixel = 0,
}, _0xCB70)
_0x7482(_0x0B4F, 9)
local _0x647E = _0x3F31(_0x0B4F, _0x7DA2.Stroke, 1, 0.1)
local _0x9F17 = _0xEC9E("TextBox", {
BackgroundTransparency = 1,
Font = Enum.Font.GothamMedium,
PlaceholderText = tostring(_0xC228.Placeholder or"Type here"),
PlaceholderColor3 = _0x7DA2.Sub,
Text = _0xC228.Default ~= nil and tostring(_0xC228.Default) or"",
TextColor3 = _0x7DA2.Text,
TextSize = 12,
TextXAlignment = Enum.TextXAlignment.Left,
ClearTextOnFocus = false,
ClipsDescendants = true,
Size = UDim2.new(1, -20, 1, 0),
Position = UDim2.new(0, 10, 0, 0),
}, _0x0B4F)
_0x9F17.Focused:Connect(function()
_0xA229(_0x647E, _0x7FB5, { Color = _0x7DA2.Accent })
end)
_0x9F17.FocusLost:Connect(function()
_0xA229(_0x647E, _0x7FB5, { Color = _0x7DA2.Stroke })
local _0x5FA1 = _0x9F17.Text
if _0xC228.Number then
_0x5FA1 = tonumber(_0x5FA1) or 0
end
_0x71FA(cb, _0x5FA1)
end)
function _0xD222.SetValue(a, _0x2CF4)
local _0x5FA1 = _0x6D59(_0xD222, a, _0x2CF4)
_0x9F17.Text = tostring(_0x5FA1)
if _0xC228.Number then
_0x5FA1 = tonumber(_0x5FA1) or 0
end
_0x71FA(cb, _0x5FA1)
end
_0xA27B(_0xC228.Title,"box", _0xD222)
if _0xC228.Default ~= nil and tostring(_0xC228.Default) ~=""then
local _0x5FA1 = _0xC228.Default
if _0xC228.Number then
_0x5FA1 = tonumber(_0x5FA1) or 0
end
_0x71FA(cb, _0x5FA1)
end
return _0xD222
endfunction _0x89A8.CreateSlider(_0xC228, cb)
_0xC228 = _0xC228 or {}
local _0xD222 = {}
local _0x9B04, _0x2CD7 = tonumber(_0xC228.Min) or 0, tonumber(_0xC228.Max) or 100
local _0x0468 = (_0xC228.Precise and (_0x2CD7 - _0x9B04) <= 10) and 0.1 or 1
local _0x3431 = math.clamp(tonumber(_0xC228.Default) or _0x9B04, _0x9B04, _0x2CD7)
local _0xCB70 = _0x03A0(_0xFEC8, _0xEC57(), 58)
_0x99A6(_0xCB70, _0xC228.Title, nil, 270)
local _0x4C77 = _0x7795(_0xCB70, {
Text = tostring(_0x3431),
Font = Enum.Font.GothamBold,
TextSize = 12,
TextColor3 = Color3.fromRGB(190, 150, 255),
TextXAlignment = Enum.TextXAlignment.Right,
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, 0, 0.5, 0),
Size = UDim2.new(0, 46, 0, 20),
})
local _0x7631 = _0xEC9E("Frame", {
BackgroundColor3 = Color3.fromRGB(46, 43, 62),
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, -56, 0.5, 0),
Size = UDim2.new(0, 190, 0, 6),
BorderSizePixel = 0,
}, _0xCB70)
_0x7482(_0x7631, 3)
local _0x45EE = _0xEC9E("Frame", {
BackgroundColor3 = _0x7DA2.Accent,
Size = UDim2.new((_0x3431 - _0x9B04) / math.max(_0x2CD7 - _0x9B04, 1e-9), 0, 1, 0),
BorderSizePixel = 0,
}, _0x7631)
_0x7482(_0x45EE, 3)
_0x11C5(_0x45EE, Color3.fromRGB(190, 130, 255), Color3.fromRGB(120, 70, 220), 0)
local _0xD048 = _0xEC9E("Frame", {
BackgroundColor3 = Color3.new(1, 1, 1),
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(1, 0, 0.5, 0),
Size = UDim2.new(0, 14, 0, 14),
BorderSizePixel = 0,
}, _0x45EE)
_0x7482(_0xD048, 7)
local _0x9DD0 = _0xEC9E("TextButton", {
BackgroundTransparency = 1,
Text ="",
Size = UDim2.new(1, 0, 0, 26),
Position = UDim2.new(0, 0, 0.5, -13),
}, _0x7631)
local function _0x3255(_0x5FA1)
if _0x0468 < 1 then
return string.format("%.1f", _0x5FA1)
end
return tostring(math.floor(_0x5FA1 + 0.5))
end
local function _0x2399(_0x5FA1)
_0x3431 = _0x5FA1
_0x4C77.Text = _0x3255(_0x5FA1)
_0xA229(_0x45EE, TweenInfo.new(0.08), { Size = UDim2.new((_0x5FA1 - _0x9B04) / math.max(_0x2CD7 - _0x9B04, 1e-9), 0, 1, 0) })
end
local function _0x30B4(x)
local _0x4101 = math.clamp((x - _0x7631.AbsolutePosition.X) / math.max(_0x7631.AbsoluteSize.X, 1), 0, 1)
local _0x52C7 = _0x9B04 + (_0x2CD7 - _0x9B04) * _0x4101
return math.clamp(math.floor(_0x52C7 / _0x0468 + 0.5) * _0x0468, _0x9B04, _0x2CD7)
end
local _0x17D5 = false
_0x9DD0.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
_0x17D5 = true
_0x2399(_0x30B4(i.Position.X))
_0xA229(_0xD048, _0x7FB5, { Size = UDim2.new(0, 18, 0, 18) })
end
end)
_0x9709.InputChanged:Connect(function(i)
if _0x17D5 and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
_0x2399(_0x30B4(i.Position.X))
end
end)
_0x9709.InputEnded:Connect(function(i)
if _0x17D5 and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
_0x17D5 = false
_0xA229(_0xD048, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Size = UDim2.new(0, 14, 0, 14) })
local _0x5FA1 = tonumber(_0x3255(_0x3431)) or _0x3431
_0x71FA(cb, _0x5FA1)
end
end)
function _0xD222.SetValue(a, _0x2CF4)
local _0x5FA1 = tonumber(_0x6D59(_0xD222, a, _0x2CF4))
if _0x5FA1 then
_0x2399(math.clamp(_0x5FA1, _0x9B04, _0x2CD7))
_0x71FA(cb, tonumber(_0x3255(_0x3431)) or _0x3431)
end
end
_0xA27B(_0xC228.Title,"slider", _0xD222)
_0x4C77.Text = _0x3255(_0x3431)
_0x71FA(cb, tonumber(_0x3255(_0x3431)) or _0x3431)
return _0xD222
endfunction _0x89A8.CreateDropdown(_0xC228, cb)
_0xC228 = _0xC228 or {}
local _0xD222 = {}
local _0x81EE = _0xC228.Selected == true
local _0xBF4D = _0xC228.Slider == true
local _0xF517 = _0xC228.List or {}
local _0x1EE6 = _0xEC57()
local _0xCB70 = _0x03A0(_0xFEC8, _0x1EE6, 56)
_0x99A6(_0xCB70, _0xC228.Title, nil, 230)
local _0xC418 = nil
local _0x94A9 = {}
local function _0x62B2()
local _0xB01C = {}
if #_0xF517 > 0 then
for _, _0x5FA1 in ipairs(_0xF517) do
table.insert(_0xB01C, tostring(_0x5FA1))
end
else
for k in pairs(_0xF517) do
table.insert(_0xB01C, tostring(k))
end
table.sort(_0xB01C)
end
return _0xB01C
end
if _0x81EE then
local _0xB4FC = type(_0xC228.Default) =="table"and _0xC228.Default or {}
for k, _0x5FA1 in pairs(_0xF517) do
if type(k) =="string"then
_0x94A9[k] = (_0xB4FC[k] ~= nil) and _0xB4FC[k] or (_0x5FA1 and true or false)
end
end
else
_0xC418 = _0xC228.Default
end
local _0xD91F = _0xEC9E("TextButton", {
BackgroundColor3 = Color3.fromRGB(16, 15, 24),
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, 0, 0.5, 0),
Size = UDim2.new(0, 210, 0, 34),
Text ="",
AutoButtonColor = false,
}, _0xCB70)
_0x7482(_0xD91F, 9)
local _0x647E = _0x3F31(_0xD91F, _0x7DA2.Stroke, 1, 0.1)
local _0x9209 = _0x7795(_0xD91F, {
Text ="",
Font = Enum.Font.GothamBold,
TextSize = 12,
Position = UDim2.new(0, 12, 0, 0),
Size = UDim2.new(1, -34, 1, 0),
TextTruncate = Enum.TextTruncate.AtEnd,
})
local _0xA1EC = _0x7795(_0xD91F, {
Text ="⌄",
TextSize = 16,
TextColor3 = _0x7DA2.Sub,
TextXAlignment = Enum.TextXAlignment.Center,
Position = UDim2.new(1, -26, 0, -2),
Size = UDim2.new(0, 20, 1, 0),
})
local function _0x9790()
if _0x81EE then
local _0x404C = {}
for k, _0x5FA1 in pairs(_0x94A9) do
if _0x5FA1 then
table.insert(_0x404C, k)
end
end
table.sort(_0x404C)
_0x9209.Text = #_0x404C == 0 and"None"or table.concat(_0x404C,", ")
elseif _0xBF4D then
_0x9209.Text ="Adjust values"else
_0x9209.Text = _0xC418 ~= nil and tostring(_0xC418) or"Select..."end
_0x9209.TextColor3 = (not _0x81EE and not _0xBF4D and _0xC418 == nil) and _0x7DA2.Sub or _0x7DA2.Text
end
_0x9790()local _0x8C3D
local function _0x959D()
if _0x8C3D then
local _0x4B50 = _0x8C3D
_0x8C3D = nil
_0xA229(_0xA1EC, _0x7FB5, { Rotation = 0 })
_0xA229(_0x647E, _0x7FB5, { Color = _0x7DA2.Stroke })
_0xA229(_0x4B50, _0x7FB5, { BackgroundTransparency = 1, Size = UDim2.new(0, _0x4B50.AbsoluteSize.X, 0, 0) })
task.delay(0.18, function()
_0x4B50:Destroy()
end)
end
end
local function _0x0F80()
local _0x4EC0 = _0x62B2()
local _0x4F88 =""local _0xE75E = _0xEC9E("Frame", {
BackgroundColor3 = Color3.fromRGB(26, 23, 38),
Size = UDim2.new(0, math.max(_0xD91F.AbsoluteSize.X, _0xBF4D and 300 or 210), 0, 0),
BorderSizePixel = 0,
ZIndex = 80,
ClipsDescendants = true,
}, _0x9F29)
_0xE75E.AnchorPoint = Vector2.new(0, 0)
local _0xE05D = _0xD91F.AbsolutePosition
local _0x500C = _0x5D47 and 1 or 1
_0xE75E.Position = UDim2.new(0, _0xE05D.X + _0xD91F.AbsoluteSize.X - _0xE75E.Size.X.Offset, 0, _0xE05D.Y + _0xD91F.AbsoluteSize.Y + 6)
_0x7482(_0xE75E, 10)
_0x3F31(_0xE75E, _0x7DA2.Accent, 1, 0.45)
local _0x94C7 = 6
local _0x957E
if _0xC228.Search ~= false and #_0x4EC0 > 5 and not _0xBF4D then
_0x957E = _0xEC9E("TextBox", {
BackgroundColor3 = Color3.fromRGB(16, 15, 24),
Font = Enum.Font.GothamMedium,
PlaceholderText ="Search...",
PlaceholderColor3 = _0x7DA2.Sub,
Text ="",
TextColor3 = _0x7DA2.Text,
TextSize = 12,
ClearTextOnFocus = false,
Position = UDim2.new(0, 6, 0, 6),
Size = UDim2.new(1, -12, 0, 28),
ZIndex = 81,
}, _0xE75E)
_0x7482(_0x957E, 7)
_0xFE10(_0x957E, 8, 0, 8, 0)
_0x94C7 = 40
end
local _0xA5AC = _0xEC9E("ScrollingFrame", {
BackgroundTransparency = 1,
Position = UDim2.new(0, 0, 0, _0x94C7),
Size = UDim2.new(1, 0, 1, -_0x94C7 - 4),
ScrollBarThickness = 2,
ScrollBarImageColor3 = _0x7DA2.Accent,
BorderSizePixel = 0,
CanvasSize = UDim2.new(),
AutomaticCanvasSize = Enum.AutomaticSize.Y,
ZIndex = 81,
}, _0xE75E)
_0xFE10(_0xA5AC, 6, 0, 6, 0)
_0xEC9E("UIListLayout", { Padding = UDim.new(0, 2) }, _0xA5AC)
local _0xEB76 = {}
local function _0x9748()
for _, _0x2CF4 in ipairs(_0xEB76) do
_0x2CF4:Destroy()
end
_0xEB76 = {}
for _, nme in ipairs(_0x4EC0) do
if _0x4F88 ==""or nme:lower():find(_0x4F88, 1, true) then
if _0xBF4D then
local _0x86CF = _0xF517[nme] or {}
local _0x74DE, _0xA862 = tonumber(_0x86CF.Min) or 0, tonumber(_0x86CF.Max) or 1
local _0x5FA1 = math.clamp(tonumber(_0x86CF.Default) or _0x74DE, _0x74DE, _0xA862)
local _0x27AF = _0xEC9E("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, -2, 0, 40), ZIndex = 82 }, _0xA5AC)
_0x7795(_0x27AF, { Text = tostring(_0x86CF.Title or nme), TextSize = 12, Size = UDim2.new(0.3, 0, 1, 0), ZIndex = 83 })
local _0xDBBD = _0x7795(_0x27AF, {
Text = string.format("%.2f", _0x5FA1),
TextSize = 11,
TextColor3 = Color3.fromRGB(190, 150, 255),
TextXAlignment = Enum.TextXAlignment.Right,
AnchorPoint = Vector2.new(1, 0),
Position = UDim2.new(1, -4, 0, 0),
Size = UDim2.new(0, 40, 1, 0),
ZIndex = 83,
})
local _0x458E = _0xEC9E("Frame", {
BackgroundColor3 = Color3.fromRGB(52, 48, 70),
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, -50, 0.5, 0),
Size = UDim2.new(0.6, -10, 0, 6),
BorderSizePixel = 0,
ZIndex = 83,
}, _0x27AF)
_0x7482(_0x458E, 3)
local _0xE011 = _0xEC9E("Frame", {
BackgroundColor3 = _0x7DA2.Accent,
Size = UDim2.new((_0x5FA1 - _0x74DE) / math.max(_0xA862 - _0x74DE, 1e-9), 0, 1, 0),
BorderSizePixel = 0,
ZIndex = 84,
}, _0x458E)
_0x7482(_0xE011, 3)
local _0x273E = _0xEC9E("TextButton", {
BackgroundTransparency = 1,
Text ="",
Size = UDim2.new(1, 0, 0, 24),
Position = UDim2.new(0, 0, 0.5, -12),
ZIndex = 85,
}, _0x458E)
local _0x1E69 = false
local function _0xB94B(x)
local _0x4101 = math.clamp((x - _0x458E.AbsolutePosition.X) / math.max(_0x458E.AbsoluteSize.X, 1), 0, 1)
local _0x3BBE = _0x74DE + (_0xA862 - _0x74DE) * _0x4101
_0x3BBE = math.floor(_0x3BBE * 100 + 0.5) / 100
_0x86CF.Default = _0x3BBE
_0xDBBD.Text = string.format("%.2f", _0x3BBE)
_0xE011.Size = UDim2.new(_0x4101, 0, 1, 0)
return _0x3BBE
end
_0x273E.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
_0x1E69 = true
_0xB94B(i.Position.X)
end
end)
_0x9709.InputChanged:Connect(function(i)
if _0x1E69 and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
_0xB94B(i.Position.X)
end
end)
_0x9709.InputEnded:Connect(function(i)
if _0x1E69 and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
_0x1E69 = false
_0x71FA(cb, _0x86CF.Default, _0x86CF)
end
end)
table.insert(_0xEB76, _0x27AF)
else
local _0x2CF4 = _0xEC9E("TextButton", {
BackgroundColor3 = Color3.fromRGB(70, 46, 130),
BackgroundTransparency = 1,
Size = UDim2.new(1, -2, 0, 28),
Text ="",
AutoButtonColor = false,
ZIndex = 82,
}, _0xA5AC)
_0x7482(_0x2CF4, 7)
local _0x33DB = _0x81EE and _0x94A9[nme] or (not _0x81EE and tostring(_0xC418) == nme)
local _0x0F12 = _0x7795(_0x2CF4, {
Text = nme,
TextSize = 12,
TextColor3 = _0x33DB and _0x7DA2.Text or _0x7DA2.Sub,
Font = _0x33DB and Enum.Font.GothamBold or Enum.Font.GothamMedium,
Position = UDim2.new(0, 10, 0, 0),
Size = UDim2.new(1, -36, 1, 0),
TextTruncate = Enum.TextTruncate.AtEnd,
ZIndex = 83,
})
local _0x567D = _0x7795(_0x2CF4, {
Text = _0x33DB and"●"or"",
TextSize = 10,
TextColor3 = _0x7DA2.Accent,
TextXAlignment = Enum.TextXAlignment.Center,
Position = UDim2.new(1, -24, 0, 0),
Size = UDim2.new(0, 16, 1, 0),
ZIndex = 83,
})
if _0x33DB then
_0x2CF4.BackgroundTransparency = 0.7
end
_0x2CF4.MouseEnter:Connect(function()
_0xA229(_0x2CF4, _0x7FB5, { BackgroundTransparency = 0.5 })
end)
_0x2CF4.MouseLeave:Connect(function()
local _0xAF42 = _0x81EE and _0x94A9[nme] or (not _0x81EE and tostring(_0xC418) == nme)
_0xA229(_0x2CF4, _0x7FB5, { BackgroundTransparency = _0xAF42 and 0.7 or 1 })
end)
_0x2CF4.MouseButton1Click:Connect(function()
if _0x81EE then
_0x94A9[nme] = not _0x94A9[nme]
local _0xAF42 = _0x94A9[nme]
_0x567D.Text = _0xAF42 and"●"or""_0x0F12.TextColor3 = _0xAF42 and _0x7DA2.Text or _0x7DA2.Sub
_0x0F12.Font = _0xAF42 and Enum.Font.GothamBold or Enum.Font.GothamMedium
_0xA229(_0x2CF4, _0x7FB5, { BackgroundTransparency = _0xAF42 and 0.7 or 1 })
_0x9790()
_0x71FA(cb, nme, _0xAF42)
else
_0xC418 = nme
_0x9790()
_0x959D()
_0x71FA(cb, nme)
end
end)
table.insert(_0xEB76, _0x2CF4)
end
end
end
end
_0x9748()
if _0x957E then
_0x957E:GetPropertyChangedSignal("Text"):Connect(function()
_0x4F88 = _0x957E.Text:lower()
_0x9748()
end)
end
local _0x3D54 = math.min(#_0x4EC0 * (_0xBF4D and 42 or 30) + _0x94C7 + 10, 230)
_0xA229(_0xE75E, _0x1100, { Size = UDim2.new(0, _0xE75E.Size.X.Offset, 0, _0x3D54) })
return _0xE75E
end
_0xD91F.MouseButton1Click:Connect(function()
if _0x8C3D then
_0x959D()
return
end
_0x8C3D = _0x0F80()
_0xA229(_0xA1EC, _0x7FB5, { Rotation = 180 })
_0xA229(_0x647E, _0x7FB5, { Color = _0x7DA2.Accent })local _0xB8D9
_0xB8D9 = _0x9709.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
task.defer(function()
if not _0x8C3D then
_0xB8D9:Disconnect()
return
end
local _0x4B50 = i.Position
local _0x375D, _0x3006 = _0x8C3D.AbsolutePosition, _0x8C3D.AbsoluteSize
local _0x3B5F = _0x4B50.X >= _0x375D.X and _0x4B50.X <= _0x375D.X + _0x3006.X and _0x4B50.Y >= _0x375D.Y and _0x4B50.Y <= _0x375D.Y + _0x3006.Y
local _0x5EF6, _0xEC64 = _0xD91F.AbsolutePosition, _0xD91F.AbsoluteSize
local _0xD26A = _0x4B50.X >= _0x5EF6.X and _0x4B50.X <= _0x5EF6.X + _0xEC64.X and _0x4B50.Y >= _0x5EF6.Y and _0x4B50.Y <= _0x5EF6.Y + _0xEC64.Y
if not _0x3B5F and not _0xD26A then
_0x959D()
_0xB8D9:Disconnect()
end
end)
end
end)
end)
function _0xD222.GetNewList(a, _0x2CF4)
local _0x6654 = _0x6D59(_0xD222, a, _0x2CF4)
_0xF517 = _0x6654 or {}
if not _0x81EE and not _0xBF4D then
local _0xF1ED = false
for _, _0x5FA1 in ipairs(_0x62B2()) do
if tostring(_0xC418) == _0x5FA1 then
_0xF1ED = true
end
end
if not _0xF1ED then
_0xC418 = nil
end
end
_0x9790()
_0x959D()
end
_0xD222.SetList = _0xD222.GetNewList
function _0xD222.SetValue(a, _0x2CF4)
local _0x5FA1 = _0x6D59(_0xD222, a, _0x2CF4)
if _0x81EE and type(_0x5FA1) =="table"then
for k, _0xAF42 in pairs(_0x5FA1) do
_0x94A9[k] = _0xAF42 and true or false
end
_0x9790()
for k, _0xAF42 in pairs(_0x94A9) do
_0x71FA(cb, k, _0xAF42)
end
elseif not _0x81EE and not _0xBF4D then
_0xC418 = _0x5FA1
_0x9790()
_0x71FA(cb, _0x5FA1)
end
end
function _0xD222.Get()
return _0x81EE and _0x94A9 or _0xC418
end
_0xA27B(_0xC228.Title, _0xBF4D and"slider_dropdown"or (_0x81EE and"dropdown"or"dropdown"), _0xD222)
if not _0x81EE and not _0xBF4D and _0xC228.Default ~= nil then
_0x71FA(cb, _0xC228.Default)
end
return _0xD222
endfunction _0x89A8.CreateBind(_0xC228, cb)
_0xC228 = _0xC228 or {}
local _0xD222 = {}
local _0x81E5 = _0xC228.Key or Enum.KeyCode.RightControl
local _0xCB70 = _0x03A0(_0xFEC8, _0xEC57(), 50)
_0x99A6(_0xCB70, _0xC228.Title, nil, 140)
local _0x2CF4 = _0xEC9E("TextButton", {
BackgroundColor3 = Color3.fromRGB(16, 15, 24),
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, 0, 0.5, 0),
Size = UDim2.new(0, 110, 0, 30),
Text = _0x81E5.Name,
Font = Enum.Font.GothamBold,
TextSize = 12,
TextColor3 = _0x7DA2.Text,
AutoButtonColor = false,
}, _0xCB70)
_0x7482(_0x2CF4, 8)
_0x3F31(_0x2CF4, _0x7DA2.Stroke, 1, 0.1)
local _0xD007 = tostring(_0xC228.Title or""):lower():find("toggle gui") ~= nil
local _0xD26D = false
if _0xD007 then_0xBCF7._setToggleKey(_0x81E5)
end
_0x2CF4.MouseButton1Click:Connect(function()
_0xD26D = true
_0x2CF4.Text ="..."_0xA229(_0x2CF4, _0x7FB5, { BackgroundColor3 = _0x7DA2.Accent2 })
end)
_0x9709.InputBegan:Connect(function(i, gp)
if _0xD26D and i.UserInputType == Enum.UserInputType.Keyboard then
_0xD26D = false
_0x81E5 = i.KeyCode
_0x2CF4.Text = _0x81E5.Name
_0xA229(_0x2CF4, _0x7FB5, { BackgroundColor3 = Color3.fromRGB(16, 15, 24) })
if _0xD007 then
_0xBCF7._setToggleKey(_0x81E5)
end
elseif not _0xD26D and not _0xD007 and i.KeyCode == _0x81E5 and not gp then
_0x71FA(cb)
end
end)
return _0xD222
end
return _0x89A8
endfunction _0xBCF7._installDashboard(_0x15F4)
local _0x3D8E = getgenv and getgenv().NoxLicense or nil
local _0x8A96 = _0x15F4.CreatePage({ Page_Name ="Dashboard", Page_Title ="Dashboard"})
local function _0xB05C()
local _0x1B6B = (_0x3D8E and _0x3D8E.Offset) or 0
return os.time() + _0x1B6B
end
local _0xDB51 = _0x3D8E and tostring(_0x3D8E.Key or"") or""local _0xC2C1 = _0xDB51 ~=""and (#_0xDB51 > 10 and (_0xDB51:sub(1, 5) .."••••••••".. _0xDB51:sub(-4)) or _0xDB51) or"—"local _0x65BE = _0x8A96.CreateSection("License")
local _0xC7C1 = _0x65BE.CreateLabel({ _0x38CB ="Status: …"})
local _0xE500 = _0x65BE.CreateLabel({ _0x38CB ="Key: ".. _0xC2C1 })
local _0x3C2E = _0x65BE.CreateLabel({ _0x38CB ="Plan: ".. (_0x3D8E and tostring(_0x3D8E.Plan or"Standard") or"Preview") })
local _0x7B81 = _0x65BE.CreateLabel({ _0x38CB ="Expires: ".. (_0x3D8E and _0x7898(_0x3D8E.Expires) or"—") })
local _0x7B48 = _0x65BE.CreateLabel({ _0x38CB ="Time left: …"})local _0x32EA
dolocal _0xFEC8
for _, _0x84E9 in ipairs(_0x8A96.sections) do
if _0x84E9.name =="License"then
_0xFEC8 = _0x84E9.inner
end
end
local _0xCB70 = Instance.new("Frame")
_0xCB70.BackgroundTransparency = 1
_0xCB70.Size = UDim2.new(1, 0, 0, 30)
_0xCB70.LayoutOrder = 99
_0xCB70.Parent = _0xFEC8
local _0x458E = _0xEC9E("Frame", {
BackgroundColor3 = Color3.fromRGB(46, 43, 62),
AnchorPoint = Vector2.new(0, 0.5),
Position = UDim2.new(0, 0, 0.5, 0),
Size = UDim2.new(1, 0, 0, 8),
BorderSizePixel = 0,
}, _0xCB70)
_0x7482(_0x458E, 4)
local _0xE011 = _0xEC9E("Frame", {
BackgroundColor3 = _0x7DA2.Good,
Size = UDim2.new(1, 0, 1, 0),
BorderSizePixel = 0,
}, _0x458E)
_0x7482(_0xE011, 4)
_0x11C5(_0xE011, Color3.fromRGB(150, 85, 245), Color3.fromRGB(90, 220, 150), 0)
_0x32EA = _0xE011
end
_0x65BE.CreateButton({ _0x38CB ="Copy key", Desc ="Copy your license key to clipboard"}, function()
if setclipboard and _0xDB51 ~=""then
setclipboard(_0xDB51)
_0xBCF7.CreateNoti({ _0x38CB ="Bgd Hub", Desc ="Key copied", ShowTime = 3 })
end
end)
_0x65BE.CreateButton({ _0x38CB ="Remove saved key", Desc ="Delete saved key file (will ask again next time)"}, function()
pcall(function()
if isfile and isfile("BgdHub/key.txt") then
delfile("BgdHub/key.txt")
end
end)
_0xBCF7.CreateNoti({ _0x38CB ="Bgd Hub", Desc ="Saved key removed", ShowTime = 3 })
end)
local _0xCC3E = _0x8A96.CreateSection("Session")
_0xCC3E.CreateLabel({ _0x38CB ="Player: ".. (_0x6679 and _0x6679.Name or"?") .."  (".. (_0x6679 and _0x6679.UserId or 0) ..")"})
_0xCC3E.CreateLabel({ _0x38CB ="PlaceId: ".. game.PlaceId })
local _0x6CA7 = _0x3D8E and _0x3D8E.HWID or""_0xCC3E.CreateLabel({ _0x38CB ="HWID: ".. (_0x6CA7 ~=""and (_0x6CA7:sub(1, 18) .."…") or"—") })
_0xCC3E.CreateButton({ _0x38CB ="Copy HWID", Desc ="Send to admin to lock your key to this device"}, function()
if setclipboard and _0x6CA7 ~=""then
setclipboard(_0x6CA7)
_0xBCF7.CreateNoti({ _0x38CB ="Bgd Hub", Desc ="HWID copied", ShowTime = 3 })
end
end)
if _0x3D8E and _0x3D8E.Discord and _0x3D8E.Discord ~=""then
_0xCC3E.CreateButton({ _0x38CB ="Discord", Desc ="Copy community invite"}, function()
if setclipboard then
setclipboard(_0x3D8E.Discord)
_0xBCF7.CreateNoti({ _0x38CB ="Bgd Hub", Desc ="Invite copied", ShowTime = 3 })
end
end)
end
local _0x97DD = false
local _0xEE30 = false
task.spawn(function()
while _0x9F29.Parent do
if not _0x3D8E then
_0xC7C1.SetText("Status: Preview (no license)")
_0x7B48.SetText("Time left: —")
_0x15F4.SetFooter("Preview mode", _0x7DA2.Warn)
_0x15F4.SetSideFooter("Preview mode")
else
local _0xACBA = tonumber(_0x3D8E.Expires) or 0
if _0xACBA <= 0 then
_0xC7C1.SetText("Status: ● Active (Lifetime)")
_0x7B48.SetText("Time left: Lifetime ∞")
_0x32EA.Size = UDim2.new(1, 0, 1, 0)
_0x15F4.SetFooter("Licensed  ·  Lifetime", _0x7DA2.Good)
_0x15F4.SetSideFooter("Lifetime key")
else
local _0x4CB9 = _0xACBA - _0xB05C()
if _0x4CB9 <= 0 then
_0xC7C1.SetText("Status: ● Expired")
_0x7B48.SetText("Time left: 00h 00m 00s")
_0x15F4.SetFooter("Key expired", _0x7DA2.Bad)
if _0xBCF7.OnExpired then
pcall(_0xBCF7.OnExpired)
end
break
else
_0xC7C1.SetText("Status: ● Active")
_0x7B48.SetText("Time left: ".. _0x400A(_0x4CB9))
local _0xCF28 = tonumber(_0x3D8E.Duration) or (30 * 86400)
_0x32EA.Size = UDim2.new(math.clamp(_0x4CB9 / _0xCF28, 0.02, 1), 0, 1, 0)
local _0xB4FC = math.floor(_0x4CB9 / 86400)
_0x15F4.SetFooter("Licensed  ·  ".. (_0xB4FC > 0 and (_0xB4FC .." day(s) left") or _0x400A(_0x4CB9)), _0x4CB9 < 86400 and _0x7DA2.Warn or _0x7DA2.Good)
_0x15F4.SetSideFooter(_0xB4FC > 0 and (_0xB4FC .." day(s) left") or"Expires soon")
if _0x4CB9 < 86400 and not _0x97DD then
_0x97DD = true
_0xBCF7.CreateNoti({ _0x38CB ="Key sap het han", Desc ="Con duoi 24 gio su dung.", ShowTime = 6 })
end
if _0x4CB9 < 3600 and not _0xEE30 then
_0xEE30 = true
_0xBCF7.CreateNoti({ _0x38CB ="Key sap het han", Desc ="Con duoi 1 gio su dung!", ShowTime = 8 })
end
end
end
end
task.wait(1)
end
end)
end
return _0xBCF7
