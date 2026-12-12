local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local TextService = game:GetService("TextService")
local LP = Players.LocalPlayer

local AvatarImageId = "rbxassetid://83125797391597"

-- ===== 执行器兼容 =====
local function httpGet(url)
    local req = request or http_request or (syn and syn.request)
    if req then
        local ok, res = pcall(req, { Url = url, Method = "GET" })
        if ok and type(res) == "table" and res.Body then return res.Body end
    end
    local ok, body = pcall(function() return game:HttpGet(url) end)
    if ok then return body end
    error("HTTP GET failed")
end
local function queueTeleport(code)
    local qot = queue_on_teleport or queueonteleport or (syn and syn.queue_on_teleport)
    if qot then pcall(qot, code) end
end

if getgenv then
    if type(getgenv().SA_HUB_DESTROY) == "function" then pcall(getgenv().SA_HUB_DESTROY) end
    getgenv().SA_HUB_LOADED = true
end

local GlobalConns = {}
local function trackConn(c) table.insert(GlobalConns, c) return c end
local uiToggles = {}

local Theme = {
    bg = Color3.fromRGB(16, 18, 26),
    bgTrans = 0.35,
    itemBg = Color3.fromRGB(255, 255, 255),
    itemTrans = 0.92,
    text = Color3.fromRGB(255, 255, 255),
    subtext = Color3.fromRGB(150, 160, 180),
    accent = Color3.fromRGB(0, 150, 255),
    accent2 = Color3.fromRGB(160, 100, 255),
    danger = Color3.fromRGB(255, 69, 58),
    success = Color3.fromRGB(50, 255, 150),
    W = 692, H = 480, SIDEBAR_W = 184, RADIUS = 14,
    fontBold = Enum.Font.SourceSansBold,
    fontSemi = Enum.Font.SourceSansSemibold,
    font = Enum.Font.SourceSans,
}

local function new(class, props, parent)
    local inst = Instance.new(class)
    for k, v in pairs(props or {}) do inst[k] = v end
    if parent then inst.Parent = parent end
    return inst
end

local function corner(parent, radius) return new("UICorner", { CornerRadius = UDim.new(0, radius or Theme.RADIUS) }, parent) end
local function stroke(parent, color, transparency, thickness)
    return new("UIStroke", { Color = color or Color3.fromRGB(255, 255, 255), Transparency = transparency or 0.6, Thickness = thickness or 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, parent)
end
local function tween(inst, time, props, style, dir)
    local t = TweenService:Create(inst, TweenInfo.new(time, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props)
    t:Play()
    return t
end
local function frosted(parent, radius, transparency)
    local f = new("Frame", { BackgroundColor3 = Theme.bg, BackgroundTransparency = transparency or Theme.bgTrans, BorderSizePixel = 0 }, parent)
    corner(f, radius or Theme.RADIUS)

    local sheen = new("Frame", { Size = UDim2.new(1, 0, 0.4, 0), BackgroundColor3 = Color3.fromRGB(255, 255, 255), BackgroundTransparency = 1, BorderSizePixel = 0 }, f)
    corner(sheen, (radius or Theme.RADIUS) - 1)
    new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0.00, 0.9), NumberSequenceKeypoint.new(1.00, 1.00) }) }, sheen)

    local strokeGrad = new("UIGradient", { Rotation = 90 }, stroke(f, Color3.fromRGB(255, 255, 255), 0.2, 1.5))
    strokeGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(200, 220, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))
    })
    strokeGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.2),
        NumberSequenceKeypoint.new(1, 0.7)
    })
    return f
end

local function getGuiParent()
    if gethui then
        local ok, hui = pcall(gethui)
        if ok and hui then return hui end
    end
    local ok, cg = pcall(function() return game:GetService("CoreGui") end)
    if ok and cg then return cg end
    return LP:WaitForChild("PlayerGui")
end

local gui = new("ScreenGui", { Name = tostring(math.random(100000, 999999)) .. "_Config", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, IgnoreGuiInset = true })
gui.Parent = getGuiParent()

pcall(function()
    if syn and syn.protect_gui then syn.protect_gui(gui) end
    if protectgui then protectgui(gui) end
    if fluxus and fluxus.protect_gui then fluxus.protect_gui(gui) end
    if xeno and xeno.protect_gui then xeno.protect_gui(gui) end
end)

local uiScale = new("UIScale", { Scale = 1 }, gui)
local function updateScale()
    local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
    local sc = math.min(vp.X / (Theme.W + 40), vp.Y / (Theme.H + 40))
    uiScale.Scale = math.min(sc, 1)
end
updateScale()
if workspace.CurrentCamera then trackConn(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale)) end

--============================================================
-- 🎯 屏幕中心范围圈 (FOV Circle)
--============================================================
local fovCircle = new("Frame", {
    Size = UDim2.new(0, 200, 0, 200),
    Position = UDim2.new(0.5, -100, 0.5, -100),
    BackgroundTransparency = 1,
    Active = false,
    Visible = false,
    ZIndex = 0
}, gui)
local fovCorner = corner(fovCircle, 100)
stroke(fovCircle, Theme.accent, 0.5, 1.5)

local function updateFovCircle(fov)
    fovCircle.Size = UDim2.new(0, fov * 2, 0, fov * 2)
    fovCircle.Position = UDim2.new(0.5, -fov, 0.5, -fov)
    fovCorner.CornerRadius = UDim.new(0, fov)
end

--============================================================
-- 📱 手机端飞行控制
--============================================================
local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
local mobileFlyUI = new("Frame", { Size = UDim2.new(0, 60, 0, 132), Position = UDim2.new(1, -80, 0.5, 0), AnchorPoint = Vector2.new(1, 0.5), BackgroundTransparency = 1, Visible = false, ZIndex = 99 }, gui)
local mobileScale = new("UIScale", { Scale = 1 }, mobileFlyUI)
local function updateMobileScale()
    if not workspace.CurrentCamera then return end
    local vp = workspace.CurrentCamera.ViewportSize
    local sc = vp.Y / 500
    mobileScale.Scale = math.clamp(sc, 0.8, 1.2)
end
updateMobileScale()
if workspace.CurrentCamera then trackConn(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateMobileScale)) end

local function createFlyBtn(parent, text, yPos, color1, color2, callback)
    local btn = new("TextButton", { Size = UDim2.new(0, 60, 0, 60), Position = UDim2.new(0, 0, 0, yPos), BackgroundColor3 = Theme.bg, BackgroundTransparency = 0.2, Text = "", AutoButtonColor = false, ZIndex = 100 }, parent)
    corner(btn, 30); stroke(btn, Color3.fromRGB(255, 255, 255), 0.4, 2)
    local bg = new("Frame", { Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = color1, BackgroundTransparency = 0.5, BorderSizePixel = 0, ZIndex = 100 }, btn)
    corner(bg, 30)
    new("UIGradient", { Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, color1), ColorSequenceKeypoint.new(1, color2) }), Rotation = 90 }, bg)
    local shadow = new("Frame", { Size = UDim2.new(0.8, 0, 0.2, 0), Position = UDim2.new(0.1, 0, 0.7, 0), BackgroundColor3 = Color3.fromRGB(0, 0, 0), BackgroundTransparency = 0.5, BorderSizePixel = 0, ZIndex = 101 }, btn)
    corner(shadow, 15)
    local label = new("TextLabel", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Font = Theme.fontBold, Text = text, TextSize = 24, TextColor3 = Color3.fromRGB(255, 255, 255), ZIndex = 102 }, btn)
    new("UIStroke", { Color = Color3.fromRGB(0, 0, 0), Transparency = 0.5, Thickness = 1.5 }, label)
    trackConn(btn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch then
            tween(btn, 0.1, { Size = UDim2.new(0, 54, 0, 54), Position = UDim2.new(0, 3, 0, yPos + 3) })
            tween(label, 0.1, { TextSize = 20 })
            if callback then callback(true) end
        end
    end))
    trackConn(btn.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch then
            tween(btn, 0.2, { Size = UDim2.new(0, 60, 0, 60), Position = UDim2.new(0, 0, 0, yPos) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
            tween(label, 0.2, { TextSize = 24 })
            if callback then callback(false) end
        end
    end))
    return btn
end

local mobileUp, mobileDown = false, false
createFlyBtn(mobileFlyUI, "▲", 0, Theme.accent, Theme.accent2, function(state) mobileUp = state end)
createFlyBtn(mobileFlyUI, "▼", 72, Color3.fromRGB(100, 110, 130), Color3.fromRGB(50, 60, 80), function(state) mobileDown = state end)

--============================================================
-- 主窗口 UI
--============================================================
local FINAL_SIZE = UDim2.new(0, Theme.W, 0, Theme.H)
local FINAL_POS = UDim2.new(0.5, -Theme.W / 2, 0.5, -Theme.H / 2)

local win = frosted(gui, Theme.RADIUS)
win.Size = FINAL_SIZE
win.Position = FINAL_POS
win.ClipsDescendants = false

local ctrlFrame = new("Frame", { Size = UDim2.new(0, 80, 0, 30), Position = UDim2.new(1, -95, 0, 15), BackgroundTransparency = 1, ZIndex = 10 }, win)
local minBtn = new("TextButton", { Size = UDim2.new(0, 30, 0, 30), Position = UDim2.new(0, 0, 0, 0), BackgroundColor3 = Color3.fromRGB(255, 255, 255), BackgroundTransparency = 0.85, Text = "－", Font = Theme.fontBold, TextSize = 18, TextColor3 = Theme.text, AutoButtonColor = false }, ctrlFrame)
corner(minBtn, 15); stroke(minBtn, Color3.fromRGB(255, 255, 255), 0.4, 1)

local closeBtn = new("TextButton", { Size = UDim2.new(0, 30, 0, 30), Position = UDim2.new(0, 42, 0, 0), BackgroundColor3 = Theme.danger, BackgroundTransparency = 0.2, Text = "×", Font = Theme.fontBold, TextSize = 22, TextColor3 = Color3.fromRGB(255, 255, 255), AutoButtonColor = false }, ctrlFrame)
corner(closeBtn, 15); stroke(closeBtn, Color3.fromRGB(255, 255, 255), 0.3, 1)

local sidebar = new("Frame", { Size = UDim2.new(0, Theme.SIDEBAR_W, 1, -24), Position = UDim2.new(0, 12, 0, 12), BackgroundColor3 = Theme.bg, BackgroundTransparency = Theme.bgTrans + 0.1, BorderSizePixel = 0 }, win)
corner(sidebar, 12); stroke(sidebar, Color3.fromRGB(255, 255, 255), 0.5, 1)

local logoFrame = new("Frame", { Size = UDim2.new(0, 140, 0, 80), Position = UDim2.new(0.5, -70, 0, 5), BackgroundTransparency = 1 }, sidebar)
local saText = new("TextLabel", { Size = UDim2.new(1, 0, 0, 40), Position = UDim2.new(0, 0, 0, 5), BackgroundTransparency = 1, Font = Theme.fontBold, Text = "SA", TextSize = 42, TextColor3 = Color3.fromRGB(255, 255, 255) }, logoFrame)
new("UIGradient", { Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Theme.accent), ColorSequenceKeypoint.new(1, Theme.accent2) }), Rotation = 90 }, saText)
new("TextLabel", { Size = UDim2.new(1, 0, 0, 20), Position = UDim2.new(0, 0, 0, 45), BackgroundTransparency = 1, Font = Theme.fontBold, Text = "HUB", TextSize = 22, TextColor3 = Theme.text }, logoFrame)
new("TextLabel", { Size = UDim2.new(1, 0, 0, 16), Position = UDim2.new(0, 0, 0, 86), BackgroundTransparency = 1, Font = Theme.font, Text = "作者：零屿", TextSize = 12, TextColor3 = Theme.subtext, TextXAlignment = Enum.TextXAlignment.Center }, sidebar)

local content = new("Frame", { Size = UDim2.new(1, -Theme.SIDEBAR_W - 36, 1, -24), Position = UDim2.new(0, Theme.SIDEBAR_W + 24, 0, 12), BackgroundColor3 = Theme.bg, BackgroundTransparency = Theme.bgTrans + 0.1, BorderSizePixel = 0, ClipsDescendants = true }, win)
corner(content, 12); stroke(content, Color3.fromRGB(255, 255, 255), 0.5, 1)

local tabs = {}
local tabY = 110
local function switchTab(name)
    for n, t in pairs(tabs) do
        local isActive = (n == name)
        t.page.Visible = isActive
        if t.button then
            tween(t.button, 0.2, { BackgroundTransparency = isActive and 0.85 or 1 })
            if t.button:FindFirstChild("TabText") then tween(t.button.TabText, 0.2, { TextColor3 = isActive and Theme.text or Theme.subtext }) end
            if t.button:FindFirstChild("TabIcon") then
                local icon = t.button.TabIcon
                tween(icon, 0.2, { TextColor3 = isActive and Color3.fromRGB(255, 255, 255) or Theme.subtext, TextStrokeTransparency = isActive and 0 or 1 })
            end
            if t.indicator then tween(t.indicator, 0.2, { Size = isActive and UDim2.new(0, 4, 0.4, 0) or UDim2.new(0, 0, 0, 0), Visible = isActive }) end
        end
    end
end

local function createTab(name, display, iconText)
    local btn = new("TextButton", { Size = UDim2.new(1, -16, 0, 40), Position = UDim2.new(0, 8, 0, tabY), BackgroundColor3 = Theme.itemBg, BackgroundTransparency = 1, BorderSizePixel = 0, Text = "", AutoButtonColor = false }, sidebar)
    corner(btn, 8)
    local icon = new("TextLabel", { Name = "TabIcon", Size = UDim2.new(0, 30, 1, 0), Position = UDim2.new(0, 6, 0, 0), BackgroundTransparency = 1, Font = Theme.fontBold, Text = iconText, TextSize = 16, TextColor3 = Theme.subtext, TextStrokeColor3 = Theme.accent, TextStrokeTransparency = 1, TextXAlignment = Enum.TextXAlignment.Center }, btn)
    local text = new("TextLabel", { Name = "TabText", Size = UDim2.new(1, -44, 1, 0), Position = UDim2.new(0, 42, 0, 0), BackgroundTransparency = 1, Font = Theme.fontSemi, Text = display, TextSize = 14, TextColor3 = Theme.subtext, TextXAlignment = Enum.TextXAlignment.Left }, btn)
    local ind = new("Frame", { Size = UDim2.new(0, 0, 0, 0), Position = UDim2.new(0, -6, 0.5, 0), AnchorPoint = Vector2.new(0, 0.5), BackgroundColor3 = Theme.accent, BorderSizePixel = 0, Visible = false }, btn)
    corner(ind, 2); new("UIGradient", { Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Theme.accent), ColorSequenceKeypoint.new(1, Theme.accent2) }), Rotation = 90 }, ind)
    tabY = tabY + 40 + 4
    local page = new("ScrollingFrame", { Size = UDim2.new(1, -24, 1, -24), Position = UDim2.new(0, 12, 0, 12), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2, ScrollBarImageColor3 = Theme.accent, CanvasSize = UDim2.new(0, 0, 0, 0), Visible = false }, content)
    tabs[name] = { button = btn, page = page, indicator = ind }
    trackConn(btn.MouseButton1Click:Connect(function() switchTab(name) end))
    page:SetAttribute("NextY", 0)
    return page
end

local function updateCanvas(page) local y = page:GetAttribute("NextY") or 0; page.CanvasSize = UDim2.new(0, 0, 0, y + 10) end
local function makeSection(parent, title)
    local y = parent:GetAttribute("NextY") or 0
    local row = new("Frame", { Size = UDim2.new(1, 0, 0, 26), Position = UDim2.new(0, 0, 0, y), BackgroundTransparency = 1 }, parent)
    new("TextLabel", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Font = Theme.fontBold, Text = title, TextSize = 12, TextColor3 = Theme.subtext, TextXAlignment = Enum.TextXAlignment.Left }, row)
    parent:SetAttribute("NextY", y + 26 + 6); updateCanvas(parent)
end

local function makeTextPanel(parent, title, iconText, desc)
    local y = parent:GetAttribute("NextY") or 0
    local row = new("Frame", { Size = UDim2.new(1, 0, 0, 82), Position = UDim2.new(0, 0, 0, y), BackgroundColor3 = Theme.itemBg, BackgroundTransparency = Theme.itemTrans, BorderSizePixel = 0 }, parent)
    corner(row, 10); stroke(row, Color3.fromRGB(255, 255, 255), 0.85, 1)
    local accentBar = new("Frame", { Size = UDim2.new(0, 4, 0.6, 0), Position = UDim2.new(0, 0, 0.2, 0), BackgroundColor3 = Theme.accent, BorderSizePixel = 0 }, row)
    corner(accentBar, 2); new("UIGradient", { Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Theme.accent), ColorSequenceKeypoint.new(1, Theme.accent2) }), Rotation = 90 }, accentBar)
    new("TextLabel", { Size = UDim2.new(0, 30, 0, 30), Position = UDim2.new(0, 14, 0, 12), BackgroundTransparency = 1, Font = Theme.fontBold, Text = iconText, TextSize = 18, TextColor3 = Theme.accent }, row)
    new("TextLabel", { Size = UDim2.new(1, -60, 0, 30), Position = UDim2.new(0, 44, 0, 12), BackgroundTransparency = 1, Font = Theme.fontBold, Text = title, TextSize = 14, TextColor3 = Theme.text, TextXAlignment = Enum.TextXAlignment.Left }, row)
    new("TextLabel", { Size = UDim2.new(1, -60, 0, 30), Position = UDim2.new(0, 44, 0, 40), BackgroundTransparency = 1, Font = Theme.font, Text = desc, TextSize = 12, TextColor3 = Theme.subtext, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left }, row)
    parent:SetAttribute("NextY", y + 82 + 10); updateCanvas(parent)
end

-- 颜色转 Hex（用于 RichText）
local function hex(c)
    return string.format("#%02X%02X%02X",
        math.clamp(math.floor(c.R * 255 + 0.5), 0, 255),
        math.clamp(math.floor(c.G * 255 + 0.5), 0, 255),
        math.clamp(math.floor(c.B * 255 + 0.5), 0, 255))
end

-- 纯文本功能列表（无卡片背景，富文本增强排版）
local function makeTextBlock(parent, items)
    local y = parent:GetAttribute("NextY") or 0
    local usableW = 420
    local accentHex = hex(Theme.accent)
    for _, item in ipairs(items) do
        local descSize = TextService:GetTextSize(item.desc, 12, Theme.font, Vector2.new(usableW, 1000))
        local descH = math.max(descSize.Y, 16) + 4
        local blockH = 22 + descH

        local block = new("Frame", {
            Size = UDim2.new(1, 0, 0, blockH),
            Position = UDim2.new(0, 0, 0, y),
            BackgroundTransparency = 1
        }, parent)

        local bar = new("Frame", {
            Size = UDim2.new(0, 3, 0, blockH - 6),
            Position = UDim2.new(0, 0, 0, 3),
            BackgroundColor3 = Theme.accent,
            BorderSizePixel = 0
        }, block)
        corner(bar, 2)
        new("UIGradient", {
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Theme.accent),
                ColorSequenceKeypoint.new(1, Theme.accent2)
            }),
            Rotation = 90
        }, bar)

        new("TextLabel", {
            Size = UDim2.new(1, -18, 0, 20),
            Position = UDim2.new(0, 14, 0, 0),
            BackgroundTransparency = 1,
            RichText = true,
            Font = Theme.fontBold,
            TextSize = 14,
            TextColor3 = Theme.text,
            Text = string.format('<font color="%s">%s</font>  %s', accentHex, item.icon, item.name),
            TextXAlignment = Enum.TextXAlignment.Left
        }, block)

        new("TextLabel", {
            Size = UDim2.new(1, -18, 0, descH),
            Position = UDim2.new(0, 14, 0, 24),
            BackgroundTransparency = 1,
            Font = Theme.font,
            TextSize = 12,
            TextColor3 = Theme.subtext,
            Text = item.desc,
            TextWrapped = true,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top
        }, block)

        y = y + blockH + 12
    end
    parent:SetAttribute("NextY", y)
    updateCanvas(parent)
end

local function makeToggle(parent, text, default, callback, key)
    local y = parent:GetAttribute("NextY") or 0
    local row = new("Frame", { Size = UDim2.new(1, 0, 0, 46), Position = UDim2.new(0, 0, 0, y), BackgroundColor3 = Theme.itemBg, BackgroundTransparency = Theme.itemTrans, BorderSizePixel = 0 }, parent)
    corner(row, 10); stroke(row, Color3.fromRGB(255, 255, 255), 0.85, 1)
    new("TextLabel", { Size = UDim2.new(1, -70, 1, 0), Position = UDim2.new(0, 14, 0, 0), BackgroundTransparency = 1, Font = Theme.fontSemi, Text = text, TextSize = 14, TextColor3 = Theme.text, TextXAlignment = Enum.TextXAlignment.Left }, row)
    local track = new("Frame", { Size = UDim2.new(0, 46, 0, 24), Position = UDim2.new(1, -60, 0.5, -12), BackgroundColor3 = Color3.fromRGB(80, 85, 100), BackgroundTransparency = 0.2, BorderSizePixel = 0 }, row)
    corner(track, 12); stroke(track, Color3.fromRGB(255, 255, 255), 0.4, 1)
    local knob = new("Frame", { Size = UDim2.new(0, 20, 0, 20), Position = UDim2.new(0, 2, 0.5, -10), BackgroundColor3 = Color3.fromRGB(255, 255, 255), BorderSizePixel = 0 }, track)
    corner(knob, 10); stroke(knob, Color3.fromRGB(0, 0, 0), 0.8, 1)
    new("Frame", { Size = UDim2.new(0.8, 0, 0.3, 0), Position = UDim2.new(0.1, 0, 0.6, 0), BackgroundColor3 = Color3.fromRGB(0, 0, 0), BackgroundTransparency = 0.7, BorderSizePixel = 0 }, knob)
    local state = default or false
    local function apply(silent)
        if state then
            tween(track, 0.2, { BackgroundColor3 = Theme.accent, BackgroundTransparency = 0.2 })
            tween(knob, 0.2, { Position = UDim2.new(1, -22, 0.5, -10) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        else
            tween(track, 0.2, { BackgroundColor3 = Color3.fromRGB(80, 85, 100), BackgroundTransparency = 0.2 })
            tween(knob, 0.2, { Position = UDim2.new(0, 2, 0.5, -10) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        end
        if not silent and callback then task.spawn(callback, state) end
    end
    local click = new("TextButton", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "", AutoButtonColor = false }, row)
    trackConn(click.MouseButton1Click:Connect(function() state = not state; apply(false) end))
    apply(true)
    if key then uiToggles[key] = function(newState, silent) state = newState; apply(silent) end end
    parent:SetAttribute("NextY", y + 46 + 10); updateCanvas(parent)
end

local function makeSlider(parent, text, minVal, maxVal, defVal, callback, formatFn)
    local y = parent:GetAttribute("NextY") or 0
    local row = new("Frame", { Size = UDim2.new(1, 0, 0, 56), Position = UDim2.new(0, 0, 0, y), BackgroundColor3 = Theme.itemBg, BackgroundTransparency = Theme.itemTrans, BorderSizePixel = 0 }, parent)
    corner(row, 10); stroke(row, Color3.fromRGB(255, 255, 255), 0.85, 1)
    new("TextLabel", { Size = UDim2.new(1, -130, 0, 18), Position = UDim2.new(0, 14, 0, 10), BackgroundTransparency = 1, Font = Theme.fontSemi, Text = text, TextSize = 13, TextColor3 = Theme.text, TextXAlignment = Enum.TextXAlignment.Left }, row)
    local valLabel = new("TextLabel", { Size = UDim2.new(0, 100, 0, 18), Position = UDim2.new(1, -114, 0, 10), BackgroundTransparency = 1, Font = Theme.fontBold, Text = "", TextSize = 14, TextColor3 = Theme.accent, TextXAlignment = Enum.TextXAlignment.Right }, row)
    local track = new("Frame", { Size = UDim2.new(1, -28, 0, 8), Position = UDim2.new(0, 14, 0, 38), BackgroundColor3 = Color3.fromRGB(50, 55, 70), BorderSizePixel = 0 }, row)
    corner(track, 4); stroke(track, Color3.fromRGB(255, 255, 255), 0.8, 1)
    local ratio0 = math.clamp((defVal - minVal) / (maxVal - minVal), 0, 1)
    local fill = new("Frame", { Size = UDim2.new(ratio0, 0, 1, 0), BackgroundColor3 = Theme.accent, BorderSizePixel = 0 }, track)
    corner(fill, 4); new("UIGradient", { Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Theme.accent), ColorSequenceKeypoint.new(1, Theme.accent2) }) }, fill)
    local knob = new("Frame", { Size = UDim2.new(0, 20, 0, 20), Position = UDim2.new(ratio0, -10, 0.5, -10), BackgroundColor3 = Color3.fromRGB(255, 255, 255), BorderSizePixel = 0, ZIndex = 2 }, track)
    corner(knob, 10); stroke(knob, Theme.accent, 0, 2)

    local function setRatio(r, fire)
        r = math.clamp(r, 0, 1); local v = minVal + (maxVal - minVal) * r
        fill.Size = UDim2.new(r, 0, 1, 0); knob.Position = UDim2.new(r, -10, 0.5, -10)
        if formatFn then valLabel.Text = formatFn(v) else valLabel.Text = string.format("%.1f", v) end
        if fire and callback then task.spawn(callback, v) end
    end

    local dragging = false
    local hit = new("TextButton", { Size = UDim2.new(1, 0, 0, 24), Position = UDim2.new(0, 0, 0, 30), BackgroundTransparency = 1, Text = "", AutoButtonColor = false }, row)
    trackConn(hit.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            setRatio((input.Position.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), true)
        end
    end))
    trackConn(UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            setRatio((input.Position.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), true)
        end
    end))
    trackConn(UserInputService.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end end))
    setRatio(ratio0, false); parent:SetAttribute("NextY", y + 56 + 10); updateCanvas(parent)
end

local function makeButton(parent, text, callback, danger)
    local y = parent:GetAttribute("NextY") or 0
    local row = new("TextButton", { Size = UDim2.new(1, 0, 0, 44), Position = UDim2.new(0, 0, 0, y), BackgroundColor3 = danger and Theme.danger or Theme.itemBg, BackgroundTransparency = danger and 0.2 or Theme.itemTrans, BorderSizePixel = 0, Font = Theme.fontSemi, Text = text, TextSize = 14, TextColor3 = danger and Color3.fromRGB(255, 255, 255) or Theme.text, AutoButtonColor = false }, parent)
    corner(row, 10); stroke(row, Color3.fromRGB(255, 255, 255), danger and 0.4 or 0.85, 1)
    trackConn(row.MouseEnter:Connect(function() tween(row, 0.12, { BackgroundTransparency = danger and 0.1 or 0.8 }) end))
    trackConn(row.MouseLeave:Connect(function() tween(row, 0.12, { BackgroundTransparency = danger and 0.2 or Theme.itemTrans }) end))
    trackConn(row.MouseButton1Down:Connect(function() tween(row, 0.1, { Size = UDim2.new(0.98, 0, 0, 44), Position = UDim2.new(0.01, 0, 0, y + 2) }) end))
    trackConn(row.MouseButton1Up:Connect(function() tween(row, 0.15, { Size = UDim2.new(1, 0, 0, 44), Position = UDim2.new(0, 0, 0, y) }) end))
    trackConn(row.MouseButton1Click:Connect(function() local ok, err = pcall(callback); if not ok then warn(err) end end))
    parent:SetAttribute("NextY", y + 44 + 10); updateCanvas(parent)
end

local function makeInfoRow(parent, key, value, accent)
    local y = parent:GetAttribute("NextY") or 0
    local row = new("Frame", { Size = UDim2.new(1, 0, 0, 42), Position = UDim2.new(0, 0, 0, y), BackgroundColor3 = Theme.itemBg, BackgroundTransparency = Theme.itemTrans, BorderSizePixel = 0 }, parent)
    corner(row, 10); stroke(row, Color3.fromRGB(255, 255, 255), 0.85, 1)
    new("TextLabel", { Size = UDim2.new(0.35, 0, 1, 0), Position = UDim2.new(0, 14, 0, 0), BackgroundTransparency = 1, Font = Theme.fontSemi, Text = key, TextSize = 13, TextColor3 = Theme.subtext, TextXAlignment = Enum.TextXAlignment.Left }, row)
    new("TextLabel", { Size = UDim2.new(0.65, -14, 1, 0), Position = UDim2.new(0.35, 0, 0, 0), BackgroundTransparency = 1, Font = accent and Theme.fontBold or Theme.fontSemi, Text = value, TextSize = 13, TextColor3 = accent or Theme.text, TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd }, row)
    parent:SetAttribute("NextY", y + 42 + 10); updateCanvas(parent)
end

--============================================================
-- 逻辑与自瞄 (动态输入抢占)
--============================================================
local State = { speed = 16, jump = 50, fly = false, noclip = false, infJump = false, esp = false }
local Fly = { enabled = false, bv = nil, speed = 50 }
local flyKeys = { W = false, A = false, S = false, D = false, Up = false, Down = false }
local noclipConn, infJumpConn

local Aimbot = { enabled = false, smoothness = 15, fov = 300, partIdx = 0 }
local lastInputTime = 0

local function getTargetPart(char)
    if Aimbot.partIdx == 0 then return char:FindFirstChild("Head")
    elseif Aimbot.partIdx == 1 then return char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or char:FindFirstChild("HumanoidRootPart")
    else return char:FindFirstChild("LowerTorso") or char:FindFirstChild("HumanoidRootPart") end
end

trackConn(UserInputService.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        lastInputTime = os.clock()
    end
end))

local function applyWalkSpeed(char) local hum = char and char:FindFirstChildOfClass("Humanoid"); if hum then hum.WalkSpeed = State.speed end end
local function applyJumpPower(char) local hum = char and char:FindFirstChildOfClass("Humanoid"); if hum then hum.UseJumpPower = true; hum.JumpPower = State.jump end end

local espConns = {}
local function attachESP(char)
    if not char or char:FindFirstChild("SAHUB_ESP") then return end
    new("Highlight", { Name = "SAHUB_ESP", FillColor = Theme.danger, FillTransparency = 0.5, OutlineColor = Color3.fromRGB(255, 255, 255), OutlineTransparency = 0 }, char)
end
local function detachESP(char)
    if not char then return end
    for _, c in ipairs(char:GetChildren()) do if c.Name == "SAHUB_ESP" then c:Destroy() end end
end
local function setESP(state)
    State.esp = state
    if state then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LP then attachESP(p.Character); table.insert(espConns, trackConn(p.CharacterAdded:Connect(attachESP))) end
        end
        table.insert(espConns, trackConn(Players.PlayerAdded:Connect(function(p) if p ~= LP then attachESP(p.Character); table.insert(espConns, trackConn(p.CharacterAdded:Connect(attachESP))) end end)))
    else
        for _, c in ipairs(espConns) do if c.Connected then c:Disconnect() end end
        espConns = {}
        for _, p in ipairs(Players:GetPlayers()) do detachESP(p.Character) end
    end
end

local function getAimbotTarget()
    local closest = nil
    local shortest = Aimbot.fov
    local cam = workspace.CurrentCamera
    if not cam then return nil end

    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") and p.Character:FindFirstChildOfClass("Humanoid") and p.Character.Humanoid.Health > 0 then
            if not (LP.Team and p.Team and LP.Team == p.Team) then
                local part = getTargetPart(p.Character)
                if part then
                    local screenPos, onScreen = cam:WorldToViewportPoint(part.Position)
                    if onScreen then
                        local dist = (Vector2.new(screenPos.X, screenPos.Y) - Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)).Magnitude
                        if dist < shortest then
                            shortest = dist
                            closest = part
                        end
                    end
                end
            end
        end
    end
    return closest
end

trackConn(RunService.RenderStepped:Connect(function()
    if not Fly.enabled and not Aimbot.enabled then return end

    local char = LP.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local cam = workspace.CurrentCamera
    if not hrp or not cam then return end

    if Fly.enabled and Fly.bv then
        local move = Vector3.new()
        if isMobile then
            local md = hum and hum.MoveDirection or Vector3.new()
            if md.Magnitude > 0 then move = Vector3.new(md.X, 0, md.Z).Unit * Fly.speed end
            if mobileUp then move = move + Vector3.new(0, Fly.speed, 0) end
            if mobileDown then move = move - Vector3.new(0, Fly.speed, 0) end
        else
            if flyKeys.W then move += cam.CFrame.LookVector end; if flyKeys.S then move -= cam.CFrame.LookVector end
            if flyKeys.A then move -= cam.CFrame.RightVector end; if flyKeys.D then move += cam.CFrame.RightVector end
            if flyKeys.Up then move += Vector3.new(0, 1, 0) end; if flyKeys.Down then move -= Vector3.new(0, 1, 0) end
            if move.Magnitude > 0 then move = move.Unit * Fly.speed end
        end
        Fly.bv.Velocity = move
    end

    if Aimbot.enabled then
        local target = getAimbotTarget()
        if target then
            local currentSmooth = Aimbot.smoothness
            if os.clock() - lastInputTime < 0.15 then
                currentSmooth = math.max(currentSmooth, 80)
            end

            local currentCF = cam.CFrame
            local targetCF = CFrame.new(currentCF.Position, target.Position)

            if currentSmooth <= 0 then
                cam.CFrame = targetCF
            else
                local alpha = math.clamp(1 - currentSmooth / 100, 0.01, 1)
                cam.CFrame = currentCF:Lerp(targetCF, alpha)
            end
        end
    end
end))

trackConn(UserInputService.InputBegan:Connect(function(input, gp)
    if gp or not Fly.enabled or isMobile then return end
    local k = input.KeyCode
    if k == Enum.KeyCode.W then flyKeys.W = true elseif k == Enum.KeyCode.A then flyKeys.A = true elseif k == Enum.KeyCode.S then flyKeys.S = true elseif k == Enum.KeyCode.D then flyKeys.D = true elseif k == Enum.KeyCode.Space then flyKeys.Up = true elseif k == Enum.KeyCode.LeftShift then flyKeys.Down = true end
end))
trackConn(UserInputService.InputEnded:Connect(function(input)
    local k = input.KeyCode
    if k == Enum.KeyCode.W then flyKeys.W = false elseif k == Enum.KeyCode.A then flyKeys.A = false elseif k == Enum.KeyCode.S then flyKeys.S = false elseif k == Enum.KeyCode.D then flyKeys.D = false elseif k == Enum.KeyCode.Space then flyKeys.Up = false elseif k == Enum.KeyCode.LeftShift then flyKeys.Down = false end
end))

local function mountFly()
    local hrp = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart"); if not hrp then return false end
    local old = hrp:FindFirstChild("SAHUB_FLY"); if old then old:Destroy() end
    Fly.bv = new("BodyVelocity", { Name = "SAHUB_FLY", MaxForce = Vector3.new(1e5, 1e5, 1e5), Velocity = Vector3.new() }, hrp)
    return true
end
local function setFly(state)
    Fly.enabled = state
    State.fly = state
    if uiToggles.fly then uiToggles.fly(state, true) end
    if isMobile then mobileFlyUI.Visible = state end
    if state then
        if not mountFly() then task.delay(1, function() if Fly.enabled then mountFly() end end) end
    else
        if Fly.bv then Fly.bv:Destroy(); Fly.bv = nil end
        for k in pairs(flyKeys) do flyKeys[k] = false end
        mobileUp, mobileDown = false, false
    end
end
local function setNoclip(state)
    State.noclip = state
    if state then
        if noclipConn then return end
        noclipConn = trackConn(RunService.Stepped:Connect(function()
            local char = LP.Character; if not char then return end
            for _, part in ipairs(char:GetDescendants()) do if part:IsA("BasePart") then part.CanCollide = false end end
        end))
    else if noclipConn then noclipConn:Disconnect(); noclipConn = nil end end
end
local function setInfJump(state)
    State.infJump = state
    if state then
        if infJumpConn then return end
        infJumpConn = trackConn(UserInputService.JumpRequest:Connect(function() local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid"); if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end end))
    else if infJumpConn then infJumpConn:Disconnect(); infJumpConn = nil end end
end

--============================================================
-- 📄 页面组装
--============================================================
local pageScript = createTab("about", "关于", "[ ! ]")
local authorCard = new("Frame", { Size = UDim2.new(1, 0, 0, 120), Position = UDim2.new(0, 0, 0, 0), BackgroundColor3 = Theme.itemBg, BackgroundTransparency = Theme.itemTrans, BorderSizePixel = 0 }, pageScript)
corner(authorCard, 12)
local authStroke = stroke(authorCard, Theme.accent, 0.2, 2)
new("UIGradient", { Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Theme.accent), ColorSequenceKeypoint.new(1, Theme.accent2) }) }, authStroke)

local avatar = new("ImageLabel", { Size = UDim2.new(0, 72, 0, 72), Position = UDim2.new(0, 16, 0.5, -36), BackgroundColor3 = Color3.fromRGB(40, 45, 60), BorderSizePixel = 0, Image = AvatarImageId, ScaleType = Enum.ScaleType.Crop }, authorCard)
corner(avatar, 36); stroke(avatar, Color3.fromRGB(255, 255, 255), 0.4, 2)
new("TextLabel", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Font = Theme.fontBold, Text = "零", TextSize = 32, TextColor3 = Theme.accent, ZIndex = 0 }, avatar)

new("TextLabel", { Size = UDim2.new(1, -110, 0, 26), Position = UDim2.new(0, 104, 0, 28), BackgroundTransparency = 1, Font = Theme.fontBold, Text = "零屿", TextSize = 22, TextColor3 = Theme.text, TextXAlignment = Enum.TextXAlignment.Left }, authorCard)
new("TextLabel", { Size = UDim2.new(1, -110, 0, 20), Position = UDim2.new(0, 104, 0, 58), BackgroundTransparency = 1, Font = Theme.font, Text = "SA HUB 核心开发者", TextSize = 13, TextColor3 = Theme.subtext, TextXAlignment = Enum.TextXAlignment.Left }, authorCard)
new("TextLabel", { Size = UDim2.new(1, -110, 0, 18), Position = UDim2.new(0, 104, 0, 80), BackgroundTransparency = 1, Font = Theme.fontSemi, Text = "版本 v1.0.0", TextSize = 12, TextColor3 = Theme.accent, TextXAlignment = Enum.TextXAlignment.Left }, authorCard)
pageScript:SetAttribute("NextY", 130)

makeSection(pageScript, "📁 功能目录 (通用基础脚本)")
makeTextBlock(pageScript, {
    { icon = "⚡", name = "移动与物理", desc = "包含自定义行走速度、跳跃高度、飞行模式 (支持手机/电脑) 以及穿墙与无限跳跃。" },
    { icon = "👁️", name = "视觉增强", desc = "提供基础透视、玩家高亮等视觉辅助，可清晰掌握战场动态。" },
    { icon = "🎯", name = "战斗辅助", desc = "自适应自瞄系统，全平台常开，动态输入抢占算法，保证平滑度为0时也能正常滑动屏幕。" },
})
makeSection(pageScript, "🌐 功能目录 (服务器管理)")
makeTextBlock(pageScript, {
    { icon = "☍", name = "智能换服", desc = "支持快速重新加入游戏、极速切换服务器，且内置了防自动执行机制，防止新服务器卡死。" },
    { icon = "🛡️", name = "防踢保护", desc = "底层挂机心跳维持，防止长时间无操作被系统踢出局。" },
})


local pageMain = createTab("main", "基础功能", "[ ⚙ ]")
makeSection(pageMain, "移动增强")
makeSlider(pageMain, "行走速度", 16, 200, State.speed, function(v) State.speed = v; applyWalkSpeed(LP.Character) end)
makeSlider(pageMain, "跳跃高度", 50, 300, State.jump, function(v) State.jump = v; applyJumpPower(LP.Character) end)
makeToggle(pageMain, "飞行模式 (WASD/摇杆)", false, setFly, "fly")
makeSlider(pageMain, "飞行速度", 10, 100, Fly.speed, function(v) Fly.speed = v end)
makeToggle(pageMain, "穿墙模式", false, setNoclip)
makeToggle(pageMain, "无限跳跃", false, setInfJump)

makeSection(pageMain, "视觉增强")
makeToggle(pageMain, "玩家透视 (ESP)", false, setESP)

makeSection(pageMain, "战斗辅助 (自瞄)")
makeToggle(pageMain, "开启自瞄 (常开/自由滑动)", false, function(v)
    Aimbot.enabled = v
    fovCircle.Visible = v
    if v then updateFovCircle(Aimbot.fov) end
end)
makeSlider(pageMain, "瞄准部位", 0, 2, Aimbot.partIdx, function(v) Aimbot.partIdx = math.floor(v + 0.5) end, function(v)
    local idx = math.floor(v + 0.5)
    if idx == 0 then return "头部" elseif idx == 1 then return "胸部" else return "腰部" end
end)
makeSlider(pageMain, "自瞄平滑度 (0瞬锁)", 0, 100, Aimbot.smoothness, function(v) Aimbot.smoothness = v end)
makeSlider(pageMain, "自瞄范围圈 (FOV)", 50, 1000, Aimbot.fov, function(v)
    Aimbot.fov = v
    updateFovCircle(v)
end)

local pageServer = createTab("server", "服务器操作", "[ ☍ ]")
makeSection(pageServer, "服务器功能")
makeInfoRow(pageServer, "当前 PlaceId", tostring(game.PlaceId), Theme.accent)
makeInfoRow(pageServer, "当前 JobId", game.JobId ~= "" and game.JobId or "单机/私服", Theme.accent)
makeButton(pageServer, "重新加入游戏", function() pcall(function() TeleportService:Teleport(game.PlaceId, LP) end) end)
makeButton(pageServer, "切换服务器 (防自动执行)", function()
    pcall(function()
        local res = HttpService:JSONDecode(httpGet(("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100"):format(game.PlaceId)))
        local list = {}
        for _, s in ipairs(res.data or {}) do if s.id ~= game.JobId and s.playing < s.maxPlayers then table.insert(list, s.id) end end
        if #list > 0 then
            if getgenv then getgenv().SA_HUB_AUTO_EXEC = false end
            queueTeleport("")
            TeleportService:TeleportToPlaceInstance(game.PlaceId, list[math.random(1, #list)], LP)
        end
    end)
end, true)

switchTab("about")

--============================================================
-- ✨ 启动动画
--============================================================
task.spawn(function()
    pcall(function()
        local finalTrans = {}
        for _, d in ipairs(win:GetDescendants()) do
            if d:IsA("Frame") or d:IsA("TextLabel") or d:IsA("TextButton") then
                finalTrans[d] = d.BackgroundTransparency
            end
        end
        finalTrans[win] = 0.35

        win.Size = UDim2.new(0, Theme.W * 0.8, 0, Theme.H * 0.8)
        win.Position = UDim2.new(0.5, -Theme.W * 0.4, 0.5, -Theme.H * 0.4 + 20)
        for d in pairs(finalTrans) do
            if d:IsA("Frame") or d:IsA("TextLabel") or d:IsA("TextButton") then
                d.BackgroundTransparency = 1
            end
            if d:IsA("TextLabel") or d:IsA("TextButton") then d.TextTransparency = 1 end
        end

        task.wait(0.05)

        local TS = TweenService
        local info = TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        TS:Create(win, info, { Size = FINAL_SIZE, Position = FINAL_POS }):Play()

        task.delay(0.2, function()
            for d, t in pairs(finalTrans) do
                if d.Parent then
                    local tInfo = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                    TS:Create(d, tInfo, { BackgroundTransparency = t }):Play()
                    if d:IsA("TextLabel") or d:IsA("TextButton") then
                        TS:Create(d, tInfo, { TextTransparency = 0 }):Play()
                    end
                end
            end
        end)
    end)
end)

--============================================================
-- 拖拽与弹窗
--============================================================
local function makeDraggable(frame, dragArea)
    local dragging, dragStart, startPos
    trackConn(dragArea.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true; dragStart = input.Position; startPos = frame.Position
        end
    end))
    trackConn(UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end))
    trackConn(UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
    end))
end

local dragArea = new("TextButton", { Size = UDim2.new(1, 0, 0, 44), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 5 }, win)
makeDraggable(win, dragArea)

--============================================================
-- 🚨 美化版退出确认界面
--============================================================
local confirmOverlay = new("TextButton", { Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.fromRGB(0, 0, 0), BackgroundTransparency = 0.6, Text = "", AutoButtonColor = false, Visible = false, ZIndex = 99 }, gui)

local confirmGui = frosted(gui, 16, 0.05)
confirmGui.Size = UDim2.new(0, 300, 0, 160)
confirmGui.Position = UDim2.new(0.5, -150, 0.5, -80)
confirmGui.Visible = false
confirmGui.ZIndex = 100

local warnIcon = new("TextLabel", { Size = UDim2.new(1, 0, 0, 40), Position = UDim2.new(0, 0, 0, 20), BackgroundTransparency = 1, Font = Theme.fontBold, Text = "⚠️ 警告", TextSize = 20, TextColor3 = Theme.danger, ZIndex = 101 }, confirmGui)
local warnText = new("TextLabel", { Size = UDim2.new(1, 0, 0, 20), Position = UDim2.new(0, 0, 0, 55), BackgroundTransparency = 1, Font = Theme.font, Text = "是否确定退出 SA HUB？", TextSize = 14, TextColor3 = Theme.text, ZIndex = 101 }, confirmGui)

local yesBtn = new("TextButton", { Size = UDim2.new(0, 110, 0, 40), Position = UDim2.new(0, 20, 0, 95), BackgroundColor3 = Theme.danger, BackgroundTransparency = 0.1, Text = "确认退出", Font = Theme.fontSemi, TextSize = 15, TextColor3 = Color3.fromRGB(255, 255, 255), AutoButtonColor = false, ZIndex = 101 }, confirmGui)
corner(yesBtn, 10); stroke(yesBtn, Color3.fromRGB(255, 255, 255), 0.3, 1.5)

local noBtn = new("TextButton", { Size = UDim2.new(0, 110, 0, 40), Position = UDim2.new(1, -130, 0, 95), BackgroundColor3 = Theme.itemBg, BackgroundTransparency = 0.2, Text = "取消", Font = Theme.fontSemi, TextSize = 15, TextColor3 = Theme.text, AutoButtonColor = false, ZIndex = 101 }, confirmGui)
corner(noBtn, 10); stroke(noBtn, Color3.fromRGB(255, 255, 255), 0.4, 1.5)

trackConn(yesBtn.MouseButton1Down:Connect(function() tween(yesBtn, 0.1, { Size = UDim2.new(0, 106, 0, 38), Position = UDim2.new(0, 22, 0, 97) }) end))
trackConn(yesBtn.MouseButton1Up:Connect(function() tween(yesBtn, 0.15, { Size = UDim2.new(0, 110, 0, 40), Position = UDim2.new(0, 20, 0, 95) }) end))

trackConn(noBtn.MouseButton1Down:Connect(function() tween(noBtn, 0.1, { Size = UDim2.new(0, 106, 0, 38), Position = UDim2.new(1, -128, 0, 97) }) end))
trackConn(noBtn.MouseButton1Up:Connect(function() tween(noBtn, 0.15, { Size = UDim2.new(0, 110, 0, 40), Position = UDim2.new(1, -130, 0, 95) }) end))

trackConn(closeBtn.MouseButton1Click:Connect(function()
    confirmOverlay.Visible = true
    confirmGui.Visible = true
end))

trackConn(noBtn.MouseButton1Click:Connect(function()
    confirmOverlay.Visible = false
    confirmGui.Visible = false
end))

--============================================================
-- 🏝️ 最新版液态玻璃悬浮胶囊
--============================================================
local CAPSULE_W, CAPSULE_H = 132, 40
local island = new("Frame", {
    Size = UDim2.new(0, CAPSULE_W, 0, CAPSULE_H),
    Position = UDim2.new(0.5, -CAPSULE_W / 2, 0, 20),
    BackgroundColor3 = Theme.bg,
    BackgroundTransparency = 0.15,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    Visible = false,
    ZIndex = 50
}, gui)
corner(island, CAPSULE_H / 2)
stroke(island, Color3.fromRGB(255, 255, 255), 0.3, 1.2)

local sheen = new("Frame", { Size = UDim2.new(1, 0, 0.5, 0), BackgroundColor3 = Color3.fromRGB(255, 255, 255), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 50 }, island)
corner(sheen, CAPSULE_H / 2 - 1)
new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0.00, 0.85), NumberSequenceKeypoint.new(1.00, 1.00) }) }, sheen)

local logoLabel = new("TextLabel", { Size = UDim2.new(0, 24, 1, 0), Position = UDim2.new(0, 10, 0, 0), BackgroundTransparency = 1, Font = Theme.fontBold, Text = "SA", TextSize = 15, TextColor3 = Color3.fromRGB(255, 255, 255), TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 51 }, island)
new("UIGradient", { Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Theme.accent), ColorSequenceKeypoint.new(1, Theme.accent2) }) }, logoLabel)

local titleLabel = new("TextLabel", { Size = UDim2.new(0, 44, 1, 0), Position = UDim2.new(0, 36, 0, 0), BackgroundTransparency = 1, Font = Theme.fontBold, Text = "HUB", TextSize = 13, TextColor3 = Theme.text, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 51 }, island)

local statusDot = new("Frame", { Size = UDim2.new(0, 8, 0, 8), Position = UDim2.new(1, -20, 0.5, -4), BackgroundColor3 = Theme.success, BorderSizePixel = 0, ZIndex = 51 }, island)
corner(statusDot, 4); stroke(statusDot, Color3.fromRGB(255, 255, 255), 0, 1)

task.spawn(function()
    while gui.Parent do
        pcall(function()
            tween(statusDot, 1, { BackgroundTransparency = 0.7 }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
            task.wait(1)
            tween(statusDot, 1, { BackgroundTransparency = 0 }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
            task.wait(1)
        end)
    end
end)

local islandDrag = new("TextButton", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 52 }, island)
local isDraggingIsland, startIslandPos, startIslandMouse, movedDist = false, nil, nil, 0

trackConn(islandDrag.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        isDraggingIsland = true
        startIslandPos = island.Position
        startIslandMouse = input.Position
        movedDist = 0
    end
end))
trackConn(UserInputService.InputChanged:Connect(function(input)
    if isDraggingIsland and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - startIslandMouse
        movedDist = movedDist + math.abs(delta.X) + math.abs(delta.Y)
        island.Position = UDim2.new(startIslandPos.X.Scale, startIslandPos.X.Offset + delta.X, startIslandPos.Y.Scale, startIslandPos.Y.Offset + delta.Y)
    end
end))
trackConn(UserInputService.InputEnded:Connect(function(input)
    if isDraggingIsland and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
        isDraggingIsland = false
        if movedDist < 10 then
            island.Visible = false
            win.Visible = true
        end
    end
end))

trackConn(minBtn.MouseButton1Click:Connect(function()
    win.Visible = false
    island.Visible = true
end))

--============================================================
-- 重生与清理
--============================================================
trackConn(LP.CharacterAdded:Connect(function(char)
    task.wait(0.8)
    applyWalkSpeed(char); applyJumpPower(char)
    if Fly.enabled and char:FindFirstChild("HumanoidRootPart") then mountFly() end
    if State.esp then attachESP(char) end
end))
if LP.Character then applyWalkSpeed(LP.Character); applyJumpPower(LP.Character) end

local destroyed = false
local function destroy()
    if destroyed then return end
    destroyed = true
    for _, c in ipairs(GlobalConns) do pcall(function() if c.Connected then c:Disconnect() end end) end
    if noclipConn then pcall(function() noclipConn:Disconnect() end) end
    if infJumpConn then pcall(function() infJumpConn:Disconnect() end) end
    if Fly.bv then pcall(function() Fly.bv:Destroy() end) end
    for _, p in ipairs(Players:GetPlayers()) do pcall(function() detachESP(p.Character) end) end
    pcall(function() gui:Destroy() end)
    if getgenv then getgenv().SA_HUB_LOADED = nil end
end
if getgenv then getgenv().SA_HUB_DESTROY = destroy end

trackConn(yesBtn.MouseButton1Click:Connect(destroy))
trackConn(UserInputService.InputBegan:Connect(function(input, gp) if not gp and input.KeyCode == Enum.KeyCode.RightControl then win.Visible = not win.Visible; if win.Visible then island.Visible = false end end end))