--============================================================
--  SA HUB  —  Roblox 通用工具集
--  Author : 零屿
--  Version: 1.0.2  (启动动画容错版)
--  单文件脚本。上传 GitHub → 取 raw 链接 → loadstring 即可。
--============================================================

--============================================================
-- 0. 服务与环境
--============================================================
local Players          = game:GetService("Players")
local TweenService     = game:GetService("TweenService")
local RunService       = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TeleportService  = game:GetService("TeleportService")
local Lighting         = game:GetService("Lighting")

local LP = Players.LocalPlayer

-- 顶部配置：爸爸只改这里
local Config = {
    showSplash    = true,   -- false = 完全不播启动动画，UI 立即完整显示
    splashTimeout = 1.2,    -- 秒，动画超时强制结束并 snap 到终态
}

-- 防重复加载
if getgenv then
    if type(getgenv().SA_HUB_DESTROY) == "function" then
        pcall(getgenv().SA_HUB_DESTROY)
    end
    getgenv().SA_HUB_LOADED = true
end

-- 全局连接收集器
local GlobalConns = {}
local function trackConn(c)
    table.insert(GlobalConns, c)
    return c
end

--============================================================
-- 1. 主题
--============================================================
local Theme = {
    bg        = Color3.fromRGB(14, 15, 22),
    bg2       = Color3.fromRGB(24, 26, 38),
    bg3       = Color3.fromRGB(32, 35, 50),
    glass     = Color3.fromRGB(255, 255, 255),
    text      = Color3.fromRGB(238, 241, 250),
    subtext   = Color3.fromRGB(148, 155, 178),
    accent    = Color3.fromRGB(110, 158, 255),
    accent2   = Color3.fromRGB(188, 122, 255),
    danger    = Color3.fromRGB(255, 90, 110),
    success   = Color3.fromRGB(88, 220, 160),

    W         = 692,
    H         = 480,
    SIDEBAR_W = 184,
    PAD       = 14,
    RADIUS    = 14,

    fontBold  = Enum.Font.SourceSansBold,
    fontSemi  = Enum.Font.SourceSansSemibold,
    font      = Enum.Font.SourceSans,
}

--============================================================
-- 2. 工具函数
--============================================================
local function new(class, props, parent)
    local inst = Instance.new(class)
    for k, v in pairs(props or {}) do
        inst[k] = v
    end
    if parent then inst.Parent = parent end
    return inst
end

local function corner(parent, radius)
    return new("UICorner", { CornerRadius = UDim.new(0, radius or Theme.RADIUS) }, parent)
end

local function stroke(parent, color, transparency, thickness)
    return new("UIStroke", {
        Color = color or Theme.glass,
        Transparency = transparency or 0.82,
        Thickness = thickness or 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, parent)
end

local function tween(inst, time, props, style, dir)
    local t = TweenService:Create(
        inst,
        TweenInfo.new(time, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out),
        props
    )
    t:Play()
    return t
end

local function glass(parent, radius)
    local f = new("Frame", {
        BackgroundColor3 = Theme.bg,
        BackgroundTransparency = 0.18,
        BorderSizePixel = 0,
    }, parent)
    corner(f, radius or Theme.RADIUS)
    stroke(f, Theme.glass, 0.86, 1)

    local sheen = new("Frame", {
        Size = UDim2.new(1, 0, 0.45, 0),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
    }, f)
    corner(sheen, (radius or Theme.RADIUS) - 1)
    new("UIGradient", {
        Rotation = 90,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0.00, 0.88),
            NumberSequenceKeypoint.new(1.00, 1.00),
        }),
    }, sheen)

    local line = new("Frame", {
        Size = UDim2.new(1, -24, 0, 1),
        Position = UDim2.new(0, 12, 0, 0),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = 0.4,
        BorderSizePixel = 0,
    }, f)
    new("UIGradient", {
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0.00, 1.00),
            NumberSequenceKeypoint.new(0.50, 0.10),
            NumberSequenceKeypoint.new(1.00, 1.00),
        }),
    }, line)

    return f
end

--============================================================
-- 3. GUI 根
--============================================================
local function getGuiParent()
    if gethui then
        local ok, hui = pcall(gethui)
        if ok and hui then return hui end
    end
    local ok, cg = pcall(function() return game:GetService("CoreGui") end)
    if ok and cg then return cg end
    return LP:WaitForChild("PlayerGui")
end

local gui = new("ScreenGui", {
    Name = "SA_HUB",
    ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    IgnoreGuiInset = true,
})
gui.Parent = getGuiParent()

do
    local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
    local sc = 1
    if vp.X < 760 then sc = vp.X / 760 end
    if vp.Y < 540 then sc = math.min(sc, vp.Y / 540) end
    new("UIScale", { Scale = sc }, gui)
end

--============================================================
-- 4. 主窗口
--============================================================
local FINAL_SIZE = UDim2.new(0, Theme.W, 0, Theme.H)
local FINAL_POS  = UDim2.new(0.5, -Theme.W / 2, 0.5, -Theme.H / 2)

local win = glass(gui)
win.Name = "MainWindow"
win.Size = FINAL_SIZE
win.Position = FINAL_POS
win.BackgroundTransparency = 0.18
win.ClipsDescendants = false

local winInner = glass(win)
winInner.Name = "Inner"
winInner.Size = UDim2.new(1, 0, 1, 0)
winInner.BackgroundTransparency = 1

for _, c in ipairs(win:GetChildren()) do
    if c:IsA("Frame") or c:IsA("UIGradient") or c:IsA("UIStroke") then
        if c.Name ~= "Inner" then c.Visible = false end
    end
end

-- 侧边栏
local sidebar = new("Frame", {
    Size = UDim2.new(0, Theme.SIDEBAR_W, 1, -24),
    Position = UDim2.new(0, 12, 0, 12),
    BackgroundColor3 = Theme.bg2,
    BackgroundTransparency = 0.25,
    BorderSizePixel = 0,
}, win)
corner(sidebar, 12)
stroke(sidebar, Theme.glass, 0.9, 1)

local logo = new("TextLabel", {
    Size = UDim2.new(1, 0, 0, 56),
    Position = UDim2.new(0, 0, 0, 8),
    BackgroundTransparency = 1,
    Font = Theme.fontBold,
    Text = "SA HUB",
    TextSize = 26,
    TextColor3 = Theme.text,
    TextXAlignment = Enum.TextXAlignment.Center,
}, sidebar)

new("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0.0, Theme.accent),
        ColorSequenceKeypoint.new(1.0, Theme.accent2),
    }),
}, logo)

new("TextLabel", {
    Size = UDim2.new(1, 0, 0, 16),
    Position = UDim2.new(0, 0, 0, 56),
    BackgroundTransparency = 1,
    Font = Theme.font,
    Text = "by 零屿",
    TextSize = 12,
    TextColor3 = Theme.subtext,
    TextXAlignment = Enum.TextXAlignment.Center,
}, sidebar)

local tabBar = new("Frame", {
    Size = UDim2.new(1, -16, 0, 0),
    Position = UDim2.new(0, 8, 0, 84),
    BackgroundTransparency = 1,
    AutomaticSize = Enum.AutomaticSize.Y,
}, sidebar)

local content = new("Frame", {
    Size = UDim2.new(1, -Theme.SIDEBAR_W - 36, 1, -24),
    Position = UDim2.new(0, Theme.SIDEBAR_W + 24, 0, 12),
    BackgroundColor3 = Theme.bg2,
    BackgroundTransparency = 0.35,
    BorderSizePixel = 0,
}, win)
corner(content, 12)
stroke(content, Theme.glass, 0.9, 1)

--============================================================
-- 5. Tab 系统
--============================================================
local tabs = {}
local activeTab = nil

local function switchTab(name)
    for n, t in pairs(tabs) do
        t.page.Visible = (n == name)
        if t.button then
            t.button.BackgroundTransparency = (n == name) and 0.4 or 1
            t.button.TextColor3 = (n == name) and Theme.text or Theme.subtext
            if t.indicator then
                t.indicator.Visible = (n == name)
            end
        end
    end
    activeTab = name
end

local function createTab(name, display)
    local count = 0
    for _ in pairs(tabs) do count = count + 1 end

    local btn = new("TextButton", {
        Size = UDim2.new(1, 0, 0, 38),
        BackgroundColor3 = Theme.bg3,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Font = Theme.fontSemi,
        Text = display,
        TextSize = 14,
        TextColor3 = Theme.subtext,
        TextXAlignment = Enum.TextXAlignment.Left,
        AutoButtonColor = false,
        TextTruncate = Enum.TextTruncate.AtEnd,
        LayoutOrder = count + 1,
    }, tabBar)
    corner(btn, 8)
    new("UIPadding", {
        PaddingLeft = UDim.new(0, 12),
    }, btn)

    local ind = new("Frame", {
        Size = UDim2.new(0, 3, 0.55, 0),
        Position = UDim2.new(0, -4, 0.225, 0),
        BackgroundColor3 = Theme.accent,
        BorderSizePixel = 0,
        Visible = false,
    }, btn)
    corner(ind, 2)

    local page = new("ScrollingFrame", {
        Size = UDim2.new(1, -24, 1, -24),
        Position = UDim2.new(0, 12, 0, 12),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.accent,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Visible = false,
    }, content)

    new("UIListLayout", {
        Padding = UDim.new(0, 10),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, page)

    tabs[name] = { button = btn, page = page, indicator = ind }
    trackConn(btn.MouseButton1Click:Connect(function() switchTab(name) end))

    return page
end

--============================================================
-- 6. 控件工厂
--============================================================
local function makeSection(parent, title)
    local row = new("Frame", {
        Size = UDim2.new(1, 0, 0, 26),
        BackgroundTransparency = 1,
    }, parent)
    new("TextLabel", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Font = Theme.fontBold,
        Text = title,
        TextSize = 12,
        TextColor3 = Theme.subtext,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, row)
    return row
end

local function makeToggle(parent, text, default, callback)
    local row = new("Frame", {
        Size = UDim2.new(1, 0, 0, 42),
        BackgroundColor3 = Theme.bg2,
        BackgroundTransparency = 0.55,
        BorderSizePixel = 0,
    }, parent)
    corner(row, 10)
    stroke(row, Theme.glass, 0.94, 1)

    new("TextLabel", {
        Size = UDim2.new(1, -70, 1, 0),
        Position = UDim2.new(0, 14, 0, 0),
        BackgroundTransparency = 1,
        Font = Theme.fontSemi,
        Text = text,
        TextSize = 14,
        TextColor3 = Theme.text,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, row)

    local track = new("Frame", {
        Size = UDim2.new(0, 42, 0, 22),
        Position = UDim2.new(1, -56, 0.5, -11),
        BackgroundColor3 = Theme.bg3,
        BorderSizePixel = 0,
    }, row)
    corner(track, 11)

    local knob = new("Frame", {
        Size = UDim2.new(0, 16, 0, 16),
        Position = UDim2.new(0, 3, 0.5, -8),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
    }, track)
    corner(knob, 8)
    stroke(knob, Theme.bg, 0.5, 1)

    local state = default or false
    local function apply(silent)
        if state then
            tween(track, 0.18, { BackgroundColor3 = Theme.accent })
            tween(knob, 0.18, { Position = UDim2.new(1, -19, 0.5, -8) })
        else
            tween(track, 0.18, { BackgroundColor3 = Theme.bg3 })
            tween(knob, 0.18, { Position = UDim2.new(0, 3, 0.5, -8) })
        end
        if not silent and callback then
            local ok, err = pcall(callback, state)
            if not ok then warn("[SA HUB] toggle callback error: " .. tostring(err)) end
        end
    end

    local click = new("TextButton", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
    }, row)
    trackConn(click.MouseButton1Click:Connect(function()
        state = not state
        apply(false)
    end))

    apply(true)
    return row
end

local function makeSlider(parent, text, minVal, maxVal, defVal, callback)
    local row = new("Frame", {
        Size = UDim2.new(1, 0, 0, 52),
        BackgroundColor3 = Theme.bg2,
        BackgroundTransparency = 0.55,
        BorderSizePixel = 0,
    }, parent)
    corner(row, 10)
    stroke(row, Theme.glass, 0.94, 1)

    new("TextLabel", {
        Size = UDim2.new(1, -130, 0, 18),
        Position = UDim2.new(0, 14, 0, 8),
        BackgroundTransparency = 1,
        Font = Theme.fontSemi,
        Text = text,
        TextSize = 13,
        TextColor3 = Theme.text,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, row)

    local valLabel = new("TextLabel", {
        Size = UDim2.new(0, 100, 0, 18),
        Position = UDim2.new(1, -114, 0, 8),
        BackgroundTransparency = 1,
        Font = Theme.fontSemi,
        Text = tostring(defVal),
        TextSize = 13,
        TextColor3 = Theme.accent,
        TextXAlignment = Enum.TextXAlignment.Right,
    }, row)

    local track = new("Frame", {
        Size = UDim2.new(1, -28, 0, 6),
        Position = UDim2.new(0, 14, 0, 36),
        BackgroundColor3 = Theme.bg3,
        BorderSizePixel = 0,
    }, row)
    corner(track, 3)

    local ratio0 = math.clamp((defVal - minVal) / (maxVal - minVal), 0, 1)

    local fill = new("Frame", {
        Size = UDim2.new(ratio0, 0, 1, 0),
        BackgroundColor3 = Theme.accent,
        BorderSizePixel = 0,
    }, track)
    corner(fill, 3)
    new("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Theme.accent),
            ColorSequenceKeypoint.new(1, Theme.accent2),
        }),
    }, fill)

    local knob = new("Frame", {
        Size = UDim2.new(0, 14, 0, 14),
        Position = UDim2.new(ratio0, -7, 0.5, -7),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
        ZIndex = 2,
    }, track)
    corner(knob, 7)
    stroke(knob, Theme.accent, 0.2, 1)

    local function setRatio(r, fire)
        r = math.clamp(r, 0, 1)
        local v = minVal + (maxVal - minVal) * r
        fill.Size = UDim2.new(r, 0, 1, 0)
        knob.Position = UDim2.new(r, -7, 0.5, -7)
        valLabel.Text = string.format("%.1f", v)
        if fire and callback then
            local ok, err = pcall(callback, v)
            if not ok then warn("[SA HUB] slider callback error: " .. tostring(err)) end
        end
    end

    local dragging = false

    local hit = new("TextButton", {
        Size = UDim2.new(1, 0, 0, 20),
        Position = UDim2.new(0, 0, 0, 28),
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
    }, row)

    trackConn(hit.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            local m = UserInputService:GetMouseLocation()
            local rel = (m.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1)
            setRatio(rel, true)
        end
    end))

    trackConn(UserInputService.InputChanged:Connect(function(input)
        if not dragging then return end
        if input.UserInputType ~= Enum.UserInputType.MouseMovement
        and input.UserInputType ~= Enum.UserInputType.Touch then return end
        local m = UserInputService:GetMouseLocation()
        local rel = (m.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1)
        setRatio(rel, true)
    end))

    trackConn(UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end))

    setRatio(ratio0, false)
    return row
end

local function makeButton(parent, text, callback, danger)
    local row = new("TextButton", {
        Size = UDim2.new(1, 0, 0, 40),
        BackgroundColor3 = danger and Theme.danger or Theme.bg2,
        BackgroundTransparency = 0.55,
        BorderSizePixel = 0,
        Font = Theme.fontSemi,
        Text = text,
        TextSize = 14,
        TextColor3 = danger and Color3.fromRGB(255, 235, 238) or Theme.text,
        AutoButtonColor = false,
    }, parent)
    corner(row, 10)
    stroke(row, danger and Theme.danger or Theme.glass, 0.8, 1)

    trackConn(row.MouseEnter:Connect(function()
        tween(row, 0.12, { BackgroundTransparency = 0.35 })
    end))
    trackConn(row.MouseLeave:Connect(function()
        tween(row, 0.12, { BackgroundTransparency = 0.55 })
    end))
    trackConn(row.MouseButton1Click:Connect(function()
        local ok, err = pcall(callback)
        if not ok then warn("[SA HUB] button error: " .. tostring(err)) end
    end))

    return row
end

--============================================================
-- 7. 状态
--============================================================
local State = {
    speed   = 16,
    jump    = 50,
    fly     = false,
    noclip  = false,
    infJump = false,
    esp     = false,
}

--============================================================
-- 8. 功能实现
--============================================================
local function applyWalkSpeed(char)
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = State.speed end
end

local function applyJumpPower(char)
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.UseJumpPower = true
        hum.JumpPower = State.jump
    end
end

-- Fly
local Fly = { enabled = false, bv = nil, speed = 50 }
local flyKeys = { W = false, A = false, S = false, D = false, Up = false, Down = false }

trackConn(UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if not Fly.enabled then return end
    local k = input.KeyCode
    if k == Enum.KeyCode.W then flyKeys.W = true
    elseif k == Enum.KeyCode.A then flyKeys.A = true
    elseif k == Enum.KeyCode.S then flyKeys.S = true
    elseif k == Enum.KeyCode.D then flyKeys.D = true
    elseif k == Enum.KeyCode.Space then flyKeys.Up = true
    elseif k == Enum.KeyCode.LeftShift then flyKeys.Down = true
    end
end))

trackConn(UserInputService.InputEnded:Connect(function(input)
    local k = input.KeyCode
    if k == Enum.KeyCode.W then flyKeys.W = false
    elseif k == Enum.KeyCode.A then flyKeys.A = false
    elseif k == Enum.KeyCode.S then flyKeys.S = false
    elseif k == Enum.KeyCode.D then flyKeys.D = false
    elseif k == Enum.KeyCode.Space then flyKeys.Up = false
    elseif k == Enum.KeyCode.LeftShift then flyKeys.Down = false
    end
end))

trackConn(RunService.RenderStepped:Connect(function()
    if not Fly.enabled then return end
    local char = LP.Character
    local hrp  = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp or not Fly.bv then return end
    local cam = workspace.CurrentCamera
    if not cam then return end
    local move = Vector3.new()
    if flyKeys.W then move += cam.CFrame.LookVector end
    if flyKeys.S then move -= cam.CFrame.LookVector end
    if flyKeys.A then move -= cam.CFrame.RightVector end
    if flyKeys.D then move += cam.CFrame.RightVector end
    if flyKeys.Up then move += Vector3.new(0, 1, 0) end
    if flyKeys.Down then move -= Vector3.new(0, 1, 0) end
    if move.Magnitude > 0 then
        move = move.Unit * Fly.speed
    end
    Fly.bv.Velocity = move
end))

local function mountFly()
    local char = LP.Character
    local hrp  = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return false end
    local old = hrp:FindFirstChild("SAHUB_FLY")
    if old then old:Destroy() end
    Fly.bv = new("BodyVelocity", {
        Name = "SAHUB_FLY",
        MaxForce = Vector3.new(1e5, 1e5, 1e5),
        Velocity = Vector3.new(),
    }, hrp)
    return true
end

local function setFly(state)
    Fly.enabled = state
    if state then
        if not mountFly() then
            task.delay(1, function()
                if Fly.enabled then mountFly() end
            end)
        end
    else
        if Fly.bv then Fly.bv:Destroy() Fly.bv = nil end
        for k in pairs(flyKeys) do flyKeys[k] = false end
    end
    return true
end

-- Noclip
local noclipConn = nil

local function setNoclip(state)
    State.noclip = state
    if state then
        if noclipConn then return true end
        noclipConn = trackConn(RunService.Stepped:Connect(function()
            local char = LP.Character
            if not char then return end
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") and part.CanCollide then
                    part.CanCollide = false
                end
            end
        end))
    else
        if noclipConn then noclipConn:Disconnect() noclipConn = nil end
    end
    return true
end

-- Infinite Jump
local infJumpConn = nil

local function setInfJump(state)
    State.infJump = state
    if state then
        if infJumpConn then return true end
        infJumpConn = trackConn(UserInputService.JumpRequest:Connect(function()
            local char = LP.Character
            local hum  = char and char:FindFirstChildOfClass("Humanoid")
            if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
        end))
    else
        if infJumpConn then infJumpConn:Disconnect() infJumpConn = nil end
    end
    return true
end

-- ESP
local espConns = {}

local function attachESP(char)
    if not char then return end
    if char:FindFirstChild("SAHUB_ESP") then return end
    new("Highlight", {
        Name = "SAHUB_ESP",
        FillColor = Theme.danger,
        OutlineColor = Color3.fromRGB(255, 255, 255),
        FillTransparency = 0.6,
        OutlineTransparency = 0,
    }, char)
end

local function detachESP(char)
    if not char then return end
    for _, c in ipairs(char:GetChildren()) do
        if c.Name == "SAHUB_ESP" then c:Destroy() end
    end
end

local function setESP(state)
    State.esp = state
    if state then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LP then
                attachESP(p.Character)
                table.insert(espConns, trackConn(p.CharacterAdded:Connect(attachESP)))
            end
        end
        table.insert(espConns, trackConn(Players.PlayerAdded:Connect(function(p)
            if p ~= LP then
                attachESP(p.Character)
                table.insert(espConns, trackConn(p.CharacterAdded:Connect(attachESP)))
            end
        end)))
    else
        for _, c in ipairs(espConns) do
            if typeof(c) == "RBXScriptConnection" and c.Connected then c:Disconnect() end
        end
        espConns = {}
        for _, p in ipairs(Players:GetPlayers()) do
            detachESP(p.Character)
        end
    end
    return true
end

-- Rejoin / Server Hop
local function doRejoin()
    pcall(function()
        TeleportService:Teleport(game.PlaceId, LP)
    end)
end

local function doServerHop()
    local ok = pcall(function()
        local http = game:GetService("HttpService")
        local url = ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100"):format(game.PlaceId)
        local res = http:JSONDecode(game:HttpGet(url))
        local candidates = {}
        for _, s in ipairs(res.data or {}) do
            if s.id and s.playing < s.maxPlayers and s.id ~= game.JobId then
                table.insert(candidates, s.id)
            end
        end
        if #candidates == 0 then
            warn("[SA HUB] 没有可用的目标服务器")
            return
        end
        TeleportService:TeleportToPlaceInstance(game.PlaceId, candidates[math.random(1, #candidates)], LP)
    end)
    if not ok then
        warn("[SA HUB] Server Hop 失败，可能需要 HttpGet 权限")
    end
end

--============================================================
-- 9. 页面构建
--============================================================
local pageMain = createTab("main", "功能")

makeSection(pageMain, "移动")
makeSlider(pageMain, "WalkSpeed", 16, 300, State.speed, function(v)
    State.speed = v
    applyWalkSpeed(LP.Character)
end)
makeSlider(pageMain, "JumpPower", 50, 500, State.jump, function(v)
    State.jump = v
    applyJumpPower(LP.Character)
end)
makeToggle(pageMain, "Fly（WASD 移动，Space 上，Shift 下）", false, function(v)
    setFly(v)
end)
makeSlider(pageMain, "Fly 速度", 10, 300, Fly.speed, function(v)
    Fly.speed = v
end)
makeToggle(pageMain, "Noclip（穿墙）", false, function(v)
    setNoclip(v)
end)
makeToggle(pageMain, "Infinite Jump（无限跳）", false, function(v)
    setInfJump(v)
end)

makeSection(pageMain, "视觉")
makeToggle(pageMain, "ESP（玩家高亮）", false, function(v)
    setESP(v)
end)

makeSection(pageMain, "工具")
makeButton(pageMain, "Rejoin（重新进入）", doRejoin)
makeButton(pageMain, "Server Hop（换服务器）", doServerHop)

-- 作者页
local pageAuthor = createTab("author", "作者信息")

local authorCard = new("Frame", {
    Size = UDim2.new(1, 0, 0, 120),
    BackgroundColor3 = Theme.bg2,
    BackgroundTransparency = 0.35,
    BorderSizePixel = 0,
}, pageAuthor)
corner(authorCard, 12)
stroke(authorCard, Theme.glass, 0.88, 1)

local avatar = new("Frame", {
    Size = UDim2.new(0, 72, 0, 72),
    Position = UDim2.new(0, 16, 0.5, -36),
    BackgroundColor3 = Theme.accent,
    BorderSizePixel = 0,
}, authorCard)
corner(avatar, 36)
stroke(avatar, Theme.glass, 0.4, 2)
new("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Theme.accent),
        ColorSequenceKeypoint.new(1, Theme.accent2),
    }),
}, avatar)

new("TextLabel", {
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    Font = Theme.fontBold,
    Text = "零",
    TextSize = 32,
    TextColor3 = Theme.text,
}, avatar)

new("TextLabel", {
    Size = UDim2.new(1, -110, 0, 26),
    Position = UDim2.new(0, 104, 0, 28),
    BackgroundTransparency = 1,
    Font = Theme.fontBold,
    Text = "零屿",
    TextSize = 20,
    TextColor3 = Theme.text,
    TextXAlignment = Enum.TextXAlignment.Left,
}, authorCard)

new("TextLabel", {
    Size = UDim2.new(1, -110, 0, 20),
    Position = UDim2.new(0, 104, 0, 56),
    BackgroundTransparency = 1,
    Font = Theme.font,
    Text = "SA HUB 作者 · Roblox 脚本开发",
    TextSize = 13,
    TextColor3 = Theme.subtext,
    TextXAlignment = Enum.TextXAlignment.Left,
}, authorCard)

new("TextLabel", {
    Size = UDim2.new(1, -110, 0, 18),
    Position = UDim2.new(0, 104, 0, 78),
    BackgroundTransparency = 1,
    Font = Theme.fontSemi,
    Text = "版本 v1.0.2",
    TextSize = 12,
    TextColor3 = Theme.accent,
    TextXAlignment = Enum.TextXAlignment.Left,
}, authorCard)

local function makeInfoRow(parent, key, value, accent)
    local row = new("Frame", {
        Size = UDim2.new(1, 0, 0, 38),
        BackgroundColor3 = Theme.bg2,
        BackgroundTransparency = 0.55,
        BorderSizePixel = 0,
    }, parent)
    corner(row, 10)
    stroke(row, Theme.glass, 0.94, 1)

    new("TextLabel", {
        Size = UDim2.new(0.42, 0, 1, 0),
        Position = UDim2.new(0, 14, 0, 0),
        BackgroundTransparency = 1,
        Font = Theme.fontSemi,
        Text = key,
        TextSize = 13,
        TextColor3 = Theme.subtext,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, row)

    new("TextLabel", {
        Size = UDim2.new(0.58, -14, 1, 0),
        Position = UDim2.new(0.42, 0, 0, 0),
        BackgroundTransparency = 1,
        Font = accent and Theme.fontBold or Theme.fontSemi,
        Text = value,
        TextSize = 13,
        TextColor3 = accent or Theme.text,
        TextXAlignment = Enum.TextXAlignment.Right,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, row)

    return row
end

makeSection(pageAuthor, "作者信息")
makeInfoRow(pageAuthor, "昵称", "零屿", Theme.accent)
makeInfoRow(pageAuthor, "身份", "SA HUB 开发者")
makeInfoRow(pageAuthor, "脚本", "SA HUB")
makeInfoRow(pageAuthor, "版本", "v1.0.2", Theme.accent)
makeInfoRow(pageAuthor, "发布日期", "2024-XX-XX")
makeInfoRow(pageAuthor, "联系方式", "[待填写]")
makeInfoRow(pageAuthor, "GitHub", "[待填写]", Theme.accent)

makeSection(pageAuthor, "说明")
local note = new("Frame", {
    Size = UDim2.new(1, 0, 0, 78),
    BackgroundColor3 = Theme.bg2,
    BackgroundTransparency = 0.55,
    BorderSizePixel = 0,
}, pageAuthor)
corner(note, 10)
stroke(note, Theme.glass, 0.94, 1)
new("TextLabel", {
    Size = UDim2.new(1, -28, 1, -20),
    Position = UDim2.new(0, 14, 0, 10),
    BackgroundTransparency = 1,
    Font = Theme.font,
    Text = "本脚本为单文件工具集，功能模块在 Theme 下方的 State 与功能实现段落，按现有控件工厂添加即可。",
    TextSize = 12,
    TextColor3 = Theme.subtext,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
    TextWrapped = true,
}, note)

switchTab("main")

--============================================================
-- 10. 拖拽窗口
--============================================================
do
    local dragging = false
    local dragStart, startPos

    local dragArea = new("TextButton", {
        Size = UDim2.new(1, 0, 0, 44),
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
        ZIndex = 5,
    }, win)

    trackConn(dragArea.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = win.Position
        end
    end))

    trackConn(UserInputService.InputChanged:Connect(function(input)
        if not dragging then return end
        if input.UserInputType ~= Enum.UserInputType.MouseMovement
        and input.UserInputType ~= Enum.UserInputType.Touch then return end
        local delta = input.Position - dragStart
        win.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end))

    trackConn(UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end))
end

--============================================================
-- 11. 启动动画（容错版，不阻塞主流程）
--============================================================
do
    -- 1. 收集所有控件的终态
    local finalBg   = {}
    local finalText = {}
    for _, d in ipairs(win:GetDescendants()) do
        if d:IsA("Frame") or d:IsA("TextLabel") or d:IsA("TextButton") then
            finalBg[d] = d.BackgroundTransparency
        end
        if d:IsA("TextLabel") then
            finalText[d] = d.TextTransparency
        end
    end
    finalBg[win] = 0.18

    -- 2. 记录所有活动 tween，方便强制取消
    local activeTweens = {}
    local function trackTween(t)
        table.insert(activeTweens, t)
        t.Completed:Connect(function()
            for i, v in ipairs(activeTweens) do
                if v == t then table.remove(activeTweens, i) break end
            end
        end)
        return t
    end

    local function cancelAllTweens()
        for _, t in ipairs(activeTweens) do
            pcall(function() t:Cancel() end)
        end
        activeTweens = {}
    end

    -- 3. snap 到终态：无条件、幂等
    local snapped = false
    local function snapToFinal()
        if snapped then return end
        snapped = true
        pcall(function()
            cancelAllTweens()
            win.Size = FINAL_SIZE
            win.Position = FINAL_POS
            win.BackgroundTransparency = 0.18
            for d, t in pairs(finalBg) do
                if d and d.Parent then
                    pcall(function() d.BackgroundTransparency = t end)
                end
            end
            for d, t in pairs(finalText) do
                if d and d.Parent then
                    pcall(function() d.TextTransparency = t end)
                end
            end
        end)
    end

    -- 4. 立即 snap：主流程到这里 UI 就已经是完整终态
    snapToFinal()

    -- 5. 动画：单独协程，出错不冒泡
    if Config.showSplash then
        snapped = false   -- 允许动画重演一次

        -- watchdog：到点不管动画跑到哪，强制 snap
        task.delay(Config.splashTimeout, function()
            if not snapped then
                warn("[SA HUB] splash timeout, snapping to final state")
            end
            snapToFinal()
        end)

        task.spawn(function()
            local ok, err = pcall(function()
                -- 设到起始态
                snapped = false
                local START_SIZE = UDim2.new(0, Theme.W * 0.85, 0, Theme.H * 0.85)
                local START_POS  = UDim2.new(0.5, -Theme.W * 0.425, 0.5, -Theme.H * 0.425 + 18)

                win.Size = START_SIZE
                win.Position = START_POS
                for d in pairs(finalBg) do
                    if d and d.Parent then
                        pcall(function()
                            d.BackgroundTransparency = math.min(1, (finalBg[d] or 0) + 0.6)
                        end)
                    end
                end
                for d in pairs(finalText) do
                    if d and d.Parent then
                        pcall(function() d.TextTransparency = 1 end)
                    end
                end

                task.wait(0.05)

                -- 窗口本体 tween
                local tw = trackTween(tween(win, 0.55, {
                    Size = FINAL_SIZE,
                    Position = FINAL_POS,
                    BackgroundTransparency = 0.18,
                }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out))

                -- 内容延迟淡入
                task.delay(0.15, function()
                    if snapped then return end
                    pcall(function()
                        for d, t in pairs(finalBg) do
                            if d and d.Parent then
                                trackTween(tween(d, 0.45, { BackgroundTransparency = t }))
                            end
                        end
                        for d, t in pairs(finalText) do
                            if d and d.Parent then
                                trackTween(tween(d, 0.45, { TextTransparency = t }))
                            end
                        end
                    end)
                end)

                tw.Completed:Wait()
            end)

            if not ok then
                warn("[SA HUB] splash animation failed: " .. tostring(err))
            end
            -- 无论成败，最后一定 snap
            snapToFinal()
        end)
    end

    -- 6. logo 脉动：独立于动画，动画结束后接管
    task.spawn(function()
        task.wait(Config.showSplash and 0.75 or 0)
        while win.Parent do
            pcall(function()
                tween(logo, 0.9, { TextTransparency = 0.15 })
            end)
            task.wait(0.9)
            pcall(function()
                tween(logo, 0.9, { TextTransparency = 0 })
            end)
            task.wait(0.9)
        end
    end)
end

--============================================================
-- 12. 角色重生 hook
--============================================================
trackConn(LP.CharacterAdded:Connect(function(char)
    task.wait(0.8)
    applyWalkSpeed(char)
    applyJumpPower(char)
    if Fly.enabled then
        local hrp = char:WaitForChild("HumanoidRootPart", 3)
        if hrp then mountFly() end
    end
    if State.esp then
        attachESP(char)
    end
end))

if LP.Character then
    applyWalkSpeed(LP.Character)
    applyJumpPower(LP.Character)
end

--============================================================
-- 13. 卸载器
--============================================================
local function destroy()
    pcall(function()
        for _, c in ipairs(GlobalConns) do
            if typeof(c) == "RBXScriptConnection" and c.Connected then
                c:Disconnect()
            end
        end
        GlobalConns = {}
        if noclipConn then noclipConn:Disconnect() end
        if infJumpConn then infJumpConn:Disconnect() end
        for _, c in ipairs(espConns) do
            if typeof(c) == "RBXScriptConnection" and c.Connected then
                c:Disconnect()
            end
        end
        if Fly.bv then Fly.bv:Destroy() end
        for _, p in ipairs(Players:GetPlayers()) do
            detachESP(p.Character)
        end
        gui:Destroy()
    end)
    if getgenv then getgenv().SA_HUB_LOADED = nil end
end

if getgenv then
    getgenv().SA_HUB_DESTROY = destroy
end

trackConn(UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.RightControl then
        win.Visible = not win.Visible
    end
end))

print("[SA HUB] 加载完成 · by 零屿 · v1.0.2")