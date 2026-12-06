--============================================================
--  SA HUB  —  多游戏独立列表版 (固定顺序)
--  Author : 零屿
--  Version: v1.0.0
--============================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")
local LP = Players.LocalPlayer

local AvatarImageId = "rbxassetid://83125797391597"

if getgenv then
    if type(getgenv().SA_HUB_DESTROY) == "function" then pcall(getgenv().SA_HUB_DESTROY) end
    getgenv().SA_HUB_LOADED = true
end

local GlobalConns = {}
local function trackConn(c) table.insert(GlobalConns, c) return c end

local Theme = {
    bg = Color3.fromRGB(20, 22, 30),
    bgTrans = 0.45,
    itemBg = Color3.fromRGB(255, 255, 255),
    itemTrans = 0.88,
    text = Color3.fromRGB(255, 255, 255),
    subtext = Color3.fromRGB(170, 180, 200),
    accent = Color3.fromRGB(0, 150, 255),
    accent2 = Color3.fromRGB(150, 80, 255),
    danger = Color3.fromRGB(255, 69, 58),
    success = Color3.fromRGB(50, 255, 150),
    W = 692, H = 480, SIDEBAR_W = 184, RADIUS = 16,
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
    stroke(f, Color3.fromRGB(255, 255, 255), 0.5, 1.5)
    local sheen = new("Frame", { Size = UDim2.new(1, 0, 0.5, 0), BackgroundColor3 = Color3.fromRGB(255, 255, 255), BackgroundTransparency = 1, BorderSizePixel = 0 }, f)
    corner(sheen, (radius or Theme.RADIUS) - 1)
    new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0.00, 0.85), NumberSequenceKeypoint.new(1.00, 1.00) }) }, sheen)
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

local gui = new("ScreenGui", { Name = tostring(math.random(100000,999999)) .. "_Config", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, IgnoreGuiInset = true })
gui.Parent = getGuiParent()

pcall(function()
    if syn and syn.protect_gui then syn.protect_gui(gui) end
    if protectgui then protectgui(gui) end
    if fluxus and fluxus.protect_gui then fluxus.protect_gui(gui) end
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
-- 主窗口 UI
--============================================================
local win = frosted(gui, Theme.RADIUS)
win.Size = UDim2.new(0, Theme.W, 0, Theme.H)
win.Position = UDim2.new(0.5, -Theme.W / 2, 0.5, -Theme.H / 2)
win.ClipsDescendants = false

local ctrlFrame = new("Frame", { Size = UDim2.new(0, 80, 0, 30), Position = UDim2.new(1, -95, 0, 15), BackgroundTransparency = 1, ZIndex = 10 }, win)
local minBtn = new("TextButton", { Size = UDim2.new(0, 30, 0, 30), Position = UDim2.new(0, 0, 0, 0), BackgroundColor3 = Color3.fromRGB(255, 255, 255), BackgroundTransparency = 0.85, Text = "－", Font = Theme.fontBold, TextSize = 18, TextColor3 = Theme.text, AutoButtonColor = false }, ctrlFrame)
corner(minBtn, 15); stroke(minBtn, Color3.fromRGB(255, 255, 255), 0.5, 1)

local closeBtn = new("TextButton", { Size = UDim2.new(0, 30, 0, 30), Position = UDim2.new(0, 42, 0, 0), BackgroundColor3 = Theme.danger, BackgroundTransparency = 0.2, Text = "×", Font = Theme.fontBold, TextSize = 22, TextColor3 = Color3.fromRGB(255, 255, 255), AutoButtonColor = false }, ctrlFrame)
corner(closeBtn, 15); stroke(closeBtn, Color3.fromRGB(255, 255, 255), 0.4, 1)

local sidebar = new("Frame", { Size = UDim2.new(0, Theme.SIDEBAR_W, 1, -24), Position = UDim2.new(0, 12, 0, 12), BackgroundColor3 = Theme.bg, BackgroundTransparency = Theme.bgTrans + 0.05, BorderSizePixel = 0 }, win)
corner(sidebar, 12); stroke(sidebar, Color3.fromRGB(255, 255, 255), 0.6, 1)

local logoFrame = new("Frame", { Size = UDim2.new(0, 140, 0, 80), Position = UDim2.new(0.5, -70, 0, 5), BackgroundTransparency = 1 }, sidebar)
local saText = new("TextLabel", { Size = UDim2.new(1, 0, 0, 40), Position = UDim2.new(0, 0, 0, 5), BackgroundTransparency = 1, Font = Theme.fontBold, Text = "SA", TextSize = 42, TextColor3 = Color3.fromRGB(255, 255, 255) }, logoFrame)
new("UIGradient", { Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Theme.accent), ColorSequenceKeypoint.new(1, Theme.accent2) }), Rotation = 90 }, saText)
new("TextLabel", { Size = UDim2.new(1, 0, 0, 20), Position = UDim2.new(0, 0, 0, 45), BackgroundTransparency = 1, Font = Theme.fontBold, Text = "HUB", TextSize = 22, TextColor3 = Theme.text }, logoFrame)
new("TextLabel", { Size = UDim2.new(1, 0, 0, 16), Position = UDim2.new(0, 0, 0, 86), BackgroundTransparency = 1, Font = Theme.font, Text = "作者：零屿", TextSize = 12, TextColor3 = Theme.subtext, TextXAlignment = Enum.TextXAlignment.Center }, sidebar)

local content = new("Frame", { Size = UDim2.new(1, -Theme.SIDEBAR_W - 36, 1, -24), Position = UDim2.new(0, Theme.SIDEBAR_W + 24, 0, 12), BackgroundColor3 = Theme.bg, BackgroundTransparency = Theme.bgTrans + 0.05, BorderSizePixel = 0, ClipsDescendants = true }, win)
corner(content, 12); stroke(content, Color3.fromRGB(255, 255, 255), 0.6, 1)

local tabs = {}
local tabY = 115
local function switchTab(name)
    for n, t in pairs(tabs) do
        t.page.Visible = (n == name)
        if t.button then
            t.button.BackgroundTransparency = (n == name) and 0.8 or 1
            t.button.TextColor3 = (n == name) and Theme.text or Theme.subtext
            if t.indicator then t.indicator.Visible = (n == name) end
        end
    end
end

local function createTab(name, display)
    local btn = new("TextButton", { Size = UDim2.new(1, -16, 0, 38), Position = UDim2.new(0, 8, 0, tabY), BackgroundColor3 = Theme.bg, BackgroundTransparency = 1, BorderSizePixel = 0, Font = Theme.fontSemi, Text = display, TextSize = 14, TextColor3 = Theme.subtext, TextXAlignment = Enum.TextXAlignment.Left, AutoButtonColor = false }, sidebar)
    corner(btn, 8)
    new("UIPadding", { PaddingLeft = UDim.new(0, 12) }, btn)
    local ind = new("Frame", { Size = UDim2.new(0, 3, 0.55, 0), Position = UDim2.new(0, -4, 0.225, 0), BackgroundColor3 = Theme.accent, BorderSizePixel = 0, Visible = false }, btn)
    corner(ind, 2)
    tabY = tabY + 38 + 6
    local page = new("ScrollingFrame", { Size = UDim2.new(1, -24, 1, -24), Position = UDim2.new(0, 12, 0, 12), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 4, ScrollBarImageColor3 = Theme.accent, CanvasSize = UDim2.new(0, 0, 0, 0), Visible = false }, content)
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

local function makeToggle(parent, text, default, callback)
    local y = parent:GetAttribute("NextY") or 0
    local row = new("Frame", { Size = UDim2.new(1, 0, 0, 42), Position = UDim2.new(0, 0, 0, y), BackgroundColor3 = Theme.itemBg, BackgroundTransparency = Theme.itemTrans, BorderSizePixel = 0 }, parent)
    corner(row, 10); stroke(row, Color3.fromRGB(255, 255, 255), 0.85, 1)
    new("TextLabel", { Size = UDim2.new(1, -70, 1, 0), Position = UDim2.new(0, 14, 0, 0), BackgroundTransparency = 1, Font = Theme.fontSemi, Text = text, TextSize = 14, TextColor3 = Theme.text, TextXAlignment = Enum.TextXAlignment.Left }, row)
    local track = new("Frame", { Size = UDim2.new(0, 42, 0, 22), Position = UDim2.new(1, -56, 0.5, -11), BackgroundColor3 = Color3.fromRGB(80, 85, 100), BackgroundTransparency = 0.2, BorderSizePixel = 0 }, row)
    corner(track, 11); stroke(track, Color3.fromRGB(255, 255, 255), 0.5, 1)
    local knob = new("Frame", { Size = UDim2.new(0, 18, 0, 18), Position = UDim2.new(0, 2, 0.5, -9), BackgroundColor3 = Color3.fromRGB(255, 255, 255), BackgroundTransparency = 0, BorderSizePixel = 0 }, track)
    corner(knob, 9); stroke(knob, Color3.fromRGB(0, 0, 0), 0.8, 1)
    local state = default or false
    local function apply(silent)
        if state then
            tween(track, 0.18, { BackgroundColor3 = Theme.accent, BackgroundTransparency = 0.1 }); tween(knob, 0.18, { Position = UDim2.new(1, -20, 0.5, -9) })
        else
            tween(track, 0.18, { BackgroundColor3 = Color3.fromRGB(80, 85, 100), BackgroundTransparency = 0.2 }); tween(knob, 0.18, { Position = UDim2.new(0, 2, 0.5, -9) })
        end
        if not silent and callback then task.spawn(callback, state) end
    end
    local click = new("TextButton", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "", AutoButtonColor = false }, row)
    trackConn(click.MouseButton1Click:Connect(function() state = not state; apply(false) end))
    apply(true)
    parent:SetAttribute("NextY", y + 42 + 10); updateCanvas(parent)
end

local function makeSlider(parent, text, minVal, maxVal, defVal, callback)
    local y = parent:GetAttribute("NextY") or 0
    local row = new("Frame", { Size = UDim2.new(1, 0, 0, 52), Position = UDim2.new(0, 0, 0, y), BackgroundColor3 = Theme.itemBg, BackgroundTransparency = Theme.itemTrans, BorderSizePixel = 0 }, parent)
    corner(row, 10); stroke(row, Color3.fromRGB(255, 255, 255), 0.85, 1)
    new("TextLabel", { Size = UDim2.new(1, -130, 0, 18), Position = UDim2.new(0, 14, 0, 8), BackgroundTransparency = 1, Font = Theme.fontSemi, Text = text, TextSize = 13, TextColor3 = Theme.text, TextXAlignment = Enum.TextXAlignment.Left }, row)
    local valLabel = new("TextLabel", { Size = UDim2.new(0, 100, 0, 18), Position = UDim2.new(1, -114, 0, 8), BackgroundTransparency = 1, Font = Theme.fontSemi, Text = tostring(defVal), TextSize = 13, TextColor3 = Theme.accent, TextXAlignment = Enum.TextXAlignment.Right }, row)
    local track = new("Frame", { Size = UDim2.new(1, -28, 0, 8), Position = UDim2.new(0, 14, 0, 34), BackgroundColor3 = Color3.fromRGB(80, 85, 100), BackgroundTransparency = 0.2, BorderSizePixel = 0 }, row)
    corner(track, 4); stroke(track, Color3.fromRGB(255, 255, 255), 0.6, 1)
    local ratio0 = math.clamp((defVal - minVal) / (maxVal - minVal), 0, 1)
    local fill = new("Frame", { Size = UDim2.new(ratio0, 0, 1, 0), BackgroundColor3 = Theme.accent, BackgroundTransparency = 0.1, BorderSizePixel = 0 }, track)
    corner(fill, 4); new("UIGradient", { Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Theme.accent), ColorSequenceKeypoint.new(1, Theme.accent2) }) }, fill)
    local knob = new("Frame", { Size = UDim2.new(0, 18, 0, 18), Position = UDim2.new(ratio0, -9, 0.5, -9), BackgroundColor3 = Color3.fromRGB(255, 255, 255), BackgroundTransparency = 0, BorderSizePixel = 0, ZIndex = 2 }, track)
    corner(knob, 9); stroke(knob, Theme.accent, 0, 2)
    local function setRatio(r, fire)
        r = math.clamp(r, 0, 1); local v = minVal + (maxVal - minVal) * r
        fill.Size = UDim2.new(r, 0, 1, 0); knob.Position = UDim2.new(r, -9, 0.5, -9); valLabel.Text = string.format("%.1f", v)
        if fire and callback then task.spawn(callback, v) end
    end
    local dragging = false
    local hit = new("TextButton", { Size = UDim2.new(1, 0, 0, 22), Position = UDim2.new(0, 0, 0, 28), BackgroundTransparency = 1, Text = "", AutoButtonColor = false }, row)
    trackConn(hit.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true; local m = UserInputService:GetMouseLocation(); setRatio((m.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), true)
        end
    end))
    trackConn(UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local m = UserInputService:GetMouseLocation(); setRatio((m.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), true)
        end
    end))
    trackConn(UserInputService.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end end))
    setRatio(ratio0, false); parent:SetAttribute("NextY", y + 52 + 10); updateCanvas(parent)
end

local function makeButton(parent, text, callback, danger)
    local y = parent:GetAttribute("NextY") or 0
    local row = new("TextButton", { Size = UDim2.new(1, 0, 0, 40), Position = UDim2.new(0, 0, 0, y), BackgroundColor3 = danger and Theme.danger or Theme.itemBg, BackgroundTransparency = danger and 0.2 or Theme.itemTrans, BorderSizePixel = 0, Font = Theme.fontSemi, Text = text, TextSize = 14, TextColor3 = danger and Color3.fromRGB(255, 255, 255) or Theme.text, AutoButtonColor = false }, parent)
    corner(row, 10); stroke(row, Color3.fromRGB(255, 255, 255), danger and 0.4 or 0.85, 1)
    trackConn(row.MouseEnter:Connect(function() tween(row, 0.12, { BackgroundTransparency = danger and 0.1 or 0.75 }) end))
    trackConn(row.MouseLeave:Connect(function() tween(row, 0.12, { BackgroundTransparency = danger and 0.2 or Theme.itemTrans }) end))
    trackConn(row.MouseButton1Click:Connect(function() local ok, err = pcall(callback); if not ok then warn(err) end end))
    parent:SetAttribute("NextY", y + 40 + 10); updateCanvas(parent)
end

local function makeInfoRow(parent, key, value, accent)
    local y = parent:GetAttribute("NextY") or 0
    local row = new("Frame", { Size = UDim2.new(1, 0, 0, 38), Position = UDim2.new(0, 0, 0, y), BackgroundColor3 = Theme.itemBg, BackgroundTransparency = Theme.itemTrans, BorderSizePixel = 0 }, parent)
    corner(row, 10); stroke(row, Color3.fromRGB(255, 255, 255), 0.85, 1)
    new("TextLabel", { Size = UDim2.new(0.42, 0, 1, 0), Position = UDim2.new(0, 14, 0, 0), BackgroundTransparency = 1, Font = Theme.fontSemi, Text = key, TextSize = 13, TextColor3 = Theme.subtext, TextXAlignment = Enum.TextXAlignment.Left }, row)
    new("TextLabel", { Size = UDim2.new(0.58, -14, 1, 0), Position = UDim2.new(0.42, 0, 0, 0), BackgroundTransparency = 1, Font = accent and Theme.fontBold or Theme.fontSemi, Text = value, TextSize = 13, TextColor3 = accent or Theme.text, TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd }, row)
    parent:SetAttribute("NextY", y + 38 + 10); updateCanvas(parent)
end

--============================================================
-- 基础功能逻辑 (通用)
--============================================================
local State = { speed = 16, jump = 50, fly = false, noclip = false, infJump = false, autoFeed = false }
local FeedRange = 50
local Fly = { enabled = false, bv = nil, speed = 50 }
local flyKeys = { W = false, A = false, S = false, D = false, Up = false, Down = false }
local noclipConn, infJumpConn

local function applyWalkSpeed(char) local hum = char and char:FindFirstChildOfClass("Humanoid"); if hum then hum.WalkSpeed = State.speed end end
local function applyJumpPower(char) local hum = char and char:FindFirstChildOfClass("Humanoid"); if hum then hum.UseJumpPower = true; hum.JumpPower = State.jump end end

trackConn(UserInputService.InputBegan:Connect(function(input, gp)
    if gp or not Fly.enabled then return end
    local k = input.KeyCode
    if k == Enum.KeyCode.W then flyKeys.W = true elseif k == Enum.KeyCode.A then flyKeys.A = true elseif k == Enum.KeyCode.S then flyKeys.S = true elseif k == Enum.KeyCode.D then flyKeys.D = true elseif k == Enum.KeyCode.Space then flyKeys.Up = true elseif k == Enum.KeyCode.LeftShift then flyKeys.Down = true end
end))
trackConn(UserInputService.InputEnded:Connect(function(input)
    local k = input.KeyCode
    if k == Enum.KeyCode.W then flyKeys.W = false elseif k == Enum.KeyCode.A then flyKeys.A = false elseif k == Enum.KeyCode.S then flyKeys.S = false elseif k == Enum.KeyCode.D then flyKeys.D = false elseif k == Enum.KeyCode.Space then flyKeys.Up = false elseif k == Enum.KeyCode.LeftShift then flyKeys.Down = false end
end))
trackConn(RunService.RenderStepped:Connect(function()
    if not Fly.enabled then return end
    local hrp = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if not hrp or not Fly.bv or not workspace.CurrentCamera then return end
    local cam = workspace.CurrentCamera; local move = Vector3.new()
    if flyKeys.W then move += cam.CFrame.LookVector end; if flyKeys.S then move -= cam.CFrame.LookVector end
    if flyKeys.A then move -= cam.CFrame.RightVector end; if flyKeys.D then move += cam.CFrame.RightVector end
    if flyKeys.Up then move += Vector3.new(0, 1, 0) end; if flyKeys.Down then move -= Vector3.new(0, 1, 0) end
    if move.Magnitude > 0 then move = move.Unit * math.min(Fly.speed, 100) end
    Fly.bv.Velocity = move
end))
local function mountFly()
    local hrp = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart"); if not hrp then return false end
    local old = hrp:FindFirstChild("SAHUB_FLY"); if old then old:Destroy() end
    Fly.bv = new("BodyVelocity", { Name = "SAHUB_FLY", MaxForce = Vector3.new(1e5, 1e5, 1e5), Velocity = Vector3.new() }, hrp)
    return true
end
local function setFly(state)
    Fly.enabled = state
    if state then if not mountFly() then task.delay(1, function() if Fly.enabled then mountFly() end end) end
    else if Fly.bv then Fly.bv:Destroy(); Fly.bv = nil end; for k in pairs(flyKeys) do flyKeys[k] = false end end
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
-- 🐶 动物自动投喂逻辑
--============================================================
local function startAutoFeed()
    task.spawn(function()
        while State.autoFeed do
            local char = LP.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            
            if hrp and hum and hum.Health > 0 then
                local food = char:FindFirstChildWhichIsA("Tool")
                if not food then
                    local backpack = LP:FindFirstChild("Backpack")
                    if backpack then
                        for _, tool in ipairs(backpack:GetChildren()) do
                            if tool:IsA("Tool") then
                                local name = string.lower(tool.Name)
                                if name:find("food") or name:find("apple") or name:find("meat") or name:find("treat") or name:find("feed") or name:find("carrot") then
                                    tool.Parent = char
                                    food = tool
                                    break
                                end
                            end
                        end
                    end
                end

                local targetAnimal = nil
                local closestDist = FeedRange
                
                for _, obj in ipairs(workspace:GetDescendants()) do
                    if obj:IsA("Model") and obj ~= char then
                        local name = string.lower(obj.Name)
                        if name:find("pet") or name:find("animal") or name:find("dog") or name:find("cat") or name:find("bird") or name:find("bunny") then
                            local animalPart = obj:FindFirstChild("HumanoidRootPart") or obj.PrimaryPart
                            local animalHum = obj:FindFirstChildOfClass("Humanoid")
                            if animalPart and (not animalHum or animalHum.Health > 0) then
                                local dist = (animalPart.Position - hrp.Position).Magnitude
                                if dist < closestDist then
                                    closestDist = dist
                                    targetAnimal = animalPart
                                end
                            end
                        end
                    end
                end

                if food and targetAnimal then
                    if closestDist > 6 then
                        hum:MoveTo(targetAnimal.Position)
                        task.wait(0.2)
                    else
                        hum:MoveTo(hrp.Position)
                        pcall(function() food:Activate() end)
                        task.wait(1)
                    end
                else
                    task.wait(0.5)
                end
            else
                task.wait(1)
            end
            task.wait(0.1)
        end
    end)
end

--============================================================
-- 📄 页面组装 (严格按照要求顺序排列)
--============================================================

-- 1. 作者信息
local pageAuthor = createTab("author", "作者信息")
local authorCard = new("Frame", { Size = UDim2.new(1, 0, 0, 120), Position = UDim2.new(0, 0, 0, 0), BackgroundColor3 = Theme.itemBg, BackgroundTransparency = Theme.itemTrans, BorderSizePixel = 0 }, pageAuthor)
corner(authorCard, 12); stroke(authorCard, Color3.fromRGB(255, 255, 255), 0.85, 1)

local avatar = new("ImageLabel", { Size = UDim2.new(0, 72, 0, 72), Position = UDim2.new(0, 16, 0.5, -36), BackgroundColor3 = Color3.fromRGB(40, 45, 60), BorderSizePixel = 0, Image = AvatarImageId, ScaleType = Enum.ScaleType.Crop }, authorCard)
corner(avatar, 36); stroke(avatar, Color3.fromRGB(255, 255, 255), 0.4, 2)
new("TextLabel", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Font = Theme.fontBold, Text = "零", TextSize = 32, TextColor3 = Theme.accent, ZIndex = 0 }, avatar)

new("TextLabel", { Size = UDim2.new(1, -110, 0, 26), Position = UDim2.new(0, 104, 0, 28), BackgroundTransparency = 1, Font = Theme.fontBold, Text = "零屿", TextSize = 20, TextColor3 = Theme.text, TextXAlignment = Enum.TextXAlignment.Left }, authorCard)
new("TextLabel", { Size = UDim2.new(1, -110, 0, 20), Position = UDim2.new(0, 104, 0, 56), BackgroundTransparency = 1, Font = Theme.font, Text = "SA HUB 开发者", TextSize = 13, TextColor3 = Theme.subtext, TextXAlignment = Enum.TextXAlignment.Left }, authorCard)
new("TextLabel", { Size = UDim2.new(1, -110, 0, 18), Position = UDim2.new(0, 104, 0, 78), BackgroundTransparency = 1, Font = Theme.fontSemi, Text = "版本 v1.0.0", TextSize = 12, TextColor3 = Theme.accent, TextXAlignment = Enum.TextXAlignment.Left }, authorCard)
pageAuthor:SetAttribute("NextY", 130)

makeSection(pageAuthor, "详细列表")
makeInfoRow(pageAuthor, "昵称", "零屿", Theme.accent)
makeInfoRow(pageAuthor, "身份", "SA HUB 核心开发者")
makeInfoRow(pageAuthor, "版本", "v1.0.0", Theme.accent)
makeInfoRow(pageAuthor, "联系方式", "[待填写]")

-- 2. 功能示例 (现在第二)
local pageExample = createTab("example", "功能示例")

makeSection(pageExample, "📁 通用基础脚本")
makeToggle(pageExample, "移动加速 (仅展示)", false)
makeToggle(pageExample, "飞行模式 (仅展示)", false)
makeToggle(pageExample, "穿墙模式 (仅展示)", false)
makeToggle(pageExample, "无限跳跃 (仅展示)", false)

makeSection(pageExample, "🐶 宠物/模拟器游戏")
makeToggle(pageExample, "自动投喂动物 (仅展示)", false)
makeToggle(pageExample, "自动跟随宠物 (仅展示)", false)
makeToggle(pageExample, "自动拾取掉落物 (仅展示)", false)
makeToggle(pageExample, "宠物属性修改 (仅展示)", false)

makeSection(pageExample, "🔫 射击/对战游戏")
makeToggle(pageExample, "静默自瞄 (仅展示)", false)
makeToggle(pageExample, "玩家透视 (仅展示)", false)
makeToggle(pageExample, "子弹追踪 (仅展示)", false)
makeToggle(pageExample, "无后座力 (仅展示)", false)

makeSection(pageExample, "🌐 服务器管理")
makeButton(pageExample, "极速切换服务器 (仅展示)")
makeButton(pageExample, "防20分钟挂机踢出 (仅展示)")

-- 3. 基础功能 (现在第三)
local pageMain = createTab("main", "基础功能")
makeSection(pageMain, "移动增强")
makeSlider(pageMain, "行走速度", 16, 200, State.speed, function(v) State.speed = v; applyWalkSpeed(LP.Character) end)
makeSlider(pageMain, "跳跃高度", 50, 300, State.jump, function(v) State.jump = v; applyJumpPower(LP.Character) end)
makeToggle(pageMain, "飞行模式 (WASD)", false, setFly)
makeSlider(pageMain, "飞行速度 (防封上限100)", 10, 100, Fly.speed, function(v) Fly.speed = v end)
makeToggle(pageMain, "穿墙模式", false, setNoclip)
makeToggle(pageMain, "无限跳跃", false, setInfJump)

-- 4. 服务器操作 (现在第四)
local pageServer = createTab("server", "服务器操作")
makeSection(pageServer, "服务器功能")
makeInfoRow(pageServer, "当前 PlaceId", tostring(game.PlaceId), Theme.accent)
makeInfoRow(pageServer, "当前 JobId", game.JobId ~= "" and game.JobId or "单机/私服", Theme.accent)
makeButton(pageServer, "重新加入游戏", function() pcall(function() TeleportService:Teleport(game.PlaceId, LP) end) end)
makeButton(pageServer, "切换服务器 (防自动执行)", function()
    pcall(function()
        local res = game:GetService("HttpService"):JSONDecode(game:HttpGet(("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100"):format(game.PlaceId)))
        local list = {}
        for _, s in ipairs(res.data or {}) do if s.id ~= game.JobId and s.playing < s.maxPlayers then table.insert(list, s.id) end end
        if #list > 0 then
            if getgenv then getgenv().SA_HUB_AUTO_EXEC = false end
            if queue_on_teleport then queue_on_teleport("") end
            TeleportService:TeleportToPlaceInstance(game.PlaceId, list[math.random(1, #list)], LP)
        end
    end)
end, true)

-- 5. 独立功能 (现在第五)
local pageFeed = createTab("feed", "动物投喂")
makeSection(pageFeed, "投喂设置")
makeInfoRow(pageFeed, "识别食物", "Food, Apple 等", Theme.success)
makeInfoRow(pageFeed, "识别动物", "Pet, Animal 等", Theme.success)
makeToggle(pageFeed, "自动投喂 (自动寻路)", false, function(v) 
    State.autoFeed = v 
    if v then startAutoFeed() end
end)
makeSlider(pageFeed, "搜索范围 (格)", 20, 200, FeedRange, function(v) FeedRange = v end)
makeSection(pageFeed, "注意事项")
local note = new("TextLabel", { Size = UDim2.new(1, 0, 0, 60), BackgroundTransparency = 1, Font = Theme.font, Text = "脚本会自动从背包拿食物，并模拟真人走向最近的动物。\n如果没有反应，说明该游戏的食物或动物名字不在白名单里。", TextSize = 12, TextColor3 = Theme.subtext, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left }, pageFeed)
pageFeed:SetAttribute("NextY", (pageFeed:GetAttribute("NextY") or 0) + 70); updateCanvas(pageFeed)

-- ==========================================
-- 以后新加的实际功能，继续往下写 createTab 即可
-- ==========================================

switchTab("author")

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

local confirmGui = frosted(gui, 16, 0.05)
confirmGui.Size = UDim2.new(0, 280, 0, 140)
confirmGui.Position = UDim2.new(0.5, -140, 0.5, -70)
confirmGui.Visible = false
confirmGui.ZIndex = 100

new("TextLabel", { Size = UDim2.new(1, 0, 0, 40), Position = UDim2.new(0, 0, 0, 20), BackgroundTransparency = 1, Font = Theme.fontBold, Text = "是否确定退出 SA HUB？", TextSize = 16, TextColor3 = Theme.text, ZIndex = 101 }, confirmGui)

local yesBtn = new("TextButton", { Size = UDim2.new(0, 100, 0, 36), Position = UDim2.new(0, 20, 0, 80), BackgroundColor3 = Theme.danger, BackgroundTransparency = 0.1, Text = "退出", Font = Theme.fontSemi, TextSize = 15, TextColor3 = Color3.fromRGB(255, 255, 255), AutoButtonColor = false, ZIndex = 101 }, confirmGui)
corner(yesBtn, 10); stroke(yesBtn, Color3.fromRGB(255, 255, 255), 0.2, 1)
local noBtn = new("TextButton", { Size = UDim2.new(0, 100, 0, 36), Position = UDim2.new(1, -120, 0, 80), BackgroundColor3 = Theme.itemBg, BackgroundTransparency = 0.2, Text = "取消", Font = Theme.fontSemi, TextSize = 15, TextColor3 = Theme.text, AutoButtonColor = false, ZIndex = 101 }, confirmGui)
corner(noBtn, 10); stroke(noBtn, Color3.fromRGB(255, 255, 255), 0.4, 1)

trackConn(closeBtn.MouseButton1Click:Connect(function() confirmGui.Visible = true end))
trackConn(noBtn.MouseButton1Click:Connect(function() confirmGui.Visible = false end))

local island = new("Frame", { Size = UDim2.new(0, 100, 0, 32), Position = UDim2.new(0.5, -50, 0, 10), BackgroundColor3 = Theme.bg, BackgroundTransparency = 0.15, BorderSizePixel = 0, Visible = false, ZIndex = 50 }, gui)
corner(island, 16); stroke(island, Theme.accent, 0.2, 1.5)
new("TextLabel", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Font = Theme.fontBold, Text = "SA HUB", TextSize = 14, TextColor3 = Theme.text, ZIndex = 51 }, island)
local islandDrag = new("TextButton", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 52 }, island)

local isDraggingIsland = false
local startIslandPos, startIslandMouse, movedDist = nil, nil, 0

trackConn(islandDrag.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        isDraggingIsland = true; startIslandPos = island.Position; startIslandMouse = input.Position; movedDist = 0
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
        if movedDist < 10 then island.Visible = false; win.Visible = true end
    end
end))
trackConn(minBtn.MouseButton1Click:Connect(function() win.Visible = false; island.Visible = true end))

--============================================================
-- 重生与清理
--============================================================
trackConn(LP.CharacterAdded:Connect(function(char)
    task.wait(0.8)
    applyWalkSpeed(char); applyJumpPower(char)
    if Fly.enabled and char:FindFirstChild("HumanoidRootPart") then mountFly() end
end))
if LP.Character then applyWalkSpeed(LP.Character); applyJumpPower(LP.Character) end

local function destroy()
    State.autoFeed = false
    for _, c in ipairs(GlobalConns) do if c.Connected then c:Disconnect() end end
    if noclipConn then noclipConn:Disconnect() end
    if infJumpConn then infJumpConn:Disconnect() end
    if Fly.bv then Fly.bv:Destroy() end
    gui:Destroy()
    if getgenv then getgenv().SA_HUB_LOADED = nil end
end
if getgenv then getgenv().SA_HUB_DESTROY = destroy end

trackConn(yesBtn.MouseButton1Click:Connect(destroy))
trackConn(UserInputService.InputBegan:Connect(function(input, gp) if not gp and input.KeyCode == Enum.KeyCode.RightControl then win.Visible = not win.Visible; if win.Visible then island.Visible = false end end end))