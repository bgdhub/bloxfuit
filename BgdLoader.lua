local _0x87E9 = {
Name =string.char(66,103,100,32,72,117,98),
KeyListURL =string.char(104,116,116,112,115,58,47,47,114,97,119,46,103,105,116,104,117,98,117,115,101,114,99,111,110,116,101,110,116,46,99,111,109,47,98,103,100,97,116,47,104,105,104,105,47,114,101,102,115,47,104,101,97,100,115,47,109,97,105,110,47,107,101,121,115,46,106,115,111,110),
UIURL =string.char(104,116,116,112,115,58,47,47,114,97,119,46,103,105,116,104,117,98,117,115,101,114,99,111,110,116,101,110,116,46,99,111,109,47,98,103,100,104,117,98,47,98,108,111,120,102,117,105,116,47,114,101,102,115,47,104,101,97,100,115,47,109,97,105,110,47,66,103,100,85,73,46,108,117,97),
MainURL =string.char(104,116,116,112,115,58,47,47,114,97,119,46,103,105,116,104,117,98,117,115,101,114,99,111,110,116,101,110,116,46,99,111,109,47,98,103,100,97,116,47,104,105,104,105,47,114,101,102,115,47,104,101,97,100,115,47,109,97,105,110,47,66,103,100,72,117,98,77,97,105,110,46,108,117,97),
LoaderURL =string.char(104,116,116,112,115,58,47,47,114,97,119,46,103,105,116,104,117,98,117,115,101,114,99,111,110,116,101,110,116,46,99,111,109,47,98,103,100,104,117,98,47,98,108,111,120,102,117,105,116,47,114,101,102,115,47,104,101,97,100,115,47,109,97,105,110,47,66,103,100,76,111,97,100,101,114,46,108,117,97),
GetKeyURL =string.char(104,116,116,112,115,58,47,47,119,119,119,46,116,105,107,116,111,107,46,99,111,109,47,64,106,117,110,46,98,105,110,102,102),Discord =string.char(104,116,116,112,115,58,47,47,119,119,119,46,116,105,107,116,111,107,46,99,111,109,47,64,106,117,110,46,98,105,110,102,102),
SaveFolder =string.char(66,103,100,72,117,98),
SaveFile =string.char(66,103,100,72,117,98,47,107,101,121,46,116,120,116),
RecheckMinutes = 10,}local _0x9006 = game:GetService(string.char(80,108,97,121,101,114,115))
local _0x67BB = game:GetService(string.char(84,119,101,101,110,83,101,114,118,105,99,101))
local _0x0621 = game:GetService(string.char(82,117,110,83,101,114,118,105,99,101))
local _0x2420 = game:GetService(string.char(85,115,101,114,73,110,112,117,116,83,101,114,118,105,99,101))
local _0x60BE = game:GetService(string.char(72,116,116,112,83,101,114,118,105,99,101))
local _0x362A = game:GetService(string.char(67,111,114,101,71,117,105))
if not game:IsLoaded() then
game.Loaded:Wait()
end
if getgenv().NoxLoaderRunning then
return
end
getgenv().NoxLoaderRunning = true
getgenv().NoxCfg = _0x87E9
local _0x1AC0 = {
Bg = Color3.fromRGB(14, 13, 20),
_0x8BA2 = Color3.fromRGB(24, 22, 33),
Stroke = Color3.fromRGB(46, 41, 66),
Text = Color3.fromRGB(240, 238, 250),
_0x912A = Color3.fromRGB(150, 145, 172),
Accent = Color3.fromRGB(150, 85, 245),
Accent2 = Color3.fromRGB(104, 58, 205),
Good = Color3.fromRGB(90, 220, 150),
Bad = Color3.fromRGB(255, 95, 110),
Warn = Color3.fromRGB(255, 190, 80),
}
local function _0xBD5F(_0x4F95, info, p)
local _0x29A9 = _0x67BB:Create(_0x4F95, info, p)
_0x29A9:Play()
return _0x29A9
end
local function _0x1A70(class, props, _0x197C)
local _0x4F95 = Instance.new(class)
for _0x71D2, v in pairs(props or {}) do
_0x4F95[_0x71D2] = v
end
if _0x197C then
_0x4F95.Parent = _0x197C
end
return _0x4F95
end
local function _0x3FC6(p, r)
return _0x1A70(string.char(85,73,67,111,114,110,101,114), { CornerRadius = UDim.new(0, r) }, p)
end
local function _0x972A(_0x197C, props)
local _0x5A0D = {
BackgroundTransparency = 1,
Font = Enum.Font.GothamMedium,
TextColor3 = _0x1AC0.Text,
TextSize = 13,
Text ="",
TextXAlignment = Enum.TextXAlignment.Center,
}
for _0x71D2, v in pairs(props) do
_0x5A0D[_0x71D2] = v
end
return _0x1A70(string.char(84,101,120,116,76,97,98,101,108), _0x5A0D, _0x197C)
endlocal _0x8294 = { Jan = 1, Feb = 2, Mar = 3, Apr = 4, May = 5, Jun = 6, Jul = 7, Aug = 8, Sep = 9, Oct = 10, Nov = 11, Dec = 12 }
local function _0x64DA(_0xD86D, _0x03B5, _0x5A0D)
if _0x03B5 <= 2 then
_0xD86D = _0xD86D - 1
end
local _0x9A45 = math.floor(_0xD86D / 400)
local _0x1A46 = _0xD86D - _0x9A45 * 400
local _0xEE56 = (_0x03B5 + 9) % 12
local _0x6A78 = math.floor((153 * _0xEE56 + 2) / 5) + _0x5A0D - 1
local _0xD166 = _0x1A46 * 365 + math.floor(_0x1A46 / 4) - math.floor(_0x1A46 / 100) + _0x6A78
return _0x9A45 * 146097 + _0xD166 - 719468
end
local function _0xEA23(_0xD86D, _0x03B5, _0x5A0D, _0x081E, _0xAB15, _0x2327)
return _0x64DA(_0xD86D, _0x03B5, _0x5A0D) * 86400 + (_0x081E or 0) * 3600 + (_0xAB15 or 0) * 60 + (_0x2327 or 0)
end
local function _0xB7FF(str)
if type(str) ~=string.char(115,116,114,105,110,103)then
return nil
end
local _0x5A0D, _0x3834, _0xD86D, _0x081E, _0xAB15, _0x2327 = str:match(string.char(37,97,43,44,37,115,42,40,37,100,43,41,37,115,43,40,37,97,43,41,37,115,43,40,37,100,43,41,37,115,43,40,37,100,43,41,58,40,37,100,43,41,58,40,37,100,43,41))
if not _0x5A0D or not _0x8294[_0x3834] then
return nil
end
return _0xEA23(tonumber(_0xD86D), _0x8294[_0x3834], tonumber(_0x5A0D), tonumber(_0x081E), tonumber(_0xAB15), tonumber(_0x2327))
endlocal function _0xD5E5(v)
if v == nil then
return 0
end
if type(v) ==string.char(110,117,109,98,101,114)then
if v > 1e12 then
v = math.floor(v / 1000)
end
return v
end
if type(v) ==string.char(115,116,114,105,110,103)then
local _0x2327 = v:lower():gsub(string.char(37,115,43),string.char(32))
if _0x2327 ==string.char(108,105,102,101,116,105,109,101)or _0x2327 ==string.char(110,101,118,101,114)or _0x2327 ==string.char(48)or _0x2327 ==""then
return 0
end
local _0xD86D, _0x03B5, _0x5A0D, _0x081E, _0xAB15, _0x2087 = v:match(string.char(40,37,100,37,100,37,100,37,100,41,37,45,40,37,100,37,100,63,41,37,45,40,37,100,37,100,63,41,91,32,84,93,63,40,37,100,42,41,58,63,40,37,100,42,41,58,63,40,37,100,42,41))
if _0xD86D then
return _0xEA23(tonumber(_0xD86D), tonumber(_0x03B5), tonumber(_0x5A0D), tonumber(_0x081E) or 0, tonumber(_0xAB15) or 0, tonumber(_0x2087) or 0)
end
return tonumber(v) or 0
end
return 0
endlocal function _0xDF3B(url)
local _0xE44F, _0xA028 = pcall(function()
return game:HttpGet(url)
end)
if _0xE44F and type(_0xA028) ==string.char(115,116,114,105,110,103)and #_0xA028 > 0 then
return _0xA028
end
return nil
end
local function _0x397E(url)
url = url .. (url:find(string.char(63), 1, true) andstring.char(38)orstring.char(63)) ..string.char(110,111,120,61).. os.time() .. math.random(100, 999)
local _0x3E6C = (syn and syn.request) or (http and http.request) or http_request or request
if _0x3E6C then
local _0xE44F, _0x5452 = pcall(_0x3E6C, { Url = url, Method =string.char(71,69,84)})
if _0xE44F and type(_0x5452) ==string.char(116,97,98,108,101)and (_0x5452.StatusCode == 200 or _0x5452.Success) and type(_0x5452.Body) ==string.char(115,116,114,105,110,103)then
local _0x19B0
for _0x71D2, v in pairs(_0x5452.Headers or {}) do
if tostring(_0x71D2):lower() ==string.char(100,97,116,101)then
_0x19B0 = v
end
end
return _0x5452.Body, _0xB7FF(_0x19B0)
end
end
return _0xDF3B(url), nil
end
local function _0x6348()
local _0xE44F, _0x8682 = pcall(function()
return game:GetService(string.char(82,98,120,65,110,97,108,121,116,105,99,115,83,101,114,118,105,99,101)):GetClientId()
end)
return _0xE44F and tostring(_0x8682) or""endlocal _0xA383 = _0x6348()
local function _0xBEC9(key)
key = tostring(key or""):gsub(string.char(94,37,115,43),""):gsub(string.char(37,115,43,36),"")
if key ==""then
return false,string.char(72,97,121,32,110,104,97,112,32,107,101,121)end
local _0xA028, _0x0305 = _0x397E(_0x87E9.KeyListURL)
if not _0xA028 then
return false,string.char(75,104,111,110,103,32,107,101,116,32,110,111,105,32,100,117,111,99,32,109,97,121,32,99,104,117,32,107,101,121)end
local _0xE44F, _0xB41A = pcall(function()
return _0x60BE:JSONDecode(_0xA028)
end)
if not _0xE44F or type(_0xB41A) ~=string.char(116,97,98,108,101)then
return false,string.char(70,105,108,101,32,107,101,121,115,46,106,115,111,110,32,115,97,105,32,100,105,110,104,32,100,97,110,103)end
if _0xB41A.disabled == true then
return false, tostring(_0xB41A.message orstring.char(83,99,114,105,112,116,32,100,97,110,103,32,98,97,111,32,116,114,105))
end
local _0x792C = _0xB41A.keys or _0xB41A
local _0x4139 = _0x792C[key]
if _0x4139 == nil thenlocal _0x752F = key:lower()
for _0x71D2, v in pairs(_0x792C) do
if type(_0x71D2) ==string.char(115,116,114,105,110,103)and _0x71D2:lower() == _0x752F then
_0x4139 = v
key = _0x71D2
break
end
end
end
if _0x4139 == nil then
return false,string.char(75,101,121,32,107,104,111,110,103,32,116,111,110,32,116,97,105)end
if type(_0x4139) ~=string.char(116,97,98,108,101)then
_0x4139 = { _0x9CFC = _0x4139 }
end
if _0x4139.banned == true or _0x4139.disabled == true or _0x4139.revoked == true then
return false,string.char(75,101,121,32,100,97,32,98,105,32,107,104,111,97)end
if type(_0x4139.hwid) ==string.char(115,116,114,105,110,103)and _0x4139.hwid ~=""and _0x4139.hwid ~= _0xA383 then
return false,string.char(75,101,121,32,100,97,32,103,97,110,32,118,111,105,32,116,104,105,101,116,32,98,105,32,107,104,97,99)end
local _0x16A1 = _0x0305 and (_0x0305 - os.time()) or 0
local _0x3EEA = os.time() + _0x16A1
local _0x9CFC = _0xD5E5(_0x4139.expires or _0x4139.expire)
if _0x9CFC > 0 and _0x3EEA >= _0x9CFC then
return false,string.char(75,101,121,32,104,101,116,32,104,97,110,32,40).. os.date(string.char(33,37,100,47,37,109,47,37,89,32,37,72,58,37,77,32,85,84,67), _0x9CFC) ..string.char(41)end
local _0x22EB = _0xD5E5(_0x4139.issued)
local _0x323C = (_0x22EB > 0 and _0x9CFC > _0x22EB) and (_0x9CFC - _0x22EB) or nil
local _0xF8BC = {
Valid = true,
Key = key,
Plan = _0x4139.plan or _0x4139.Plan or (_0x9CFC == 0 andstring.char(76,105,102,101,116,105,109,101)orstring.char(83,116,97,110,100,97,114,100)),
Note = _0x4139.note or"",
Expires = _0x9CFC,
Duration = _0x323C,
Offset = _0x16A1,
_0xA383 = _0xA383,
Discord = _0x87E9.Discord,
CheckedAt = _0x3EEA,
}
return true, _0xF8BC
end
local function _0xB00C(key)
pcall(function()
if not isfolder(_0x87E9.SaveFolder) then
makefolder(_0x87E9.SaveFolder)
end
writefile(_0x87E9.SaveFile, key)
end)
end
local function _0x1F92()
local _0xE44F, _0x71D2 = pcall(function()
if isfile and isfile(_0x87E9.SaveFile) then
return readfile(_0x87E9.SaveFile)
end
end)
if _0xE44F and type(_0x71D2) ==string.char(115,116,114,105,110,103)and #_0x71D2 > 3 then
return (_0x71D2:gsub(string.char(37,115,43),""))
end
endlocal function _0x6945()pcall(function()
local _0xA8EE = getgenv().Settings or _G.Settings or Settings
if type(_0xA8EE) ==string.char(116,97,98,108,101)then
for _0x71D2, v in pairs(_0xA8EE) do
if v == true then
_0xA8EE[_0x71D2] = false
end
end
end
end)
end
local function _0x071A(_0xF8BC)
getgenv().NoxLicense = _0xF8BC
getgenv().Key = _0xF8BC.Key
local _0xA35D = _0xDF3B(_0x87E9.UIURL)
if not _0xA35D then
return false,string.char(75,104,111,110,103,32,116,97,105,32,100,117,111,99,32,66,103,100,85,73,46,108,117,97)end
local _0x7B08, _0x3AB0 = loadstring(_0xA35D)
if not _0x7B08 then
return false,string.char(66,103,100,85,73,32,108,111,105,58,32).. tostring(_0x3AB0)
end
local _0xE44F, _0x2CDA = pcall(_0x7B08)
if not _0xE44F or type(_0x2CDA) ~=string.char(116,97,98,108,101)then
return false,string.char(66,103,100,85,73,32,108,111,105,58,32).. tostring(_0x2CDA)
end
_0x2CDA.OnExpired = function()
_0x6945()
pcall(function()
_0x2CDA.CreateNoti({ Title = _0x87E9.Name, Desc =string.char(75,101,121,32,104,101,116,32,104,97,110,32,47,32,98,105,32,116,104,117,32,104,111,105,46,32,83,99,114,105,112,116,32,100,97,32,100,117,110,103,46), ShowTime = 6 })
end)
task.wait(1.2)
pcall(function()
if _0x2CDA.Main then
_0x2CDA.Main.Destroy()
end
end)
getgenv().NoxLicense = nil
end
getgenv().NoxUILib = _0x2CDA
local _0xDD8A = _0xDF3B(_0x87E9.MainURL)
if not _0xDD8A then
return false,string.char(75,104,111,110,103,32,116,97,105,32,100,117,111,99,32,66,103,100,95,77,97,105,110,46,108,117,97)end
local _0xEC17, _0xE185 = loadstring(_0xDD8A)
if not _0xEC17 then
return false,string.char(77,97,105,110,32,108,111,105,58,32).. tostring(_0xE185)
end
task.spawn(function()
local _0x350F, _0x3243 = pcall(_0xEC17)
if not _0x350F then
warn(string.char(91,66,103,100,93,32,109,97,105,110,32,101,114,114,111,114,58), _0x3243)
end
end)task.spawn(function()
while getgenv().NoxLicense do
task.wait(_0x87E9.RecheckMinutes * 60)
if not getgenv().NoxLicense then
break
end
local _0xEAE8, _0x5452 = _0xBEC9(_0xF8BC.Key)
if not _0xEAE8 and tostring(_0x5452):find(string.char(107,101,116,32,110,111,105)) == nil then
if _0x2CDA.OnExpired then
_0x2CDA.OnExpired()
end
break
elseif _0xEAE8 then
_0xF8BC.Expires = _0x5452.Expires
_0xF8BC.Offset = _0x5452.Offset
_0xF8BC.Plan = _0x5452.Plan
end
end
end)
return true
endlocal _0x197C = _0x362A
pcall(function()
if gethui then
_0x197C = gethui()
end
end)
pcall(function()
local _0xD63A = _0x197C:FindFirstChild(string.char(66,103,100,75,101,121,76,111,103,105,110))
if _0xD63A then
_0xD63A:Destroy()
end
end)
local _0xC2B0 = _0x1A70(string.char(83,99,114,101,101,110,71,117,105), {
Name =string.char(66,103,100,75,101,121,76,111,103,105,110),
ResetOnSpawn = false,
IgnoreGuiInset = true,
DisplayOrder = 1000,
ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
})
pcall(function()
if syn and syn.protect_gui then
syn.protect_gui(_0xC2B0)
end
end)
_0xC2B0.Parent = _0x197C
local _0xF6A4 = _0x1A70(string.char(70,114,97,109,101), {
BackgroundColor3 = Color3.new(0, 0, 0),
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 1, 0),
BorderSizePixel = 0,
}, _0xC2B0)
_0xBD5F(_0xF6A4, TweenInfo.new(0.5), { BackgroundTransparency = 0.45 })
local _0x8238 = _0x1A70(string.char(70,114,97,109,101), {
BackgroundTransparency = 1,
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.5, 0, 0.5, 0),
Size = UDim2.new(0, 420, 0, 360),
}, _0xC2B0)
local _0xE7C2 = _0x1A70(string.char(85,73,83,99,97,108,101), { _0xE7C2 = 0.2 }, _0x8238)
local _0x8BA2 = _0x1A70(string.char(67,97,110,118,97,115,71,114,111,117,112), {
BackgroundColor3 = _0x1AC0.Bg,
Size = UDim2.new(1, 0, 1, 0),
GroupTransparency = 1,
BorderSizePixel = 0,
}, _0x8238)
_0x3FC6(_0x8BA2, 20)
local _0x09EF = _0x1A70(string.char(85,73,83,116,114,111,107,101), {
Color = Color3.new(1, 1, 1),
Thickness = 2,
Transparency = 0.1,
ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
}, _0x8BA2)
local _0xA597 = _0x1A70(string.char(85,73,71,114,97,100,105,101,110,116), {
Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromRGB(170, 100, 255)),
ColorSequenceKeypoint.new(0.5, Color3.fromRGB(60, 36, 120)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(170, 100, 255)),
}),
}, _0x09EF)local _0x66DF = {}
for i = 1, 3 do
local _0x9859 = _0x1A70(string.char(70,114,97,109,101), {
BackgroundColor3 = i == 2 and Color3.fromRGB(110, 70, 230) or Color3.fromRGB(170, 90, 240),
BackgroundTransparency = 0.82,
AnchorPoint = Vector2.new(0.5, 0.5),
Size = UDim2.new(0, 150 + i * 30, 0, 150 + i * 30),
Position = UDim2.new(0.2 + i * 0.25, 0, 0.1 + i * 0.25, 0),
BorderSizePixel = 0,
ZIndex = 1,
}, _0x8BA2)
_0x3FC6(_0x9859, 200)
_0x66DF[i] = { f = _0x9859, p = i * 2.1, bx = 0.2 + i * 0.25, by = 0.1 + i * 0.25 }
end
local _0x676F = _0x1A70(string.char(70,114,97,109,101), {
BackgroundColor3 = _0x1AC0.Accent,
AnchorPoint = Vector2.new(0.5, 0),
Position = UDim2.new(0.5, 0, 0, 28),
Size = UDim2.new(0, 64, 0, 64),
BorderSizePixel = 0,
ZIndex = 3,
}, _0x8BA2)
_0x3FC6(_0x676F, 32)
_0x1A70(string.char(85,73,71,114,97,100,105,101,110,116), {
Color = ColorSequence.new(Color3.fromRGB(196, 130, 255), Color3.fromRGB(84, 48, 190)),
Rotation = 45,
}, _0x676F)
local _0x875C = _0x1A70(string.char(85,73,83,116,114,111,107,101), { Color = Color3.fromRGB(210, 170, 255), Thickness = 3, Transparency = 0.4 }, _0x676F)
_0x972A(_0x676F, {
Text =string.char(78),
Font = Enum.Font.GothamBlack,
TextSize = 34,
Size = UDim2.new(1, 0, 1, 0),
ZIndex = 4,
})
_0x972A(_0x8BA2, {
Text =string.char(78,79,88,32,72,85,66),
Font = Enum.Font.GothamBlack,
TextSize = 24,
Position = UDim2.new(0, 0, 0, 104),
Size = UDim2.new(1, 0, 0, 30),
ZIndex = 3,
})
local _0x912A = _0x972A(_0x8BA2, {
Text =string.char(78,104,97,112,32,107,101,121,32,100,101,32,116,105,101,112,32,116,117,99),
TextColor3 = _0x1AC0.Sub,
TextSize = 13,
Position = UDim2.new(0, 0, 0, 134),
Size = UDim2.new(1, 0, 0, 18),
ZIndex = 3,
})
local _0x070F = _0x1A70(string.char(70,114,97,109,101), {
BackgroundColor3 = Color3.fromRGB(18, 16, 28),
Position = UDim2.new(0, 36, 0, 172),
Size = UDim2.new(1, -72, 0, 44),
BorderSizePixel = 0,
ZIndex = 3,
}, _0x8BA2)
_0x3FC6(_0x070F, 12)
local _0x5BF0 = _0x1A70(string.char(85,73,83,116,114,111,107,101), { Color = _0x1AC0.Stroke, Thickness = 1.2 }, _0x070F)
_0x972A(_0x070F, {
Text =string.char(239,191,189,239,191,189),
TextSize = 16,
Position = UDim2.new(0, 8, 0, 0),
Size = UDim2.new(0, 30, 1, 0),
ZIndex = 4,
})
local _0xC33C = _0x1A70(string.char(84,101,120,116,66,111,120), {
BackgroundTransparency = 1,
Font = Enum.Font.GothamMedium,
PlaceholderText =string.char(78,79,88,45,88,88,88,88,45,88,88,88,88,45,88,88,88,88),
PlaceholderColor3 = _0x1AC0.Sub,
Text ="",
TextColor3 = _0x1AC0.Text,
TextSize = 14,
ClearTextOnFocus = false,
ClipsDescendants = true,
TextXAlignment = Enum.TextXAlignment.Left,
Position = UDim2.new(0, 42, 0, 0),
Size = UDim2.new(1, -52, 1, 0),
ZIndex = 4,
}, _0x070F)
_0xC33C.Focused:Connect(function()
_0xBD5F(_0x5BF0, TweenInfo.new(0.2), { Color = _0x1AC0.Accent })
end)
_0xC33C.FocusLost:Connect(function()
_0xBD5F(_0x5BF0, TweenInfo.new(0.2), { Color = _0x1AC0.Stroke })
end)local _0x83A2 = true
local _0xA14F = _0x1A70(string.char(84,101,120,116,66,117,116,116,111,110), {
BackgroundTransparency = 1,
Text ="",
Position = UDim2.new(0, 36, 0, 226),
Size = UDim2.new(0, 160, 0, 24),
ZIndex = 3,
}, _0x8BA2)
local _0x1A8C = _0x1A70(string.char(70,114,97,109,101), {
BackgroundColor3 = _0x1AC0.Accent,
Size = UDim2.new(0, 34, 0, 18),
Position = UDim2.new(0, 0, 0.5, -9),
BorderSizePixel = 0,
ZIndex = 4,
}, _0xA14F)
_0x3FC6(_0x1A8C, 9)
local _0xEAC2 = _0x1A70(string.char(70,114,97,109,101), {
BackgroundColor3 = Color3.new(1, 1, 1),
Size = UDim2.new(0, 14, 0, 14),
Position = UDim2.new(1, -16, 0.5, -7),
BorderSizePixel = 0,
ZIndex = 5,
}, _0x1A8C)
_0x3FC6(_0xEAC2, 7)
_0x972A(_0xA14F, {
Text =string.char(76,117,117,32,107,101,121),
TextColor3 = _0x1AC0.Sub,
TextSize = 12,
TextXAlignment = Enum.TextXAlignment.Left,
Position = UDim2.new(0, 44, 0, 0),
Size = UDim2.new(1, -44, 1, 0),
ZIndex = 4,
})
_0xA14F.MouseButton1Click:Connect(function()
_0x83A2 = not _0x83A2
_0xBD5F(_0x1A8C, TweenInfo.new(0.25), { BackgroundColor3 = _0x83A2 and _0x1AC0.Accent or Color3.fromRGB(58, 55, 74) })
_0xBD5F(_0xEAC2, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
Position = _0x83A2 and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7),
})
end)
local _0x4FA5 = _0x972A(_0x8BA2, {
Text ="",
TextColor3 = _0x1AC0.Sub,
TextSize = 12,
Position = UDim2.new(0, 20, 0, 252),
Size = UDim2.new(1, -40, 0, 18),
ZIndex = 3,
})
local function _0xFA65(txt, x, w, primary)
local _0x024F = _0x1A70(string.char(84,101,120,116,66,117,116,116,111,110), {
BackgroundColor3 = primary and _0x1AC0.Accent2 or Color3.fromRGB(32, 29, 46),
Position = UDim2.new(0, x, 0, 280),
Size = UDim2.new(0, w, 0, 44),
Text = txt,
Font = Enum.Font.GothamBold,
TextSize = 14,
TextColor3 = _0x1AC0.Text,
AutoButtonColor = false,
ZIndex = 3,
}, _0x8BA2)
_0x3FC6(_0x024F, 12)
if primary then
_0x1A70(string.char(85,73,71,114,97,100,105,101,110,116), {
Color = ColorSequence.new(Color3.fromRGB(160, 92, 250), Color3.fromRGB(100, 56, 205)),
Rotation = 90,
}, _0x024F)
else
_0x1A70(string.char(85,73,83,116,114,111,107,101), { Color = _0x1AC0.Stroke, Thickness = 1 }, _0x024F)
end
local _0x454B = _0x024F.Size
_0x024F.MouseEnter:Connect(function()
_0xBD5F(_0x024F, TweenInfo.new(0.15), { Size = UDim2.new(0, w + 6, 0, 46), Position = UDim2.new(0, x - 3, 0, 279) })
end)
_0x024F.MouseLeave:Connect(function()
_0xBD5F(_0x024F, TweenInfo.new(0.15), { Size = _0x454B, Position = UDim2.new(0, x, 0, 280) })
end)
_0x024F.MouseButton1Down:Connect(function()
_0xBD5F(_0x024F, TweenInfo.new(0.08), { Size = UDim2.new(0, w - 8, 0, 40), Position = UDim2.new(0, x + 4, 0, 282) })
end)
_0x024F.MouseButton1Up:Connect(function()
_0xBD5F(_0x024F, TweenInfo.new(0.5, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), { Size = UDim2.new(0, w, 0, 44), Position = UDim2.new(0, x, 0, 280) })
end)
return _0x024F
end
local _0x67D1 = _0xFA65(string.char(86,101,114,105,102,121,32,75,101,121), 36, 208, true)
local _0x0262 = _0xFA65(string.char(71,101,116,32,75,101,121), 254, 130, false)
_0x972A(_0x8BA2, {
Text =string.char(66,103,100,32,72,117,98,32,32,226,128,162,32,32,72,87,73,68,32).. (_0xA383 ~=""and _0xA383:sub(1, 8) orstring.char(110,47,97)),
TextColor3 = Color3.fromRGB(100, 96, 124),
TextSize = 11,
Position = UDim2.new(0, 0, 1, -26),
Size = UDim2.new(1, 0, 0, 16),
ZIndex = 3,
})
local _0x7476 = _0x1A70(string.char(84,101,120,116,66,117,116,116,111,110), {
BackgroundTransparency = 1,
Text =string.char(226,156,149),
TextColor3 = _0x1AC0.Sub,
Font = Enum.Font.GothamMedium,
TextSize = 15,
AnchorPoint = Vector2.new(1, 0),
Position = UDim2.new(1, -14, 0, 10),
Size = UDim2.new(0, 28, 0, 28),
ZIndex = 6,
}, _0x8BA2)local _0x1E61 = true
local _0x978D = tick()
local _0xF61F
_0xF61F = _0x0621.RenderStepped:Connect(function()
if not _0x1E61 then
_0xF61F:Disconnect()
return
end
local _0x29A9 = tick() - _0x978D
_0xA597.Rotation = (_0x29A9 * 70) % 360
_0x875C.Transparency = 0.45 + 0.3 * math.sin(_0x29A9 * 2.2)
for _, _0x9859 in ipairs(_0x66DF) do
_0x9859.f.Position = UDim2.new(_0x9859.bx + 0.12 * math.sin(_0x29A9 * 0.6 + _0x9859.p), 0, _0x9859.by + 0.1 * math.cos(_0x29A9 * 0.5 + _0x9859.p), 0)
end
end)
local function _0x8DCA(txt, col)
_0x4FA5.Text = txt
_0x4FA5.TextColor3 = col or _0x1AC0.Sub
end
local function _0x4A82()
local _0x454B = _0x8238.Position
for i = 1, 6 do
local _0xA3A7 = (i % 2 == 0 and 1 or -1) * (14 - i * 2)
_0xBD5F(_0x8238, TweenInfo.new(0.045), { Position = UDim2.new(_0x454B.X.Scale, _0x454B.X.Offset + _0xA3A7, _0x454B.Y.Scale, _0x454B.Y.Offset) })
task.wait(0.045)
end
_0xBD5F(_0x8238, TweenInfo.new(0.15, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = _0x454B })
end
local function _0x40AD()
_0x8238.Visible = true
_0xBD5F(_0x8BA2, TweenInfo.new(0.3), { GroupTransparency = 0 })
_0xBD5F(_0xE7C2, TweenInfo.new(0.8, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), { _0xE7C2 = 1 })
end
local function _0xC2BA(done)
_0xBD5F(_0xE7C2, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.In), { _0xE7C2 = 0.05 })
_0xBD5F(_0x8BA2, TweenInfo.new(0.35), { GroupTransparency = 1 })
_0xBD5F(_0xF6A4, TweenInfo.new(0.4), { BackgroundTransparency = 1 })
task.delay(0.45, function()
_0x1E61 = false
_0xC2B0:Destroy()
if done then
done()
end
end)
end
_0x7476.MouseButton1Click:Connect(function()
getgenv().NoxLoaderRunning = nil
_0xC2BA()
end)do
local _0x48B6, _0x02B5, _0x6596
_0x8BA2.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
if not _0xC33C:IsFocused() then
_0x48B6 = true
_0x02B5 = i.Position
_0x6596 = _0x8238.Position
end
end
end)
_0x2420.InputChanged:Connect(function(i)
if _0x48B6 and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
local _0x5A0D = i.Position - _0x02B5
_0x8238.Position = UDim2.new(_0x6596.X.Scale, _0x6596.X.Offset + _0x5A0D.X, _0x6596.Y.Scale, _0x6596.Y.Offset + _0x5A0D.Y)
end
end)
_0x2420.InputEnded:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
_0x48B6 = false
end
end)
endlocal _0xE988 = false
local function _0x034F(key, silent)
if _0xE988 then
return
end
_0xE988 = true
_0x67D1.Text =string.char(67,104,101,99,107,105,110,103,46,46,46)local _0x74FD = true
task.spawn(function()
local _0xB052 = 0
while _0x74FD do
_0xB052 = _0xB052 % 3 + 1
_0x8DCA(string.char(68,97,110,103,32,107,105,101,109,32,116,114,97,32,107,101,121).. string.rep(string.char(46), _0xB052), _0x1AC0.Sub)
task.wait(0.3)
end
end)
local _0xE44F, _0x5452 = _0xBEC9(key)
_0x74FD = false
if not _0xE44F then
_0x67D1.Text =string.char(86,101,114,105,102,121,32,75,101,121)_0xE988 = false
_0x8DCA(tostring(_0x5452), _0x1AC0.Bad)
_0xBD5F(_0x5BF0, TweenInfo.new(0.2), { Color = _0x1AC0.Bad })
task.spawn(_0x4A82)
task.delay(1.2, function()
_0xBD5F(_0x5BF0, TweenInfo.new(0.3), { Color = _0x1AC0.Stroke })
end)
if silent then
pcall(function()
if isfile and isfile(_0x87E9.SaveFile) then
delfile(_0x87E9.SaveFile)
end
end)
end
return
end
local _0xF8BC = _0x5452
if _0x83A2 then
_0xB00C(_0xF8BC.Key)
end
local _0x878D = _0xF8BC.Expires > 0 and math.max(0, _0xF8BC.Expires - (os.time() + _0xF8BC.Offset)) or nil
local _0xBE26 = _0x878D and string.format(string.char(84,104,97,110,104,32,99,111,110,103,32,45,32,99,111,110,32,37,100,32,110,103,97,121,32,37,100,32,103,105,111), math.floor(_0x878D / 86400), math.floor(_0x878D % 86400 / 3600))
orstring.char(84,104,97,110,104,32,99,111,110,103,32,45,32,107,101,121,32,118,105,110,104,32,118,105,101,110)_0x8DCA(_0xBE26, _0x1AC0.Good)
_0x67D1.Text =string.char(76,111,97,100,105,110,103,46,46,46)_0xBD5F(_0x5BF0, TweenInfo.new(0.3), { Color = _0x1AC0.Good })
_0xBD5F(_0x875C, TweenInfo.new(0.3), { Color = _0x1AC0.Good })
task.wait(0.8)
local _0x415C, _0x0EA7
_0xC2BA(function()
_0x415C, _0x0EA7 = _0x071A(_0xF8BC)
if not _0x415C then
warn(string.char(91,78,111,120,93,32).. tostring(_0x0EA7))
getgenv().NoxLoaderRunning = nil
pcall(function()
game:GetService(string.char(83,116,97,114,116,101,114,71,117,105)):SetCore(string.char(83,101,110,100,78,111,116,105,102,105,99,97,116,105,111,110), {
Title = _0x87E9.Name,
Text = tostring(_0x0EA7),
Duration = 8,
})
end)
else
getgenv().NoxLoaderRunning = nil
end
end)
end
_0x67D1.MouseButton1Click:Connect(function()
_0x034F(_0xC33C.Text, false)
end)
_0xC33C.FocusLost:Connect(function(enter)
if enter then
_0x034F(_0xC33C.Text, false)
end
end)
_0x0262.MouseButton1Click:Connect(function()
if setclipboard then
setclipboard(_0x87E9.GetKeyURL)
_0x8DCA(string.char(68,97,32,99,111,112,121,32,108,105,110,107,32,108,97,121,32,107,101,121,32,118,97,111,32,99,108,105,112,98,111,97,114,100), _0x1AC0.Good)
else
_0x8DCA(_0x87E9.GetKeyURL, _0x1AC0.Sub)
end
end)
_0x40AD()task.spawn(function()
task.wait(0.9)
local _0x34FC = getgenv().Key
if type(_0x34FC) ~=string.char(115,116,114,105,110,103)or _0x34FC ==""or _0x34FC:match(string.char(94,48,43,36)) then
_0x34FC = _0x1F92()
end
if _0x34FC and _0x34FC ~=""then
_0xC33C.Text = _0x34FC
_0x034F(_0x34FC, true)
end
end)
