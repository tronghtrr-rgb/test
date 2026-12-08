-- ============================================================
--  VANTRONG HUB  |  Rebrand loader (Teddy Hub -> VANTRONG HUB)
--  Khong sua file goc: doi ten ngay tren UI luc chay.
-- ============================================================
local SOURCE_URL = "https://raw.githubusercontent.com/teddyhubdev/diepvy/refs/heads/main/BloxFruits.lua"

local BRAND = {
	["teddy hub"] = "VANTRONG HUB",
	["teddyhub"] = "VANTRONGHUB",
	["teddy"] = "VANTRONG",
	["diep vy"] = "VANTRONG",
	["diepvy"] = "VANTRONG",
}
local TERMS = { "teddy hub", "teddyhub", "diep vy", "diepvy", "teddy" }

local function rebrand(text)
	if type(text) ~= "string" or #text == 0 then return text end
	if text:find("://", 1, true) or text:find("www.", 1, true) then return text end
	local lower = text:lower()
	local parts, pos = {}, 1
	while true do
		local bestA, bestB, bestTo
		for _, term in ipairs(TERMS) do
			local a, b = lower:find(term, pos, true)
			if a and (not bestA or a < bestA or (a == bestA and b > bestB)) then
				bestA, bestB, bestTo = a, b, BRAND[term]
			end
		end
		if not bestA then break end
		parts[#parts + 1] = text:sub(pos, bestA - 1)
		parts[#parts + 1] = bestTo
		pos = bestB + 1
	end
	parts[#parts + 1] = text:sub(pos)
	local out = table.concat(parts)
	return out
end

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local env = (type(getgenv) == "function" and getgenv()) or _G

local watched = setmetatable({}, { __mode = "k" })
local stats = { texts = 0, labels = 0 }

local function fixLabel(obj)
	if not obj or not obj.Parent then return end
	local ok, changed = pcall(function()
		local t = obj.Text
		local n = rebrand(t)
		if n ~= t then obj.Text = n; return true end
		if obj.ClassName == "TextBox" then
			local p = obj.PlaceholderText
			local np = rebrand(p)
			if np ~= p then obj.PlaceholderText = np; return true end
		end
		return false
	end)
	if ok and changed then stats.texts = stats.texts + 1 end
end

local function watch(obj)
	if watched[obj] then return end
	watched[obj] = true
	pcall(function()
		obj:GetPropertyChangedSignal("Text"):Connect(function() fixLabel(obj) end)
	end)
	if obj.ClassName == "TextBox" then
		pcall(function()
			obj:GetPropertyChangedSignal("PlaceholderText"):Connect(function() fixLabel(obj) end)
		end)
	end
end

local function isTextObject(obj)
	return obj.ClassName == "TextLabel" or obj.ClassName == "TextButton" or obj.ClassName == "TextBox"
end

local function walk(root, budget)
	if not root then return 0 end
	local queue, head, seen = { root }, 1, 0
	while head <= #queue and seen < budget do
		local obj = queue[head]
		head = head + 1
		seen = seen + 1
		local ok, cls = pcall(function() return obj.ClassName end)
		if ok then
			if isTextObject(obj) then
				stats.labels = stats.labels + 1
				watch(obj)
				fixLabel(obj)
			end
			local okc, kids = pcall(function() return obj:GetChildren() end)
			if okc and kids then
				for _, kid in ipairs(kids) do queue[#queue + 1] = kid end
			end
		end
	end
	return seen
end

local function roots()
	local list = {}
	if type(gethui) == "function" then
		local ok, hui = pcall(gethui)
		if ok and hui then list[#list + 1] = hui end
	end
	local ok2, core = pcall(function() return game:GetService("CoreGui") end)
	if ok2 and core then list[#list + 1] = core end
	local pg = player:FindFirstChildOfClass("PlayerGui")
	if pg then list[#list + 1] = pg end
	return list
end

local function scanOnce()
	for _, root in ipairs(roots()) do
		pcall(walk, root, 4000)
	end
end

local running = true
env.VANTRONG_REBRAND_STOP = function()
	running = false
end

local function loop()
	while running do
		pcall(scanOnce)
		task.wait(0.45)
	end
end

if type(task) == "table" and type(task.spawn) == "function" then
	task.spawn(loop)
else
	spawn(loop)
end

-- tai va chay hub goc
local okFetch, src = pcall(function()
	return game:HttpGet(SOURCE_URL)
end)
if not okFetch or type(src) ~= "string" or #src < 100 then
	warn("[VANTRONG HUB] Khong tai duoc script goc. Kiem tra mang / executors HttpGet.")
	return
end

local compile = loadstring or load
local fn, err = compile(src)
if not fn then
	warn("[VANTRONG HUB] Loi compile: " .. tostring(err))
	return
end

local okRun, errRun = pcall(fn)
if not okRun then
	warn("[VANTRONG HUB] Loi runtime: " .. tostring(errRun))
end

task.wait(0.3)
pcall(scanOnce)
print(string.format("[VANTRONG HUB] Da doi ten: %d chuoi", stats.texts))
