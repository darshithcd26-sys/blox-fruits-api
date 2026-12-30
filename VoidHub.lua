-- VOID HUB [ BLOX FRUITS ] | Panda Auth PUSL-V4 key gate, then the hub
if not (function()
    local TweenService = game:GetService("TweenService")
    local Players = game:GetService("Players")
    local player = Players.LocalPlayer or Players.PlayerAdded:Wait()
    local playerGui = player:WaitForChild("PlayerGui")

    local SERVICE_ID = "voidhubofficiallimited"
    local FALLBACK_GETKEY_URL = "https://ads.pandauth" .. ".com/getkey/" .. SERVICE_ID
    local LIB_URL = "https://secure.pandauth" .. ".com/pv4/lib"

    -- ============================================================
    -- PALETTE - matches the Void Hub website
    -- ============================================================
    local C = {
        bg        = Color3.fromRGB(6, 7, 10),
        surface   = Color3.fromRGB(14, 16, 22),
        surface2  = Color3.fromRGB(19, 22, 30),
        border    = Color3.fromRGB(28, 32, 41),
        border2   = Color3.fromRGB(38, 43, 54),
        text      = Color3.fromRGB(236, 239, 244),
        text2     = Color3.fromRGB(184, 192, 204),
        muted     = Color3.fromRGB(107, 115, 130),
        muted2    = Color3.fromRGB(61, 68, 81),
        accent    = Color3.fromRGB(163, 255, 18),   -- #a3ff12
        accentDk  = Color3.fromRGB(30, 42, 12),
        accentLn  = Color3.fromRGB(70, 110, 20),
        violet    = Color3.fromRGB(124, 92, 255),
        yellow    = Color3.fromRGB(253, 224, 71),
        danger    = Color3.fromRGB(255, 77, 109),
        success   = Color3.fromRGB(34, 197, 94),
        ink       = Color3.fromRGB(6, 7, 10),
    }

    -- ============================================================
    -- EASING - expo-out feel (same as website)
    -- ============================================================
    local function eo(t) return TweenInfo.new(t, Enum.EasingStyle.Quint, Enum.EasingDirection.Out) end
    local function si(t) return TweenInfo.new(t, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut) end
    local function bk(t) return TweenInfo.new(t, Enum.EasingStyle.Back, Enum.EasingDirection.Out) end

    local function tw(obj, info, props)
        local t = TweenService:Create(obj, info, props)
        t:Play()
        return t
    end

    -- ============================================================
    -- PANDA AUTH
    -- ============================================================
    local PUSL = nil
    local libOk, libResult = pcall(function()
        return loadstring(game:HttpGet(LIB_URL))()
    end)

    if libOk and type(libResult) == "table" and type(libResult.configure) == "function" then
        PUSL = libResult
        PUSL.configure({ serviceId = SERVICE_ID })
    else
        warn("[Void Hub] Panda Auth PUSL-V4 library failed to initialize: " .. tostring(libResult))
        return false
    end

    local function FetchKeyUrl()
        local ok, link = pcall(function() return PUSL.getKeyUrl() end)
        if ok and type(link) == "string" and link ~= "" then return link end
        return FALLBACK_GETKEY_URL
    end

    local function ValidateKey(key)
        local ok, res = pcall(function() return PUSL.validate(tostring(key)) end)
        if ok and type(res) == "table" and res.success == true then
            -- keep the full reply so the Settings tab can show the key timers
            local env = (type(getgenv) == "function" and getgenv()) or _G
            env.VoidHubKeyInfo = { res = res, at = os.time(), key = tostring(key) }
            return true, res.isPremium
        end
        return false, false
    end

    local savedFile = "VoidHub_Key.txt"
    local unlocked = false

    if type(isfile) == "function" and type(readfile) == "function" and isfile(savedFile) then
        local savedKey = readfile(savedFile):match("^%s*(.-)%s*$")
        if savedKey ~= "" then
            if ValidateKey(savedKey) then unlocked = true end
        end
    end

    -- ============================================================
    -- GUI
    -- ============================================================
    if not unlocked then
        local guiName = "VoidHubKeyGui"
        pcall(function()
            local old = (type(gethui) == "function" and gethui() or playerGui):FindFirstChild(guiName)
            if old then old:Destroy() end
        end)
        if playerGui:FindFirstChild(guiName) then
            playerGui[guiName]:Destroy()
        end

        local screen = Instance.new("ScreenGui")
        screen.Name = guiName
        screen.ResetOnSpawn = false
        screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        screen.IgnoreGuiInset = true
        screen.DisplayOrder = 999
        local hui
        pcall(function() hui = type(gethui) == "function" and gethui() or nil end)
        screen.Parent = hui or playerGui

        -- Backdrop
        local backdrop = Instance.new("Frame")
        backdrop.Size = UDim2.fromScale(1, 1)
        backdrop.BackgroundColor3 = C.bg
        backdrop.BackgroundTransparency = 1
        backdrop.BorderSizePixel = 0
        backdrop.Parent = screen

        -- Card
        local card = Instance.new("Frame")
        card.AnchorPoint = Vector2.new(0.5, 0.5)
        card.Position = UDim2.fromScale(0.5, 0.5)
        card.Size = UDim2.new(1, -40, 0, 340)
        card.BackgroundColor3 = C.surface
        card.BackgroundTransparency = 1
        card.BorderSizePixel = 0
        card.Parent = screen

        local ICON_ID = "rbxassetid://81574000840373"
        local limits = Instance.new("UISizeConstraint", card)
        limits.MaxSize = Vector2.new(470, 340)

        Instance.new("UICorner", card).CornerRadius = UDim.new(0, 14)

        local cardStroke = Instance.new("UIStroke", card)
        cardStroke.Color = C.border2
        cardStroke.Thickness = 1
        cardStroke.Transparency = 1

        local cardScale = Instance.new("UIScale")
        cardScale.Scale = 0.85
        cardScale.Parent = card

        local cardGrad = Instance.new("UIGradient")
        cardGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, C.surface),
            ColorSequenceKeypoint.new(1, C.surface2),
        })
        cardGrad.Rotation = 90
        cardGrad.Parent = card

        -- Top accent bar
        local topBar = Instance.new("Frame")
        topBar.AnchorPoint = Vector2.new(0.5, 0)
        topBar.Position = UDim2.new(0.5, 0, 0, 0)
        topBar.Size = UDim2.new(0, 0, 0, 3)
        topBar.BackgroundColor3 = C.accent
        topBar.BorderSizePixel = 0
        topBar.Parent = card
        Instance.new("UICorner", topBar).CornerRadius = UDim.new(0, 2)

        -- Badge (pill)
        local badge = Instance.new("Frame")
        badge.Position = UDim2.new(0, 22, 0, 22)
        badge.Size = UDim2.new(0, 122, 0, 26)
        badge.BackgroundColor3 = C.accentDk
        badge.BackgroundTransparency = 1
        badge.BorderSizePixel = 0
        badge.Parent = card
        Instance.new("UICorner", badge).CornerRadius = UDim.new(1, 0)

        local badgeStroke = Instance.new("UIStroke", badge)
        badgeStroke.Color = C.accentLn
        badgeStroke.Thickness = 1
        badgeStroke.Transparency = 1

        local badgeDot = Instance.new("Frame")
        badgeDot.Size = UDim2.fromOffset(6, 6)
        badgeDot.Position = UDim2.new(0, 13, 0.5, -3)
        badgeDot.BackgroundColor3 = C.accent
        badgeDot.BorderSizePixel = 0
        badgeDot.BackgroundTransparency = 1
        badgeDot.Parent = badge
        Instance.new("UICorner", badgeDot).CornerRadius = UDim.new(1, 0)

        local badgeText = Instance.new("TextLabel")
        badgeText.BackgroundTransparency = 1
        badgeText.Position = UDim2.new(0, 26, 0, 0)
        badgeText.Size = UDim2.new(1, -32, 1, 0)
        badgeText.Font = Enum.Font.GothamBold
        badgeText.TextSize = 10
        badgeText.TextColor3 = C.accent
        badgeText.TextXAlignment = Enum.TextXAlignment.Left
        badgeText.Text = "UNDETECTED"
        badgeText.TextTransparency = 1
        badgeText.Parent = badge

        -- Extra badges, same design as UNDETECTED
        local extraBadges = {}
        local function makeBadge(x, w, text)
            local b = Instance.new("Frame")
            b.Position = UDim2.new(0, x, 0, 22)
            b.Size = UDim2.new(0, w, 0, 26)
            b.BackgroundColor3 = C.accentDk
            b.BackgroundTransparency = 1
            b.BorderSizePixel = 0
            b.Parent = card
            Instance.new("UICorner", b).CornerRadius = UDim.new(1, 0)

            local st = Instance.new("UIStroke", b)
            st.Color = C.accentLn
            st.Thickness = 1
            st.Transparency = 1

            local dot = Instance.new("Frame")
            dot.Size = UDim2.fromOffset(6, 6)
            dot.Position = UDim2.new(0, 13, 0.5, -3)
            dot.BackgroundColor3 = C.accent
            dot.BorderSizePixel = 0
            dot.BackgroundTransparency = 1
            dot.Parent = b
            Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

            local lbl = Instance.new("TextLabel")
            lbl.BackgroundTransparency = 1
            lbl.Position = UDim2.new(0, 26, 0, 0)
            lbl.Size = UDim2.new(1, -32, 1, 0)
            lbl.Font = Enum.Font.GothamBold
            lbl.TextSize = 10
            lbl.TextColor3 = C.accent
            lbl.TextXAlignment = Enum.TextXAlignment.Left
            lbl.Text = text
            lbl.TextTransparency = 1
            lbl.Parent = b

            extraBadges[#extraBadges + 1] = { frame = b, stroke = st, dot = dot, label = lbl }
        end
        makeBadge(150, 124, "BEYOND LIMITS")
        makeBadge(280, 150, "FOR THOSE WHO DARE")

        -- Close button
        local close = Instance.new("TextButton")
        close.AnchorPoint = Vector2.new(1, 0)
        close.Position = UDim2.new(1, -18, 0, 20)
        close.Size = UDim2.fromOffset(30, 30)
        close.BackgroundColor3 = C.surface2
        close.BackgroundTransparency = 1
        close.BorderSizePixel = 0
        close.Text = ""
        close.AutoButtonColor = false
        close.Parent = card
        Instance.new("UICorner", close).CornerRadius = UDim.new(0, 8)

        local closeStroke = Instance.new("UIStroke", close)
        closeStroke.Color = C.border
        closeStroke.Thickness = 1
        closeStroke.Transparency = 1

        local closeIcon = Instance.new("TextLabel")
        closeIcon.BackgroundTransparency = 1
        closeIcon.Size = UDim2.fromScale(1, 1)
        closeIcon.Font = Enum.Font.GothamBold
        closeIcon.TextSize = 15
        closeIcon.TextColor3 = C.muted
        closeIcon.Text = "\195\151"
        closeIcon.TextTransparency = 1
        closeIcon.Parent = close

        local closeScale = Instance.new("UIScale")
        closeScale.Parent = close

        -- Title
        local title = Instance.new("TextLabel")
        title.BackgroundTransparency = 1
        title.Position = UDim2.new(0, 22, 0, 64)
        title.Size = UDim2.new(1, -44, 0, 28)
        title.Font = Enum.Font.GothamBold
        title.TextSize = 18
        title.TextColor3 = C.text
        title.TextXAlignment = Enum.TextXAlignment.Left
        title.Text = "Void Hub Key System"
        title.TextTransparency = 1
        title.Parent = card

        -- Void Hub icon
        local keyIcon = Instance.new("ImageLabel")
        keyIcon.AnchorPoint = Vector2.new(1, 0)
        keyIcon.Position = UDim2.new(1, -22, 0, 58)
        keyIcon.Size = UDim2.fromOffset(54, 54)
        keyIcon.BackgroundTransparency = 1
        keyIcon.Image = ""
        keyIcon.ImageTransparency = 1
        keyIcon.ScaleType = Enum.ScaleType.Fit
        keyIcon.Parent = card
        Instance.new("UICorner", keyIcon).CornerRadius = UDim.new(0, 10)
        task.spawn(function()
            local id = ICON_ID:match("%d+")
            for _, src in ipairs({ ICON_ID, "rbxthumb://type=Asset&id=" .. id .. "&w=150&h=150" }) do
                keyIcon.Image = src
                local t0 = os.clock()
                while keyIcon.Parent and not keyIcon.IsLoaded and os.clock() - t0 < 4 do task.wait(0.1) end
                if keyIcon.Parent and keyIcon.IsLoaded then return end
            end
            if keyIcon.Parent then keyIcon.Visible = false end
        end)

        -- Subtitle
        local subtitle = Instance.new("TextLabel")
        subtitle.BackgroundTransparency = 1
        subtitle.Position = UDim2.new(0, 22, 0, 94)
        subtitle.Size = UDim2.new(1, -44, 0, 20)
        subtitle.Font = Enum.Font.Gotham
        subtitle.TextSize = 12
        subtitle.TextColor3 = C.muted
        subtitle.TextXAlignment = Enum.TextXAlignment.Left
        subtitle.Text = "Enter your key to unlock Blox Fruits."
        subtitle.TextTransparency = 1
        subtitle.Parent = card

        -- Input
        local input = Instance.new("TextBox")
        input.Position = UDim2.new(0, 22, 0, 128)
        input.Size = UDim2.new(1, -44, 0, 42)
        input.BackgroundColor3 = C.bg
        input.BackgroundTransparency = 1
        input.BorderSizePixel = 0
        input.TextColor3 = C.text
        input.PlaceholderText = "Paste your key here..."
        input.PlaceholderColor3 = C.muted2
        input.Text = ""
        input.ClearTextOnFocus = false
        input.Font = Enum.Font.Code
        input.TextSize = 13
        input.TextXAlignment = Enum.TextXAlignment.Left
        input.Parent = card
        Instance.new("UICorner", input).CornerRadius = UDim.new(0, 9)

        local inputPad = Instance.new("UIPadding", input)
        inputPad.PaddingLeft = UDim.new(0, 14)
        inputPad.PaddingRight = UDim.new(0, 14)

        local inputStroke = Instance.new("UIStroke", input)
        inputStroke.Color = C.border
        inputStroke.Thickness = 1
        inputStroke.Transparency = 1

        -- Verify button (accent)
        local verifyBtn = Instance.new("TextButton")
        verifyBtn.Position = UDim2.new(0, 22, 0, 186)
        verifyBtn.Size = UDim2.new(0.5, -27, 0, 42)
        verifyBtn.BackgroundColor3 = C.accent
        verifyBtn.BackgroundTransparency = 1
        verifyBtn.BorderSizePixel = 0
        verifyBtn.Text = ""
        verifyBtn.AutoButtonColor = false
        verifyBtn.Parent = card
        Instance.new("UICorner", verifyBtn).CornerRadius = UDim.new(0, 9)

        local verifyLabel = Instance.new("TextLabel")
        verifyLabel.BackgroundTransparency = 1
        verifyLabel.Size = UDim2.fromScale(1, 1)
        verifyLabel.Font = Enum.Font.GothamBold
        verifyLabel.TextSize = 13
        verifyLabel.TextColor3 = C.ink
        verifyLabel.Text = "Verify Key"
        verifyLabel.TextTransparency = 1
        verifyLabel.Parent = verifyBtn

        local verifyScale = Instance.new("UIScale")
        verifyScale.Parent = verifyBtn

        -- Get Key button (ghost)
        local getBtn = Instance.new("TextButton")
        getBtn.Position = UDim2.new(0.5, 5, 0, 186)
        getBtn.Size = UDim2.new(0.5, -27, 0, 42)
        getBtn.BackgroundColor3 = C.surface2
        getBtn.BackgroundTransparency = 1
        getBtn.BorderSizePixel = 0
        getBtn.Text = ""
        getBtn.AutoButtonColor = false
        getBtn.Parent = card
        Instance.new("UICorner", getBtn).CornerRadius = UDim.new(0, 9)

        local getStroke = Instance.new("UIStroke", getBtn)
        getStroke.Color = C.border2
        getStroke.Thickness = 1
        getStroke.Transparency = 1

        local getLabel = Instance.new("TextLabel")
        getLabel.BackgroundTransparency = 1
        getLabel.Size = UDim2.fromScale(1, 1)
        getLabel.Font = Enum.Font.GothamBold
        getLabel.TextSize = 13
        getLabel.TextColor3 = C.text
        getLabel.Text = "Get Key"
        getLabel.TextTransparency = 1
        getLabel.Parent = getBtn

        local getScale = Instance.new("UIScale")
        getScale.Parent = getBtn

        -- Hint
        local hint = Instance.new("TextLabel")
        hint.BackgroundTransparency = 1
        hint.Position = UDim2.new(0, 22, 0, 240)
        hint.Size = UDim2.new(1, -44, 0, 30)
        hint.Font = Enum.Font.GothamMedium
        hint.TextSize = 11
        hint.TextColor3 = C.violet
        hint.TextXAlignment = Enum.TextXAlignment.Left
        hint.TextWrapped = true
        hint.Text = ""
        hint.TextTransparency = 1
        hint.Parent = card

        -- Discord invite: highlighted blurple button. Set DISCORD_ICON_ID to an image asset to use the real logo;
        -- until then a simple drawn badge is shown.
        local DISCORD_LINK = "https://discord.gg/EhMmF5Yafe"
        local DISCORD_ICON_ID = ""
        local BLURPLE = Color3.fromRGB(88, 101, 242)
        local discBtn = Instance.new("TextButton")
        discBtn.Position = UDim2.new(0, 22, 0, 272)
        discBtn.Size = UDim2.new(1, -44, 0, 34)
        discBtn.BackgroundColor3 = BLURPLE
        discBtn.BorderSizePixel = 0
        discBtn.Text = ""
        discBtn.AutoButtonColor = false
        discBtn.Visible = false
        discBtn.Parent = card
        Instance.new("UICorner", discBtn).CornerRadius = UDim.new(0, 9)
        local discStroke = Instance.new("UIStroke", discBtn)
        discStroke.Color = Color3.fromRGB(190, 198, 255)
        discStroke.Thickness = 2
        discStroke.Transparency = 0.2
        local discGrad = Instance.new("UIGradient", discBtn)
        discGrad.Color = ColorSequence.new(Color3.fromRGB(110, 122, 255), Color3.fromRGB(70, 82, 220))
        discGrad.Rotation = 90
        local discIcon = Instance.new("Frame")
        discIcon.BackgroundTransparency = 1
        discIcon.Size = UDim2.fromOffset(26, 20)
        discIcon.Position = UDim2.new(0, 12, 0.5, -10)
        discIcon.Parent = discBtn
        if DISCORD_ICON_ID ~= "" then
            local img = Instance.new("ImageLabel")
            img.BackgroundTransparency = 1
            img.Size = UDim2.fromScale(1, 1)
            img.Image = DISCORD_ICON_ID
            img.ScaleType = Enum.ScaleType.Fit
            img.Parent = discIcon
        else
            local face = Instance.new("Frame")
            face.BackgroundColor3 = Color3.new(1, 1, 1)
            face.BorderSizePixel = 0
            face.Size = UDim2.fromScale(1, 1)
            face.Parent = discIcon
            Instance.new("UICorner", face).CornerRadius = UDim.new(0.45, 0)
            for _, xs in ipairs({ 0.2, 0.62 }) do
                local eye = Instance.new("Frame")
                eye.BackgroundColor3 = BLURPLE
                eye.BorderSizePixel = 0
                eye.Size = UDim2.fromScale(0.18, 0.3)
                eye.Position = UDim2.fromScale(xs, 0.36)
                eye.Parent = face
                Instance.new("UICorner", eye).CornerRadius = UDim.new(1, 0)
            end
        end
        local discLabel = Instance.new("TextLabel")
        discLabel.BackgroundTransparency = 1
        discLabel.Position = UDim2.fromOffset(48, 0)
        discLabel.Size = UDim2.new(1, -60, 1, 0)
        discLabel.Font = Enum.Font.GothamBold
        discLabel.TextSize = 13
        discLabel.TextColor3 = Color3.new(1, 1, 1)
        discLabel.TextXAlignment = Enum.TextXAlignment.Left
        discLabel.Text = "JOIN DISCORD FOR FREE KEYS  -  discord.gg/EhMmF5Yafe"
        discLabel.TextSize = 12
        discLabel.Parent = discBtn
        discBtn.MouseButton1Click:Connect(function()
            local ok = type(setclipboard) == "function" and pcall(setclipboard, DISCORD_LINK)
            discLabel.Text = ok and "Invite copied! Paste it in your browser" or DISCORD_LINK
            task.delay(2.5, function()
                if discLabel.Parent then discLabel.Text = "JOIN DISCORD FOR FREE KEYS  -  discord.gg/EhMmF5Yafe" end
            end)
        end)
        local discScale = Instance.new("UIScale")
        discScale.Parent = discBtn
        task.spawn(function()
            while screen.Parent do
                if discBtn.Visible then
                    tw(discScale, si(0.8), { Scale = 1.04 })
                    tw(discBtn, si(0.8), { BackgroundColor3 = Color3.fromRGB(120, 132, 255) })
                    local a = tw(discStroke, si(0.8), { Transparency = 0.75, Thickness = 3 })
                    a.Completed:Wait()
                    if not screen.Parent then break end
                    tw(discScale, si(0.8), { Scale = 1 })
                    tw(discBtn, si(0.8), { BackgroundColor3 = BLURPLE })
                    local b = tw(discStroke, si(0.8), { Transparency = 0.1, Thickness = 1.5 })
                    b.Completed:Wait()
                else
                    task.wait(0.2)
                end
            end
        end)

        -- Footer
        local footer = Instance.new("TextLabel")
        footer.BackgroundTransparency = 1
        footer.AnchorPoint = Vector2.new(0.5, 0)
        footer.Position = UDim2.new(0.5, 0, 1, -22)
        footer.Size = UDim2.new(1, -44, 0, 14)
        footer.Font = Enum.Font.GothamMedium
        footer.TextSize = 10
        footer.TextColor3 = C.muted2
        footer.TextXAlignment = Enum.TextXAlignment.Center
        footer.Text = "---secured by knox security---"
        footer.TextTransparency = 1
        footer.Parent = card

        -- ============================================================
        -- INTRO SEQUENCE - staggered reveals
        -- ============================================================
        local function playIntro()
            -- Backdrop fade
            tw(backdrop, eo(0.5), {BackgroundTransparency = 0.4})
            task.wait(0.08)

            -- Card scale + fade + stroke
            tw(card, eo(0.7), {BackgroundTransparency = 0})
            tw(cardScale, eo(0.9), {Scale = 1})
            tw(cardStroke, eo(0.5), {Transparency = 0})
            task.wait(0.18)

            -- Top accent bar expands from center
            tw(topBar, eo(0.9), {Size = UDim2.new(1, 0, 0, 3)})
            task.wait(0.08)

            -- Badge + close
            tw(badge, eo(0.5), {BackgroundTransparency = 0})
            tw(badgeStroke, eo(0.5), {Transparency = 0})
            tw(badgeDot, eo(0.5), {BackgroundTransparency = 0})
            tw(badgeText, eo(0.5), {TextTransparency = 0})
            for _, eb in ipairs(extraBadges) do
                tw(eb.frame, eo(0.5), {BackgroundTransparency = 0})
                tw(eb.stroke, eo(0.5), {Transparency = 0})
                tw(eb.dot, eo(0.5), {BackgroundTransparency = 0})
                tw(eb.label, eo(0.5), {TextTransparency = 0})
            end
            tw(close, eo(0.5), {BackgroundTransparency = 0})
            tw(closeStroke, eo(0.5), {Transparency = 0})
            tw(closeIcon, eo(0.5), {TextTransparency = 0})
            task.wait(0.1)

            -- Title slides up
            title.Position = UDim2.new(0, 22, 0, 74)
            tw(title, eo(0.6), {TextTransparency = 0, Position = UDim2.new(0, 22, 0, 64)})
            tw(keyIcon, eo(0.6), {ImageTransparency = 0})
            task.wait(0.08)

            -- Subtitle slides up
            subtitle.Position = UDim2.new(0, 22, 0, 104)
            tw(subtitle, eo(0.6), {TextTransparency = 0, Position = UDim2.new(0, 22, 0, 94)})
            task.wait(0.08)

            -- Input
            input.Position = UDim2.new(0, 22, 0, 138)
            tw(input, eo(0.6), {BackgroundTransparency = 0, Position = UDim2.new(0, 22, 0, 128)})
            tw(inputStroke, eo(0.5), {Transparency = 0})
            task.wait(0.08)

            -- Verify button
            verifyBtn.Position = UDim2.new(0, 22, 0, 196)
            tw(verifyBtn, eo(0.6), {BackgroundTransparency = 0, Position = UDim2.new(0, 22, 0, 186)})
            tw(verifyLabel, eo(0.5), {TextTransparency = 0})

            -- Get button
            getBtn.Position = UDim2.new(0.5, 5, 0, 196)
            tw(getBtn, eo(0.6), {BackgroundTransparency = 0, Position = UDim2.new(0.5, 5, 0, 186)})
            tw(getStroke, eo(0.5), {Transparency = 0})
            tw(getLabel, eo(0.5), {TextTransparency = 0})
            task.wait(0.1)

            -- Hint placeholder
            tw(hint, eo(0.5), {TextTransparency = 0})
            task.wait(0.08)

            discBtn.Visible = true

            -- Footer
            tw(footer, eo(0.6), {TextTransparency = 0})
        end

        -- Pulse the badge dot infinitely
        task.spawn(function()
            while screen.Parent do
                local t1 = tw(badgeDot, si(0.9), {BackgroundTransparency = 0.5})
                for _, eb in ipairs(extraBadges) do tw(eb.dot, si(0.9), {BackgroundTransparency = 0.5}) end
                t1.Completed:Wait()
                if not screen.Parent then break end
                local t2 = tw(badgeDot, si(0.9), {BackgroundTransparency = 0})
                for _, eb in ipairs(extraBadges) do tw(eb.dot, si(0.9), {BackgroundTransparency = 0}) end
                t2.Completed:Wait()
            end
        end)

        -- ============================================================
        -- INTERACTIONS
        -- ============================================================
        -- Close button hover
        close.MouseEnter:Connect(function()
            tw(closeScale, eo(0.25), {Scale = 1.1})
            tw(closeIcon, eo(0.25), {TextColor3 = C.text})
        end)
        close.MouseLeave:Connect(function()
            tw(closeScale, eo(0.25), {Scale = 1})
            tw(closeIcon, eo(0.25), {TextColor3 = C.muted})
        end)

        -- Input focus glow
        input.Focused:Connect(function()
            tw(inputStroke, eo(0.35), {Color = C.accent, Thickness = 1.5})
        end)
        input.FocusLost:Connect(function()
            tw(inputStroke, eo(0.35), {Color = C.border, Thickness = 1})
        end)

        -- Verify button hover
        verifyBtn.MouseEnter:Connect(function()
            tw(verifyScale, eo(0.25), {Scale = 1.03})
        end)
        verifyBtn.MouseLeave:Connect(function()
            tw(verifyScale, eo(0.25), {Scale = 1})
        end)

        -- Get Key hover
        getBtn.MouseEnter:Connect(function()
            tw(getScale, eo(0.25), {Scale = 1.03})
            tw(getStroke, eo(0.25), {Color = C.accent})
            tw(getLabel, eo(0.25), {TextColor3 = C.text})
        end)
        getBtn.MouseLeave:Connect(function()
            tw(getScale, eo(0.25), {Scale = 1})
            tw(getStroke, eo(0.25), {Color = C.border2})
            tw(getLabel, eo(0.25), {TextColor3 = C.text})
        end)

        -- ============================================================
        -- BUSINESS LOGIC
        -- ============================================================
        local cancelled = false
        local checking = false

        local function setHint(text, color)
            hint.Text = text
            hint.TextColor3 = color
            hint.TextTransparency = 1
            tw(hint, eo(0.35), {TextTransparency = 0})
        end

        local function shakeInput()
            local orig = input.Position
            for i = 1, 3 do
                tw(input, eo(0.05), {Position = orig - UDim2.new(0, 5, 0, 0)})
                task.wait(0.05)
                tw(input, eo(0.05), {Position = orig + UDim2.new(0, 5, 0, 0)})
                task.wait(0.05)
            end
            tw(input, eo(0.05), {Position = orig})
        end

        local function submit()
            if checking then return end
            local trimmed = input.Text:match("^%s*(.-)%s*$")
            if trimmed == "" then
                setHint("Please enter a key first.", C.danger)
                shakeInput()
                return
            end

            checking = true
            setHint("Verifying key with Panda Auth...", C.yellow)

            local valid, isPremium = ValidateKey(trimmed)
            if valid then
                if type(writefile) == "function" then
                    pcall(writefile, savedFile, trimmed)
                end
                setHint(isPremium and "Premium key verified! Loading Void Hub..." or "Key verified! Loading Void Hub...", C.success)

                -- Success flash
                tw(cardStroke, eo(0.15), {Color = C.success, Thickness = 2})
                tw(cardScale, eo(0.2), {Scale = 1.03})
                task.wait(0.2)
                tw(cardScale, eo(0.35), {Scale = 1})
                task.wait(0.35)

                unlocked = true
            else
                setHint("Invalid or expired key. Try 'Get Key'.", C.danger)
                shakeInput()
            end
            checking = false
        end

        verifyBtn.MouseButton1Click:Connect(submit)
        input.FocusLost:Connect(function(enter)
            if enter then submit() end
        end)

        getBtn.MouseButton1Click:Connect(function()
            if checking then return end
            local link = FetchKeyUrl()
            local copied = false
            if type(setclipboard) == "function" then
                copied = pcall(setclipboard, link)
            end

            if copied then
                setHint("Get Key link copied to clipboard!", C.violet)
            else
                setHint("Open link: " .. tostring(link), C.yellow)
            end
        end)

        close.MouseButton1Click:Connect(function()
            cancelled = true
        end)

        -- Run intro
        task.spawn(playIntro)

        -- Wait for unlock or close
        while not unlocked and not cancelled and screen.Parent do
            task.wait(0.1)
        end

        if screen and screen.Parent then
            screen:Destroy()
        end
        if not unlocked then
            return false
        end
    end

    print("[Void Hub] ---secured by knox security---")
    return true
end)() then return end

--     VOID HUB  v1.0.0  (Blox Fruits)
--     Single file, own UI, no external loadstrings.
--
--     PROVENANCE OF GAME DATA (everything else is standard Roblox API):
--       from your logs/dumps  : Workspace.Enemies, Workspace.ChestModels, Workspace.NPCs,
--                               Workspace._WorldOrigin/EnemySpawns (parts "<Enemy> [Lv. N]"),
--                               Workspace.Characters, ReplicatedStorage.Remotes.QuestUpdate (shape below),
--                               Remotes.Chest (server -> client, args: chest Instance, boolean),
--                               Remotes.CommF_ exists as a RemoteFunction.
--       QuestUpdate first arg : { InternalQuestName, Info = { Name, Task = {[enemy]=count}, LevelReq, Reward },
--                                 Progress = {[enemy]=count}, TimeStarted (unix), UID }
--       RECALLED, UNVERIFIED  : the quest-accept call  CommF_:InvokeServer("StartQuest", <InternalQuestName>, <index>)
--                               and the PlaceId -> sea names. Both are labelled where used. Quest accept is
--                               verified at runtime (the server must answer with a matching QuestUpdate) and
--                               switches itself off after repeated failures. Override: Config.QuestAccept.
--       UNVERIFIED IN GAME    : that touching a chest collects it, that Tool:Activate / a synthetic click damages
--                               enemies, that CFrame tweening is accepted, hover height / speeds (uncalibrated).
--
--     Menu key: RightShift (rebindable in Settings). The round "V" button also toggles the window.

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local cloneref = cloneref or function(o) return o end
local function svc(name) return cloneref(game:GetService(name)) end

local Players = svc("Players")
local RunService = svc("RunService")
local UserInputService = svc("UserInputService")
local TweenService = svc("TweenService")
local HttpService = svc("HttpService")
local Lighting = svc("Lighting")
local VirtualUser = svc("VirtualUser")
local Workspace = svc("Workspace")
local ReplicatedStorage = svc("ReplicatedStorage")
local MarketplaceService = svc("MarketplaceService")
local TeleportService = svc("TeleportService")
local StatsService = svc("Stats")

local LocalPlayer = Players.LocalPlayer
local genv = (getgenv and getgenv()) or _G

-- Replace a previous instance (this hub or the older Blox Fruits hub).
for _, key in ipairs({ "__VOIDHUB", "__BFHUB" }) do
    local old = genv[key]
    if type(old) == "table" and type(old.Unload) == "function" then
        pcall(old.Unload)
    end
end

local Hub = { Running = true, Unlocked = true, IconImage = "rbxassetid://81574000840373", Name = "Void Hub", Version = "1.1.5" }
function Hub.applyIcon(img, onFail, source)
    -- Try the asset id, then the Roblox thumbnail of the same asset; call onFail if neither loads.
    local main = source or Hub.IconImage
    local id = tostring(main):match("%d+")
    task.spawn(function()
        local sources = { main, "rbxthumb://type=Asset&id=" .. tostring(id) .. "&w=150&h=150" }
        for _, src in ipairs(sources) do
            img.Image = src
            local t0 = os.clock()
            while img.Parent and not img.IsLoaded and os.clock() - t0 < 4 do task.wait(0.1) end
            if img.Parent and img.IsLoaded then return end
        end
        if img.Parent then
            img.Image = ""
            if onFail then pcall(onFail) end
        end
    end)
end
genv.__VOIDHUB = Hub

----------------------------------------------------------------------
-- Cleanup tracking
----------------------------------------------------------------------
local Janitor = {}
local function track(x)
    table.insert(Janitor, x)
    return x
end

local function cleanup()
    for i = #Janitor, 1, -1 do
        local x = Janitor[i]
        local t = typeof(x)
        if t == "RBXScriptConnection" then
            pcall(function() x:Disconnect() end)
        elseif t == "Instance" then
            pcall(function() x:Destroy() end)
        elseif type(x) == "function" then
            pcall(x)
        end
    end
    Janitor = {}
end

----------------------------------------------------------------------
-- Small helpers
----------------------------------------------------------------------
local function create(class, props, parent)
    local o = Instance.new(class)
    for k, v in pairs(props) do o[k] = v end
    if parent then o.Parent = parent end
    return o
end

local function randName()
    return HttpService:GenerateGUID(false):gsub("-", ""):sub(1, 12)
end

local function safe(fn, ...)
    local ok, err = pcall(fn, ...)
    if not ok then warn("[VoidHub] " .. tostring(err)) end
    return ok
end

local function trim(s)
    return (tostring(s):match("^%s*(.-)%s*$"))
end

local function fmtNum(n)
    n = tonumber(n) or 0
    local s = tostring(math.floor(n))
    local out = s:reverse():gsub("(%d%d%d)", "%1,"):reverse()
    return (out:gsub("^,", ""))
end

local function sleep(t)
    local t0 = os.clock()
    while Hub.Running and os.clock() - t0 < t do
        RunService.Heartbeat:Wait()
    end
end

local function getChar() return LocalPlayer.Character end
local function getHum()
    local c = getChar()
    return c and c:FindFirstChildOfClass("Humanoid")
end
local function getRoot()
    local c = getChar()
    return c and c:FindFirstChild("HumanoidRootPart")
end

local function getContainer()
    local okHui, hui = pcall(function() return gethui and gethui() end)
    if okHui and hui then return hui end
    local okCg, cg = pcall(function() return svc("CoreGui") end)
    if okCg and cg then
        local probe = Instance.new("Folder")
        local canWrite = pcall(function() probe.Parent = cg end)
        probe:Destroy()
        if canWrite then return cg end
    end
    return LocalPlayer:WaitForChild("PlayerGui")
end
local container = getContainer()

local function httpGet(url)
    local ok, res = pcall(function() return game:HttpGet(url) end)
    if ok and type(res) == "string" then return res end
    local req = (genv.syn and genv.syn.request) or http_request or request or (http and http.request)
    if req then
        local ok2, r = pcall(req, { Url = url, Method = "GET" })
        if ok2 and type(r) == "table" and type(r.Body) == "string" then return r.Body end
    end
    return nil
end

----------------------------------------------------------------------
-- Config, flags, values
----------------------------------------------------------------------
local Config = {
    ChestFolder = "ChestModels",
    EnemyFolder = "Enemies",
    NpcFolder = "NPCs",
    SpawnsPath = "_WorldOrigin/EnemySpawns",
    FruitNamePatterns = { "fruit" }, -- UNVERIFIED: dropped-fruit name/location not captured yet
    QuestUpdatePath = { "Remotes", "QuestUpdate" },
    ChestEventPath = { "Remotes", "Chest" },
    -- UNVERIFIED meaning of Remotes.Chest (chest, boolean). When true, any event for the chest after we
    -- arrive counts as "collected" so the farm moves on at once. Set false to rely on removal only.
    ChestEventCounts = true,
    -- Your raid log shows Remotes.Chest firing (chest, false) when a raid STARTED, so an event alone is not a
    -- collection. Only events whose second argument equals this value count. true is an INFERENCE, unconfirmed.
    ChestEventValue = true,
    QuestRemotePath = { "Remotes", "CommF_" },
    QuestAcceptIndices = { 1, 2, 3 }, -- tried in order until the server answers with the learned quest
    -- Override once you capture the real call: function(memory, index) ... end
    QuestAccept = nil,
    -- RECALLED, UNVERIFIED. Unknown PlaceIds simply show as "Unknown".
    SeaNames = { [2753915549] = "First Sea", [4442272183] = "Second Sea", [7449423635] = "Third Sea" },
    SaveFolder = "VoidHub",
    SaveFile = "VoidHub/settings.json",
}

Config.MobDatabase = { -- supplied by you (af377300-message.txt); coordinates as "x,y,z" strings
    {Level=1,    Name="Bandit",               MobLocation="1199,17,1610",        QuestGiverLocation="1056,16,1550",       Quest="BanditQuest1",       QuestOrder=1},
    {Level=1,    Name="Trainee",              MobLocation="-2768,25,2215",       QuestGiverLocation="-2714,25,2106",      Quest="MarineQuest",        QuestOrder=1},
    {Level=10,   Name="Monkey",               MobLocation="-1709,23,-77",        QuestGiverLocation="-1602,51,159",       Quest="JungleQuest",        QuestOrder=1},
    {Level=15,   Name="Gorilla",              MobLocation="-1187,11,-650",       QuestGiverLocation="-1602,51,159",       Quest="JungleQuest",        QuestOrder=2},
    {Level=30,   Name="Pirate",               MobLocation="-1213,5,3897",        QuestGiverLocation="-1153,57,3820",      Quest="BuggyQuest1",        QuestOrder=1},
    {Level=40,   Name="Brute",                MobLocation="-1261,15,4274",       QuestGiverLocation="-1153,57,3820",      Quest="BuggyQuest1",        QuestOrder=2},
    {Level=60,   Name="Desert Bandit",        MobLocation="914,6,4487",          QuestGiverLocation="888,15,4394",        Quest="DesertQuest",        QuestOrder=1},
    {Level=75,   Name="Desert Officer",       MobLocation="1595,2,4354",         QuestGiverLocation="888,15,4394",        Quest="DesertQuest",        QuestOrder=2},
    {Level=90,   Name="Snow Bandit",          MobLocation="1344,105,-1320",      QuestGiverLocation="1382,87,-1302",      Quest="SnowQuest",          QuestOrder=1},
    {Level=100,  Name="Snowman",              MobLocation="1148,107,-1429",      QuestGiverLocation="1382,87,-1302",      Quest="SnowQuest",          QuestOrder=2},
    {Level=120,  Name="Chief Petty Officer",  MobLocation="-4937,21,4005",       QuestGiverLocation="-5033,35,4329",      Quest="MarineQuest2",       QuestOrder=1},
    {Level=150,  Name="Sky Bandit",           MobLocation="-4980,278,-2862",     QuestGiverLocation="-4846,763,-2618",    Quest="SkyQuest",           QuestOrder=1},
    {Level=175,  Name="Dark Master",          MobLocation="-5256,389,-2272",     QuestGiverLocation="-4846,763,-2618",    Quest="SkyQuest",           QuestOrder=2},
    {Level=190,  Name="Prisoner",             MobLocation="5291,2,433",          QuestGiverLocation="5306,2,474",         Quest="PrisonerQuest",      QuestOrder=1},
    {Level=210,  Name="Dangerous Prisoner",   MobLocation="5291,2,433",          QuestGiverLocation="5306,2,474",         Quest="PrisonerQuest",      QuestOrder=2},
    {Level=250,  Name="Toga Warrior",         MobLocation="-1656,7,-2862",       QuestGiverLocation="-1580,7,-2979",      Quest="ColosseumQuest",     QuestOrder=1},
    {Level=275,  Name="Gladiator",            MobLocation="-1287,8,-3076",       QuestGiverLocation="-1580,7,-2979",      Quest="ColosseumQuest",     QuestOrder=2},
    {Level=300,  Name="Military Soldier",     MobLocation="-5470,9,8432",        QuestGiverLocation="-5320,9,8516",       Quest="MagmaQuest",         QuestOrder=1},
    {Level=325,  Name="Military Spy",         MobLocation="-5925,77,8786",       QuestGiverLocation="-5320,9,8516",       Quest="MagmaQuest",         QuestOrder=2},
    {Level=450,  Name="God's Guard",          MobLocation="-4720,845,-1880",     QuestGiverLocation="-7865,5546,-380",    Quest="SkyExp1Quest",       QuestOrder=1},
    {Level=475,  Name="Shanda",               MobLocation="-7679,5566,-499",     QuestGiverLocation="-7865,5546,-380",    Quest="SkyExp1Quest",       QuestOrder=2},
    {Level=525,  Name="Royal Squad",          MobLocation="-7775,5622,-1357",    QuestGiverLocation="-7890,5643,-1405",   Quest="SkyExp2Quest",       QuestOrder=1},
    {Level=550,  Name="Royal Soldier",        MobLocation="-7753,5637,-1734",    QuestGiverLocation="-7890,5643,-1405",   Quest="SkyExp2Quest",       QuestOrder=2},
    {Level=625,  Name="Galley Pirate",        MobLocation="5561,57,4044",        QuestGiverLocation="5258,39,4051",       Quest="FountainQuest",      QuestOrder=1},
    {Level=650,  Name="Galley Captain",       MobLocation="5736,86,4846",        QuestGiverLocation="5258,39,4051",       Quest="FountainQuest",      QuestOrder=2},
    {Level=700,  Name="Raider",               MobLocation="-563,39,2241",        QuestGiverLocation="-422,73,1841",       Quest="Area1Quest",         QuestOrder=1},
    {Level=725,  Name="Mercenary",            MobLocation="-1022,73,1705",       QuestGiverLocation="-422,73,1841",       Quest="Area1Quest",         QuestOrder=2},
    {Level=775,  Name="Swan Pirate",          MobLocation="1027,73,1424",        QuestGiverLocation="631,73,922",         Quest="Area2Quest",         QuestOrder=1},
    {Level=800,  Name="Factory Staff",        MobLocation="-37,73,54",           QuestGiverLocation="631,73,922",         Quest="Area2Quest",         QuestOrder=2},
    {Level=875,  Name="Marine Lieutenant",    MobLocation="-2932,71,-2604",      QuestGiverLocation="-2446,73,-3221",     Quest="MarineQuest3",       QuestOrder=1},
    {Level=900,  Name="Marine Captain",       MobLocation="-1923,73,-3275",      QuestGiverLocation="-2446,73,-3221",     Quest="MarineQuest3",       QuestOrder=2},
    {Level=950,  Name="Zombie",               MobLocation="-5431,80,-807",       QuestGiverLocation="-5489,49,-797",      Quest="ZombieQuest",        QuestOrder=1},
    {Level=975,  Name="Vampire",              MobLocation="-5974,20,-1138",      QuestGiverLocation="-5489,49,-797",      Quest="ZombieQuest",        QuestOrder=2},
    {Level=1000, Name="Snow Trooper",         MobLocation="643,401,-5454",       QuestGiverLocation="602,401,-5367",      Quest="SnowMountainQuest",  QuestOrder=1},
    {Level=1050, Name="Winter Warrior",       MobLocation="1226,429,-5216",      QuestGiverLocation="602,401,-5367",      Quest="SnowMountainQuest",  QuestOrder=2},
    {Level=1100, Name="Lab Subordinate",      MobLocation="-5898,82,-4555",      QuestGiverLocation="-6227,82,-4852",     Quest="IceSideQuest",       QuestOrder=1},
    {Level=1125, Name="Horned Warrior",       MobLocation="-6182,29,-5914",      QuestGiverLocation="-6227,82,-4852",     Quest="IceSideQuest",       QuestOrder=2},
    {Level=1175, Name="Magma Ninja",          MobLocation="-5783,29,-5395",      QuestGiverLocation="-5403,29,-5376",     Quest="FireSideQuest",      QuestOrder=1},
    {Level=1200, Name="Lava Pirate",          MobLocation="-5116,29,-5056",      QuestGiverLocation="-5403,29,-5376",     Quest="FireSideQuest",      QuestOrder=2},
    {Level=1350, Name="Arctic Warrior",       MobLocation="5849,28,-6271",       QuestGiverLocation="5670,28,-6484",      Quest="FrostQuest",         QuestOrder=1},
    {Level=1375, Name="Snow Lurker",          MobLocation="5666,28,-6655",       QuestGiverLocation="5670,28,-6484",      Quest="FrostQuest",         QuestOrder=2},
    {Level=1425, Name="Sea Soldier",          MobLocation="-3460,26,-9935",      QuestGiverLocation="-3053,240,-10147",   Quest="ForgottenQuest",     QuestOrder=1},
    {Level=1450, Name="Water Fighter",        MobLocation="-3342,239,-10351",    QuestGiverLocation="-3053,240,-10147",   Quest="ForgottenQuest",     QuestOrder=2},
    {Level=1500, Name="Pirate Millionaire",   MobLocation="-158,57,5758",        QuestGiverLocation="-451,109,5949",      Quest="PiratePortQuest",    QuestOrder=1},
    {Level=1525, Name="Pistol Billionaire",   MobLocation="-903,85,5891",        QuestGiverLocation="-451,109,5949",      Quest="PiratePortQuest",    QuestOrder=2},
    {Level=1575, Name="Dragon Crew Warrior",  MobLocation="7027,56,-657",        QuestGiverLocation="6737,127,-711",      Quest="DragonCrewQuest",    QuestOrder=1},
    {Level=1600, Name="Dragon Crew Archer",   MobLocation="6819,483,513",        QuestGiverLocation="6737,127,-711",      Quest="DragonCrewQuest",    QuestOrder=2},
    {Level=1625, Name="Hydra Enforcer",       MobLocation="4561,1002,323",       QuestGiverLocation="5212,1004,756",      Quest="VenomCrewQuest",     QuestOrder=1},
    {Level=1650, Name="Venomous Assailant",   MobLocation="4858,1090,1098",      QuestGiverLocation="5212,1004,756",      Quest="VenomCrewQuest",     QuestOrder=2},
    {Level=1700, Name="Marine Commodore",     MobLocation="2498,82,-7357",       QuestGiverLocation="2481,100,-6785",     Quest="MarineTreeIsland",   QuestOrder=1},
    {Level=1725, Name="Marine Rear Admiral",  MobLocation="3974,124,-6932",      QuestGiverLocation="2481,100,-6785",     Quest="MarineTreeIsland",   QuestOrder=2},
    {Level=1775, Name="Fishman Raider",       MobLocation="-10617,332,-8371",    QuestGiverLocation="-10583,333,-8768",   Quest="DeepForestIsland3",  QuestOrder=1},
    {Level=1800, Name="Fishman Captain",      MobLocation="-11135,332,-9241",    QuestGiverLocation="-10583,333,-8768",   Quest="DeepForestIsland3",  QuestOrder=2},
    {Level=1825, Name="Forest Pirate",        MobLocation="-13106,332,-7706",    QuestGiverLocation="-13230,333,-7632",   Quest="DeepForestIsland",   QuestOrder=1},
    {Level=1850, Name="Mythological Pirate",  MobLocation="-13106,332,-7706",    QuestGiverLocation="-13230,333,-7632",   Quest="DeepForestIsland",   QuestOrder=2},
    {Level=1900, Name="Jungle Pirate",        MobLocation="-12306,331,-10353",   QuestGiverLocation="-12682,391,-9901",   Quest="DeepForestIsland2",  QuestOrder=1},
    {Level=1925, Name="Musketeer Pirate",     MobLocation="-12306,331,-10353",   QuestGiverLocation="-12682,391,-9901",   Quest="DeepForestIsland2",  QuestOrder=2},
    {Level=1975, Name="Reborn Skeleton",      MobLocation="-8754,142,5836",      QuestGiverLocation="-9486,143,5567",     Quest="HauntedQuest1",      QuestOrder=1},
    {Level=2000, Name="Living Zombie",        MobLocation="-9937,149,6018",      QuestGiverLocation="-9486,143,5567",     Quest="HauntedQuest1",      QuestOrder=2},
    {Level=2025, Name="Demonic Soul",         MobLocation="-9588,172,6187",      QuestGiverLocation="-9510,172,6075",     Quest="HauntedQuest2",      QuestOrder=1},
    {Level=2050, Name="Posessed Mummy",       MobLocation="-9724,16,6080",       QuestGiverLocation="-9510,172,6075",     Quest="HauntedQuest2",      QuestOrder=2},
    {Level=2075, Name="Peanut Scout",         MobLocation="-2006,38,-10050",     QuestGiverLocation="-2102,38,-10187",    Quest="NutsIslandQuest",    QuestOrder=1},
    {Level=2100, Name="Peanut President",     MobLocation="-2395,87,-10456",     QuestGiverLocation="-2102,38,-10187",    Quest="NutsIslandQuest",    QuestOrder=2},
    {Level=2125, Name="Ice Cream Chef",       MobLocation="-502,65,-10874",      QuestGiverLocation="-824,66,-10961",     Quest="IceCreamIslandQuest",QuestOrder=1},
    {Level=2150, Name="Ice Cream Commander",  MobLocation="-529,65,-11349",      QuestGiverLocation="-824,66,-10961",     Quest="IceCreamIslandQuest",QuestOrder=2},
    {Level=2200, Name="Cookie Crafter",       MobLocation="-2346,52,-12133",     QuestGiverLocation="-2015,38,-12031",    Quest="CakeQuest1",         QuestOrder=1},
    {Level=2225, Name="Cake Guard",           MobLocation="-1495,38,-12351",     QuestGiverLocation="-2015,38,-12031",    Quest="CakeQuest1",         QuestOrder=2},
    {Level=2250, Name="Baking Staff",         MobLocation="-2346,52,-12133",     QuestGiverLocation="-2015,38,-12031",    Quest="CakeQuest2",         QuestOrder=1},
    {Level=2275, Name="Head Baker",           MobLocation="-1495,38,-12351",     QuestGiverLocation="-2015,38,-12031",    Quest="CakeQuest2",         QuestOrder=2},
    {Level=2300, Name="Cocoa Warrior",        MobLocation="176,25,-12194",       QuestGiverLocation="242,25,-12209",      Quest="ChocQuest1",         QuestOrder=1},
    {Level=2325, Name="Chocolate Bar Battler",MobLocation="593,24,-12392",       QuestGiverLocation="242,25,-12209",      Quest="ChocQuest1",         QuestOrder=2},
    {Level=2350, Name="Sweet Thief",          MobLocation="176,25,-12194",       QuestGiverLocation="242,25,-12209",      Quest="ChocQuest2",         QuestOrder=1},
    {Level=2375, Name="Candy Rebel",          MobLocation="48,26,-13029",        QuestGiverLocation="141,25,-12778",      Quest="ChocQuest2",         QuestOrder=2},
    {Level=2400, Name="Candy Pirate",         MobLocation="-1379,38,-14803",     QuestGiverLocation="-1165,60,-14488",    Quest="CandyQuest1",        QuestOrder=1},
    {Level=2425, Name="Snow Demon",           MobLocation="-814,15,-14323",      QuestGiverLocation="-1165,60,-14488",    Quest="CandyQuest1",        QuestOrder=2},
    {Level=2450, Name="Isle Outlaw",          MobLocation="-16122,12,-257",      QuestGiverLocation="-16546,56,-168",     Quest="TikiQuest1",         QuestOrder=1},
    {Level=2475, Name="Island Boy",           MobLocation="-16992,13,-186",      QuestGiverLocation="-16546,56,-168",     Quest="TikiQuest1",         QuestOrder=2},
    {Level=2500, Name="Sun-kissed Warrior",   MobLocation="-16414,57,1054",      QuestGiverLocation="-16536,56,1047",     Quest="TikiQuest2",         QuestOrder=1},
    {Level=2525, Name="Isle Champion",        MobLocation="-16736,23,1111",      QuestGiverLocation="-16536,56,1047",     Quest="TikiQuest2",         QuestOrder=2},
    {Level=2550, Name="Serpent Hunter",       MobLocation="-16536,107,1347",     QuestGiverLocation="-16670,105,1572",    Quest="TikiQuest3",         QuestOrder=1},
    {Level=2575, Name="Skull Slayer",         MobLocation="-16829,193,1753",     QuestGiverLocation="-16670,105,1572",    Quest="TikiQuest3",         QuestOrder=2},
}

-- Third-party data below came from another script, NOT from your logs: coordinates, keywords and fruit id format are UNVERIFIED.
Config.Islands = {
    { name = "Pirate Starter", pos = Vector3.new(1071,16,1426) },
    { name = "Jungle", pos = Vector3.new(-1618,37,149) },
    { name = "Pirate Village", pos = Vector3.new(-1146,5,3827) },
    { name = "Desert", pos = Vector3.new(1094,6,4192) },
    { name = "Frozen Village", pos = Vector3.new(1198,27,-1219) },
    { name = "Middle Town", pos = Vector3.new(-655,8,1587) },
    { name = "Colosseum", pos = Vector3.new(-1502,7,-3015) },
    { name = "Prison", pos = Vector3.new(4855,6,736) },
    { name = "Magma Village", pos = Vector3.new(-5297,9,8466) },
    { name = "Underwater City", pos = Vector3.new(61124,18,1569) },
    { name = "Fountain City", pos = Vector3.new(5255,45,405) },
    { name = "Sky Island", pos = Vector3.new(-4607,873,-1667) },
    { name = "Dock Area (S2)", pos = Vector3.new(83,25,2909) },
    { name = "Kingdom of Rose", pos = Vector3.new(-172,20,1589) },
    { name = "Green Zone", pos = Vector3.new(-2200,73,-2818) },
    { name = "Graveyard", pos = Vector3.new(-5662,48,-710) },
    { name = "Hot and Cold", pos = Vector3.new(-5905,18,-2045) },
    { name = "Cursed Ship", pos = Vector3.new(923,125,32853) },
    { name = "Ice Castle", pos = Vector3.new(5505,40,-6170) },
    { name = "Forgotten Island", pos = Vector3.new(-3050,240,-10190) },
    { name = "Port Town (S3)", pos = Vector3.new(-287,7,5390) },
    { name = "Hydra Island", pos = Vector3.new(5229,604,344) },
    { name = "Great Tree", pos = Vector3.new(2965,2283,-7223) },
    { name = "Castle on the Sea", pos = Vector3.new(-5500,314,-2860) },
    { name = "Haunted Castle", pos = Vector3.new(-9505,142,5585) },
    { name = "Sea of Treats", pos = Vector3.new(-1100,20,-9900) },
    { name = "Tiki Outpost", pos = Vector3.new(-16220,9,440) },
}
Config.RaidMasters = {
    { sea = "Sea 1", name = "Raid Master \194\183 Sea 1", pos = Vector3.new(-6438,250,-4502) },
    { sea = "Sea 2", name = "Raid Master \194\183 Sea 2", pos = Vector3.new(-5059,315,-2940) },
    { sea = "Sea 3", name = "Raid Master \194\183 Sea 3", pos = Vector3.new(-5059,315,-2940) },
}
Config.BossKeywords = {
    "boss","Boss","Diamond","Jeremy","Orbitus","Smoke Admiral","Tide Keeper",
    "Awakened","Don Swan","Cursed Captain","Darkbeard","Cake Queen","Dough King",
    "rip_indra","Soul Reaper","Cake Prince","Longma","Island Empress","Captain Elephant",
}
Config.FruitIds = {
    ["Kitsune Fruit"]="Kitsune-Kitsune",["Dragon Fruit"]="Dragon-Dragon",
    ["Leopard Fruit"]="Leopard-Leopard",["Dough Fruit"]="Dough-Dough",
    ["Yeti Fruit"]="Yeti-Yeti",["Gas Fruit"]="Gas-Gas",
    ["Spirit Fruit"]="Spirit-Spirit",["Control Fruit"]="Control-Control",
    ["Venom Fruit"]="Venom-Venom",["Shadow Fruit"]="Shadow-Shadow",
    ["Blizzard Fruit"]="Blizzard-Blizzard",["Portal Fruit"]="Portal-Portal",
    ["Buddha Fruit"]="Buddha-Buddha",["Phoenix Fruit"]="Phoenix-Phoenix",
    ["Magma Fruit"]="Magma-Magma",["Light Fruit"]="Light-Light",
    ["Ice Fruit"]="Ice-Ice",
}
Config.BossMinHealth = 50000
-- RECALLED from the other script, UNVERIFIED: open-sea surface height used when no water surface can be raycast.
Config.SeaLevelY = 1
Config.BusoMarker = "HasBuso"      -- UNVERIFIED child name that marks Buso as active
Config.StoreRetries = 3
Config.ScanInterval = 0.45
Config.StoreFruitCall = nil        -- optional override: function(tool, id)
-- From your message: RegisterAttack:FireServer(0.5) then RegisterHit:FireServer(targetHrp, {}, nil, "0000000").
-- The "0000000" string is used exactly as you gave it; if it is a per-session value, change it here.
Config.NetPath = { "Modules", "Net" }
-- UPDATED from your 2026-12-25 Simple Spy log: RegisterAttack:FireServer(0.9, 4) and
-- RegisterHit:FireServer(part, {}, nil, "485e86d2"). The same string appeared for a gift box and an enemy.
-- It may be per-session: paste the current one into Combat > "Hit token" if hits stop registering.
Config.AttackArg = 1   -- from your latest capture: RegisterAttack:FireServer(1, 4) (it was 0.9 before)
Config.AttackArg2 = 4
-- Level ranges per sea for the mob database filter (RECALLED, derived from the level order of your table).
Config.SeaLevelRanges = { ["First Sea"] = { 1, 699 }, ["Second Sea"] = { 700, 1499 }, ["Third Sea"] = { 1500, 2600 } }

local Flags = {
    Speed = false, Jump = false, InfJump = false, Noclip = false, Fly = false, FlyControlled = false,
    PlayerESP = false, FruitESP = false, ChestESP = false, EnemyESP = false, Fullbright = false,
    AntiAFK = true, AutoClick = false, Notifications = true, InstantTP = false,
    LevelFarm = false, AutoQuest = true, CancelWrongQuest = true, ChestFarm = false, Teleporting = false,
    NearestFarm = false, FruitSniper = false, FruitAutoStore = true, FruitAutoHop = false, BringFruit = false,
    AutoBuso = false, AutoKen = false, WalkOnWater = false, WhiteScreen = false, NoFog = false, PerfMode = false,
    MobDB = true, NativeClick = false, ForgeHit = true, HandsFallback = false, GameEquip = true, MultiHit = true, NetAttack = true, AutoFish = false, CodesReset = false, AutoStats = false, DungeonFarm = false, DungeonCards = false, DungeonAutoEnter = false, ChatSpam = false, CandyFarm = false, CandyBoxes = true, CandyKill = true, CandyAnyEnemy = false, CandyStyle = true, CandyMulti = false, CandyScan = false, DungeonCombat = true, KrampusAuto = false, PvpFarm = false, PvpSkipTeam = true, MatFarm = false, RaidCombat = true, RaidAvoidLava = true,
    RaidFarm = false, KatFarm = false,
}

local Values = {
    Speed = 50, Jump = 80, FlySpeed = 80, ESPDistance = 5000, ClickDelay = 0.05, NativeDistance = 3, RelayDelay = 0.005, RelayHits = 12, CounterStep = 0,
    LevelSpeed = 150,   -- studs/s, UNCALIBRATED starting guess
    ChestSpeed = 160,   -- studs/s, UNCALIBRATED starting guess
    TeleportSpeed = 150,
    ChestWait = 1.5,    -- seconds to wait on a chest before moving on
    HoverHeight = 8,    -- studs above the enemy, UNCALIBRATED
    AttackDelay = 0.02, -- seconds between attack inputs (faster default)
    QuestTimeout = 4,   -- seconds to wait for the server's QuestUpdate after an accept attempt
    StatWMelee = 34, StatWFruit = 33, StatWDefense = 33, StatWSword = 0, StatWGun = 0, StatMinPoints = 1,
    DungeonDifficulty = "Normal", DungeonCardPriority = "lifesteal, hyper, +500, cooldown", DungeonHeight = 12, DungeonRange = 600, DungeonMinEnergy = 10,
    ChatMessages = "hello | join my server | gg", ChatPrefix = "", ChatSuffix = "", ChatOrder = "In order", ChatTag = "Number", ChatChannel = "All",
    ChatDelay = 4, ChatJitter = 1, ChatBurst = 1, ChatMax = 0,
    RaidRange = 20000, RaidAvoidRadius = 18, ChestRange = 20000, BringEnemyRange = 400, BringDown = 6,
    MatChoice = "Magma Ore", MatCustom = "", MatRange = 20000,
    KatMode = "Cake Land enemies", KatCustom = "", KatRange = 30000,
    HitToken = "485e86d2", CandyRange = 30000, CandyDistance = 3.5, CandyBoxDelay = 0, CandyHeight = 8, CandyEnemyNames = "",
    CombatStyle = "", PvpMode = "Nearest", PvpPick = "", PvpIgnore = "", PvpStand = "Above", PvpHeight = 6, PvpDistance = 4, PvpRange = 600,
    FishCastDelay = 2, FishReelDelay = 0.6, FishTimeout = 45,
    FarmRange = 1500, StandMode = "Above", StandDistance = 5, NearestName = "", FruitSpeed = 160, FruitRange = 20000,
    HopAfter = 8, BringRange = 450, KenInterval = 15, PlayerLevel = 0, FarmMethod = "Learned quest (old)", IslandChoice = "", RaidSea = "Sea 1", BossChoice = "",
    CodeInput = "", ShopCategory = "Swords", ShopItem = "", ShopCustom = "", PlayerPick = "", EnemyName = "", Weapon = "", NpcChoice = "", SpawnChoice = "", PlayerName = "",
    RaidHoverHeight = 8, MultiRange = 30, MultiExtra = 2,
    RaidDodge = 8,
    RaidDodgeSpeed = 2.2,
}

-- Flags that are restored from the settings file. Farms, fly, noclip and teleport never auto-start.
Config.HitArgs = function(part) return part, {}, nil, Values.HitToken end  -- Values is defined above this line
local PERSIST_FLAGS = {
    PlayerESP = true, FruitESP = true, ChestESP = true, EnemyESP = true, Fullbright = true,
    AntiAFK = true, Notifications = true, InstantTP = true, FruitAutoStore = true, NetAttack = true, DungeonCombat = true, PvpSkipTeam = true, RaidCombat = true, RaidAvoidLava = true,
}

local Orig = { Speed = 16, Jump = 50 }

-- Values that are session choices, not preferences: never saved or restored.
local NON_PERSIST = { HitToken = true, PvpPick = true, ShopItem = true, ShopCustom = true, PlayerPick = true, CodeInput = true, NearestName = true, IslandChoice = true, BossChoice = true, EnemyName = true, NpcChoice = true, SpawnChoice = true, PlayerName = true }

----------------------------------------------------------------------
-- Theme and settings persistence
----------------------------------------------------------------------
local Theme = {
    -- Compact Quantum Onyx palette
    Bg = Color3.fromRGB(12, 10, 20),
    Panel = Color3.fromRGB(16, 12, 28),
    Card = Color3.fromRGB(24, 18, 42),
    CardHover = Color3.fromRGB(36, 26, 60),
    Stroke = Color3.fromRGB(60, 42, 110),
    Text = Color3.fromRGB(245, 242, 255),
    Sub = Color3.fromRGB(140, 130, 170),
    Accent = Color3.fromRGB(168, 85, 255),
    Accent2 = Color3.fromRGB(90, 130, 255),
    Good = Color3.fromRGB(74, 222, 128),
    Bad = Color3.fromRGB(248, 113, 113),
    Warn = Color3.fromRGB(251, 191, 36),
}

local ACCENTS = {
    { "Violet", Color3.fromRGB(138, 92, 255) },
    { "Cyan", Color3.fromRGB(56, 189, 248) },
    { "Crimson", Color3.fromRGB(239, 68, 96) },
    { "Emerald", Color3.fromRGB(52, 211, 153) },
    { "Amber", Color3.fromRGB(245, 166, 35) },
}

local ToggleKey = Enum.KeyCode.RightShift

local function loadSettings()
    if not (isfile and readfile) then return end
    local ok, data = pcall(function()
        if isfile(Config.SaveFile) then
            return HttpService:JSONDecode(readfile(Config.SaveFile))
        end
    end)
    if not ok or type(data) ~= "table" then return end
    -- Files saved before v1.2 hold the old, too-fast speeds; ignore those keys once.
    local oldFile = (tonumber(data.Version) or 1) < 2
    local SPEED_KEYS = { LevelSpeed = true, ChestSpeed = true, TeleportSpeed = true, FruitSpeed = true }
    if type(data.Values) == "table" then
        for k, v in pairs(data.Values) do
            if Values[k] ~= nil and not NON_PERSIST[k] and not (oldFile and SPEED_KEYS[k]) and type(v) == type(Values[k]) then Values[k] = v end
        end
    end
    if type(data.Flags) == "table" then
        for k, v in pairs(data.Flags) do
            if PERSIST_FLAGS[k] and type(v) == "boolean" then Flags[k] = v end
        end
    end
    if type(data.Accent) == "table" and #data.Accent == 3 then
        local r, g, b = tonumber(data.Accent[1]), tonumber(data.Accent[2]), tonumber(data.Accent[3])
        if r and g and b then Theme.Accent = Color3.new(math.clamp(r, 0, 1), math.clamp(g, 0, 1), math.clamp(b, 0, 1)) end
    end
    if type(data.ToggleKey) == "string" then
        local okK, kc = pcall(function() return Enum.KeyCode[data.ToggleKey] end)
        if okK and kc then ToggleKey = kc end
    end
end

local function saveSettings()
    if not writefile then return false end
    pcall(function()
        if makefolder and isfolder and not isfolder(Config.SaveFolder) then makefolder(Config.SaveFolder) end
    end)
    local data = { Version = 2, Values = {}, Flags = {}, ToggleKey = ToggleKey.Name }
    for k, v in pairs(Values) do
        if not NON_PERSIST[k] and (type(v) == "number" or type(v) == "string") then data.Values[k] = v end
    end
    for k in pairs(PERSIST_FLAGS) do data.Flags[k] = Flags[k] end
    data.Accent = { Theme.Accent.R, Theme.Accent.G, Theme.Accent.B }
    local ok = pcall(function() writefile(Config.SaveFile, HttpService:JSONEncode(data)) end)
    return ok
end

local saveQueued = false
local function scheduleSave()
    if saveQueued then return end
    saveQueued = true
    task.delay(1.5, function()
        saveQueued = false
        if Hub.Running then saveSettings() end
    end)
end

loadSettings()

----------------------------------------------------------------------
-- UI library
----------------------------------------------------------------------
local Controls = {}
Hub.accentHooks = {}

local function onAccent(fn)
    table.insert(Hub.accentHooks, fn)
    pcall(fn)
end

local function setAccent(c)
    Theme.Accent = c
    for _, fn in ipairs(Hub.accentHooks) do pcall(fn) end
end

local function corner(inst, r)
    return create("UICorner", { CornerRadius = UDim.new(0, r or 6) }, inst)
end

local function stroke(inst, color, thickness)
    return create("UIStroke", { Color = color or Theme.Stroke, Thickness = thickness or 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, inst)
end

local function tween(inst, props, t)
    TweenService:Create(inst, TweenInfo.new(t or 0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
end

local gui = create("ScreenGui", {
    Name = randName(), ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    DisplayOrder = 999, IgnoreGuiInset = true,
})
pcall(function() if genv.syn and genv.syn.protect_gui then genv.syn.protect_gui(gui) end end)
gui.Parent = container
track(gui)

local WIN_W, WIN_H, TITLE_H, TAB_H = 600, 340, 44, 26

local win = create("Frame", {
    Name = "Window", Size = UDim2.fromOffset(WIN_W, WIN_H), AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0.5, -WIN_H / 2), BackgroundColor3 = Theme.Panel, BorderSizePixel = 0,
}, gui)
corner(win, 14)
Hub.winStroke = stroke(win, Theme.Stroke, 1)
local uiScale = create("UIScale", {}, win)

local function fitScale()
    local cam = Workspace.CurrentCamera
    local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
    uiScale.Scale = math.clamp(math.min(vp.X / (WIN_W + 30), vp.Y / (WIN_H + 30)), 0.5, 1)
end
fitScale()
if Workspace.CurrentCamera then
    track(Workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fitScale))
end

-- Title bar
local titleBar = create("Frame", {
    Size = UDim2.new(1, 0, 0, TITLE_H), BackgroundTransparency = 1, Active = true,
}, win)

do
    local hi = create("ImageLabel", {
        Size = UDim2.fromOffset(28, 28), Position = UDim2.fromOffset(10, (TITLE_H - 28) / 2), BackgroundTransparency = 1,
        Image = "", ScaleType = Enum.ScaleType.Fit, BorderSizePixel = 0,
    }, titleBar)
    corner(hi, 6)
    Hub.applyIcon(hi)
end
local logo = create("TextLabel", {
    Size = UDim2.fromOffset(260, 20), Position = UDim2.fromOffset(46, 5), BackgroundTransparency = 1,
    RichText = true, Text = "", TextColor3 = Theme.Text, Font = Enum.Font.GothamBlack, TextSize = 13,
    TextXAlignment = Enum.TextXAlignment.Left,
}, titleBar)
onAccent(function()
    local c = Theme.Accent
    local c2 = Theme.Accent2 or Theme.Accent
    logo.Text = string.format('Void Hub Project <font color="rgb(%d,%d,%d)">NEXT</font>', c.R * 255, c.G * 255, c.B * 255)
    Hub.winStroke.Color = Theme.Accent
end)
create("TextLabel", {
    Size = UDim2.fromOffset(320, 12), Position = UDim2.fromOffset(48, 26), BackgroundTransparency = 1,
    Text = "Blox Fruits  \194\183  v" .. Hub.Version .. "  \194\183  " .. os.date("%A"), TextColor3 = Theme.Sub, Font = Enum.Font.Gotham, TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left,
}, titleBar)

local function titleButton(text, offsetFromRight, hoverColor, width)
    width = width or 24
    local b = create("TextButton", {
        Size = UDim2.fromOffset(width, 22), Position = UDim2.new(1, -offsetFromRight, 0, (TITLE_H - 22) / 2),
        BackgroundColor3 = Theme.Card, Text = text, TextColor3 = Theme.Text, Font = Enum.Font.GothamBold,
        TextSize = 11, AutoButtonColor = false, BorderSizePixel = 0,
    }, titleBar)
    corner(b, 6)
    stroke(b, Theme.Stroke, 1)
    b.MouseEnter:Connect(function() tween(b, { BackgroundColor3 = hoverColor }, 0.1) end)
    b.MouseLeave:Connect(function() tween(b, { BackgroundColor3 = Theme.Card }, 0.1) end)
    return b
end
local closeBtn = titleButton("X", 32, Theme.Bad)
local minBtn = titleButton("-", 58, Theme.CardHover)
Hub.creditsBtn = titleButton("Credits", 128, Theme.CardHover, 58)
Hub.settingsBtn = titleButton("Settings", 194, Theme.CardHover, 58)

-- Dragging (mouse and touch)
do
    local dragging, dragStart, startPos
    titleBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging, dragStart, startPos = true, input.Position, win.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    track(UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch) then
            local d = input.Position - dragStart
            win.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end))
end

-- Body: sidebar + content card
local body = create("Frame", {
    Size = UDim2.new(1, 0, 1, -TITLE_H), Position = UDim2.fromOffset(0, TITLE_H), BackgroundTransparency = 1,
}, win)

Hub.tabRow = create("Frame", { Size = UDim2.new(1, -16, 0, TAB_H), Position = UDim2.fromOffset(8, 0), BackgroundTransparency = 1 }, body)
Hub.searchBox = create("TextBox", {
    Size = UDim2.fromOffset(90, 20), Position = UDim2.fromOffset(0, 4), BackgroundColor3 = Theme.Card, BorderSizePixel = 0,
    Text = "", PlaceholderText = "Search tabs...", PlaceholderColor3 = Theme.Sub, TextColor3 = Theme.Text,
    Font = Enum.Font.Gotham, TextSize = 11, ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left,
}, Hub.tabRow)
corner(Hub.searchBox, 7)
create("UIPadding", { PaddingLeft = UDim.new(0, 8) }, Hub.searchBox)
local sidebar = create("ScrollingFrame", {
    Size = UDim2.new(1, -112, 1, 0), Position = UDim2.fromOffset(112, 0), BackgroundTransparency = 1, BorderSizePixel = 0,
    ScrollBarThickness = 0, ScrollingDirection = Enum.ScrollingDirection.X, CanvasSize = UDim2.new(),
    AutomaticCanvasSize = Enum.AutomaticSize.X, ElasticBehavior = Enum.ElasticBehavior.Never,
}, Hub.tabRow)
create("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder, FillDirection = Enum.FillDirection.Horizontal }, sidebar)
-- mouse wheel scrolls the tab strip sideways
sidebar.InputChanged:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseWheel then
        sidebar.CanvasPosition = Vector2.new(math.max(0, sidebar.CanvasPosition.X - i.Position.Z * 60), 0)
    end
end)

local footer = create("TextLabel", { Size = UDim2.fromOffset(1, 1), BackgroundTransparency = 1, Text = "", Visible = false }, body)

local content = create("Frame", {
    Size = UDim2.new(1, -16, 1, -TAB_H - 8), Position = UDim2.fromOffset(8, TAB_H), BackgroundColor3 = Theme.Bg,
    BorderSizePixel = 0, ClipsDescendants = true,
}, body)
corner(content, 10)
stroke(content, Theme.Stroke, 1)

-- Toasts
local toastHolder = create("Frame", {
    AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -16, 1, -16), Size = UDim2.fromOffset(290, 320),
    BackgroundTransparency = 1,
}, gui)
create("UIListLayout", {
    VerticalAlignment = Enum.VerticalAlignment.Bottom, HorizontalAlignment = Enum.HorizontalAlignment.Right,
    Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder,
}, toastHolder)

local toastOrder = 0
local function notify(title, text, kind)
    if not Flags.Notifications or not Hub.Running then return end
    toastOrder = toastOrder + (1)
    local color = kind == "bad" and Theme.Bad or kind == "good" and Theme.Good or kind == "warn" and Theme.Warn or Theme.Accent
    local cg = create("CanvasGroup", {
        Size = UDim2.fromOffset(280, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = Theme.Card,
        BorderSizePixel = 0, GroupTransparency = 1, LayoutOrder = toastOrder,
    }, toastHolder)
    corner(cg, 8)
    stroke(cg, Theme.Stroke, 1)
    create("Frame", { Size = UDim2.new(0, 3, 1, 0), BackgroundColor3 = color, BorderSizePixel = 0 }, cg)
    local col = create("Frame", {
        Size = UDim2.new(1, -22, 0, 0), Position = UDim2.fromOffset(14, 0), AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
    }, cg)
    create("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }, col)
    create("UIPadding", { PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8) }, col)
    create("TextLabel", {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Text = title,
        TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left,
        TextWrapped = true, LayoutOrder = 1,
    }, col)
    if text and text ~= "" then
        create("TextLabel", {
            Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Text = text,
            TextColor3 = Theme.Sub, Font = Enum.Font.Gotham, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left,
            TextWrapped = true, LayoutOrder = 2,
        }, col)
    end
    tween(cg, { GroupTransparency = 0 }, 0.2)
    task.delay(4.5, function()
        if cg.Parent then
            tween(cg, { GroupTransparency = 1 }, 0.25)
            task.delay(0.3, function() if cg.Parent then cg:Destroy() end end)
        end
    end)
end

-- Tabs and pages
local Page = {}
Page.__index = Page

local tabs = {}
local activeTab

local function selectTab(tab)
    if activeTab then
        activeTab.page.Visible = false
        activeTab.bar.Visible = false
        activeTab.label.TextColor3 = Theme.Sub
    end
    activeTab = tab
    tab.page.Visible = true
    tab.bar.Visible = true
    tab.label.TextColor3 = Theme.Text
    pcall(function()
        local x = tab.btn.AbsolutePosition.X - sidebar.AbsolutePosition.X + sidebar.CanvasPosition.X
        sidebar.CanvasPosition = Vector2.new(math.max(0, x - 40), 0)
    end)
end

local function addTab(name, subtitle)
    local btn = create("TextButton", {
        Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1, Text = name,
        TextColor3 = Theme.Sub, Font = Enum.Font.GothamMedium, TextSize = 11, AutoButtonColor = false,
        BorderSizePixel = 0, LayoutOrder = #tabs + 1,
    }, sidebar)
    create("UIPadding", { PaddingLeft = UDim.new(0, 7), PaddingRight = UDim.new(0, 7) }, btn)
    local bar = create("Frame", {
        Size = UDim2.new(1, 0, 0, 2), Position = UDim2.new(0, 0, 1, -2), BackgroundColor3 = Theme.Accent,
        BorderSizePixel = 0, Visible = false,
    }, btn)
    corner(bar, 1)
    onAccent(function() bar.BackgroundColor3 = Theme.Accent end)
    local label = btn

    local page = create("ScrollingFrame", {
        Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3,
        CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = false,
        ScrollingDirection = Enum.ScrollingDirection.Y,
    }, content)
    onAccent(function() page.ScrollBarImageColor3 = Theme.Accent end)
    create("UIPadding", {
        PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8),
    }, page)
    create("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, page)

    local tab = setmetatable({ name = name, btn = btn, bar = bar, label = label, page = page, order = 0 }, Page)
    table.insert(tabs, tab)
    btn.MouseButton1Click:Connect(function() selectTab(tab) end)
    btn.MouseEnter:Connect(function() if activeTab ~= tab then btn.TextColor3 = Theme.Text end end)
    btn.MouseLeave:Connect(function() if activeTab ~= tab then btn.TextColor3 = Theme.Sub end end)

    -- page heading
    tab.order = tab.order + (1)
    local head = create("Frame", { Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, LayoutOrder = tab.order }, page)
    create("TextLabel", {
        Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, Text = name, TextColor3 = Theme.Text,
        Font = Enum.Font.GothamBold, TextSize = 16, TextXAlignment = Enum.TextXAlignment.Left,
    }, head)
    create("TextLabel", {
        Size = UDim2.new(1, 0, 0, 14), Position = UDim2.fromOffset(0, 22), BackgroundTransparency = 1, Text = subtitle or "",
        TextColor3 = Theme.Sub, Font = Enum.Font.Gotham, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left,
    }, head)
    return tab
end

function Page:Card(h)
    self.order = self.order + (1)
    local card = create("Frame", {
        Size = UDim2.new(1, 0, 0, h), BackgroundColor3 = Theme.Card, BorderSizePixel = 0, LayoutOrder = self.order,
    }, self.page)
    corner(card, 10)
    local s = stroke(card, Theme.Stroke, 1)
    s.Transparency = 0.35
    return card
end

function Page:Section(text)
    self.order = self.order + (1)
    local row = create("Frame", {
        Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, LayoutOrder = self.order,
    }, self.page)
    local bar = create("Frame", {
        Size = UDim2.new(0, 4, 1, -4), Position = UDim2.fromOffset(0, 2), BackgroundColor3 = Theme.Accent, BorderSizePixel = 0,
    }, row)
    corner(bar, 2)
    -- soft gradient feel via second stripe
    local bar2 = create("Frame", {
        Size = UDim2.new(0, 4, 0.55, 0), Position = UDim2.new(0, 0, 0.45, 0), BackgroundColor3 = Theme.Accent2 or Theme.Accent,
        BackgroundTransparency = 0.25, BorderSizePixel = 0,
    }, bar)
    corner(bar2, 2)
    local l = create("TextLabel", {
        Size = UDim2.new(1, -14, 1, 0), Position = UDim2.fromOffset(12, 0), BackgroundTransparency = 1,
        Text = text, TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, row)
    onAccent(function()
        bar.BackgroundColor3 = Theme.Accent
        bar2.BackgroundColor3 = Theme.Accent2 or Theme.Accent
    end)
end

function Page:Note(text)
    self.order = self.order + (1)
    local l = create("TextLabel", {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Text = text,
        TextColor3 = Theme.Sub, Font = Enum.Font.Gotham, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top, TextWrapped = true, LayoutOrder = self.order,
    }, self.page)
    return function(t) l.Text = t end
end

function Page:Toggle(opt)
    local card = self:Card(opt.desc and 42 or 32)
    local hit = create("TextButton", {
        Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
    }, card)
    create("TextLabel", {
        Size = UDim2.new(1, -64, 0, 16), Position = UDim2.fromOffset(10, opt.desc and 5 or 8), BackgroundTransparency = 1,
        Text = opt.text, TextColor3 = Theme.Text, Font = Enum.Font.GothamMedium, TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, card)
    if opt.desc then
        create("TextLabel", {
            Size = UDim2.new(1, -64, 0, 12), Position = UDim2.fromOffset(10, 22), BackgroundTransparency = 1, Text = opt.desc,
            TextColor3 = Theme.Sub, Font = Enum.Font.Gotham, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
        }, card)
    end
    local pill = create("Frame", {
        Size = UDim2.fromOffset(36, 18), Position = UDim2.new(1, -46, 0.5, -9), BackgroundColor3 = Theme.Stroke, BorderSizePixel = 0,
    }, card)
    corner(pill, 9)
    local knob = create("Frame", {
        Size = UDim2.fromOffset(14, 14), Position = UDim2.fromOffset(2, 2), BackgroundColor3 = Theme.Text, BorderSizePixel = 0,
    }, pill)
    corner(knob, 7)

    local function render(animate)
        local on = Flags[opt.flag]
        local pos = on and UDim2.fromOffset(20, 2) or UDim2.fromOffset(2, 2)
        local col = on and Theme.Accent or Theme.Stroke
        if animate then
            tween(knob, { Position = pos }, 0.12)
            tween(pill, { BackgroundColor3 = col }, 0.12)
        else
            knob.Position = pos
            pill.BackgroundColor3 = col
        end
    end
    -- One shared control per flag, so the same flag shown on two tabs stays in sync.
    local shared = Controls[opt.flag]
    if not shared then
        shared = { renders = {}, handlers = {} }
        function shared.Set(v, silent)
            Flags[opt.flag] = v and true or false
            for _, r in ipairs(shared.renders) do r(true) end
            if not silent then
                for _, h in ipairs(shared.handlers) do safe(h, Flags[opt.flag]) end
            end
            scheduleSave()
        end
        Controls[opt.flag] = shared
    end
    table.insert(shared.renders, render)
    if opt.onChange then table.insert(shared.handlers, opt.onChange) end
    local control = shared
    hit.MouseButton1Click:Connect(function() control.Set(not Flags[opt.flag]) end)
    hit.MouseEnter:Connect(function() tween(card, { BackgroundColor3 = Theme.CardHover }, 0.1) end)
    hit.MouseLeave:Connect(function() tween(card, { BackgroundColor3 = Theme.Card }, 0.1) end)
    onAccent(function() render(false) end)
    return control
end

function Page:Slider(opt)
    local card = self:Card(44)
    create("TextLabel", {
        Size = UDim2.new(0.6, 0, 0, 16), Position = UDim2.fromOffset(10, 5), BackgroundTransparency = 1, Text = opt.text,
        TextColor3 = Theme.Text, Font = Enum.Font.GothamMedium, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left,
    }, card)
    local valueLabel = create("TextLabel", {
        Size = UDim2.new(0.4, -12, 0, 16), Position = UDim2.new(0.6, 0, 0, 5), BackgroundTransparency = 1, Text = "",
        TextColor3 = Theme.Accent, Font = Enum.Font.GothamMedium, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Right,
    }, card)
    local track_ = create("Frame", {
        Size = UDim2.new(1, -20, 0, 5), Position = UDim2.new(0, 10, 0, 28), BackgroundColor3 = Theme.Stroke, BorderSizePixel = 0,
    }, card)
    corner(track_, 3)
    local fill = create("Frame", { Size = UDim2.fromScale(0, 1), BackgroundColor3 = Theme.Accent, BorderSizePixel = 0 }, track_)
    corner(fill, 3)
    local knob = create("Frame", {
        Size = UDim2.fromOffset(12, 12), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 0, 0.5, 0),
        BackgroundColor3 = Theme.Text, BorderSizePixel = 0,
    }, track_)
    corner(knob, 6)
    local hit = create("TextButton", {
        Size = UDim2.new(1, 0, 0, 24), Position = UDim2.new(0, 0, 0.5, -12), BackgroundTransparency = 1, Text = "",
    }, track_)

    local step = opt.step or 1
    local function fmt(v)
        if step >= 1 then return tostring(math.floor(v + 0.5)) end
        return string.format("%." .. (step < 0.1 and 2 or 1) .. "f", v)
    end
    local function render()
        local a = (Values[opt.key] - opt.min) / (opt.max - opt.min)
        a = math.clamp(a, 0, 1)
        fill.Size = UDim2.fromScale(a, 1)
        knob.Position = UDim2.new(a, 0, 0.5, 0)
        valueLabel.Text = fmt(Values[opt.key]) .. (opt.suffix or "")
    end
    local function setFromX(x)
        local a = math.clamp((x - track_.AbsolutePosition.X) / math.max(track_.AbsoluteSize.X, 1), 0, 1)
        local v = opt.min + a * (opt.max - opt.min)
        v = math.floor(v / step + 0.5) * step
        v = math.clamp(tonumber(string.format("%.4f", v)) or opt.min, opt.min, opt.max)
        Values[opt.key] = v
        render()
        if opt.onChange then safe(opt.onChange, v) end
        scheduleSave()
    end
    local dragging = false
    hit.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            self.page.ScrollingEnabled = false
            setFromX(input.Position.X)
        end
    end)
    track(UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch) then
            setFromX(input.Position.X)
        end
    end))
    track(UserInputService.InputEnded:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch) then
            dragging = false
            self.page.ScrollingEnabled = true
        end
    end))
    onAccent(function() fill.BackgroundColor3 = Theme.Accent end)
    render()
end

function Page:Input(opt)
    local card = self:Card(32)
    create("TextLabel", {
        Size = UDim2.new(0.45, 0, 1, 0), Position = UDim2.fromOffset(10, 0), BackgroundTransparency = 1, Text = opt.text,
        TextColor3 = Theme.Text, Font = Enum.Font.GothamMedium, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left,
    }, card)
    local box = create("TextBox", {
        Size = UDim2.new(0.55, -18, 0, 22), Position = UDim2.new(0.45, 6, 0.5, -11), BackgroundColor3 = Theme.Bg,
        Text = tostring(Values[opt.key] or ""), PlaceholderText = opt.placeholder or "", TextColor3 = Theme.Text,
        PlaceholderColor3 = Theme.Sub, Font = Enum.Font.Gotham, TextSize = 11, ClearTextOnFocus = false,
        BorderSizePixel = 0, TextXAlignment = Enum.TextXAlignment.Left,
    }, card)
    corner(box, 6)
    create("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }, box)
    box.FocusLost:Connect(function()
        Values[opt.key] = trim(box.Text)
        box.Text = Values[opt.key]
        if opt.onChange then safe(opt.onChange, Values[opt.key]) end
        scheduleSave()
    end)
    return box
end

function Page:Button(opt)
    local card = self:Card(30)
    local base = opt.danger and Theme.Bad or Theme.Card
    card.BackgroundColor3 = base
    local btn = create("TextButton", {
        Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = opt.text, TextColor3 = Theme.Text,
        Font = Enum.Font.GothamMedium, TextSize = 12, AutoButtonColor = false,
    }, card)
    btn.MouseEnter:Connect(function()
        tween(card, { BackgroundColor3 = opt.danger and Color3.fromRGB(255, 110, 110) or Theme.CardHover }, 0.1)
    end)
    btn.MouseLeave:Connect(function() tween(card, { BackgroundColor3 = base }, 0.1) end)
    btn.MouseButton1Click:Connect(function() safe(opt.callback) end)
    return btn
end

function Page:Info(label)
    local card = self:Card(24)
    create("TextLabel", {
        Size = UDim2.new(0.38, 0, 1, 0), Position = UDim2.fromOffset(12, 0), BackgroundTransparency = 1, Text = label,
        TextColor3 = Theme.Sub, Font = Enum.Font.Gotham, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left,
    }, card)
    local v = create("TextLabel", {
        Size = UDim2.new(0.62, -22, 1, 0), Position = UDim2.new(0.38, 0, 0, 0), BackgroundTransparency = 1, Text = "-",
        TextColor3 = Theme.Text, Font = Enum.Font.GothamMedium, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Right,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, card)
    return function(text, color)
        v.Text = tostring(text)
        v.TextColor3 = color or Theme.Text
    end
end

function Page:Block()
    local card = self:Card(0)
    card.AutomaticSize = Enum.AutomaticSize.Y
    create("UIPadding", {
        PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12),
    }, card)
    local l = create("TextLabel", {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Text = "-",
        TextColor3 = Theme.Text, Font = Enum.Font.Code, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top, TextWrapped = true,
    }, card)
    return function(t) l.Text = t end
end

function Page:Dropdown(opt)
    local HEAD = 38
    local card = self:Card(HEAD)
    card.ClipsDescendants = true
    local head = create("TextButton", {
        Size = UDim2.new(1, 0, 0, HEAD), BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
    }, card)
    create("TextLabel", {
        Size = UDim2.new(0.42, 0, 0, HEAD), Position = UDim2.fromOffset(12, 0), BackgroundTransparency = 1, Text = opt.text,
        TextColor3 = Theme.Accent, Font = Enum.Font.GothamMedium, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left,
    }, card)
    local valueLabel = create("TextLabel", {
        Size = UDim2.new(0.58, -34, 0, HEAD), Position = UDim2.new(0.42, 0, 0, 0), BackgroundTransparency = 1, Text = "",
        TextColor3 = Theme.Accent, Font = Enum.Font.GothamMedium, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Right,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, card)
    create("TextLabel", {
        Size = UDim2.fromOffset(20, HEAD), Position = UDim2.new(1, -26, 0, 0), BackgroundTransparency = 1, Text = "v",
        TextColor3 = Theme.Sub, Font = Enum.Font.GothamBold, TextSize = 12,
    }, card)
    local list = create("ScrollingFrame", {
        Size = UDim2.new(1, -16, 0, 0), Position = UDim2.fromOffset(8, HEAD), BackgroundTransparency = 1, BorderSizePixel = 0,
        ScrollBarThickness = 3, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
    }, card)
    create("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }, list)

    local function showValue()
        local v = Values[opt.key]
        valueLabel.Text = (v ~= nil and v ~= "") and tostring(v) or "None"
    end
    local open = false
    local function setOpen(v)
        open = v
        local n, h = 0, 0
        if v then
            for _, c in ipairs(list:GetChildren()) do
                if not c:IsA("UIListLayout") then c:Destroy() end
            end
            local opts = opt.options() or {}
            n = #opts
            if n == 0 then
                create("TextLabel", {
                    Size = UDim2.new(1, 0, 0, 24), BackgroundTransparency = 1, Text = "(nothing found)",
                    TextColor3 = Theme.Sub, Font = Enum.Font.Gotham, TextSize = 12,
                }, list)
                n = 1
            else
                for i, name in ipairs(opts) do
                    local b = create("TextButton", {
                        Size = UDim2.new(1, -4, 0, 24), BackgroundColor3 = Theme.Bg, Text = name, TextColor3 = Theme.Text,
                        Font = Enum.Font.Gotham, TextSize = 12, AutoButtonColor = false, BorderSizePixel = 0, LayoutOrder = i,
                    }, list)
                    corner(b, 5)
                    b.MouseEnter:Connect(function() tween(b, { BackgroundColor3 = Theme.CardHover }, 0.08) end)
                    b.MouseLeave:Connect(function() tween(b, { BackgroundColor3 = Theme.Bg }, 0.08) end)
                    b.MouseButton1Click:Connect(function()
                        Values[opt.key] = name
                        showValue()
                        scheduleSave()
                        if opt.onSelect then safe(opt.onSelect, name) end
                        -- collapse after selecting
                        open = false
                        list.Size = UDim2.new(1, -16, 0, 0)
                        tween(card, { Size = UDim2.new(1, 0, 0, HEAD) }, 0.15)
                    end)
                end
            end
            h = math.min(n * 26, 156)
        end
        list.Size = UDim2.new(1, -16, 0, h)
        tween(card, { Size = UDim2.new(1, 0, 0, HEAD + (v and h + 8 or 0)) }, 0.15)
    end
    head.MouseButton1Click:Connect(function() setOpen(not open) end)
    showValue()
    return { Refresh = showValue }
end

function Page:Keybind(opt)
    local card = self:Card(38)
    create("TextLabel", {
        Size = UDim2.new(0.6, 0, 1, 0), Position = UDim2.fromOffset(12, 0), BackgroundTransparency = 1, Text = opt.text,
        TextColor3 = Theme.Text, Font = Enum.Font.GothamMedium, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left,
    }, card)
    local btn = create("TextButton", {
        Size = UDim2.new(0.4, -20, 0, 24), Position = UDim2.new(0.6, 8, 0.5, -12), BackgroundColor3 = Theme.Bg,
        Text = ToggleKey.Name, TextColor3 = Theme.Text, Font = Enum.Font.GothamMedium, TextSize = 12,
        AutoButtonColor = false, BorderSizePixel = 0,
    }, card)
    corner(btn, 6)
    local listening = false
    btn.MouseButton1Click:Connect(function()
        if listening then return end
        listening = true
        btn.Text = "press a key..."
        local conn
        conn = UserInputService.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.Keyboard then
                if input.KeyCode ~= Enum.KeyCode.Escape then
                    ToggleKey = input.KeyCode
                    scheduleSave()
                end
                btn.Text = ToggleKey.Name
                footer.Text = "Menu key: " .. ToggleKey.Name
                listening = false
                conn:Disconnect()
            end
        end)
    end)
end

function Page:Accents()
    local card = self:Card(58)
    create("TextLabel", {
        Size = UDim2.new(1, -24, 0, 18), Position = UDim2.fromOffset(12, 7), BackgroundTransparency = 1, Text = "Accent color",
        TextColor3 = Theme.Text, Font = Enum.Font.GothamMedium, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left,
    }, card)
    for i, a in ipairs(ACCENTS) do
        local b = create("TextButton", {
            Size = UDim2.fromOffset(26, 20), Position = UDim2.fromOffset(12 + (i - 1) * 34, 30), BackgroundColor3 = a[2],
            Text = "", AutoButtonColor = false, BorderSizePixel = 0,
        }, card)
        corner(b, 6)
        b.MouseButton1Click:Connect(function()
            setAccent(a[2])
            scheduleSave()
        end)
    end
end

-- Confirm dialog (used by the exit button)
local function confirm(title, text, yesText, onYes)
    if Hub.confirmOpen and Hub.confirmOpen.Parent then return end
    if Hub.isMin and Hub.isMin() then Hub.setMin(false) end
    local overlay = create("Frame", {
        Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.45,
        Active = true, ZIndex = 50, BorderSizePixel = 0,
    }, win)
    Hub.confirmOpen = overlay
    corner(overlay, 12)
    local card = create("Frame", {
        Size = UDim2.fromOffset(300, 130), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
        BackgroundColor3 = Theme.Card, BorderSizePixel = 0, ZIndex = 51,
    }, overlay)
    corner(card, 10)
    stroke(card, Theme.Stroke, 1)
    create("TextLabel", {
        Size = UDim2.new(1, -24, 0, 24), Position = UDim2.fromOffset(12, 12), BackgroundTransparency = 1, Text = title,
        TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 52,
    }, card)
    create("TextLabel", {
        Size = UDim2.new(1, -24, 0, 40), Position = UDim2.fromOffset(12, 38), BackgroundTransparency = 1, Text = text,
        TextColor3 = Theme.Sub, Font = Enum.Font.Gotham, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top, TextWrapped = true, ZIndex = 52,
    }, card)
    local function mk(txt, x, color, cb)
        local b = create("TextButton", {
            Size = UDim2.fromOffset(130, 30), Position = UDim2.new(0, x, 1, -42), BackgroundColor3 = color, Text = txt,
            TextColor3 = Theme.Text, Font = Enum.Font.GothamMedium, TextSize = 13, AutoButtonColor = true,
            BorderSizePixel = 0, ZIndex = 52,
        }, card)
        corner(b, 7)
        b.MouseButton1Click:Connect(cb)
    end
    mk(yesText, 12, Theme.Bad, function() overlay:Destroy() safe(onYes) end)
    mk("Cancel", 158, Theme.CardHover, function() overlay:Destroy() end)
end

-- Window controls
local minimized = false
local function setMinimized(v)
    minimized = v
    if v then body.Visible = false end
    tween(win, { Size = UDim2.fromOffset(WIN_W, v and TITLE_H or WIN_H) }, 0.18)
    if not v then
        task.delay(0.12, function() if not minimized then body.Visible = true end end)
    end
end
minBtn.MouseButton1Click:Connect(function() setMinimized(not minimized) end)
Hub.setMin = setMinimized
Hub.isMin = function() return minimized end
closeBtn.MouseButton1Click:Connect(function()
    confirm("Exit Void Hub?", "This turns everything off, restores your character and removes the menu.", "Exit", function()
        Hub.Unload()
    end)
end)

local launcher = create("TextButton", {
    Size = UDim2.fromOffset(54, 54), Position = UDim2.new(0, 12, 0.5, -27), BackgroundColor3 = Theme.Panel, Text = "",
    TextColor3 = Theme.Accent, Font = Enum.Font.GothamBlack, TextSize = 26, AutoButtonColor = false, BorderSizePixel = 0,
}, gui)
corner(launcher, 27)
do
    local ic = create("ImageLabel", {
        Size = UDim2.new(1, -4, 1, -4), Position = UDim2.fromOffset(2, 2), BackgroundTransparency = 1,
        Image = "", ScaleType = Enum.ScaleType.Crop, BorderSizePixel = 0,
    }, launcher)
    corner(ic, 25)
    Hub.applyIcon(ic, function() launcher.Text = "V" end)
end
Hub.launcherStroke = stroke(launcher, Theme.Accent, 2)
onAccent(function()
    launcher.TextColor3 = Theme.Accent
    Hub.launcherStroke.Color = Theme.Accent
end)
-- Watermark on every tab: only the bull, on a transparent PNG (white background removed), centered and faint.
-- The PNG is embedded below, written to a file and loaded with getcustomasset. If the executor has no
-- writefile/getcustomasset, no watermark is shown at all (no square background either).
do (function()
    if type(writefile) ~= "function" or type(getcustomasset) ~= "function" then return end
    local parts = {
        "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"
    }
    local b64 = table.concat(parts)
    local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    local lookup = {}
    for i = 1, #alphabet do lookup[alphabet:byte(i)] = i - 1 end
    local out, n = {}, 0
    local acc, bits = 0, 0
    for i = 1, #b64 do
        local v = lookup[b64:byte(i)]
        if v then
            acc = acc * 64 + v
            bits = bits + (6)
            if bits >= 8 then
                bits = bits - (8)
                local byte = math.floor(acc / (2 ^ bits))
                acc = acc % (2 ^ bits)
                n = n + (1)
                out[n] = string.char(byte)
            end
        end
    end
    local bytes = table.concat(out)
    local file = "VoidHub_watermark.png"
    local ok, asset = pcall(function()
        writefile(file, bytes)
        return getcustomasset(file)
    end)
    if not ok or not asset then return end
    create("ImageLabel", {
        Name = "Watermark", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(300, 141), BackgroundTransparency = 1, Image = asset, ScaleType = Enum.ScaleType.Fit,
        ImageTransparency = 0.8, BorderSizePixel = 0, ZIndex = 50, Active = false,
    }, content)
    -- Same faint bull in the title bar, so it stays visible when the menu is minimized.
    create("ImageLabel", {
        Name = "TitleWatermark", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 20, 0.5, 0),
        Size = UDim2.fromOffset(78, 37), BackgroundTransparency = 1, Image = asset, ScaleType = Enum.ScaleType.Fit,
        ImageTransparency = 0.8, BorderSizePixel = 0, ZIndex = 1, Active = false,
    }, titleBar)
end)() end

-- Draggable launcher: a press that moves less than 6 px is a click (toggle the menu), otherwise it drags.
do
    local dragging, moved, startMouse, startPos = false, false, nil, nil
    launcher.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging, moved = true, false
            startMouse = Vector2.new(input.Position.X, input.Position.Y)
            startPos = launcher.AbsolutePosition
        end
    end)
    track(UserInputService.InputChanged:Connect(function(input)
        if not dragging then return end
        if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end
        local delta = Vector2.new(input.Position.X, input.Position.Y) - startMouse
        if delta.Magnitude > 6 then moved = true end
        if moved then
            local screen = gui.AbsoluteSize
            local x = math.clamp(startPos.X + delta.X, 0, math.max(0, screen.X - launcher.AbsoluteSize.X))
            local y = math.clamp(startPos.Y + delta.Y, 0, math.max(0, screen.Y - launcher.AbsoluteSize.Y))
            launcher.Position = UDim2.fromOffset(x, y)
        end
    end))
    track(UserInputService.InputEnded:Connect(function(input)
        if not dragging then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
            if not moved and Hub.Unlocked then win.Visible = not win.Visible end
        end
    end))
end

track(UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == ToggleKey and Hub.Unlocked then win.Visible = not win.Visible end
end))
footer.Text = "Menu key: " .. ToggleKey.Name

----------------------------------------------------------------------
-- Movement features
----------------------------------------------------------------------
local noclipParts = {}
local function restoreNoclip()
    for part in pairs(noclipParts) do
        if part and part.Parent then part.CanCollide = true end
        noclipParts[part] = nil
    end
end
local function noclipWanted()
    return Flags.Noclip or Flags.LevelFarm or Flags.ChestFarm or Flags.Teleporting or Flags.NearestFarm or Flags.FruitSniper or Flags.DungeonFarm or Flags.RaidFarm or Flags.PvpFarm or Flags.MatFarm or Flags.CandyFarm or Flags.KatFarm
end

track(RunService.Stepped:Connect(function()
    if not noclipWanted() then
        if next(noclipParts) ~= nil then restoreNoclip() end
        return
    end
    local ch = getChar()
    if not ch then return end
    -- the part list is cached and rescanned every 0.5 s (or when the character changes) instead of every frame
    local nc = Hub.ncCache
    if not nc then nc = { list = {}, at = 0 } Hub.ncCache = nc end
    local now = os.clock()
    if nc.char ~= ch or now - nc.at > 0.5 then
        nc.char, nc.at = ch, now
        local list = {}
        for _, p in ipairs(ch:GetDescendants()) do
            if p:IsA("BasePart") then list[#list + 1] = p end
        end
        nc.list = list
    end
    for _, p in ipairs(nc.list) do
        if p.CanCollide then
            noclipParts[p] = true
            p.CanCollide = false
        end
    end
end))

local fly = {}
local function stopFly()
    if fly.bv then pcall(function() fly.bv:Destroy() end) end
    fly.bv = nil
    local root = getRoot()
    local old = root and root:FindFirstChild("FlyVelocity")
    if old then old:Destroy() end
end

-- Fly follows the supplied script: a BodyVelocity named FlyVelocity on the root part, set to the camera look
-- direction times the speed. F toggles it. With "Fly: only move while W/A/S/D held" it moves only on input instead.
local function updateFly()
    if not Flags.Fly then
        if fly.bv then stopFly() end
        return
    end
    local root, cam = getRoot(), Workspace.CurrentCamera
    if not root or not cam then return end
    if not fly.bv or fly.bv.Parent ~= root then
        stopFly()
        fly.bv = create("BodyVelocity", {
            Name = "FlyVelocity", Velocity = Vector3.zero, MaxForce = Vector3.new(math.huge, math.huge, math.huge),
        }, root)
    end
    if Flags.FlyControlled then
        local dir = Vector3.zero
        if not UserInputService:GetFocusedTextBox() then
            local cf = cam.CFrame
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir = dir + (cf.LookVector) end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir = dir - (cf.LookVector) end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir = dir + (cf.RightVector) end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir = dir - (cf.RightVector) end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir = dir + (Vector3.yAxis) end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then dir = dir - (Vector3.yAxis) end
        end
        fly.bv.Velocity = dir.Magnitude > 0 and dir.Unit * Values.FlySpeed or Vector3.zero
    else
        fly.bv.Velocity = cam.CFrame.LookVector * Values.FlySpeed
    end
end

track(UserInputService.InputBegan:Connect(function(input, processed)
    if processed or input.KeyCode ~= Enum.KeyCode.F or UserInputService:GetFocusedTextBox() then return end
    if Controls.Fly then Controls.Fly.Set(not Flags.Fly) end
end))

local lightOrig
local function applyFullbright()
    if not lightOrig then
        lightOrig = {
            Brightness = Lighting.Brightness, ClockTime = Lighting.ClockTime, FogEnd = Lighting.FogEnd,
            GlobalShadows = Lighting.GlobalShadows, Ambient = Lighting.Ambient, OutdoorAmbient = Lighting.OutdoorAmbient,
        }
    end
    Lighting.Brightness = 2
    Lighting.ClockTime = 14
    Lighting.FogEnd = 1000000
    Lighting.GlobalShadows = false
    Lighting.Ambient = Color3.fromRGB(178, 178, 178)
    Lighting.OutdoorAmbient = Color3.fromRGB(178, 178, 178)
end
local function restoreLighting()
    if lightOrig then
        for k, v in pairs(lightOrig) do pcall(function() Lighting[k] = v end) end
        lightOrig = nil
    end
end

Hub.fpsAvg = 60
track(RunService.RenderStepped:Connect(function(dt)
    if dt > 0 then Hub.fpsAvg = Hub.fpsAvg * 0.92 + (1 / dt) * 0.08 end
end))

local function applyMovement()
    if not (Flags.Speed or Flags.Jump) then return end
    local hum = getHum()
    if hum then
        if Flags.Speed and hum.WalkSpeed ~= Values.Speed then hum.WalkSpeed = Values.Speed end
        if Flags.Jump then
            if not hum.UseJumpPower then hum.UseJumpPower = true end
            if hum.JumpPower ~= Values.Jump then hum.JumpPower = Values.Jump end
        end
    end
end
-- the game rewrites WalkSpeed itself, so re-apply on every frame stage, each call isolated by pcall
track(RunService.Stepped:Connect(function() pcall(applyMovement) end))
track(RunService.RenderStepped:Connect(function() pcall(applyMovement) end))
track(RunService.Heartbeat:Connect(function(dt)
    pcall(applyMovement)
    -- if the game keeps resetting WalkSpeed, make up the missing speed by moving the root along the walk direction
    if Flags.Speed and not Flags.Fly and not Flags.Teleporting then pcall(function()
        local hum, root = getHum(), getRoot()
        if not hum or not root or hum.Health <= 0 then return end
        local extra = Values.Speed - hum.WalkSpeed
        local md = hum.MoveDirection
        if extra > 1 and md.Magnitude > 0.1 then
            root.CFrame = root.CFrame + md.Unit * extra * math.min(dt, 0.1)
        end
    end) end
    if Flags.Fullbright or lightOrig then
        pcall(function()
            if Flags.Fullbright then applyFullbright() elseif lightOrig then restoreLighting() end
        end)
    end
    local ok, err = pcall(updateFly)
    if not ok then warn("[VoidHub] fly: " .. tostring(err)) end
end))

track(UserInputService.JumpRequest:Connect(function()
    if not Flags.InfJump then return end
    local hum = getHum()
    if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
end))

track(LocalPlayer.Idled:Connect(function()
    if not Flags.AntiAFK then return end
    pcall(function()
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.new())
    end)
end))

task.spawn(function()
    while Hub.Running do
        if Flags.AutoClick and not UserInputService:GetFocusedTextBox() then
            local ch = getChar()
            local tool = ch and ch:FindFirstChildOfClass("Tool")
            if tool then pcall(tool.Activate, tool) end
        end
        task.wait(math.max(Values.ClickDelay, 0.03))
    end
end)

----------------------------------------------------------------------
-- ESP
----------------------------------------------------------------------
local espFolder = track(create("Folder", { Name = randName() }, container))
local ESP = { Objects = {} }

local function destroyEntry(inst)
    local e = ESP.Objects[inst]
    if not e then return end
    if e.bb then e.bb:Destroy() end
    if e.hl then e.hl:Destroy() end
    ESP.Objects[inst] = nil
end

local function ensureEsp(inst, adornee, kind, color, useHighlight)
    local e = ESP.Objects[inst]
    if e then return e end
    local bb = create("BillboardGui", {
        Adornee = adornee, AlwaysOnTop = true, Size = UDim2.fromOffset(170, 38), StudsOffset = Vector3.new(0, 3, 0),
        ResetOnSpawn = false,
    }, espFolder)
    local lbl = create("TextLabel", {
        Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, TextColor3 = color, TextStrokeTransparency = 0.4,
        Font = Enum.Font.GothamBold, TextSize = 13, Text = "",
    }, bb)
    local hl
    hl = nil
    e = { kind = kind, bb = bb, lbl = lbl, hl = hl, adornee = adornee, inst = inst, name = inst.Name }
    ESP.Objects[inst] = e
    return e
end

local function matchesAny(name, patterns)
    local l = name:lower()
    for _, p in ipairs(patterns) do
        local ok, found = pcall(string.find, l, p)
        if ok and found then return true end
    end
    return false
end

local function primaryPart(inst)
    if inst:IsA("BasePart") then return inst end
    if inst:IsA("Model") then
        return inst.PrimaryPart or inst:FindFirstChild("HumanoidRootPart") or inst:FindFirstChildWhichIsA("BasePart", true)
    end
    if inst:IsA("Tool") then
        return inst:FindFirstChild("Handle") or inst:FindFirstChildWhichIsA("BasePart", true)
    end
    return nil
end

local function distTo(root, part)
    if not root or not part then return 0 end
    return math.floor((root.Position - part.Position).Magnitude)
end

Hub.ESP_COLORS = {
    player = Color3.fromRGB(255, 70, 70), fruit = Color3.fromRGB(255, 170, 0), enemy = Color3.fromRGB(255, 120, 60),
}
local function chestColor(name)
    local l = name:lower()
    if l:find("diamond", 1, true) then return Color3.fromRGB(90, 220, 255) end
    if l:find("gold", 1, true) then return Color3.fromRGB(255, 215, 0) end
    return Color3.fromRGB(205, 205, 215)
end

local function updateEsp(scanWorld)
    local root = getRoot()

    for inst, e in pairs(ESP.Objects) do
        local on = (e.kind == "player" and Flags.PlayerESP) or (e.kind == "fruit" and Flags.FruitESP)
            or (e.kind == "chest" and Flags.ChestESP) or (e.kind == "enemy" and Flags.EnemyESP)
        if not on or not inst.Parent or not e.adornee.Parent then destroyEntry(inst) end
    end

    if Flags.PlayerESP then
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer then
                local ch = plr.Character
                local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
                local hum = ch and ch:FindFirstChildOfClass("Humanoid")
                if hrp and hum then
                    local e = ensureEsp(ch, hrp, "player", Hub.ESP_COLORS.player, true)
                    e.lbl.Text = string.format("%s\n%d HP | %dm", plr.DisplayName, math.floor(hum.Health), distTo(root, hrp))
                end
            end
        end
    end

    if scanWorld and Flags.FruitESP then
        for _, inst in ipairs(Workspace:GetChildren()) do
            if (inst:IsA("BasePart") or inst:IsA("Model") or inst:IsA("Tool"))
                and not ESP.Objects[inst]
                and not Players:GetPlayerFromCharacter(inst)
                and not (inst:IsA("Model") and inst:FindFirstChildOfClass("Humanoid"))
                and matchesAny(inst.Name, Config.FruitNamePatterns) then
                local part = primaryPart(inst)
                if part then ensureEsp(inst, part, "fruit", Hub.ESP_COLORS.fruit, true) end
            end
        end
    end

    if scanWorld and Flags.ChestESP then
        local folder = Workspace:FindFirstChild(Config.ChestFolder)
        if folder then
            for _, inst in ipairs(folder:GetChildren()) do
                if not ESP.Objects[inst] then
                    local part = primaryPart(inst)
                    if part then ensureEsp(inst, part, "chest", chestColor(inst.Name), true) end
                end
            end
        end
    end

    if scanWorld and Flags.EnemyESP then
        local folder = Workspace:FindFirstChild(Config.EnemyFolder)
        if folder then
            for _, inst in ipairs(folder:GetChildren()) do
                if not ESP.Objects[inst] and inst:IsA("Model") then
                    local part = primaryPart(inst)
                    if part then ensureEsp(inst, part, "enemy", Hub.ESP_COLORS.enemy, false) end
                end
            end
        end
    end

    for _, e in pairs(ESP.Objects) do
        local d = distTo(root, e.adornee)
        local show = d <= Values.ESPDistance
        e.bb.Enabled = show
        if e.hl then e.hl.Enabled = show end
        if e.kind == "fruit" or e.kind == "chest" then
            e.lbl.Text = string.format("%s\n%dm", e.name, d)
        elseif e.kind == "enemy" then
            local hum = e.inst:FindFirstChildOfClass("Humanoid")
            local hp = hum and (math.floor(hum.Health) .. " HP | ") or ""
            e.lbl.Text = string.format("%s\n%s%dm", e.name, hp, d)
        end
    end
end

task.spawn(function()
    local n = 0
    while Hub.Running do
        local anyOn = Flags.PlayerESP or Flags.FruitESP or Flags.ChestESP or Flags.EnemyESP
        if anyOn or next(ESP.Objects) ~= nil then
            local ok, err = pcall(updateEsp, n % 4 == 0)
            if not ok then warn("[VoidHub] ESP error: " .. tostring(err)) end
        end
        n = n + (1)
        task.wait(0.8)
    end
end)

----------------------------------------------------------------------
-- Travel (shared by farms and teleports)
-- Stepped Heartbeat move - same arrival rules, no TweenService cost.
----------------------------------------------------------------------
local function travel(cf, alive, speed)
    local root = getRoot()
    if not root then return false end
    local dest = cf.Position
    local dist = (root.Position - dest).Magnitude
    if dist < 4 or Flags.InstantTP then
        root.CFrame = cf
        root.AssemblyLinearVelocity = Vector3.zero
        return true
    end
    local spd = math.max(speed or Values.LevelSpeed, 20)
    local arrived = false
    local t0 = os.clock()
    local maxT = math.clamp(dist / spd, 0.05, 180) + 2
    while Hub.Running and alive() and os.clock() - t0 < maxT do
        root = getRoot()
        if not root then break end
        local pos = root.Position
        local to = dest - pos
        local d = to.Magnitude
        if d < 4 then
            root.CFrame = cf
            root.AssemblyLinearVelocity = Vector3.zero
            arrived = true
            break
        end
        local step = math.min(spd * math.min(RunService.Heartbeat:Wait(), 0.1), d)
        local nextPos = pos + to.Unit * step
        root.CFrame = CFrame.new(nextPos) * (cf - cf.Position)
        local v = root.AssemblyLinearVelocity
        if v.Magnitude > 1 then
            root.AssemblyLinearVelocity = Vector3.zero
        end
    end
    return arrived
end

-- Upright facing: turns toward the target on the horizontal plane only, so the character never leans.
function Hub.faceFlat(pos, target, fallbackDir)
    local flat = Vector3.new(target.X, pos.Y, target.Z)
    if (flat - pos).Magnitude < 0.5 then
        local d = fallbackDir and Vector3.new(fallbackDir.X, 0, fallbackDir.Z) or Vector3.zero
        if d.Magnitude < 0.01 then return CFrame.new(pos) end
        return CFrame.lookAt(pos, pos + d)
    end
    return CFrame.lookAt(pos, flat)
end

-- Holds the character still for a moment after a teleport so terrain can stream in and gravity does not drop it.
function Hub.settle(cf, secs, alive)
    local t0 = os.clock()
    while Hub.Running and alive() and os.clock() - t0 < secs do
        local r = getRoot()
        if not r then return end
        r.CFrame = CFrame.new(cf.Position) * (r.CFrame - r.CFrame.Position)
        r.AssemblyLinearVelocity = Vector3.zero
        RunService.Heartbeat:Wait()
    end
end

-- Live speed of your root part, smoothed. Teleport jumps are ignored.
Hub.Meter = { Speed = 0, Last = nil }
track(RunService.Heartbeat:Connect(function(dt)
    local r = getRoot()
    local m = Hub.Meter
    if not r or dt <= 0 then m.Last = nil return end
    local p = r.Position
    if m.Last then
        local v = (p - m.Last).Magnitude / dt
        if v < 3000 then m.Speed = m.Speed * 0.85 + v * 0.15 end
    end
    m.Last = p
end))

local function findPath(path)
    local cur = Workspace
    for seg in path:gmatch("[^/]+") do
        cur = cur and cur:FindFirstChild(seg)
    end
    return cur
end

local function findRemote(path)
    local cur = ReplicatedStorage
    for _, seg in ipairs(path) do
        cur = cur and cur:FindFirstChild(seg)
    end
    return cur
end

----------------------------------------------------------------------
-- Farm state
----------------------------------------------------------------------
local Farm = {
    Status = "Idle", ChestStatus = "Idle", Quest = nil, QuestSeq = 0, QuestStamp = 0, QuestUID = nil,
    Memory = nil, Kills = 0, LastKillAt = 0, NotifiedDone = false, AcceptFails = 0, NextAccept = 0,
    Target = "-", ChestsCollected = 0, ChestSkip = setmetatable({}, { __mode = "k" }),
    ChestSeen = setmetatable({}, { __mode = "k" }), LastAcceptNote = "not used yet",
}

----------------------------------------------------------------------
-- Chest farm
----------------------------------------------------------------------
-- Full-map chest pick: any loaded chest in the folder (range only filters if set very low).
local function nearestChest()
    local folder = Workspace:FindFirstChild(Config.ChestFolder)
    local root = getRoot()
    if not folder or not root then return nil, nil end
    local best, bestPart, bestD
    local now = os.clock()
    local range = Values.ChestRange or 20000
    for _, inst in ipairs(folder:GetChildren()) do
        if (Farm.ChestSkip[inst] or 0) < now then
            local part = primaryPart(inst)
            if part then
                local d = (part.Position - root.Position).Magnitude
                if d <= range and (not bestD or d < bestD) then
                    best, bestPart, bestD = inst, part, d
                end
            end
        end
    end
    return best, bestPart
end

-- Island waypoints from MobDatabase so we can stream chests across the whole sea.
function Hub.chestWaypoints()
    local seen, list = {}, {}
    for _, row in ipairs(Config.MobDatabase or {}) do
        local loc = row.MobLocation or row.QuestGiverLocation
        if type(loc) == "string" then
            local x, y, z = loc:match("([^,]+),([^,]+),([^,]+)")
            x, y, z = tonumber(x), tonumber(y), tonumber(z)
            if x and y and z then
                local key = string.format("%d_%d_%d", math.floor(x / 400), math.floor(z / 400), math.floor(y / 200))
                if not seen[key] then
                    seen[key] = true
                    list[#list + 1] = Vector3.new(x, y + 40, z)
                end
            end
        end
    end
    return list
end
Hub.cwp, Hub.cwpIdx = nil, 1

local function chestStep()
    local chest, part = nearestChest()
    if not chest or not part then
        -- no chests streamed yet - fly full map via island waypoints so they load in
        if not Hub.cwp or #Hub.cwp == 0 then
            Hub.cwp = Hub.chestWaypoints()
            Hub.cwpIdx = 1
        end
        if #Hub.cwp == 0 then
            Farm.ChestStatus = "No chests and no map waypoints"
            sleep(0.5)
            return
        end
        if Hub.cwpIdx > #Hub.cwp then Hub.cwpIdx = 1 end
        local dest = Hub.cwp[Hub.cwpIdx]
        Hub.cwpIdx = Hub.cwpIdx + (1)
        Farm.ChestStatus = string.format("Scanning map %d/%d", Hub.cwpIdx - 1, #Hub.cwp)
        travel(CFrame.new(dest), function() return Flags.ChestFarm end, Values.ChestSpeed)
        sleep(0.35)
        return
    end

    Farm.ChestStatus = "Going to " .. chest.Name
    if not travel(part.CFrame, function() return Flags.ChestFarm end, Values.ChestSpeed) then return end

    local arrived = os.clock()
    local root = getRoot()
    if root and type(firetouchinterest) == "function" then
        pcall(firetouchinterest, root, part, 0)
        pcall(firetouchinterest, root, part, 1)
    end

    local collected, reason = false, ""
    while Hub.Running and Flags.ChestFarm do
        if not chest.Parent then collected, reason = true, "removed" break end
        if Config.ChestEventCounts and (Farm.ChestSeen[chest] or 0) >= arrived then
            collected, reason = true, "server event" break
        end
        if os.clock() - arrived > Values.ChestWait then break end
        root = getRoot()
        if not root then break end
        if part.Parent then
            root.CFrame = part.CFrame
            if type(firetouchinterest) == "function" then
                pcall(firetouchinterest, root, part, 0)
                pcall(firetouchinterest, root, part, 1)
            end
        end
        root.AssemblyLinearVelocity = Vector3.zero
        RunService.Heartbeat:Wait()
    end

    if collected then
        Farm.ChestsCollected = Farm.ChestsCollected + (1)
        Farm.ChestStatus = "Collected " .. chest.Name .. " (" .. reason .. ")"
        Farm.ChestSkip[chest] = os.clock() + 15
    else
        Farm.ChestStatus = "Skipped " .. chest.Name .. " (no change)"
        Farm.ChestSkip[chest] = os.clock() + 25
    end
end

task.spawn(function()
    while Hub.Running do
        if Flags.ChestFarm then
            local ok, err = pcall(chestStep)
            if not ok then
                warn("[VoidHub] chest farm error: " .. tostring(err))
                sleep(1)
            end
        else
            Farm.ChestStatus = "Idle"
        end
        RunService.Heartbeat:Wait()
    end
end)

do
    local r = findRemote(Config.ChestEventPath)
    if r and r.ClassName == "RemoteEvent" then
        track(r.OnClientEvent:Connect(function(chest, state)
            if typeof(chest) == "Instance" and state == Config.ChestEventValue then Farm.ChestSeen[chest] = os.clock() end
        end))
    end
end

----------------------------------------------------------------------
-- Level farm
----------------------------------------------------------------------
local function parseVec(s)
    local x, y, z = tostring(s):match("^%s*(-?[%d%.]+)%s*,%s*(-?[%d%.]+)%s*,%s*(-?[%d%.]+)%s*$")
    if x then return Vector3.new(tonumber(x), tonumber(y), tonumber(z)) end
    return nil
end

-- Highest-level entry of your mob database at or below 'level', limited to the current sea's level range.
local function dbEntryForLevel(level, sea)
    local range = sea and Config.SeaLevelRanges[sea]
    local best
    for _, e in ipairs(Config.MobDatabase) do
        local inSea = (not range) or (e.Level >= range[1] and e.Level <= range[2])
        if inSea and e.Level <= level and (not best or e.Level > best.Level) then best = e end
    end
    return best
end

local function dbIndexFor(internal, name)
    for _, e in ipairs(Config.MobDatabase) do
        if e.Quest == internal and e.Name == name then return e.QuestOrder end
    end
    return nil
end

local function playerLevel()
    -- the game's own level always wins; the manual value is only a fallback (a forgotten manual 304 sent a level 28 player to the wrong sea)
    for _, folderName in ipairs({ "Data", "leaderstats" }) do
        local f = LocalPlayer:FindFirstChild(folderName)
        local v = f and f:FindFirstChild("Level")
        if v and v:IsA("ValueBase") and tonumber(v.Value) then return tonumber(v.Value), "Level value" end
    end
    if Values.PlayerLevel > 0 then return Values.PlayerLevel, "manual" end
    return nil, "level not found"
end

local function syncMemoryFromDB()
    local lvl = playerLevel()
    if not lvl then return false end
    local e = dbEntryForLevel(lvl, Config.SeaNames[game.PlaceId])
    if not e then return false end
    local m = Farm.Memory
    if m and m.internal == e.Quest and m.name == e.Name then return true end
    Farm.Memory = {
        internal = e.Quest, name = e.Name, tasks = {}, giverPos = parseVec(e.QuestGiverLocation),
        index = e.QuestOrder, mobPos = parseVec(e.MobLocation), fromDB = true,
    }
    Farm.AcceptFails = 0
    return true
end

local function allZero(progress)
    if type(progress) ~= "table" then return true end
    for _, v in pairs(progress) do
        if (tonumber(v) or 0) > 0 then return false end
    end
    return true
end

local function copyTasks(t)
    local out = {}
    if type(t) == "table" then
        for k, v in pairs(t) do out[k] = v end
    end
    return out
end

local function totalNeed(q)
    local n = 0
    for _, need in pairs(q.Info.Task) do
        if type(need) == "number" then n = n + (need) end
    end
    return n
end

local function progressComplete(q)
    if type(q.Progress) ~= "table" then return false end
    for name, need in pairs(q.Info.Task) do
        if type(need) == "number" and (tonumber(q.Progress[name]) or 0) < need then return false end
    end
    return true
end

local function questDone(q)
    if not q then return false end
    if progressComplete(q) then return true end
    -- Fallback when progress updates are not delivered: our own kill count, after a 3 s grace period
    -- in which no newer QuestUpdate arrived.
    local need = totalNeed(q)
    if need > 0 and (Farm.Updates or 0) <= 1 and Farm.Kills >= need and os.clock() - Farm.LastKillAt > 3 and Farm.QuestStamp < Farm.LastKillAt then
        return true
    end
    return false
end

local function onQuestUpdate(q)
    if type(q) ~= "table" or type(q.Info) ~= "table" or type(q.Info.Task) ~= "table" then return end
    Farm.Quest = q
    Farm.QuestStamp = os.clock()
    Farm.QuestSeq = Farm.QuestSeq + (1)
    Farm.Updates = (Farm.Updates or 0) + 1
    Farm.NotifiedDone = false
    if q.UID ~= Farm.QuestUID then
        Farm.QuestUID = q.UID
        Farm.Kills = 0
    end

    -- Learn the quest when it was just accepted (TimeStarted is a unix timestamp in your log).
    local fresh = type(q.TimeStarted) == "number" and math.abs(os.time() - q.TimeStarted) <= 10 and allZero(q.Progress)
    if fresh then
        Farm.Kills = 0
        Farm.Updates = 1
        local same = Farm.Memory and Farm.Memory.internal == q.InternalQuestName and Farm.Memory.name == q.Info.Name
        if same then
            if not Farm.AcceptingNow then
                local root = getRoot()
                if root then Farm.Memory.giverPos = root.Position end
            end
        else
            local root = getRoot()
            Farm.Memory = {
                internal = q.InternalQuestName, name = q.Info.Name, tasks = copyTasks(q.Info.Task),
                giverPos = root and root.Position or nil, index = dbIndexFor(q.InternalQuestName, q.Info.Name),
            }
            notify("Quest learned", tostring(q.Info.Name) .. " (" .. tostring(q.InternalQuestName) .. ")", "good")
        end
    end
end

do
    local r = findRemote(Config.QuestUpdatePath)
    if r and r.ClassName == "RemoteEvent" then
        track(r.OnClientEvent:Connect(function(q)
            if q == nil then
                -- Your log: abandoning a quest fires QuestUpdate(nil). Forget the active quest, keep the learned memory.
                Farm.Quest = nil
                Farm.QuestUID = nil
                Farm.Kills = 0
                return
            end
            safe(onQuestUpdate, q)
        end))
    else
        task.defer(function() notify("Level farm", "Remotes.QuestUpdate not found; use the Enemy name box", "warn") end)
    end
end

local function currentTarget(q)
    if not q then return nil end
    local firstName
    for name, need in pairs(q.Info.Task) do
        firstName = firstName or name
        local have = type(q.Progress) == "table" and (tonumber(q.Progress[name]) or 0) or 0
        if type(need) == "number" and have < need then return name end
    end
    return firstName
end

local function findEnemy(name)
    local folder = Workspace:FindFirstChild(Config.EnemyFolder)
    local root = getRoot()
    if not folder or not root then return nil end
    local best, bestD
    for _, m in ipairs(folder:GetChildren()) do
        if m.Name == name and m:IsA("Model") then
            local hum = m:FindFirstChildOfClass("Humanoid")
            local hrp = m:FindFirstChild("HumanoidRootPart")
            if hum and hrp and hum.Health > 0 then
                local d = (hrp.Position - root.Position).Magnitude
                if not bestD or d < bestD then best, bestD = m, d end
            end
        end
    end
    return best
end

local function findSpawn(name)
    local folder = findPath(Config.SpawnsPath)
    local root = getRoot()
    if not folder or not root then return nil end
    local prefix = name .. " ["
    local best, bestD
    for _, p in ipairs(folder:GetChildren()) do
        if p:IsA("BasePart") and p.Name:sub(1, #prefix) == prefix then
            local d = (p.Position - root.Position).Magnitude
            if not bestD or d < bestD then best, bestD = p, d end
        end
    end
    return best
end

local function toolNames()
    local seen, out = {}, {}
    local function scan(container_)
        if not container_ then return end
        for _, c in ipairs(container_:GetChildren()) do
            if c:IsA("Tool") and not seen[c.Name] then
                seen[c.Name] = true
                table.insert(out, c.Name)
            end
        end
    end
    scan(LocalPlayer:FindFirstChildOfClass("Backpack"))
    scan(getChar())
    table.sort(out)
    return out
end

-- Hit relay. The game's hit call is now FireServer(xor("RE/RegisterHit", key), counter, part, {}, nil, token) on a numbered
-- remote whose name, token and counter differ per session (your captures). None of that can be computed here, so this
-- learns remote, token and counter from the game's own hit calls (one manual punch is enough) and replays them for the
-- farm's target and any body part, with no click, camera or teleport. The XOR key drifts over time (seen 4, 5, 8, 9), so it
-- is searched by watching the enemy's health: UNVERIFIED in game, this is the part that may need tuning.
Hub.hl = { remote = nil, token = nil, counter = nil, seen = nil, key = 0, ok = false, okAt = 0, keyAt = 0, last = 0,
    tried = 0, watch = nil, hp = 0, warned = false, hits = 0 }
Hub.HL_TARGET = "RE/RegisterHit"
function Hub.hlXor(a, b)
    local r, bit = 0, 1
    for _ = 1, 8 do
        if (a % 2) ~= (b % 2) then r = r + bit end
        a, b, bit = math.floor(a / 2), math.floor(b / 2), bit * 2
    end
    return r
end
function Hub.hlEncode(key)
    local t = {}
    for i = 1, #Hub.HL_TARGET do t[i] = string.char(Hub.hlXor(Hub.HL_TARGET:byte(i), key)) end
    return table.concat(t)
end
-- called by the namecall hook for every client FireServer that is not ours; must never yield or error loudly
function Hub.hlLearn(self, ...)
    if not Hub.Running then return end
    if typeof(self) ~= "Instance" or (self.ClassName ~= "RemoteEvent" and self.ClassName ~= "UnreliableRemoteEvent") then return end
    local name = self.Name
    if not name:match("^%d+$") then return end
    local str, counter, part, tbl, _, token = ...
    if type(str) ~= "string" or #str ~= #Hub.HL_TARGET or type(counter) ~= "number" or typeof(part) ~= "Instance" then return end
    -- enemy hits carry ({}, nil, token); gift-box hits are only (string, counter, part) on the same remote
    if token ~= nil and (type(token) ~= "string" or type(tbl) ~= "table") then return end
    local key = Hub.hlXor(str:byte(1), Hub.HL_TARGET:byte(1))
    if Hub.hlEncode(key) ~= str then return end
    local h = Hub.hl
    if h.counter and h.counter ~= counter and h.lastLearn then
        h.counterNote = string.format("counter %+d in %.1fs", counter - h.counter, os.clock() - h.lastLearn)
    end
    local fresh = h.remote ~= self or (token ~= nil and h.token ~= token)
    h.remote, h.counter, h.seen = self, counter, key
    if token ~= nil then h.token = token end
    h.key, h.ok, h.okAt, h.keyAt = key, true, os.clock(), os.clock()  -- the game's own call is valid right now
    h.lastLearn = os.clock()
    h.boxSince, h.boxTried = os.clock(), 0
    if fresh then
        h.tried = 0
        h.learnedNote = "learned " .. (self.Parent and self.Parent.Name or "nil") .. "." .. name
        task.defer(function()
            pcall(function()
                if Hub.hlRow then Hub.hlRow(Hub.hlStatus()) end
                notify("Hit relay", "Learned the game's hit call (" .. h.learnedNote .. ")", "good")
            end)
        end)
    end
end
function Hub.hlInstall()
    if Hub.hlInstalled then return end
    local g = genv
    g.__VOIDHUB_HL = Hub.hlLearn
    local notes = {}
    -- way 1: __namecall (catches obj:FireServer(...))
    if g.__VOIDHUB_HL_HOOKED then
        notes[#notes + 1] = "namecall hook on"
    elseif type(hookmetamethod) == "function" and type(getnamecallmethod) == "function" then
        local old
        local ok = pcall(function()
            old = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
                local m = getnamecallmethod()
                if m == "FireServer" then
                    local handler = g.__VOIDHUB_HL
                    if handler and not (type(checkcaller) == "function" and checkcaller()) then pcall(handler, self, ...) end
                    if type(setnamecallmethod) == "function" then setnamecallmethod(m) end
                end
                return old(self, ...)
            end))
        end)
        if ok and old then g.__VOIDHUB_HL_HOOKED = true notes[#notes + 1] = "namecall hook on" else notes[#notes + 1] = "namecall hook failed" end
    else
        notes[#notes + 1] = "namecall hook unavailable"
    end
    -- way 2: hookfunction on the shared FireServer function (same way Void Spy sees calls; catches calls that skip __namecall)
    if g.__VOIDHUB_HL_HOOKED2 then
        notes[#notes + 1] = "function hook on"
    elseif type(hookfunction) == "function" then
        local made = 0
        for _, cls in ipairs({ "RemoteEvent", "UnreliableRemoteEvent" }) do
            local ok = pcall(function()
                local probe = Instance.new(cls)
                local fn = probe.FireServer
                probe:Destroy()
                local old
                local function wrapper(self, ...)
                    local handler = g.__VOIDHUB_HL
                    if handler and typeof(self) == "Instance" and not (type(checkcaller) == "function" and checkcaller()) then pcall(handler, self, ...) end
                    return old(self, ...)
                end
                local hook = wrapper
                if type(newcclosure) == "function" then hook = newcclosure(wrapper) end
                old = hookfunction(fn, hook)
            end)
            if ok then made = made + 1 end
        end
        if made > 0 then g.__VOIDHUB_HL_HOOKED2 = true notes[#notes + 1] = "function hook on" else notes[#notes + 1] = "function hook failed" end
    else
        notes[#notes + 1] = "function hook unavailable"
    end
    Hub.hlInstalled = g.__VOIDHUB_HL_HOOKED or g.__VOIDHUB_HL_HOOKED2 or false
    Hub.hlHookNote = (Hub.hlInstalled and "" or "NO HOOK: ") .. table.concat(notes, ", ")
end
-- The game now keeps its hit remote parented to nil (found with getnilinstances). A nil Parent no longer means "removed":
-- a destroyed instance is locked, a live nil-parented one still accepts a Parent write.
function Hub.remoteAlive(r)
    if typeof(r) ~= "Instance" then return false end
    if r.Parent ~= nil then return true end
    local c = Hub.aliveCache
    local now = os.clock()
    if c and c.r == r and now - c.t < 1 then return c.v end
    local v = (pcall(function() r.Parent = nil end))
    Hub.aliveCache = { r = r, t = now, v = v }
    return v
end

-- one-line reason why hits are (not) landing; shown in the status rows so a stall can be diagnosed from one screenshot
function Hub.hlWhy()
    local h = Hub.hl
    if Hub.relayTrusted() then return "hits land" end
    if not Hub.hlInstalled then return "STALLED: no hook installed" end
    if not h.remote then return "LEARNING: one swing every few seconds until the game fires its own hit (or hit once by hand)" end
    if not Hub.remoteAlive(h.remote) then return "STALLED: the game removed its hit remote, relearning" end
    if h.farDist and h.farDist > 14 then return string.format("STALLED: %d studs from the target (too far for the server to accept hits)", math.floor(h.farDist)) end
    if not h.token then return "LEARNING: need one ENEMY hit from the game (swinging at the enemy now, or hit once by hand)" end
    return "not confirmed: probing key / counter, swinging as backup"
end
function Hub.hlStatus()
    local h = Hub.hl
    if not h.remote then return (Hub.hlHookNote or "hook not installed") .. "; waiting to learn the game's hit call (hit once by hand or let it click)" end
    return string.format("%s remote %s, token %s, key %s%s%s (%s)", h.learnedNote or "learned", h.remote.Name, h.token or "not seen yet (punch an enemy once for enemy hits)", tostring(h.key), h.counterNote and (", " .. h.counterNote) or "", Hub.lastErr and (", last error: " .. Hub.lastErr) or "", Hub.hlWhy())
end
-- Until the hit call is learned, send a real click now and then: the game then fires its own hit call, the hook learns it,
-- and the click stops by itself. (Needs the farm to be standing at the target, which every farm already does.)
function Hub.hlBootstrap(targetPart)
    local now = os.clock()
    if now - (Hub.hlBootAt or 0) < (Hub.hl.remote and 2.5 or 0.8) then return end
    Hub.hlBootAt = now
    Hub.hlBootNote = "learning the hit call: one swing every few seconds until the game fires its own hit"
    pcall(function()
        local ch = getChar()
        local tool = ch and ch:FindFirstChildOfClass("Tool")
        if tool then tool:Activate() end
    end)
    if targetPart and Hub.nativeClick then pcall(Hub.nativeClick, targetPart, "aim") end
end
-- returns true when the relay handled the hit (or deliberately skipped this frame)
function Hub.hlForge(targetHrp)
    local h = Hub.hl
    if not h.remote or not Hub.remoteAlive(h.remote) then
        if not h.warned then
            h.warned = true
            notify("Hit relay", "Learning the game's hit call: one swing every few seconds, or hit once by hand", "warn")
        end
        Hub.hlBootstrap(targetHrp)
        return false
    end
    local now = os.clock()
    -- one timer per target, so a second enemy hit in the same frame is not starved
    h.lastBy = h.lastBy or setmetatable({}, { __mode = "k" })
    if now - (h.lastBy[targetHrp] or 0) < Values.RelayDelay then return true end
    h.lastBy[targetHrp] = now
    local model = targetHrp.Parent
    local hum = model and model:FindFirstChildOfClass("Humanoid")
    local myRoot = getRoot()
    if myRoot then h.farDist = (myRoot.Position - targetHrp.Position).Magnitude end
    if not hum then return Hub.hlForgeParts({ targetHrp }, 1) end
    if not h.token then
        if not h.tokenWarned then
            h.tokenWarned = true
            notify("Hit relay", "Learning the enemy hit token: one swing at the enemy every few seconds, or hit once by hand", "warn")
        end
        Hub.hlBootstrap(targetHrp)
        return false
    end
    if hum then
        if h.watch == hum then
            if hum.Health < h.hp - 0.01 then
                h.ok, h.okAt, h.dmgAt = true, now, now
                h.seen = h.key  -- the key that works is the new starting point of any later search
            end
            h.hp = hum.Health
        else
            -- new target: keep the working key, just start judging it on this enemy
            h.watch, h.hp, h.tgtSince, h.dmgAt = hum, hum.Health, now, nil
        end
    end
    -- the key is only doubted when THIS enemy took no damage for 1.5 s (time between two enemies proves nothing)
    if h.ok and hum and hum.Health > 0 and now - math.max(h.tgtSince or now, h.dmgAt or 0, h.lastLearn or 0) > 1.5 then h.ok, h.keyAt = false, now end
    -- hits stopped landing for a while: the game renamed its remote or changed the key, ask it for a fresh call with one swing
    if Hub.relayStalled(now) then Hub.hlBootstrap(targetHrp) end
    if not h.ok and now - h.keyAt > 0.3 then
        -- probe order: the key the game used last, then its neighbours
        local seen = h.seen or 0
        h.tried = h.tried + 1
        local step = math.floor((h.tried + 1) / 2)
        local cand = (h.tried % 2 == 1) and (seen + step) or (seen - step)
        h.key, h.keyAt = cand % 16, now
    end
    h.partCache = h.partCache or setmetatable({}, { __mode = "k" })
    local pc = model and h.partCache[model]
    if not pc or now - pc.at > 1 then
        local list = {}
        if model then
            for _, c in ipairs(model:GetChildren()) do
                if c:IsA("BasePart") then list[#list + 1] = c end
            end
        end
        if #list == 0 then list[1] = targetHrp end
        pc = { at = now, list = list }
        if model then h.partCache[model] = pc end
    end
    local parts = pc.list
    local str = h.strKey == h.key and h.str or Hub.hlEncode(h.key)
    h.str, h.strKey = str, h.key
    h.empty = h.empty or {}
    local remote, counter, token = h.remote, h.counter, h.token
    local cstep = Values.CounterStep
    for _ = 1, Values.RelayHits do
        pcall(remote.FireServer, remote, str, counter, parts[math.random(1, #parts)], h.empty, nil, token)
        if cstep > 0 then counter = counter + cstep end
    end
    if cstep > 0 then h.counter = counter end
    h.hits = h.hits + Values.RelayHits
    return true
end
-- extra enemies next to the target: same proven key, no key search, never touches the learning state
function Hub.hlSend(targetHrp, origin)
    local h = Hub.hl
    if not (h.ok and h.remote and h.token and h.str and Hub.remoteAlive(h.remote)) then return end
    local now = os.clock()
    local c = Hub.multiCache
    if not c or now - c.at > 0.4 then
        c = { at = now, list = {} }
        local folder = workspace:FindFirstChild("Enemies")
        if folder then
            for _, m in ipairs(folder:GetChildren()) do
                local hrp = m:FindFirstChild("HumanoidRootPart")
                local hum = m:FindFirstChildOfClass("Humanoid")
                if hrp and hum and hum.Health > 0 then c.list[#c.list + 1] = { hrp = hrp, hum = hum } end
            end
        end
        Hub.multiCache = c
    end
    local sent = 0
    local per = math.max(1, math.floor(Values.RelayHits / 2))
    for _, e in ipairs(c.list) do
        if sent >= Values.MultiExtra then break end
        if e.hrp ~= targetHrp and e.hrp.Parent and e.hum.Health > 0 and (e.hrp.Position - origin).Magnitude <= Values.MultiRange then
            for _ = 1, per do
                pcall(h.remote.FireServer, h.remote, h.str, h.counter, e.hrp, h.empty or {}, nil, h.token)
            end
            sent = sent + 1
        end
    end
end
-- hits for things without a Humanoid (gift boxes, ropes): current key, no search
function Hub.hlForgeParts(parts, limit)
    local h = Hub.hl
    if not h.remote or not Hub.remoteAlive(h.remote) then Hub.hlBootstrap(parts[1]) return false end
    local now = os.clock()
    -- a gift box has no health bar, but it vanishes when it breaks: if the same box survives 1.2 s of hits, try the next key
    local first = parts[1]
    if h.boxPart ~= first then
        if h.boxPart and not h.boxPart.Parent then h.boxWonAt = now end  -- the previous box broke: this key works
        h.boxPart, h.boxSince = first, now
    elseif first and first.Parent and now - h.boxSince > 1.2 and now - (h.boxWonAt or -99) > 2.5 and now - (h.lastLearn or 0) > 2 then
        local seen = h.seen or 0
        h.boxTried = (h.boxTried or 0) + 1
        local step = math.floor((h.boxTried + 1) / 2)
        h.key = ((h.boxTried % 2 == 1) and (seen + step) or (seen - step)) % 16
        h.boxSince = now
    end
    -- same box for 2.5 s, no break, nothing learned in that time: ask the game for a fresh hit call with one swing
    if now - h.boxSince > 2.5 and now - (h.boxWonAt or -99) > 2.5 and now - (h.lastLearn or 0) > 2.5 then Hub.hlBootstrap(first) end
    local str = Hub.hlEncode(h.key)
    local remote, cstep = h.remote, Values.CounterStep
    for i = 1, math.min(#parts, limit or 6) do
        pcall(remote.FireServer, remote, str, h.counter, parts[i])
        if cstep > 0 then h.counter = h.counter + cstep end
        h.hits = h.hits + 1
    end
    return true
end
-- true only while the relay has PROVEN itself (an enemy lost health or a box broke recently). Until then the farms also
-- use the real click / tool swing that worked before, so a wrong key, stale remote or missing hook can never stop the farm.
function Hub.relayTrusted()
    local h = Hub.hl
    if not (Flags.ForgeHit and h.remote and Hub.remoteAlive(h.remote)) then return false end
    local now = os.clock()
    if (h.ok and h.okAt and now - h.okAt < 4) or (h.boxWonAt and now - h.boxWonAt < 8) then
        h.trustedAt = now
        return true
    end
    return false
end
-- The hands (real click / tool swing) are only a fallback: never while the relay works, and not for 6 s after it last worked
-- (between two enemies or boxes there is no damage to see), so a working relay keeps the hands completely still.
function Hub.handsAllowed()
    if Hub.relayTrusted() then return false end
    local h = Hub.hl
    if h.trustedAt and os.clock() - h.trustedAt < 2 then return false end
    -- the hands (real swing / click) only ever move when the player switches the fallback on
    return Flags.HandsFallback == true
end
-- true when the current target has been hit for a while with no damage and no new learn: only then the game is asked
-- (with one quick swing) for a fresh hit call
function Hub.relayStalled(now)
    local h = Hub.hl
    if not h.watch then return false end
    local last = math.max(h.tgtSince or now, h.dmgAt or 0, h.lastLearn or 0)
    return now - last > 2.5
end
Hub.hlInstall()

local function netAttack(targetHrp)
    if not targetHrp then return end
    if not Hub.netAtk or not Hub.netAtk.Parent or (not Flags.ForgeHit and (not Hub.netHit or not Hub.netHit.Parent)) then
        local net = findRemote(Config.NetPath)
        if not net then return end
        Hub.netAtk = net:FindFirstChild("RE/RegisterAttack")
        Hub.netHit = net:FindFirstChild("RE/RegisterHit")
    end
    if not Hub.netAtk then return end
    -- the game's own swing call, then the hits (relay first: the old RegisterHit remote may no longer exist)
    pcall(Hub.netAtk.FireServer, Hub.netAtk, Config.AttackArg, Config.AttackArg2)
    if Flags.ForgeHit and Hub.hlForge(targetHrp) then return end
    if not Hub.netHit then return end
    local h1, h2, h3, h4 = Config.HitArgs(targetHrp)
    for _ = 1, 3 do
        pcall(function() Hub.netHit:FireServer(h1, h2, h3, h4) end)
    end
end

-- Fighting style tool names, RECALLED and UNVERIFIED. Edit freely, or type the exact name in the Dungeon tab.
Config.CombatStyleNames = { "Combat", "Black Leg", "Electro", "Fishman Karate", "Dragon Claw", "Superhuman", "Death Step", "Sharkman Karate", "Electric Claw", "Dragon Talon", "Godhuman", "Sanguine Art" }

-- Name of the fighting-style tool you own, or nil. A typed name wins; otherwise the first known style found.
function Hub.combatStyleName()
    if Values.CombatStyle ~= "" then return Values.CombatStyle end
    local function scan(c)
        if not c then return nil end
        for _, tool in ipairs(c:GetChildren()) do
            if tool:IsA("Tool") then
                for _, n in ipairs(Config.CombatStyleNames) do
                    if tool.Name:lower() == n:lower() then return tool.Name end
                end
            end
        end
    end
    return scan(getChar()) or scan(LocalPlayer:FindFirstChildOfClass("Backpack"))
end

-- The weapon the farms should hold: the fighting style while the dungeon farm runs with the option on.
function Hub.activeWeapon()
    if (Flags.DungeonFarm and Flags.DungeonCombat) or (Flags.RaidFarm and Flags.RaidCombat) then
        local style = Hub.combatStyleName()
        if style then return style end
    end
    return Values.Weapon
end

-- Native click attack. The game's hit call changed (now ReplicatedStorage.Common["109"] with a rotating string, a number
-- and a token that I cannot compute), so instead of forging it the farm sends a real left click while facing the enemy and
-- the game's own code fires its own, valid hit call.
function Hub.clickPoint(vp)
    local pts = { Vector2.new(vp.X / 2, vp.Y / 2), Vector2.new(vp.X * 0.88, vp.Y * 0.5), Vector2.new(vp.X * 0.12, vp.Y * 0.5), Vector2.new(vp.X * 0.5, vp.Y * 0.1), Vector2.new(vp.X * 0.5, vp.Y * 0.92), Vector2.new(vp.X * 0.9, vp.Y * 0.9) }
    local function inside(obj, p)
        if not obj or not obj.Parent or not obj.Visible then return false end
        local a, z = obj.AbsolutePosition, obj.AbsoluteSize
        return p.X >= a.X - 6 and p.X <= a.X + z.X + 6 and p.Y >= a.Y - 6 and p.Y <= a.Y + z.Y + 6
    end
    for _, p in ipairs(pts) do
        local hit = false
        pcall(function()
            if inside(win, p) or inside(launcher, p) then hit = true end
            for _, f in ipairs(gui:GetChildren()) do
                if f:IsA("GuiObject") and f ~= win and f ~= launcher and inside(f, p) then hit = true break end
            end
        end)
        if not hit then return p.X, p.Y end
    end
    return nil, nil
end

function Hub.nativeClick(targetHrp, gentle)
    local now = os.clock()
    if now - (Hub.lastNativeClick or 0) < math.max(Values.ClickDelay, 0.03) then return end
    Hub.lastNativeClick = now
    local cam = Workspace.CurrentCamera
    if not cam then return end
    -- a real punch only reaches a few studs, so stand next to the enemy (UNCALIBRATED distance) instead of hovering 8 studs up
    if not gentle then pcall(function()
        local root = getRoot()
        -- already close enough: do not teleport (that fought the farm's own hover and caused the glitching)
        if root and targetHrp and (root.Position - targetHrp.Position).Magnitude > Values.NativeDistance + 9 then
            local flat = Vector3.new(root.Position.X - targetHrp.Position.X, 0, root.Position.Z - targetHrp.Position.Z)
            local dir = flat.Magnitude > 0.1 and flat.Unit or Vector3.new(0, 0, 1)
            local pos = targetHrp.Position + dir * Values.NativeDistance + Vector3.new(0, 1, 0)
            root.CFrame = CFrame.lookAt(pos, Vector3.new(targetHrp.Position.X, pos.Y, targetHrp.Position.Z))
            root.AssemblyLinearVelocity = Vector3.zero
        end
    end) end
    if gentle ~= true then pcall(function()
        if targetHrp then
            local to = targetHrp.Position - cam.CFrame.Position
            -- only turn the camera when it really looks elsewhere (no constant camera lock)
            if to.Magnitude > 0.1 and cam.CFrame.LookVector:Dot(to.Unit) < 0.9 then cam.CFrame = CFrame.lookAt(cam.CFrame.Position, targetHrp.Position) end
        end
    end) end
    local vp = cam.ViewportSize
    local x, y = Hub.clickPoint(vp)
    if not x then return end
    local ok = pcall(function()
        local vim = Hub.vim
        if not vim then vim = game:GetService("VirtualInputManager") Hub.vim = vim end
        vim:SendMouseButtonEvent(x, y, 0, true, game, 0)
        vim:SendMouseButtonEvent(x, y, 0, false, game, 0)
    end)
    if not ok and type(mouse1click) == "function" then pcall(mouse1click) end
end

-- The game's CombatController errors on a Tool that was equipped with Humanoid:EquipTool ("LocalEquippedWeaponPointer is not a
-- valid member of Tool"), so no swing reaches the server. Press the hotbar number instead (UNVERIFIED slot order = Backpack order);
-- if the tool is still not in the character after 0.7 s, fall back to EquipTool.
function Hub.gameEquip(hum, tool)
    if not (hum and tool) then return end
    if not Flags.GameEquip then pcall(hum.EquipTool, hum, tool) return end
    local ch = getChar()
    pcall(function()
        local cur = ch and ch:FindFirstChildOfClass("Tool")
        if cur and cur ~= tool then hum:UnequipTools() end
        local bp = LocalPlayer:FindFirstChildOfClass("Backpack")
        local idx, n = nil, 0
        for _, t in ipairs(bp and bp:GetChildren() or {}) do
            if t:IsA("Tool") then
                n = n + 1
                if t == tool then idx = n break end
            end
        end
        local names = { "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine" }
        local code = idx and names[idx] and Enum.KeyCode[names[idx]]
        if code then
            local vim = Hub.vim
            if not vim then vim = game:GetService("VirtualInputManager") Hub.vim = vim end
            vim:SendKeyEvent(true, code, false, game)
            vim:SendKeyEvent(false, code, false, game)
            Hub.equipNote = "pressed hotbar " .. tostring(idx) .. " for " .. tool.Name
        end
    end)
    task.delay(0.7, function()
        local c2 = getChar()
        if c2 and tool.Parent ~= c2 and tool.Parent then
            pcall(hum.EquipTool, hum, tool)
            Hub.equipNote = "hotbar key did not equip " .. tool.Name .. ", used EquipTool"
        end
    end)
end

local function attack(targetHrp)
    local ch = getChar()
    if not ch then return end

    local tool = ch:FindFirstChildOfClass("Tool")
    local nowE = os.clock()
    local checkNow = nowE - (Hub.equipAt or 0) > 0.4 or not tool
    if checkNow then Hub.equipAt = nowE end
    local want = checkNow and Hub.activeWeapon() or (tool and tool.Name) or ""
    if want ~= "" and (not tool or tool.Name ~= want) and nowE - (Hub.equipTry or 0) > 1.5 then
        Hub.equipTry = nowE
        tool = nil
        local hum = getHum()
        local bp = LocalPlayer:FindFirstChildOfClass("Backpack")
        if bp and hum then
            local pick = (want ~= "" and bp:FindFirstChild(want)) or bp:FindFirstChildOfClass("Tool")
            if pick and pick:IsA("Tool") then
                Hub.gameEquip(hum, pick)
                tool = pick
            end
        end
    elseif not tool and nowE - (Hub.equipTry or 0) > 1.5 then
        Hub.equipTry = nowE
        local hum = getHum()
        local bp = LocalPlayer:FindFirstChildOfClass("Backpack")
        local pick = bp and bp:FindFirstChildOfClass("Tool")
        if pick and hum then
            Hub.gameEquip(hum, pick)
            tool = pick
        end
    end

    -- fire every call (farms call this every frame while on target)
    if Flags.NativeClick and targetHrp then
        pcall(Hub.nativeClick, targetHrp)
    elseif Flags.NetAttack and targetHrp then
        local okA, errA = pcall(netAttack, targetHrp)
        if not okA then Hub.lastErr = "attack: " .. tostring(errA) end
        if Flags.MultiHit then pcall(Hub.hlSend, targetHrp, targetHrp.Position) end
        -- relay not proven yet: also click for real (stands next to the enemy), so the farm works like before
        if Flags.ForgeHit and Hub.handsAllowed() then pcall(Hub.nativeClick, targetHrp) end
    end
    -- no swing animation needed once the relay is proven to land hits
    if tool and Hub.handsAllowed() then
        pcall(tool.Activate, tool)
    end
end

-- Quest accept. RECALLED + UNVERIFIED call shape: CommF_:InvokeServer("StartQuest", internalName, index).
local function callAccept(mem, idx)
    if Config.QuestAccept then
        return Config.QuestAccept(mem, idx)
    end
    local remote = findRemote(Config.QuestRemotePath)
    if not remote then error("quest remote not found: " .. table.concat(Config.QuestRemotePath, ".")) end
    if remote.ClassName == "RemoteFunction" then
        return remote:InvokeServer("StartQuest", mem.internal, idx)
    end
    remote:FireServer("StartQuest", mem.internal, idx)
end

local function acceptQuest()
    local mem = Farm.Memory
    if not mem then return false end
    if mem.giverPos then
        if not travel(CFrame.new(mem.giverPos), function() return Flags.LevelFarm end, Values.LevelSpeed) then return false end
    end
    local indices = mem.index and { mem.index } or Config.QuestAcceptIndices
    for _, idx in ipairs(indices) do
        if not (Hub.Running and Flags.LevelFarm) then return false end
        local seq = Farm.QuestSeq
        Farm.AcceptingNow = true
        task.spawn(function()
            local ok, err = pcall(callAccept, mem, idx)
            if not ok then Farm.LastAcceptNote = "call error: " .. tostring(err):sub(1, 80) end
        end)
        local t0 = os.clock()
        while Hub.Running and Flags.LevelFarm and os.clock() - t0 < Values.QuestTimeout and Farm.QuestSeq == seq do
            RunService.Heartbeat:Wait()
        end
        Farm.AcceptingNow = false
        if Farm.QuestSeq ~= seq then
            local q = Farm.Quest
            if q and q.InternalQuestName == mem.internal and q.Info.Name == mem.name then
                mem.index = idx
                Farm.Kills = 0
                Farm.LastAcceptNote = "accepted with index " .. tostring(idx)
                return true
            end
            Farm.LastAcceptNote = "server answered with a different quest at index " .. tostring(idx)
        else
            Farm.LastAcceptNote = "no QuestUpdate within " .. tostring(Values.QuestTimeout) .. "s at index " .. tostring(idx)
        end
    end
    return false
end

-- Cancels the quest you are holding. The call shape is RECALLED and UNVERIFIED (CommF_:InvokeServer("AbandonQuest")), so success
-- is judged by the effect your log showed: the server answers with QuestUpdate(nil). Override with Config.QuestAbandon.
function Hub.abandonQuest(noVerify)
    if Config.QuestAbandon then
        pcall(Config.QuestAbandon)
    else
        local remote = findRemote(Config.QuestRemotePath)
        if not remote then return false end
        task.spawn(function()
            if remote.ClassName == "RemoteFunction" then pcall(remote.InvokeServer, remote, "AbandonQuest")
            else pcall(remote.FireServer, remote, "AbandonQuest") end
        end)
    end
    if noVerify then
        sleep(0.6)
        return true
    end
    local t0 = os.clock()
    while Hub.Running and Flags.LevelFarm and os.clock() - t0 < Values.QuestTimeout do
        if Farm.Quest == nil then return true end
        RunService.Heartbeat:Wait()
    end
    return Farm.Quest == nil
end

local function levelStep()
    local manual = Values.EnemyName ~= ""
    local q = Farm.Quest
    local done = (not manual) and q ~= nil and questDone(q)
    if Values.FarmMethod == "Mob database" and not manual and (q == nil or done) then syncMemoryFromDB() end

    if not manual and (q == nil or done) and not Farm.NoQuest then
        if not Flags.AutoQuest then
            Farm.Status = q and "Quest complete. Accept it again (Auto quest is off)" or "No quest. Accept one or type an enemy name"
            sleep(0.4)
            return
        end
        if not Farm.Memory then
            local lv = playerLevel()
            if not lv then
                Farm.Status = "Level not readable: set your level in this tab, or accept a quest by hand once"
            elseif not dbEntryForLevel(lv, Config.SeaNames[game.PlaceId]) then
                Farm.Status = "No database row for level " .. tostring(lv) .. " in this sea; accept a quest by hand once"
            else
                Farm.Status = "Accept your quest once by hand; Void Hub learns it"
            end
            sleep(0.4)
            return
        end
        if os.clock() < Farm.NextAccept then
            Farm.Status = "Retrying quest soon"
            sleep(0.3)
            return
        end
        Farm.Status = "Taking quest: " .. tostring(Farm.Memory.name)
        if acceptQuest() then
            Farm.AcceptFails = 0
            Farm.AbandonTries = 0
        elseif Flags.CancelWrongQuest and Farm.Quest == nil and (Farm.AbandonTries or 0) < 2 and Hub.Running and Flags.LevelFarm then
            -- the server did not give the quest and the client knows of none: a quest taken before the script loaded is probably still held.
            -- Cancel it (at most twice per run of failures) and try the right one again straight away.
            Farm.AbandonTries = (Farm.AbandonTries or 0) + 1
            Farm.Status = "Quest refused: cancelling the quest you already hold, then retrying"
            Hub.abandonQuest(true)
            Farm.AcceptFails = 0
            Farm.NextAccept = 0
        else
            Farm.AcceptFails = Farm.AcceptFails + (1)
            Farm.NextAccept = os.clock() + 3
            if Farm.AcceptFails >= 2 then
                Farm.NoQuest = true
                notify("Quest not accepted", "The server never confirmed the quest, so Level Farm keeps killing the database enemies without a quest. Capture the real accept call and set Config.QuestAccept.", "bad")
            end
        end
        return
    end

    local name = manual and Values.EnemyName or ((q and not done) and currentTarget(q)) or (Farm.NoQuest and Farm.Memory and (Farm.Memory.fromDB and Farm.Memory.name or next(Farm.Memory.tasks or {}) or Farm.Memory.name)) or nil
    if not name then
        Farm.Status = "No target"
        sleep(0.4)
        return
    end
    Farm.Target = name

    local rootNow = getRoot()
    local pick
    if rootNow then
        local exact = {}
        local cands = (Hub.enemyCandidates and Hub.enemyCandidates(name)) or {}
        -- database mode: stay with the enemies around the database position (the nearest enemy of that name can be on another island)
        local mp = Farm.Memory and Farm.Memory.fromDB and Farm.Memory.name == name and Farm.Memory.mobPos
        if mp then
            local kept = {}
            for _, c in ipairs(cands) do
                if math.sqrt((c.pos.X - mp.X) ^ 2 + (c.pos.Z - mp.Z) ^ 2) <= 400 then kept[#kept + 1] = c end
            end
            cands = kept
        end
        for _, c in ipairs(cands) do
            if c.model.Name == name then table.insert(exact, c) end
        end
        if Hub.pickNearest then
            pick = Hub.pickNearest(exact, rootNow.Position, 1000000000) or Hub.pickNearest(cands, rootNow.Position, 1000000000)
        end
    end
    local enemy = pick and pick.model
    if not enemy then
        local sp = findSpawn(name)
        local at = Farm.Memory and Farm.Memory.mobPos
        if at and rootNow and Farm.Memory.name == name and math.sqrt((rootNow.Position.X - at.X) ^ 2 + (rootNow.Position.Z - at.Z) ^ 2) < 60 then
            -- already at the mob area: wait for the respawn instead of flying back and forth
            Farm.Status = "Waiting for " .. name .. " to respawn"
            sleep(0.1)
            return
        end
        if not sp and Farm.Memory and Farm.Memory.mobPos and Farm.Memory.name == name then
            Farm.Status = "Flying to mob area (database)"
            travel(CFrame.new(Farm.Memory.mobPos + Vector3.new(0, Values.HoverHeight + 4, 0)), function() return Flags.LevelFarm end, Values.LevelSpeed)
            sleep(0.4)
            return
        end
        if not sp then
            Farm.Status = "No '" .. name .. "' enemy or spawn found"
            sleep(0.5)
            return
        end
        Farm.Status = "Flying to " .. sp.Name
        travel(sp.CFrame * CFrame.new(0, Values.HoverHeight + 4, 0), function() return Flags.LevelFarm end, Values.LevelSpeed)
        sleep(0.4)
        return
    end

    Farm.Status = "Farming " .. name
    local t0, nextAtk = os.clock(), 0
    local lastHum
    while Hub.Running and Flags.LevelFarm do
        local hum = enemy:FindFirstChildOfClass("Humanoid")
        local hrp = enemy:FindFirstChild("HumanoidRootPart")
        local root = getRoot()
        lastHum = hum or lastHum
        if not (enemy.Parent and hum and hrp and hum.Health > 0 and root) then break end

        local hoverPos = hrp.Position + Vector3.new(0, Values.HoverHeight, 0)
        local cf = Hub.faceFlat(hoverPos, hrp.Position, hrp.CFrame.LookVector)
        local dist = (root.Position - cf.Position).Magnitude

        if dist > 150 then
            travel(cf, function() return Flags.LevelFarm end, Values.LevelSpeed)
        else
            root.CFrame = cf
            root.AssemblyLinearVelocity = Vector3.zero
            -- ultra-fast: hit every frame while locked on target
            attack(hrp)
        end

        if os.clock() - t0 > 6 and Hub.hitsSince and Hub.hitsSince(t0) == 0 then
            Farm.Status = "Farming " .. name .. " (no hit confirmations from Remotes.Combo)"
        end

        RunService.Heartbeat:Wait()
        if os.clock() - t0 > 60 then break end
    end
    if lastHum and lastHum.Health <= 0 then
        Farm.Kills = Farm.Kills + (1)
        Farm.LastKillAt = os.clock()
    end
end

task.spawn(function()
    while Hub.Running do
        if Flags.LevelFarm then
            local ok, err = pcall(levelStep)
            if not ok then
                Hub.lastErr = "level farm: " .. tostring(err)
                sleep(0.03)
            end
        else
            Farm.Status = "Idle"
        end
        RunService.Heartbeat:Wait()
    end
end)

----------------------------------------------------------------------
-- Teleport + utility actions
----------------------------------------------------------------------
local function pivotPos(inst)
    local ok, p = pcall(function()
        if inst:IsA("Model") then return inst:GetPivot().Position end
        if inst:IsA("BasePart") then return inst.Position end
    end)
    return ok and p or nil
end

local function teleportTo(cf, label)
    if Flags.Teleporting then
        notify("Teleport", "Already travelling. Press Cancel first.", "warn")
        return
    end
    task.spawn(function()
        Flags.Teleporting = true
        local ok = travel(cf, function() return Flags.Teleporting end, Values.TeleportSpeed)
        if ok then Hub.settle(cf, 0.6, function() return Flags.Teleporting end) end
        Flags.Teleporting = false
        notify(ok and "Arrived" or "Teleport cancelled", label, ok and "good" or "warn")
    end)
end

local function npcNames()
    local f = Workspace:FindFirstChild(Config.NpcFolder)
    local t = {}
    if f then
        for _, c in ipairs(f:GetChildren()) do table.insert(t, c.Name) end
    end
    table.sort(t)
    return t
end

local function spawnEnemyNames()
    local f = findPath(Config.SpawnsPath)
    local seen, t = {}, {}
    if f then
        for _, c in ipairs(f:GetChildren()) do
            local n = c.Name:match("^(.-) %[")
            if n and not seen[n] then
                seen[n] = true
                table.insert(t, n)
            end
        end
    end
    table.sort(t)
    return t
end

local function teleportToPlayer(partial)
    partial = (partial or ""):lower()
    if partial == "" then notify("Teleport", "Type part of a player name first", "warn") return end
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and (plr.Name:lower():find(partial, 1, true) or plr.DisplayName:lower():find(partial, 1, true)) then
            local hrp = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                teleportTo(hrp.CFrame * CFrame.new(0, 0, 4), plr.Name)
                return
            end
        end
    end
    notify("Teleport", "No matching player with a character", "warn")
end

local function serverHop()
    local url = ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100"):format(game.PlaceId)
    local bodyText = httpGet(url)
    if not bodyText then notify("Server hop", "HTTP request failed (unsupported or blocked)", "bad") return end
    local ok, data = pcall(HttpService.JSONDecode, HttpService, bodyText)
    if not ok or type(data) ~= "table" or type(data.data) ~= "table" then
        notify("Server hop", "Unexpected response (rate limited?)", "bad")
        return
    end
    local candidates = {}
    for _, s in ipairs(data.data) do
        if s.id ~= game.JobId and s.playing and s.maxPlayers and s.playing < s.maxPlayers - 1 then
            table.insert(candidates, s.id)
        end
    end
    if #candidates == 0 then notify("Server hop", "No suitable server found", "warn") return end
    TeleportService:TeleportToPlaceInstance(game.PlaceId, candidates[math.random(#candidates)], LocalPlayer)
end

local function rejoin()
    if #Players:GetPlayers() <= 1 then
        LocalPlayer:Kick("\nRejoining...")
        task.wait()
        TeleportService:Teleport(game.PlaceId, LocalPlayer)
    else
        TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
    end
end

local function copyText(text, what)
    if type(setclipboard) == "function" and pcall(setclipboard, text) then
        notify("Copied", what, "good")
    else
        print(text)
        notify("No clipboard support", "Printed to the console instead", "warn")
    end
end

----------------------------------------------------------------------
-- v1.1.0 additions: exclusive farms, nearest farm, fruit sniper, bosses,
-- raids, combat helpers and world extras
----------------------------------------------------------------------
local FARM_FLAGS = { "LevelFarm", "NearestFarm", "ChestFarm", "FruitSniper", "RaidFarm", "DungeonFarm", "PvpFarm", "MatFarm", "CandyFarm", "KatFarm" }

-- Only one movement-driving farm may run at a time; turning one on turns the others off.
local function exclusive(flag)
    return function(on)
        if not on then return end
        for _, f in ipairs(FARM_FLAGS) do
            if f ~= flag and Flags[f] and Controls[f] then Controls[f].Set(false) end
        end
    end
end

-- Pure: nearest candidate ({ pos = Vector3 }) to origin within range, plus its distance.
local function pickNearest(cands, origin, range)
    local best, bestD
    for _, c in ipairs(cands) do
        local d = (c.pos - origin).Magnitude
        if d <= range and (not bestD or d < bestD) then best, bestD = c, d end
    end
    return best, bestD
end

-- Pure: store id for a fruit tool name. RECALLED, UNVERIFIED "Name-Name" convention unless Config.FruitIds has it.
local function fruitId(name)
    local known = Config.FruitIds[name]
    if known then return known end
    local base = trim((name:gsub(" Fruit$", "")))
    return base .. "-" .. base
end

-- Pure: boss decision. Health threshold and keywords live in Config.
local function isBossName(name, maxHealth)
    if (tonumber(maxHealth) or 0) >= Config.BossMinHealth then return true end
    local l = name:lower()
    for _, kw in ipairs(Config.BossKeywords) do
        if l:find(kw:lower(), 1, true) then return true end
    end
    return false
end

local function enemyCandidates(nameFilter)
    local folder = Workspace:FindFirstChild(Config.EnemyFolder)
    local out = {}
    if not folder then return out end
    local filter = (nameFilter and nameFilter ~= "") and nameFilter:lower() or nil
    for _, m in ipairs(folder:GetChildren()) do
        if m:IsA("Model") and (not filter or m.Name:lower():find(filter, 1, true)) then
            local hum = m:FindFirstChildOfClass("Humanoid")
            local hrp = m:FindFirstChild("HumanoidRootPart")
            if hum and hrp and hum.Health > 0 then
                table.insert(out, { model = m, pos = hrp.Position })
            end
        end
    end
    return out
end

-- ---- Hit confirmation (Remotes.Combo) -------------------------------------
-- Your logs: Remotes.Combo fires server -> client with one number for every hit that landed (M1, fruit,
-- sword, gun, abilities). The number is treated as the damage dealt; that meaning is INFERRED from the values.
local Combat = { Hits = 0, Total = 0, Last = 0, LastAt = 0, Window = {}, TestResult = "not run" }

do
    local r = findRemote({ "Remotes", "Combo" })
    if r and r.ClassName == "RemoteEvent" then
        track(r.OnClientEvent:Connect(function(n)
            if type(n) ~= "number" then return end
            Combat.Hits = Combat.Hits + (1)
            Combat.Total = Combat.Total + (n)
            Combat.Last = n
            Combat.LastAt = os.clock()
            local w = Combat.Window
            w[#w + 1] = { os.clock(), n }
            if #w > 200 then table.remove(w, 1) end
        end))
    end
end

local function hitsSince(t)
    local n = 0
    for _, h in ipairs(Combat.Window) do
        if h[1] >= t then n = n + (1) end
    end
    return n
end

function Combat.dps()
    local now, sum, first = os.clock(), 0, nil
    for _, h in ipairs(Combat.Window) do
        if now - h[1] <= 5 then
            sum = sum + (h[2])
            first = first or h[1]
        end
    end
    if not first then return 0 end
    return sum / math.max(now - first, 1)
end

-- Fires the remote attack at the nearest loaded enemy and reports whether Remotes.Combo answered.
function Combat.test()
    local root = getRoot()
    if not root then Combat.TestResult = "no character" return end
    local pick = pickNearest(enemyCandidates(""), root.Position, 300)
    if not pick then Combat.TestResult = "no enemy within 300 studs; stand next to one" return end
    local hrp = pick.model:FindFirstChild("HumanoidRootPart")
    local t0 = os.clock()
    for _ = 1, 6 do
        netAttack(hrp)
        sleep(0.15)
    end
    sleep(0.5)
    local n = hitsSince(t0)
    if n > 0 then
        Combat.TestResult = string.format("OK: %d confirmations from 6 shots (last %.1f)", n, Combat.Last)
    else
        Combat.TestResult = "no Combo reply: HitArgs wrong, not equipped, or out of range"
    end
end

Hub.Fish, Hub.FishPress = (function()
-- ---- Fishing ------------------------------------------------------------
-- From your logs (server -> client only): Modules.Net["RE/FishingRemote"] fires (player, "SpawnFishOnBob", fishTable)
-- and (player, "ReplicateBobber", id, "Destroy", id). The CLIENT -> SERVER cast/reel calls were NOT captured, so
-- the automation below only presses the rod with Tool:Activate. That is UNVERIFIED; if it does not cast, capture the
-- outgoing fishing calls with your working spy and tell me.
Config.FishRemotePath = { "Modules", "Net", "RE/FishingRemote" }
Config.RodPatterns = { "rod" }

local Fish = {
    Status = "Idle", Caught = 0, Biggest = 0, Last = "-", Log = {}, BobberOut = false,
    LastBiteAt = 0, LastActionAt = 0, BiteHandled = true,
}

local function fishLog(line)
    table.insert(Fish.Log, 1, line)
    while #Fish.Log > 12 do table.remove(Fish.Log) end
end

do
    local r = findRemote(Config.FishRemotePath)
    if r and r.ClassName == "RemoteEvent" then
        track(r.OnClientEvent:Connect(function(plr, action, a, b)
            if plr ~= LocalPlayer then return end
            if action == "SpawnFishOnBob" and type(a) == "table" then
                local w = tonumber(a.Weight) or 0
                Fish.Caught = Fish.Caught + (1)
                Fish.Biggest = math.max(Fish.Biggest, w)
                Fish.LastBiteAt = os.clock()
                Fish.BiteHandled = false
                Fish.Last = string.format("%s [%s] %.2f kg", tostring(a.Name), tostring(a.RarityName), w)
                fishLog(Fish.Last)
            elseif action == "ReplicateBobber" then
                Fish.BobberOut = (b ~= "Destroy")
            end
        end))
    end
end

local function findRod()
    local function scan(c)
        if not c then return nil end
        for _, t in ipairs(c:GetChildren()) do
            if t:IsA("Tool") and matchesAny(t.Name, Config.RodPatterns) then return t end
        end
    end
    local ch = getChar()
    return scan(ch), scan(LocalPlayer:FindFirstChildOfClass("Backpack"))
end

local function fishPress()
    local equipped, inBag = findRod()
    local rod = equipped
    if not rod and inBag then
        local hum = getHum()
        if hum then hum:EquipTool(inBag) end
        Fish.LastActionAt = os.clock()
        return "equipping " .. inBag.Name
    end
    if not rod then return "no rod found (name must contain 'rod')" end
    pcall(rod.Activate, rod)
    pcall(function() VirtualUser:ClickButton1(Vector2.new(0, 0)) end)
    Fish.LastActionAt = os.clock()
    return "pressed " .. rod.Name
end

task.spawn(function()
    while Hub.Running do
        if Flags.AutoFish then
            local now = os.clock()
            if not Fish.BiteHandled and now - Fish.LastBiteAt >= Values.FishReelDelay then
                Fish.BiteHandled = true
                Fish.Status = "Reeling: " .. fishPress()
            elseif not Fish.BobberOut and now - Fish.LastActionAt >= Values.FishCastDelay then
                Fish.Status = "Casting: " .. fishPress()
            elseif Fish.BobberOut and now - Fish.LastActionAt >= Values.FishTimeout then
                Fish.Status = "Waiting too long, pressing rod: " .. fishPress()
            elseif Fish.BobberOut then
                Fish.Status = "Waiting for a bite"
            end
        else
            Fish.Status = "Idle"
        end
        task.wait(0.25)
    end
end)

return Fish, fishPress
end)()

-- ---- Nearest farm ----------------------------------------------------
local Nearest = { Status = "Idle", Kills = 0, Anchor = nil, Target = "-", InRange = 0 }


local function standCFrame(hrp)
    local target = hrp.Position
    if Values.StandMode == "Behind" then
        local p = target - hrp.CFrame.LookVector * Values.StandDistance + Vector3.new(0, 3, 0)
        return Hub.faceFlat(p, target, hrp.CFrame.LookVector)
    end
    return Hub.faceFlat(target + Vector3.new(0, Values.HoverHeight, 0), target, hrp.CFrame.LookVector)
end

Hub.enemyCandidates, Hub.pickNearest, Hub.standCFrame, Hub.hitsSince = enemyCandidates, pickNearest, standCFrame, hitsSince

local function nearestStep()
    local root = getRoot()
    if not root then sleep(0.5) return end
    Nearest.Anchor = Nearest.Anchor or root.Position
    local cands = enemyCandidates(Values.NearestName)
    Nearest.InRange = 0
    for _, c in ipairs(cands) do
        if (c.pos - Nearest.Anchor).Magnitude <= Values.FarmRange then Nearest.InRange = Nearest.InRange + (1) end
    end
    local pick = pickNearest(cands, Nearest.Anchor, Values.FarmRange)
    if not pick then
        Nearest.Status = string.format("No loaded enemy within %d studs of the start point", math.floor(Values.FarmRange))
        Nearest.Target = "-"
        if (root.Position - Nearest.Anchor).Magnitude > 60 then
            travel(CFrame.new(Nearest.Anchor + Vector3.new(0, Values.HoverHeight, 0)), function() return Flags.NearestFarm end, Values.LevelSpeed)
        end
        sleep(0.5)
        return
    end

    local enemy = pick.model
    Nearest.Target = enemy.Name
    Nearest.Status = "Farming " .. enemy.Name
    local t0, nextAtk, lastHum = os.clock(), 0, nil
    while Hub.Running and Flags.NearestFarm do
        local hum = enemy:FindFirstChildOfClass("Humanoid")
        local hrp = enemy:FindFirstChild("HumanoidRootPart")
        local r = getRoot()
        lastHum = hum or lastHum
        if not (enemy.Parent and hum and hrp and hum.Health > 0 and r) then break end
        if (hrp.Position - Nearest.Anchor).Magnitude > Values.FarmRange + 60 then break end
        local cf = standCFrame(hrp)
        if (r.Position - cf.Position).Magnitude > 150 then
            travel(cf, function() return Flags.NearestFarm end, Values.LevelSpeed)
        else
            r.CFrame = cf
            r.AssemblyLinearVelocity = Vector3.zero
            attack(hrp)
        end
        if os.clock() - t0 > 6 and hitsSince(t0) == 0 then
            Nearest.Status = "Farming " .. enemy.Name .. " (no hit confirmations from Remotes.Combo)"
        end
        RunService.Heartbeat:Wait()
        if os.clock() - t0 > 60 then break end
    end
    if lastHum and lastHum.Health <= 0 then Nearest.Kills = Nearest.Kills + (1) end
end

task.spawn(function()
    while Hub.Running do
        if Flags.NearestFarm then
            local ok, err = pcall(nearestStep)
            if not ok then
                Hub.lastErr = "nearest farm: " .. tostring(err)
                sleep(0.03)
            end
        else
            Nearest.Status = "Idle"
        end
        RunService.Heartbeat:Wait()
    end
end)
-- ---- Raid farm -------------------------------------------------------
local Raid = { Status = "Idle", Target = "-", Kills = 0 }

local function raidEnemyCandidates()
    local folder = Workspace:FindFirstChild(Config.EnemyFolder)
    local out = {}
    if not folder then return out end
    for _, m in ipairs(folder:GetChildren()) do
        if m:IsA("Model") then
            local hum = m:FindFirstChildOfClass("Humanoid")
            local hrp = m:FindFirstChild("HumanoidRootPart")
            if hum and hrp and hum.Health > 0 then
                table.insert(out, { model = m, pos = hrp.Position })
            end
        end
    end
    return out
end

local function raidStep()
    local root = getRoot()
    if not root then sleep(0.4) return end
    local cands = raidEnemyCandidates()
    local pick = pickNearest(cands, root.Position, Values.RaidRange)
    if not pick then
        Raid.Status = "No raid enemy loaded"
        Raid.Target = "-"
        sleep(0.5)
        return
    end

    local enemy = pick.model
    Raid.Target = enemy.Name
    Raid.Status = "Fighting " .. enemy.Name

    local t0, nextAtk, lastHum = os.clock(), 0, nil
    while Hub.Running and Flags.RaidFarm do
        local hum = enemy:FindFirstChildOfClass("Humanoid")
        local hrp = enemy:FindFirstChild("HumanoidRootPart")
        local r = getRoot()
        lastHum = hum or lastHum
        if not (enemy.Parent and hum and hrp and hum.Health > 0 and r) then break end

        local base = hrp.Position + Vector3.new(0, Values.RaidHoverHeight, 0)
        local right = hrp.CFrame.RightVector
        local dodge = math.sin(os.clock() * Values.RaidDodgeSpeed) * Values.RaidDodge
        local hoverPos = base + right * dodge
        if Flags.RaidAvoidLava then
            local push = Hub.hazardPush(Vector3.new(hoverPos.X, hrp.Position.Y, hoverPos.Z), Values.RaidAvoidRadius)
            if push then hoverPos = hoverPos + push end
        end

        local offset = r.Position - hoverPos
        if offset.Magnitude > 180 then
            travel(Hub.faceFlat(hoverPos, hrp.Position, hrp.CFrame.LookVector), function() return Flags.RaidFarm end, Values.LevelSpeed)
        else
            r.CFrame = Hub.faceFlat(hoverPos, hrp.Position, hrp.CFrame.LookVector)
            r.AssemblyLinearVelocity = Vector3.zero
            attack(hrp)
        end
        RunService.Heartbeat:Wait()
        if os.clock() - t0 > 90 then break end
    end
    if lastHum and lastHum.Health <= 0 then
        Raid.Kills = Raid.Kills + (1)
    end
end

task.spawn(function()
    while Hub.Running do
        if Flags.RaidFarm then
            local ok, err = pcall(raidStep)
            if not ok then
                Hub.lastErr = "raid farm: " .. tostring(err)
                sleep(0.03)
            end
        else
            Raid.Status = "Idle"
        end
        RunService.Heartbeat:Wait()
    end
end)

-- ---- Fruit sniper ----------------------------------------------------
local Sniper = {
    Status = "Idle", Collected = 0, Stored = 0, Target = "-", ScanStart = os.clock(), HopAt = 0,
    Skip = setmetatable({}, { __mode = "k" }), LastStore = "-",
}

local function worldFruitCandidates()
    local out = {}
    local now = os.clock()
    for _, inst in ipairs(Workspace:GetChildren()) do
        if (inst:IsA("BasePart") or inst:IsA("Model") or inst:IsA("Tool"))
            and (Sniper.Skip[inst] or 0) < now
            and not Players:GetPlayerFromCharacter(inst)
            and not (inst:IsA("Model") and inst:FindFirstChildOfClass("Humanoid"))
            and matchesAny(inst.Name, Config.FruitNamePatterns) then
            local part = primaryPart(inst)
            if part then table.insert(out, { inst = inst, part = part, pos = part.Position }) end
        end
    end
    return out
end

local function heldFruitTools()
    local out = {}
    local function scan(c)
        if not c then return end
        for _, t in ipairs(c:GetChildren()) do
            if t:IsA("Tool") and t.Name:lower():find("fruit", 1, true) then table.insert(out, t) end
        end
    end
    scan(LocalPlayer:FindFirstChildOfClass("Backpack"))
    scan(getChar())
    return out
end

-- RECALLED, UNVERIFIED: CommF_:InvokeServer("StoreFruit", id). Success is judged by the tool leaving
-- your inventory, not by the call returning. Override with Config.StoreFruitCall(tool, id).
local function storeFruit(tool)
    local id = fruitId(tool.Name)
    for attempt = 1, Config.StoreRetries do
        task.spawn(function()
            if Config.StoreFruitCall then
                pcall(Config.StoreFruitCall, tool, id)
                return
            end
            local remote = findRemote(Config.QuestRemotePath)
            if not remote then return end
            if remote.ClassName == "RemoteFunction" then pcall(remote.InvokeServer, remote, "StoreFruit", id)
            else pcall(remote.FireServer, remote, "StoreFruit", id) end
        end)
        sleep(0.6)
        local bp = LocalPlayer:FindFirstChildOfClass("Backpack")
        if not tool.Parent or (tool.Parent ~= bp and tool.Parent ~= getChar()) then
            Sniper.Stored = Sniper.Stored + (1)
            Sniper.LastStore = tool.Name .. " stored (attempt " .. attempt .. ")"
            return true
        end
    end
    Sniper.LastStore = tool.Name .. " NOT stored; call is unverified, see Config.StoreFruitCall"
    return false
end

local function storeAllHeld()
    for _, t in ipairs(heldFruitTools()) do storeFruit(t) end
end

local function sniperStep()
    local root = getRoot()
    if not root then sleep(0.5) return end
    local pick = pickNearest(worldFruitCandidates(), root.Position, Values.FruitRange)
    if not pick then
        Sniper.Target = "-"
        Sniper.Status = "Scanning for dropped fruit"
        if Flags.FruitAutoHop and os.clock() - Sniper.ScanStart > Values.HopAfter and os.clock() > Sniper.HopAt then
            Sniper.HopAt = os.clock() + 15
            Sniper.Status = "Nothing here, hopping server"
            task.spawn(serverHop)
        end
        sleep(Config.ScanInterval)
        return
    end
    Sniper.ScanStart = os.clock()
    local fruit, part = pick.inst, pick.part
    Sniper.Target = fruit.Name
    Sniper.Status = "Flying to " .. fruit.Name
    local arrived = travel(CFrame.new(part.Position + Vector3.new(0, 3, 0)), function()
        return Flags.FruitSniper and fruit.Parent ~= nil
    end, Values.FruitSpeed)
    if not arrived then
        if fruit.Parent then Sniper.Skip[fruit] = os.clock() + 5 end
        return
    end
    Sniper.Status = "Collecting " .. fruit.Name
    local r = getRoot()
    if r and part.Parent and type(firetouchinterest) == "function" then
        pcall(firetouchinterest, r, part, 0)
        pcall(firetouchinterest, r, part, 1)
    end
    local t0 = os.clock()
    while Hub.Running and Flags.FruitSniper and fruit.Parent and os.clock() - t0 < 1.5 do
        r = getRoot()
        if r and part.Parent then r.CFrame = CFrame.new(part.Position + Vector3.new(0, 1, 0)) end
        RunService.Heartbeat:Wait()
    end
    if not fruit.Parent then
        Sniper.Collected = Sniper.Collected + (1)
        Sniper.Status = "Picked up " .. fruit.Name
        if Flags.FruitAutoStore then
            sleep(0.5)
            storeAllHeld()
        end
    else
        Sniper.Skip[fruit] = os.clock() + 30
        Sniper.Status = fruit.Name .. " did not disappear; skipping it for 30 s"
    end
end

task.spawn(function()
    while Hub.Running do
        if Flags.FruitSniper then
            local ok, err = pcall(sniperStep)
            if not ok then
                warn("[VoidHub] fruit sniper error: " .. tostring(err))
                sleep(1)
            end
        else
            Sniper.Status = "Idle"
            Sniper.ScanStart = os.clock()
        end
        RunService.Heartbeat:Wait()
    end
end)

-- ---- Bosses -----------------------------------------------------------
local function scanBosses()
    local folder = Workspace:FindFirstChild(Config.EnemyFolder)
    local root = getRoot()
    local out = {}
    if not folder or not root then return out end
    for _, m in ipairs(folder:GetChildren()) do
        if m:IsA("Model") then
            local hum = m:FindFirstChildOfClass("Humanoid")
            local hrp = m:FindFirstChild("HumanoidRootPart")
            if hum and hrp and hum.Health > 0 and isBossName(m.Name, hum.MaxHealth) then
                table.insert(out, {
                    model = m, name = m.Name, hp = hum.Health, max = hum.MaxHealth,
                    dist = (hrp.Position - root.Position).Magnitude,
                })
            end
        end
    end
    table.sort(out, function(a, b) return a.dist < b.dist end)
    return out
end

-- ---- Combat helpers ---------------------------------------------------
-- UNVERIFIED: CommF_:InvokeServer("Buso") / ("Ken") recalled from another script. Buso is skipped while the
-- marker child exists on your character (name UNVERIFIED, Config.BusoMarker). Ken has no marker, so it is
-- re-sent on an interval and may toggle; keep it off unless you have confirmed it does not.
local function callComm(...)
    local remote = findRemote(Config.QuestRemotePath)
    if not remote then return end
    if remote.ClassName == "RemoteFunction" then pcall(remote.InvokeServer, remote, ...)
    else pcall(remote.FireServer, remote, ...) end
end

task.spawn(function()
    local lastBuso, lastKen = 0, 0
    while Hub.Running do
        local ch = getChar()
        if ch then
            if Flags.AutoBuso and os.clock() - lastBuso > 6 and not ch:FindFirstChild(Config.BusoMarker) then
                lastBuso = os.clock()
                task.spawn(callComm, "Buso")
            end
            if Flags.AutoKen and os.clock() - lastKen > Values.KenInterval then
                lastKen = os.clock()
                task.spawn(callComm, "Ken")
            end
        end
        if Flags.BringFruit then
            local root = getRoot()
            if root then
                for _, c in ipairs(worldFruitCandidates()) do
                    if (c.pos - root.Position).Magnitude <= Values.BringRange then
                        pcall(function() c.inst:PivotTo(root.CFrame * CFrame.new(0, 0, -4)) end)
                    end
                end
            end
        end
        task.wait(0.5)
    end
end)

-- ---- World extras (light, no Workspace-wide scans) ----------------------
local Extras = { water = nil, fog = nil, perf = nil, white = false }

local function restoreFog()
    if not Extras.fog then return end
    pcall(function()
        Lighting.FogEnd, Lighting.FogStart = Extras.fog.End, Extras.fog.Start
        local atm = Lighting:FindFirstChildOfClass("Atmosphere")
        if atm and Extras.fog.Density then atm.Density = Extras.fog.Density end
    end)
    Extras.fog = nil
end

local function restorePerf()
    if not Extras.perf then return end
    pcall(function()
        settings().Rendering.QualityLevel = Extras.perf.Quality
        Lighting.GlobalShadows = Extras.perf.Shadows
        for inst, was in pairs(Extras.perf.Effects) do
            if inst.Parent then inst.Enabled = was end
        end
    end)
    Extras.perf = nil
end

local function applyPerf()
    if Extras.perf then return end
    local rec = { Effects = {} }
    pcall(function()
        rec.Quality = settings().Rendering.QualityLevel
        rec.Shadows = Lighting.GlobalShadows
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
        Lighting.GlobalShadows = false
        for _, e in ipairs(Lighting:GetChildren()) do
            if e:IsA("PostEffect") then
                rec.Effects[e] = e.Enabled
                e.Enabled = false
            end
        end
    end)
    Extras.perf = rec
end

local function restoreExtras()
    if Extras.water then Extras.water:Destroy() Extras.water = nil end
    for _, tile in ipairs(Extras.tiles or {}) do tile:Destroy() end
    Extras.tiles = nil
    restoreFog()
    restorePerf()
    if Extras.white then
        pcall(function() RunService:Set3dRenderingEnabled(true) end)
        Extras.white = false
    end
end

track(RunService.Heartbeat:Connect(function()
  local okX, errX = pcall(function()
    -- Walk on ice: a solid ice plate under your feet whenever you are over water, plus fading ice tiles behind you.
    -- Client side only: other players do not see it. Water is found by raycast (Water material or a part named water),
    -- or assumed at Config.SeaLevelY when nothing queryable is below you near sea level.
    if Flags.WalkOnWater then
        local root = getRoot()
        if root then
            local params = RaycastParams.new()
            params.IgnoreWater = false
            params.FilterType = Enum.RaycastFilterType.Exclude
            params.FilterDescendantsInstances = { getChar(), Extras.water }
            local hit = Workspace:Raycast(root.Position + Vector3.new(0, 3, 0), Vector3.new(0, -60, 0), params)
            if not Extras.water then
                Extras.water = create("Part", {
                    Name = randName(), Anchored = true, CanCollide = false, CanQuery = false, CastShadow = false,
                    Material = Enum.Material.Ice, Color = Color3.fromRGB(170, 225, 255), Transparency = 1,
                    Size = Vector3.new(30, 1, 30),
                }, Workspace)
                Extras.tiles = {}
            end
            local waterY
            if hit and (hit.Material == Enum.Material.Water or hit.Instance.Name:lower():find("water", 1, true)) then
                waterY = hit.Position.Y
            elseif root.Position.Y <= Config.SeaLevelY + 12 and (not hit or hit.Position.Y < Config.SeaLevelY - 1) then
                waterY = Config.SeaLevelY
            end
            if waterY then
                -- already swimming just under the surface: lift onto the ice
                if root.Position.Y < waterY + 2.5 and root.Position.Y > waterY - 8 then
                    root.CFrame = root.CFrame + Vector3.new(0, waterY + 3.5 - root.Position.Y, 0)
                    local v = root.AssemblyLinearVelocity
                    root.AssemblyLinearVelocity = Vector3.new(v.X, 0, v.Z)
                end
                Extras.water.CFrame = CFrame.new(root.Position.X, waterY - 0.5, root.Position.Z)
                Extras.water.CanCollide = true
                Extras.water.Transparency = 0.4
                if os.clock() - (Extras.tileAt or 0) > 0.2 then
                    Extras.tileAt = os.clock()
                    local tile = create("Part", {
                        Name = randName(), Anchored = true, CanCollide = false, CanQuery = false, CastShadow = false,
                        Material = Enum.Material.Ice, Color = Color3.fromRGB(190, 235, 255), Transparency = 0.2,
                        Size = Vector3.new(9, 0.3, 9), CFrame = CFrame.new(root.Position.X, waterY - 0.1, root.Position.Z),
                    }, Workspace)
                    table.insert(Extras.tiles, tile)
                    if #Extras.tiles > 40 then
                        local old = table.remove(Extras.tiles, 1)
                        if old then old:Destroy() end
                    end
                    pcall(function() TweenService:Create(tile, TweenInfo.new(2.5), { Transparency = 1 }):Play() end)
                    task.delay(2.6, function() if tile then tile:Destroy() end end)
                end
            else
                Extras.water.CanCollide = false
                Extras.water.Transparency = 1
            end
        end
    elseif Extras.water then
        Extras.water:Destroy()
        Extras.water = nil
        for _, tile in ipairs(Extras.tiles or {}) do tile:Destroy() end
        Extras.tiles = nil
    end

    if Flags.NoFog then
        if not Extras.fog then
            local atm = Lighting:FindFirstChildOfClass("Atmosphere")
            Extras.fog = { End = Lighting.FogEnd, Start = Lighting.FogStart, Density = atm and atm.Density or nil }
        end
        Lighting.FogEnd, Lighting.FogStart = 1000000, 1000000 - 1
        local atm = Lighting:FindFirstChildOfClass("Atmosphere")
        if atm then atm.Density = 0 end
    elseif Extras.fog then
        restoreFog()
    end

    if Flags.PerfMode then applyPerf() elseif Extras.perf then restorePerf() end

    if Flags.WhiteScreen ~= Extras.white then
        Extras.white = Flags.WhiteScreen
        pcall(function() RunService:Set3dRenderingEnabled(not Extras.white) end)
    end
  end)
  if not okX then warn("[VoidHub] extras: " .. tostring(errX)) end
end))

-- When the last farm switches off, stop any leftover motion and stand the character upright again.
do
    local wasFarming = false
    track(RunService.Heartbeat:Connect(function()
        local on = false
        for _, f in ipairs(FARM_FLAGS) do
            if Flags[f] then on = true break end
        end
        if wasFarming and not on then
            local r = getRoot()
            if r then
                r.AssemblyLinearVelocity = Vector3.zero
                r.AssemblyAngularVelocity = Vector3.zero
                local look = r.CFrame.LookVector
                if Vector3.new(look.X, 0, look.Z).Magnitude > 0.05 then
                    r.CFrame = CFrame.lookAt(r.Position, r.Position + Vector3.new(look.X, 0, look.Z))
                end
            end
            local hum = getHum()
            if hum then
                hum.PlatformStand = false
                pcall(hum.ChangeState, hum, Enum.HumanoidStateType.GettingUp)
            end
        end
        wasFarming = on
    end))
end

-- ---- Players roster -----------------------------------------------------
local function readNumberValue(plr, name)
    for _, folderName in ipairs({ "leaderstats", "Data" }) do
        local f = plr:FindFirstChild(folderName)
        local v = f and f:FindFirstChild(name)
        if v and v:IsA("ValueBase") then return v.Value end
    end
    return nil
end

function Hub.statDump(plr, limit)
    local out = {}
    for _, folderName in ipairs({ "leaderstats", "Data" }) do
        local f = plr:FindFirstChild(folderName)
        if f then
            for _, c in ipairs(f:GetChildren()) do
                if #out >= limit then return out end
                if c:IsA("ValueBase") then
                    local v = c.Value
                    if type(v) == "number" then v = fmtNum(v) end
                    table.insert(out, c.Name .. ": " .. tostring(v))
                end
            end
        end
    end
    return out
end

function Hub.heldTool(ch)
    local t = ch and ch:FindFirstChildOfClass("Tool")
    return t and t.Name or "none"
end

local function playerRosterText()
    local root = getRoot()
    local rows = {}
    for _, plr in ipairs(Players:GetPlayers()) do
        local ch = plr.Character
        local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
        local d = (root and hrp) and (root.Position - hrp.Position).Magnitude or math.huge
        local lvl = readNumberValue(plr, "Level")
        table.insert(rows, {
            d = d,
            text = string.format("%s%s (@%s) | Lv %s | %s | %s | team %s | holds %s | age %dd",
                plr == LocalPlayer and "(you) " or "", plr.DisplayName, plr.Name, lvl ~= nil and tostring(lvl) or "?",
                hum and (math.floor(hum.Health) .. "/" .. math.floor(hum.MaxHealth) .. " HP") or "no char",
                d == math.huge and "-" or (math.floor(d) .. "m"),
                plr.Team and plr.Team.Name or "none", Hub.heldTool(ch), plr.AccountAge),
        })
    end
    table.sort(rows, function(a, b) return a.d < b.d end)
    local lines = { string.format("%d / %d players", #rows, Players.MaxPlayers) }
    for i, r in ipairs(rows) do
        if i > 40 then break end
        lines[#lines + 1] = r.text
    end
    return table.concat(lines, "\n")
end

function Hub.pickedPlayer()
    local want = Values.PlayerPick
    if want == "" then return nil end
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr.Name == want then return plr end
    end
    return nil
end

local function islandNames()
    local t = {}
    for _, i in ipairs(Config.Islands) do table.insert(t, i.name) end
    return t
end

local function findIsland(name)
    for _, i in ipairs(Config.Islands) do
        if i.name == name then return i end
    end
end

----------------------------------------------------------------------
-- Tabs
----------------------------------------------------------------------
local tInfo = addTab("Info", "Your account, this server and live status")
local tLevel = addTab("Level", "Quest-aware auto level farming")
local tNear = addTab("Nearest", "Farm the closest enemy inside a chosen range")
local tFish = addTab("Fishing", "Fish log and rod automation")
local tChest = addTab("Chests", "Collect every chest in the world")
local tSniper = addTab("Fruit", "Collect, store and hunt dropped fruit")
local tRaid = addTab("Raids", "Raid Master teleports")
Hub.tDungeon = addTab("Dungeon", "Room farm, cards, shrines")
local tBoss = addTab("Bosses", "Boss radar and teleport")
local tTravel = addTab("Travel", "Island travel")
local tTp = addTab("Teleport", "NPCs, enemy spawns and players")
local tCombat = addTab("Combat", "Attack mode, auto click, Buso and Ken")
local tPlayers = addTab("Players", "Live roster of this server")
local tMove = addTab("Move", "Speed, jump, fly and noclip")
local tVis = addTab("ESP", "ESP and lighting")
local tUtil = addTab("Util", "Anti-AFK, server tools and helpers")
Hub.tCodes = addTab("Codes", "Redeem every active code")
Hub.tStats = addTab("Stats", "Auto-distribute stat points")
Hub.tShop = addTab("Shop", "Buy swords, guns and accessories")
Hub.tChat = addTab("Chat", "Auto chat with full customization")
Hub.tPvp = addTab("PvP", "Fly to players and fight them")
Hub.tMat = addTab("Mats", "Farm enemies that drop a material")
Hub.tCandy = addTab("Candy", "Christmas gift boxes and candy enemies")
Hub.tKat = addTab("Katakuri", "Cake Prince and Dough King helper")
local tSet = addTab("Settings", "Interface, saved settings and exit")

-- ---- Speed meters -----------------------------------------------------
Hub.SpeedRows = {}
function Hub.speedMeter(page, key, lo, hi)
    local set = page:Info("Speed meter")
    page:Note(string.format("Suggested %d to %d st/s. This range is an uncalibrated starting guess, not a measured safe limit: faster can rubber-band, glitch or get you reset. Instant teleport ignores it.", lo, hi))
    table.insert(Hub.SpeedRows, { set = set, key = key, hi = hi })
end

function Hub.refreshSpeedRows()
    local now = math.floor(Hub.Meter.Speed + 0.5)
    for _, r in ipairs(Hub.SpeedRows) do
        local v = Values[r.key] or 0
        local color = v <= r.hi and Theme.Good or (v <= r.hi * 1.6 and Theme.Warn or Theme.Bad)
        local verdict = v <= r.hi and "in range" or (v <= r.hi * 1.6 and "fast" or "too fast")
        r.set(string.format("now %d | set %s | %s", now, tostring(v), verdict), color)
    end
end

-- ---- Info -----------------------------------------------------------
Hub.infoRows = {}
tInfo:Section("Account")
for _, key in ipairs({ "Player", "User ID", "Account age", "Membership", "Team", "Executor" }) do
    Hub.infoRows[key] = tInfo:Info(key)
end
tInfo:Section("Game and server")
for _, key in ipairs({ "Game", "Place ID", "Sea", "Server", "Players", "Ping", "FPS", "API" }) do
    Hub.infoRows[key] = tInfo:Info(key)
end
tInfo:Section("Character")
for _, key in ipairs({ "Health", "Position", "Walk speed", "Quest" }) do
    Hub.infoRows[key] = tInfo:Info(key)
end
tInfo:Section("Account stats (leaderstats / Data folders)")
local setStats = tInfo:Block()

do
    local ok, name = pcall(function() return MarketplaceService:GetProductInfo(game.PlaceId).Name end)
    Farm.GameName = ok and name or "Unknown"
end

local function readValueFolder(folder, lines, limit)
    if not folder then return end
    for _, c in ipairs(folder:GetChildren()) do
        if #lines >= limit then return end
        if c:IsA("ValueBase") then
            local v = c.Value
            if type(v) == "number" then v = fmtNum(v) end
            table.insert(lines, string.format("%s: %s", c.Name, tostring(v)))
        end
    end
end

local function refreshInfo()
    Hub.infoRows["Player"](LocalPlayer.DisplayName .. " (@" .. LocalPlayer.Name .. ")")
    Hub.infoRows["User ID"](LocalPlayer.UserId)
    Hub.infoRows["Account age"](LocalPlayer.AccountAge .. " days")
    local okM, mem = pcall(function() return LocalPlayer.MembershipType.Name end)
    Hub.infoRows["Membership"](okM and mem or "Unknown")
    Hub.infoRows["Team"](LocalPlayer.Team and LocalPlayer.Team.Name or "None")
    local exName = "Unknown"
    if type(identifyexecutor) == "function" then
        local okE, n, v = pcall(identifyexecutor)
        if okE and n then exName = tostring(n) .. (v and (" " .. tostring(v)) or "") end
    end
    Hub.infoRows["Executor"](exName)

    Hub.infoRows["Game"](Farm.GameName or "Unknown")
    Hub.infoRows["Place ID"](game.PlaceId)
    Hub.infoRows["Sea"](Config.SeaNames[game.PlaceId] or "Unknown")
    Hub.infoRows["Server"](game.JobId ~= "" and game.JobId:sub(1, 8) .. "..." or "Studio / none")
    Hub.infoRows["Players"](#Players:GetPlayers() .. " / " .. Players.MaxPlayers)
    local okP, ping = pcall(function() return StatsService.Network.ServerStatsItem["Data Ping"]:GetValue() end)
    Hub.infoRows["Ping"](okP and string.format("%d ms", math.floor(ping)) or "n/a")
    Hub.infoRows["FPS"](string.format("%d", math.floor(Hub.fpsAvg)))

    local hum, root = getHum(), getRoot()
    Hub.infoRows["Health"](hum and string.format("%d / %d", math.floor(hum.Health), math.floor(hum.MaxHealth)) or "n/a")
    Hub.infoRows["Position"](root and string.format("%.0f, %.0f, %.0f", root.Position.X, root.Position.Y, root.Position.Z) or "n/a")
    Hub.infoRows["Walk speed"](hum and string.format("%.0f", hum.WalkSpeed) or "n/a")
    local q = Farm.Quest
    Hub.infoRows["Quest"](q and (tostring(q.Info.Name) .. " [" .. tostring(q.InternalQuestName) .. "]") or "none seen")

    local lines = {}
    readValueFolder(LocalPlayer:FindFirstChild("leaderstats"), lines, 12)
    readValueFolder(LocalPlayer:FindFirstChild("Data"), lines, 30)
    setStats(#lines > 0 and table.concat(lines, "\n") or "No leaderstats or Data values found on your player.")
end

-- ---- Level farm -----------------------------------------------------
tLevel:Section("Automation")
tLevel:Toggle({ text = "Auto level farm", flag = "LevelFarm", desc = "Flies above enemies of your active quest and attacks", onChange = function(on) if on then Farm.NoQuest = false; Farm.AcceptFails = 0 end exclusive("LevelFarm")(on) end })
tLevel:Toggle({ text = "Cancel the old quest when it blocks a new one", flag = "CancelWrongQuest", desc = "Only when the server refuses the new quest and no quest is known to the script: the old quest is cancelled once, then the new one is taken. A quest you are doing is never cancelled" })
tLevel:Toggle({ text = "Auto retake quest", flag = "AutoQuest", desc = "Accepts the quest again when it completes", onChange = function(on) if on then Farm.NoQuest = false; Farm.AcceptFails = 0 end end })
tLevel:Dropdown({ text = "Farm method", key = "FarmMethod", options = function() return { "Learned quest (old)", "Mob database" } end })
tLevel:Slider({ text = "Manual level (only if the game level cannot be read)", key = "PlayerLevel", min = 0, max = 2600, step = 1 })
tLevel:Dropdown({ text = "Weapon", key = "Weapon", options = toolNames })
tLevel:Input({ text = "Enemy name (override)", key = "EnemyName", placeholder = "blank = from quest" })
tLevel:Section("Tuning (uncalibrated)")
tLevel:Slider({ text = "Hover height", key = "HoverHeight", min = 2, max = 30, step = 1, suffix = " studs" })
tLevel:Slider({ text = "Travel speed", key = "LevelSpeed", min = 30, max = 600, step = 10, suffix = " st/s" })
Hub.speedMeter(tLevel, "LevelSpeed", 100, 180)
tLevel:Slider({ text = "Attack delay", key = "AttackDelay", min = 0.03, max = 1, step = 0.01, suffix = " s" })
tLevel:Slider({ text = "Quest answer timeout", key = "QuestTimeout", min = 2, max = 10, step = 1, suffix = " s" })
tLevel:Section("Status")
Hub.lvRows = {}
for _, key in ipairs({ "State", "Quest", "Reward", "Target", "Progress", "Learned quest", "Accept result" }) do
    Hub.lvRows[key] = tLevel:Info(key)
end
tLevel:Button({
    text = "Forget learned quest",
    callback = function()
        Farm.Memory = nil
        Farm.AcceptFails = 0
        notify("Level farm", "Learned quest cleared. Accept a quest by hand to teach it again.", "warn")
    end,
})
tLevel:Note("How auto-quest works: accept your quest by hand once, next to the quest giver. Void Hub records the quest and where you stood, then flies back and re-accepts it after each completion. The accept call is a recalled guess and is verified against the server's QuestUpdate reply; if the server never confirms, auto quest switches itself off.")

local function refreshLevel()
    local q = Farm.Quest
    local mem = Farm.Memory
    Hub.lvRows["State"](Farm.Status)
    Hub.lvRows["Quest"](q and (tostring(q.Info.Name) .. " [" .. tostring(q.InternalQuestName) .. "]") or "none")
    if q and type(q.Info.Reward) == "table" then
        Hub.lvRows["Reward"](string.format("%s EXP, %s Beli", fmtNum(q.Info.Reward.Exp), fmtNum(q.Info.Reward.Beli)))
    else
        Hub.lvRows["Reward"]("-")
    end
    Hub.lvRows["Target"](Farm.Target)
    if q then
        local parts = {}
        for name, need in pairs(q.Info.Task) do
            local have = type(q.Progress) == "table" and (tonumber(q.Progress[name]) or 0) or 0
            table.insert(parts, string.format("%s %d/%s", tostring(name), math.floor(have), tostring(need)))
        end
        Hub.lvRows["Progress"](table.concat(parts, ", ") .. string.format("  (kills %d)", math.floor(Farm.Kills)))
    else
        Hub.lvRows["Progress"]("-")
    end
    Hub.lvRows["Learned quest"](mem and (tostring(mem.name) .. (mem.index and (" #" .. mem.index) or " (index unknown)")) or "not learned")
    Hub.lvRows["Accept result"](Farm.LastAcceptNote)
end

do
local Fish, fishPress = Hub.Fish, Hub.FishPress
-- ---- Fishing tab ----------------------------------------------------
tFish:Section("Automation (unverified)")
tFish:Toggle({ text = "Auto fish", flag = "AutoFish", desc = "Presses the rod: cast, then reel after a bite event" })
tFish:Slider({ text = "Cast delay", key = "FishCastDelay", min = 0.5, max = 10, step = 0.1, suffix = " s" })
tFish:Slider({ text = "Reel delay after bite", key = "FishReelDelay", min = 0, max = 5, step = 0.1, suffix = " s" })
tFish:Slider({ text = "Re-press if nothing happens", key = "FishTimeout", min = 10, max = 120, step = 5, suffix = " s" })
tFish:Button({ text = "Press rod once", callback = function() notify("Fishing", fishPress(), "good") end })
tFish:Section("Status")
local fiRows = {}
for _, key in ipairs({ "State", "Fish events", "Last fish", "Biggest (kg)" }) do fiRows[key] = tFish:Info(key) end
tFish:Section("Recent fish")
local setFishLog = tFish:Block()
tFish:Note("The fish log is real: it reads RE/FishingRemote events addressed to you. The automation is a guess, because your logs never showed the outgoing cast and reel calls. 'Fish events' counts SpawnFishOnBob messages, which may be bites rather than catches.")

Hub.refreshFish = function()
    fiRows["State"](Fish.Status)
    fiRows["Fish events"](Fish.Caught)
    fiRows["Last fish"](Fish.Last)
    fiRows["Biggest (kg)"](string.format("%.2f", Fish.Biggest))
    setFishLog(#Fish.Log > 0 and table.concat(Fish.Log, "\n") or "No fish events yet.")
end

end

-- ---- Chest farm -----------------------------------------------------
tChest:Section("Automation")
tChest:Toggle({ text = "Auto chest farm", flag = "ChestFarm", desc = "Visits the nearest chest, then the next one", onChange = exclusive("ChestFarm") })
tChest:Slider({ text = "Scan radius", key = "ChestRange", min = 500, max = 50000, step = 500, suffix = " studs" })
tChest:Section("Tuning (uncalibrated)")
tChest:Slider({ text = "Travel speed", key = "ChestSpeed", min = 30, max = 600, step = 10, suffix = " st/s" })
Hub.speedMeter(tChest, "ChestSpeed", 100, 200)
tChest:Slider({ text = "Wait per chest", key = "ChestWait", min = 0.3, max = 6, step = 0.1, suffix = " s" })
tChest:Toggle({ text = "Instant teleport", flag = "InstantTP", desc = "Skips the tween entirely. Fastest and riskiest." })
tChest:Section("Status")
Hub.chRows = {}
for _, key in ipairs({ "State", "Collected", "Chests loaded", "Skipped now" }) do
    Hub.chRows[key] = tChest:Info(key)
end
tChest:Button({
    text = "Reset skipped chests",
    callback = function()
        Farm.ChestSkip = setmetatable({}, { __mode = "k" })
        notify("Chest farm", "Skip list cleared", "good")
    end,
})

local function refreshChest()
    Hub.chRows["State"](Farm.ChestStatus)
    Hub.chRows["Collected"](Farm.ChestsCollected)
    local folder = Workspace:FindFirstChild(Config.ChestFolder)
    Hub.chRows["Chests loaded"](folder and #folder:GetChildren() or "folder not found")
    local n, now = 0, os.clock()
    for _, t in pairs(Farm.ChestSkip) do
        if t > now then n = n + (1) end
    end
    Hub.chRows["Skipped now"](n)
end

-- ---- Teleport -------------------------------------------------------
tTp:Section("Destinations")
tTp:Dropdown({ text = "NPC", key = "NpcChoice", options = npcNames })
tTp:Button({
    text = "Teleport to NPC",
    callback = function()
        local f = Workspace:FindFirstChild(Config.NpcFolder)
        local npc = f and Values.NpcChoice ~= "" and f:FindFirstChild(Values.NpcChoice)
        local pos = npc and pivotPos(npc)
        if pos then teleportTo(CFrame.new(pos + Vector3.new(0, 3, 4)), Values.NpcChoice)
        else notify("Teleport", "Pick an NPC first", "warn") end
    end,
})
tTp:Dropdown({ text = "Enemy spawn", key = "SpawnChoice", options = spawnEnemyNames })
tTp:Button({
    text = "Teleport to nearest spawn of that enemy",
    callback = function()
        local sp = Values.SpawnChoice ~= "" and findSpawn(Values.SpawnChoice)
        if sp then teleportTo(sp.CFrame * CFrame.new(0, Values.HoverHeight + 4, 0), sp.Name)
        else notify("Teleport", "Pick an enemy first", "warn") end
    end,
})
tTp:Input({ text = "Player", key = "PlayerName", placeholder = "partial name" })
tTp:Button({ text = "Teleport to player", callback = function() teleportToPlayer(Values.PlayerName) end })
tTp:Section("Control")
tTp:Slider({ text = "Teleport speed", key = "TeleportSpeed", min = 30, max = 600, step = 10, suffix = " st/s" })
Hub.speedMeter(tTp, "TeleportSpeed", 120, 200)
tTp:Toggle({ text = "Instant teleport", flag = "InstantTP", desc = "Skips the tween entirely. Fastest and riskiest." })
tTp:Button({
    text = "Cancel current teleport",
    callback = function()
        Flags.Teleporting = false
    end,
})

-- ---- Nearest farm ---------------------------------------------------
tNear:Section("Automation")
tNear:Toggle({
    text = "Auto farm nearest enemy", flag = "NearestFarm", desc = "Range is measured from where you switched it on",
    onChange = function(on)
        if on then
            local r = getRoot()
            Nearest.Anchor = r and r.Position or nil
            exclusive("NearestFarm")(true)
        else
            Nearest.Anchor = nil
        end
    end,
})
tNear:Slider({ text = "Range", key = "FarmRange", min = 50, max = 20000, step = 50, suffix = " studs" })
tNear:Input({ text = "Enemy name filter", key = "NearestName", placeholder = "blank = any enemy" })
tNear:Dropdown({ text = "Weapon", key = "Weapon", options = toolNames })
tNear:Dropdown({ text = "Stand position", key = "StandMode", options = function() return { "Above", "Behind" } end })
tNear:Slider({ text = "Hover height (Above)", key = "HoverHeight", min = 2, max = 30, step = 1, suffix = " studs" })
tNear:Slider({ text = "Distance (Behind)", key = "StandDistance", min = 2, max = 20, step = 1, suffix = " studs" })
tNear:Slider({ text = "Travel speed", key = "LevelSpeed", min = 30, max = 600, step = 10, suffix = " st/s" })
Hub.speedMeter(tNear, "LevelSpeed", 100, 180)
tNear:Slider({ text = "Attack delay", key = "AttackDelay", min = 0.03, max = 1, step = 0.01, suffix = " s" })
tNear:Button({
    text = "Re-center range on my position",
    callback = function()
        local r = getRoot()
        if r then Nearest.Anchor = r.Position notify("Nearest farm", "Range centre moved here", "good") end
    end,
})
tNear:Section("Status")
Hub.neRows = {}
for _, key in ipairs({ "State", "Target", "Enemies in range", "Kills" }) do Hub.neRows[key] = tNear:Info(key) end
tNear:Note("Only enemies currently streamed into Workspace.Enemies can be seen, so a huge range just means 'everything loaded near you'.")

local function refreshNearest()
    Hub.neRows["State"](Nearest.Status)
    Hub.neRows["Target"](Nearest.Target)
    Hub.neRows["Enemies in range"](Nearest.InRange)
    Hub.neRows["Kills"](Nearest.Kills)
end

-- ---- Fruit sniper ---------------------------------------------------
tSniper:Section("Automation")
tSniper:Toggle({ text = "Fruit sniper", flag = "FruitSniper", desc = "Flies to the nearest dropped fruit and touches it", onChange = exclusive("FruitSniper") })
tSniper:Toggle({ text = "Auto store fruit", flag = "FruitAutoStore", desc = "StoreFruit call is unverified; success is checked by inventory" })
tSniper:Toggle({ text = "Auto server hop when none found", flag = "FruitAutoHop", desc = "Re-run the script after a hop unless your executor autoexecutes" })
tSniper:Toggle({ text = "Bring fruit to me", flag = "BringFruit", desc = "Moves nearby fruit to you; may be client-side only" })
tSniper:Slider({ text = "Travel speed", key = "FruitSpeed", min = 30, max = 600, step = 10, suffix = " st/s" })
Hub.speedMeter(tSniper, "FruitSpeed", 120, 200)
tSniper:Slider({ text = "Scan range", key = "FruitRange", min = 200, max = 50000, step = 100, suffix = " studs" })
tSniper:Slider({ text = "Hop after nothing for", key = "HopAfter", min = 3, max = 60, step = 1, suffix = " s" })
tSniper:Slider({ text = "Bring range", key = "BringRange", min = 50, max = 2000, step = 10, suffix = " studs" })
tSniper:Button({ text = "Store held fruit now", callback = function() task.spawn(storeAllHeld) end })
tSniper:Button({ text = "Server hop now", callback = function() task.spawn(serverHop) end })
tSniper:Section("Status")
Hub.snRows = {}
for _, key in ipairs({ "State", "Target", "Collected", "Stored", "Last store" }) do Hub.snRows[key] = tSniper:Info(key) end
tSniper:Note("Fruit detection is a heuristic (Workspace children whose name contains 'fruit'); where dropped fruit really lives is not confirmed yet.")

local function refreshSniper()
    Hub.snRows["State"](Sniper.Status)
    Hub.snRows["Target"](Sniper.Target)
    Hub.snRows["Collected"](Sniper.Collected)
    Hub.snRows["Stored"](Sniper.Stored)
    Hub.snRows["Last store"](Sniper.LastStore)
end

-- ---- Raids ----------------------------------------------------------
tRaid:Section("Raid Master")
tRaid:Dropdown({ text = "Sea", key = "RaidSea", options = function() return { "Sea 1", "Sea 2", "Sea 3" } end })
tRaid:Button({
    text = "Teleport to Raid Master",
    callback = function()
        for _, r in ipairs(Config.RaidMasters) do
            if r.sea == Values.RaidSea then teleportTo(CFrame.new(r.pos + Vector3.new(0, 5, 0)), r.name) return end
        end
        notify("Raids", "No pad for that sea", "warn")
    end,
})
tRaid:Slider({ text = "Teleport speed", key = "TeleportSpeed", min = 30, max = 600, step = 10, suffix = " st/s" })
Hub.speedMeter(tRaid, "TeleportSpeed", 120, 200)

tRaid:Section("Raid farm")
tRaid:Toggle({
    text = "Auto raid farm",
    flag = "RaidFarm",
    desc = "Hard-lock hover + side dodge on nearest loaded enemy",
    onChange = exclusive("RaidFarm"),
})
tRaid:Slider({ text = "Hover height", key = "RaidHoverHeight", min = 2, max = 45, step = 1, suffix = " studs" })
tRaid:Slider({ text = "Dodge width", key = "RaidDodge", min = 0, max = 20, step = 1, suffix = " studs" })
tRaid:Slider({ text = "Dodge speed", key = "RaidDodgeSpeed", min = 0.5, max = 6, step = 0.1 })
tRaid:Slider({ text = "Attack delay", key = "AttackDelay", min = 0.03, max = 1, step = 0.01, suffix = " s" })
tRaid:Dropdown({ text = "Weapon", key = "Weapon", options = toolNames })
tRaid:Toggle({ text = "Auto equip combat style", flag = "RaidCombat", desc = "On by default: holds your fighting style during the raid farm" })
tRaid:Toggle({ text = "Avoid lava", flag = "RaidAvoidLava", desc = "Moves the hover point away from lava parts near the enemy" })
tRaid:Slider({ text = "Lava avoid radius", key = "RaidAvoidRadius", min = 6, max = 50, step = 1, suffix = " studs" })
tRaid:Slider({ text = "Raid search radius", key = "RaidRange", min = 500, max = 50000, step = 500, suffix = " studs" })

tRaid:Section("Status")
Hub.raidRows = {}
for _, key in ipairs({ "State", "Target", "Kills" }) do
    Hub.raidRows[key] = tRaid:Info(key)
end
tRaid:Note("Higher hover + side weave. Same attack path as level farm. Only streamed enemies in Workspace.Enemies.")

local function refreshRaid()
    Hub.raidRows["State"](Raid.Status)
    Hub.raidRows["Target"](Raid.Target)
    Hub.raidRows["Kills"](Raid.Kills)
end
-- ---- Bosses ---------------------------------------------------------
tBoss:Section("Radar")
local setBoss = tBoss:Block()
tBoss:Dropdown({
    text = "Boss", key = "BossChoice",
    options = function()
        local t = {}
        for _, b in ipairs(scanBosses()) do table.insert(t, b.name) end
        return t
    end,
})
tBoss:Button({
    text = "Teleport to chosen boss",
    callback = function()
        for _, b in ipairs(scanBosses()) do
            if b.name == Values.BossChoice then
                local hrp = b.model:FindFirstChild("HumanoidRootPart")
                if hrp then teleportTo(hrp.CFrame * CFrame.new(0, Values.HoverHeight + 4, 0), b.name) return end
            end
        end
        notify("Bosses", "Pick a boss that is currently loaded", "warn")
    end,
})
tBoss:Button({
    text = "Teleport to nearest boss",
    callback = function()
        local b = scanBosses()[1]
        local hrp = b and b.model:FindFirstChild("HumanoidRootPart")
        if hrp then teleportTo(hrp.CFrame * CFrame.new(0, Values.HoverHeight + 4, 0), b.name)
        else notify("Bosses", "No boss loaded near you", "warn") end
    end,
})
tBoss:Note("Looks only inside Workspace.Enemies for models with 50,000+ max health or a known boss name. Bosses far away are not streamed in.")

local function refreshBosses()
    local list = scanBosses()
    if #list == 0 then setBoss("No boss loaded near you.") return end
    local lines = {}
    for i, b in ipairs(list) do
        if i > 15 then break end
        lines[i] = string.format("%s | %s / %s HP | %dm", b.name, fmtNum(b.hp), fmtNum(b.max), math.floor(b.dist))
    end
    setBoss(table.concat(lines, "\n"))
end

-- ---- Travel ---------------------------------------------------------
tTravel:Section("Islands")
tTravel:Dropdown({ text = "Island", key = "IslandChoice", options = islandNames })
tTravel:Button({
    text = "Travel to island",
    callback = function()
        local i = findIsland(Values.IslandChoice)
        if i then teleportTo(CFrame.new(i.pos + Vector3.new(0, 5, 0)), i.name) else notify("Travel", "Pick an island first", "warn") end
    end,
})
tTravel:Slider({ text = "Travel speed", key = "TeleportSpeed", min = 30, max = 600, step = 10, suffix = " st/s" })
Hub.speedMeter(tTravel, "TeleportSpeed", 120, 200)
tTravel:Toggle({ text = "Instant teleport", flag = "InstantTP", desc = "Skips the tween entirely. Fastest and riskiest." })
tTravel:Button({ text = "Cancel travel", callback = function() Flags.Teleporting = false end })
tTravel:Note("Island coordinates come from another script, not your logs, and mix all three seas. Islands that do not exist in your sea will drop you in empty space.")

-- ---- Combat ---------------------------------------------------------
tCombat:Section("Attacking")
tCombat:Slider({ text = "Bring range", key = "BringEnemyRange", min = 50, max = 1500, step = 10, suffix = " studs" })
tCombat:Slider({ text = "Bring depth under me", key = "BringDown", min = 2, max = 30, step = 1, suffix = " studs" })
tCombat:Button({
    text = "Bring enemies near now",
    callback = function()
        local n = Hub.bringEnemies()
        notify("Bring enemies", n .. " enemies moved to you", n > 0 and "good" or "warn")
    end,
})
tCombat:Input({ text = "Hit token (4th RegisterHit argument)", key = "HitToken", placeholder = "from Simple Spy; not saved between sessions" })
tCombat:Toggle({ text = "Hit relay (remote hits, no click)", flag = "ForgeHit", desc = "Learns the game's hit call from one manual punch, then sends hits by remote on any body part. Needs Net attack on", onChange = function(on) if on then Hub.hlInstall() end end })
Hub.hlRow = tCombat:Info("Hit relay status")
Hub.hlRow(Hub.hlStatus())
tCombat:Button({ text = "Refresh hit relay status", callback = function() Hub.hlRow(Hub.hlStatus()) end })
tCombat:Slider({ text = "Relay delay between hit bursts", key = "RelayDelay", min = 0.01, max = 0.3, step = 0.01, suffix = " s" })
tCombat:Slider({ text = "Relay hits per burst", key = "RelayHits", min = 1, max = 20, step = 1 })
tCombat:Toggle({ text = "Allow hand swing fallback", flag = "HandsFallback", desc = "Off (default) = no continuous swinging; Void Hub only swings once every few seconds while it learns the hit call. On = also swing for real whenever hits do not land" })
tCombat:Toggle({ text = "Hit nearby enemies too", flag = "MultiHit", desc = "Level, Nearest, Raid: also sends hits to the closest extra enemies using the proven hit call" })
tCombat:Slider({ text = "Extra enemies per frame", key = "MultiExtra", min = 1, max = 5, step = 1 })
tCombat:Slider({ text = "Extra enemy range", key = "MultiRange", min = 5, max = 60, step = 1, suffix = " studs" })
tCombat:Toggle({ text = "Equip like the game (hotbar key)", flag = "GameEquip", desc = "The game's combat code rejects tools equipped by a script. On = press the hotbar number to equip the weapon, like a player" })
tCombat:Slider({ text = "Counter step per hit (experimental, 0 = off)", key = "CounterStep", min = 0, max = 10, step = 1 })
tCombat:Toggle({ text = "Native click attack (fallback, moves camera)", flag = "NativeClick", desc = "Farms face the enemy and send a real click, so the game fires its own valid hit call. Replaces Net attack while on" })
tCombat:Slider({ text = "Native click distance", key = "NativeDistance", min = 1, max = 8, step = 0.5, suffix = " studs" })
tCombat:Toggle({ text = "Net attack (RegisterAttack + RegisterHit)", flag = "NetAttack", desc = "Your remote call, used by every farm; arguments are in Config.HitArgs" })
tCombat:Toggle({ text = "Auto click (equipped tool)", flag = "AutoClick" })
tCombat:Slider({ text = "Click delay", key = "ClickDelay", min = 0.03, max = 2, step = 0.01, suffix = " s" })
do
tCombat:Section("Hit confirmation (Remotes.Combo)")
local cbRows = {}
for _, key in ipairs({ "Hits confirmed", "Last hit", "Total damage", "Damage per second", "Remote attack test" }) do cbRows[key] = tCombat:Info(key) end
tCombat:Button({ text = "Test remote attack on nearest enemy", callback = function() task.spawn(Combat.test) end })
Hub.refreshCombat = function()
    cbRows["Hits confirmed"](Combat.Hits)
    cbRows["Last hit"](string.format("%.1f", Combat.Last))
    cbRows["Total damage"](fmtNum(Combat.Total))
    cbRows["Damage per second"](fmtNum(Combat.dps()))
    cbRows["Remote attack test"](Combat.TestResult)
end
end
tCombat:Section("Haki (unverified calls)")
tCombat:Toggle({ text = "Auto Buso", flag = "AutoBuso", desc = "Skipped while the Buso marker exists on your character" })
tCombat:Toggle({ text = "Auto Ken", flag = "AutoKen", desc = "No marker known; resends on an interval and may toggle it off" })
tCombat:Slider({ text = "Ken interval", key = "KenInterval", min = 5, max = 60, step = 1, suffix = " s" })

-- ---- Players --------------------------------------------------------
tPlayers:Section("Roster, nearest first")
local setRoster = tPlayers:Block()
tPlayers:Section("Inspect a player")
tPlayers:Dropdown({
    text = "Player", key = "PlayerPick",
    options = function()
        local t = {}
        for _, plr in ipairs(Players:GetPlayers()) do table.insert(t, plr.Name) end
        table.sort(t)
        return t
    end,
})
Hub.plRows = {}
for _, key in ipairs({ "Name", "User ID", "Account age", "Membership", "Team", "Level", "Health", "Distance", "Position", "Holding", "Walk speed" }) do
    Hub.plRows[key] = tPlayers:Info(key)
end
Hub.setPlayerStats = tPlayers:Block()
tPlayers:Button({ text = "Teleport to this player", callback = function() teleportToPlayer(Values.PlayerPick) end })
tPlayers:Button({
    text = "Copy user ID",
    callback = function()
        local plr = Hub.pickedPlayer()
        if plr then copyText(tostring(plr.UserId), "User ID") else notify("Players", "Pick a player first", "warn") end
    end,
})
local function refreshPlayers()
    setRoster(playerRosterText())
    local rows, plr = Hub.plRows, Hub.pickedPlayer()
    if not plr then
        for _, k in ipairs({ "Name", "User ID", "Account age", "Membership", "Team", "Level", "Health", "Distance", "Position", "Holding", "Walk speed" }) do rows[k]("-") end
        Hub.setPlayerStats("Pick a player above.")
        return
    end
    local ch = plr.Character
    local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
    local hum = ch and ch:FindFirstChildOfClass("Humanoid")
    local root = getRoot()
    local okM, mem = pcall(function() return plr.MembershipType.Name end)
    rows["Name"](plr.DisplayName .. " (@" .. plr.Name .. ")")
    rows["User ID"](plr.UserId)
    rows["Account age"](plr.AccountAge .. " days")
    rows["Membership"](okM and mem or "Unknown")
    rows["Team"](plr.Team and plr.Team.Name or "none")
    local lvl = readNumberValue(plr, "Level")
    rows["Level"](lvl ~= nil and tostring(lvl) or "not visible")
    rows["Health"](hum and string.format("%d / %d", math.floor(hum.Health), math.floor(hum.MaxHealth)) or "no character")
    rows["Distance"]((root and hrp) and (math.floor((root.Position - hrp.Position).Magnitude) .. " studs") or "-")
    rows["Position"](hrp and string.format("%.0f, %.0f, %.0f", hrp.Position.X, hrp.Position.Y, hrp.Position.Z) or "-")
    rows["Holding"](Hub.heldTool(ch))
    rows["Walk speed"](hum and string.format("%.0f", hum.WalkSpeed) or "-")
    local sd = Hub.statDump(plr, 30)
    Hub.setPlayerStats(#sd > 0 and table.concat(sd, "\n") or "No leaderstats or Data values visible for this player.")
end

-- ---- Movement -------------------------------------------------------
tMove:Section("Speed and jump")
tMove:Toggle({
    text = "Walk speed", flag = "Speed",
    onChange = function(on)
        local hum = getHum()
        if on then
            if hum then Orig.Speed = hum.WalkSpeed end
        elseif hum then
            hum.WalkSpeed = Orig.Speed
        end
    end,
})
tMove:Slider({ text = "Speed value", key = "Speed", min = 1, max = 500, step = 1 })
Hub.speedMeter(tMove, "Speed", 16, 80)
tMove:Toggle({
    text = "Jump power", flag = "Jump",
    onChange = function(on)
        local hum = getHum()
        if on then
            if hum then Orig.Jump = hum.JumpPower end
        elseif hum then
            hum.JumpPower = Orig.Jump
        end
    end,
})
tMove:Slider({ text = "Jump value", key = "Jump", min = 1, max = 500, step = 1 })
tMove:Toggle({ text = "Infinite jump", flag = "InfJump" })
tMove:Section("Flight and collision")
tMove:Toggle({ text = "Noclip", flag = "Noclip" })
tMove:Toggle({ text = "Fly", flag = "Fly", desc = "Press F or use this switch. Flies where the camera looks" })
tMove:Toggle({ text = "Fly: only move while W/A/S/D held", flag = "FlyControlled", desc = "Space up, Left Ctrl down; off = always glide forward" })
tMove:Slider({ text = "Fly speed", key = "FlySpeed", min = 5, max = 500, step = 5 })
Hub.speedMeter(tMove, "FlySpeed", 20, 120)

-- ---- Visuals --------------------------------------------------------
tVis:Section("ESP")
tVis:Toggle({ text = "Player ESP", flag = "PlayerESP" })
tVis:Toggle({ text = "Enemy ESP", flag = "EnemyESP", desc = "Reads Workspace.Enemies (only nearby enemies are loaded)" })
tVis:Toggle({ text = "Chest ESP", flag = "ChestESP", desc = "Reads Workspace.ChestModels, colored by chest type" })
tVis:Toggle({ text = "Fruit ESP", flag = "FruitESP", desc = "Heuristic: Workspace children with 'fruit' in the name (unverified)" })
tVis:Slider({ text = "Max ESP distance", key = "ESPDistance", min = 200, max = 20000, step = 100, suffix = " studs" })
tVis:Section("World")
tVis:Toggle({ text = "Fullbright", flag = "Fullbright" })

-- ---- Utility --------------------------------------------------------
tUtil:Section("Automation")
tUtil:Toggle({ text = "Anti-AFK", flag = "AntiAFK" })
tUtil:Section("World")
tUtil:Toggle({ text = "Walk on ice (water turns to ice)", flag = "WalkOnWater", desc = "Solid ice under your feet over water, fading ice trail. Client side only" })
tUtil:Button({
    text = "Water check (what is under me)",
    callback = function()
        local root = getRoot()
        if not root then notify("Water check", "No character", "warn") return end
        local params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Exclude
        params.FilterDescendantsInstances = { getChar(), Extras.water }
        local hit = Workspace:Raycast(root.Position + Vector3.new(0, 3, 0), Vector3.new(0, -200, 0), params)
        if hit then
            notify("Under you", string.format("%s | %s | y %.1f", hit.Instance:GetFullName():sub(-60), hit.Material.Name, hit.Position.Y), "good")
        else
            notify("Under you", string.format("nothing queryable below; your y is %.1f", root.Position.Y), "warn")
        end
    end,
})
tUtil:Toggle({ text = "Remove fog", flag = "NoFog" })
tUtil:Toggle({ text = "White screen (3D rendering off)", flag = "WhiteScreen", desc = "Saves GPU while AFK farming" })
tUtil:Toggle({ text = "Performance mode", flag = "PerfMode", desc = "Lowest quality, no shadows, post effects off (restored when off)" })
tUtil:Section("Server")
tUtil:Button({ text = "Server hop", callback = function() task.spawn(serverHop) end })
tUtil:Button({ text = "Rejoin server", callback = rejoin })
tUtil:Section("Copy")
tUtil:Button({
    text = "Copy my position",
    callback = function()
        local root = getRoot()
        if not root then notify("Position", "No character", "warn") return end
        local p = root.Position
        copyText(string.format("Vector3.new(%.2f, %.2f, %.2f)", p.X, p.Y, p.Z), "Position")
    end,
})
tUtil:Button({ text = "Copy server job ID", callback = function() copyText(game.JobId, "Job ID") end })

-- ---- Dungeon ------------------------------------------------------------------
-- NOTHING here was captured from your game. What is gated and why:
--   * entering a dungeon: the enter call is unknown, so Auto-enter stays off until you set Config.DungeonEnter.
--   * Simulation Hub position: unknown, set Config.SimulationHubPos to teleport there.
--   * shrines / vents: found by name pattern only (Config.ShrinePatterns), UNVERIFIED.
--   * buff cards: found by reading visible text in your PlayerGui and clicking the button around it, UNVERIFIED.
Config.DungeonEnter = nil          -- function(difficulty) that enters; difficulty is "Normal", "Hard" or "Challenge"
Config.SimulationHubPos = nil      -- Vector3 of the Simulation Hub / turnstiles
Config.DungeonEnergyNames = { "DungeonEnergy", "Dungeon Energy" } -- ValueBase names looked up in Data / leaderstats
Config.ShrinePatterns = { "shrine", "vent" }
Config.DungeonRooms = { Normal = 15, Hard = 20, Challenge = 100 } -- from your description

-- Pure: true when a whole word of 'name' equals one of 'words' (an optional trailing "s" is allowed).
-- "Shrine2", "Vent_3" and "Vents" match "vent"; "Event", "Adventure" and "Ventilation" do not.
function Hub.nameHasWord(name, words)
    for token in tostring(name):lower():gmatch("%a+") do
        for _, w in ipairs(words) do
            if token == w or token == w .. "s" then return true end
        end
    end
    return false
end

-- Pure: split "a, b, c" into lower-case keywords, order kept (earlier = higher priority).
function Hub.parsePriority(str)
    local out = {}
    for part in tostring(str):gmatch("[^,]+") do
        local k = trim(part):lower()
        if k ~= "" then out[#out + 1] = k end
    end
    return out
end

-- Pure: index of the text matching the earliest keyword, plus that keyword's rank.
function Hub.pickCard(texts, priority)
    local best, bestRank
    for i, t in ipairs(texts) do
        local l = tostring(t):lower()
        for r, kw in ipairs(priority) do
            if l:find(kw, 1, true) then
                if not bestRank or r < bestRank then best, bestRank = i, r end
                break
            end
        end
    end
    return best, bestRank
end

do (function()
    local D = { Status = "Off", Target = "-", Kills = 0, Cards = 0, LastCard = "-", Gate = "-" }

    local function energyValue()
        for _, folderName in ipairs({ "Data", "leaderstats" }) do
            local f = LocalPlayer:FindFirstChild(folderName)
            if f then
                for _, n in ipairs(Config.DungeonEnergyNames) do
                    local v = f:FindFirstChild(n)
                    if v and v:IsA("ValueBase") and tonumber(v.Value) then return tonumber(v.Value) end
                end
            end
        end
        return nil
    end

    -- Shrine and vent objects: direct children of Enemies and of Workspace only, never a full-tree scan.
    local function shrineTargets()
        local out = {}
        local function scan(parent)
            if not parent then return end
            for _, inst in ipairs(parent:GetChildren()) do
                if (inst:IsA("Model") or inst:IsA("BasePart")) and not Players:GetPlayerFromCharacter(inst) and Hub.nameHasWord(inst.Name, Config.ShrinePatterns) then
                    local part = primaryPart(inst)
                    if part then out[#out + 1] = { inst = inst, part = part, pos = part.Position, isShrine = true } end
                end
            end
        end
        scan(Workspace:FindFirstChild(Config.EnemyFolder))
        scan(Workspace)
        return out
    end

    local function alive(t)
        if not t.inst.Parent then return false end
        local hum = t.inst:IsA("Model") and t.inst:FindFirstChildOfClass("Humanoid")
        return not hum or hum.Health > 0
    end

    local function pickTarget(root)
        local shrines = shrineTargets()
        local s = pickNearest(shrines, root.Position, Values.DungeonRange)
        if s then return s end
        local list = {}
        for _, c in ipairs(enemyCandidates("")) do
            list[#list + 1] = { inst = c.model, part = c.model:FindFirstChild("HumanoidRootPart"), pos = c.pos }
        end
        return (pickNearest(list, root.Position, Values.DungeonRange))
    end

    local function dungeonStep()
        local root = getRoot()
        if not root then sleep(0.5) return end
        local t = pickTarget(root)
        if not t or not t.part then
            D.Target = "-"
            D.Status = "No target in range (waiting for the next room)"
            if Flags.DungeonAutoEnter then
                if not Config.DungeonEnter then
                    D.Gate = "Auto-enter needs Config.DungeonEnter (not captured yet)"
                elseif (energyValue() or 0) >= Values.DungeonMinEnergy and os.clock() - (D.EnterAt or 0) > 20 then
                    D.EnterAt = os.clock()
                    D.Gate = "Entering " .. Values.DungeonDifficulty
                    pcall(Config.DungeonEnter, Values.DungeonDifficulty)
                elseif not energyValue() then
                    D.Gate = "Dungeon energy value not found"
                end
            end
            sleep(0.4)
            return
        end
        D.Target = (t.isShrine and "[shrine/vent] " or "") .. t.inst.Name
        D.Status = "Clearing " .. t.inst.Name
        local t0, nextAtk = os.clock(), 0
        while Hub.Running and Flags.DungeonFarm and alive(t) and os.clock() - t0 < 45 do
            local r = getRoot()
            local part = t.inst:IsA("Model") and t.inst:FindFirstChild("HumanoidRootPart") or t.part
            if not (r and part and part.Parent) then break end
            local hp = part.Position + Vector3.new(0, Values.DungeonHeight, 0)
            if Flags.RaidAvoidLava then
                local push = Hub.hazardPush(part.Position, Values.RaidAvoidRadius)
                if push then hp = hp + push end
            end
            local cf = Hub.faceFlat(hp, part.Position, part.CFrame.LookVector)
            if (r.Position - cf.Position).Magnitude > 150 then
                travel(cf, function() return Flags.DungeonFarm end, Values.LevelSpeed)
            else
                r.CFrame = cf
                r.AssemblyLinearVelocity = Vector3.zero
                attack(part)
            end
            RunService.Heartbeat:Wait()
        end
        if not alive(t) then D.Kills = D.Kills + (1) end
    end

    task.spawn(function()
        while Hub.Running do
            if Flags.DungeonFarm then
                local ok, err = pcall(dungeonStep)
                if not ok then
                    Hub.lastErr = "dungeon: " .. tostring(err)
                    sleep(0.03)
                end
            else
                D.Status = "Off"
            end
            RunService.Heartbeat:Wait()
        end
    end)

    -- Keep the fighting style in your hands for the whole dungeon run.
    task.spawn(function()
        while Hub.Running do
            if (Flags.DungeonFarm and Flags.DungeonCombat) or (Flags.RaidFarm and Flags.RaidCombat) then
                local style = Hub.combatStyleName()
                local ch, hum = getChar(), getHum()
                local held = ch and ch:FindFirstChildOfClass("Tool")
                if style and hum and (not held or held.Name ~= style) then
                    local bp = LocalPlayer:FindFirstChildOfClass("Backpack")
                    local tool = bp and bp:FindFirstChild(style)
                    if tool and tool:IsA("Tool") then pcall(hum.EquipTool, hum, tool) end
                end
            end
            task.wait(0.5)
        end
    end)

    -- Card picker: look for visible text matching your priority list, click the button that contains it.
    local function visible(obj)
        local cur = obj
        while cur and not cur:IsA("PlayerGui") do
            if cur:IsA("GuiObject") and not cur.Visible then return false end
            if cur:IsA("ScreenGui") and not cur.Enabled then return false end
            cur = cur.Parent
        end
        return obj.AbsoluteSize.X > 0
    end

    local function click(btn)
        if type(firesignal) == "function" then
            local a = pcall(firesignal, btn.MouseButton1Click)
            local b = pcall(firesignal, btn.Activated)
            if a or b then return end
        end
        local p, s = btn.AbsolutePosition, btn.AbsoluteSize
        pcall(function() VirtualUser:ClickButton1(Vector2.new(p.X + s.X / 2, p.Y + s.Y / 2 + 36)) end)
    end

    task.spawn(function()
        local lastPick = 0
        while Hub.Running do
            if Flags.DungeonCards and os.clock() - lastPick > 3 then
                local priority = Hub.parsePriority(Values.DungeonCardPriority)
                local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
                if pg and #priority > 0 then
                    local texts, buttons = {}, {}
                    local seen = 0
                    for _, d in ipairs(pg:GetDescendants()) do
                        seen = seen + (1)
                        if seen > 4000 then break end
                        if (d:IsA("TextLabel") or d:IsA("TextButton")) and d.Text ~= "" and visible(d) then
                            local btn = d:IsA("TextButton") and d or d:FindFirstAncestorWhichIsA("GuiButton")
                            if btn and visible(btn) then
                                texts[#texts + 1] = d.Text
                                buttons[#buttons + 1] = btn
                            end
                        end
                    end
                    local idx = Hub.pickCard(texts, priority)
                    if idx then
                        lastPick = os.clock()
                        click(buttons[idx])
                        D.Cards = D.Cards + (1)
                        D.LastCard = texts[idx]:sub(1, 50)
                    end
                end
            end
            task.wait(0.5)
        end
    end)

    local t = Hub.tDungeon
    t:Section("Automation")
    t:Toggle({ text = "Dungeon room farm", flag = "DungeonFarm", desc = "Hovers above the nearest enemy; shrines and vents first", onChange = exclusive("DungeonFarm") })
    t:Toggle({ text = "Auto pick buff cards", flag = "DungeonCards", desc = "Clicks the visible card that matches your priority list" })
    t:Toggle({ text = "Always equip combat style", flag = "DungeonCombat", desc = "On by default: holds your fighting style while the room farm runs" })
    t:Input({ text = "Style name (blank = auto detect)", key = "CombatStyle", placeholder = "e.g. Godhuman" })
    t:Toggle({ text = "Auto enter dungeon", flag = "DungeonAutoEnter", desc = "Needs Config.DungeonEnter; stays gated until set" })
    t:Dropdown({ text = "Difficulty", key = "DungeonDifficulty", options = function() return { "Normal", "Hard", "Challenge" } end })
    t:Input({ text = "Card priority (best first)", key = "DungeonCardPriority", placeholder = "lifesteal, hyper, +500, cooldown" })
    t:Slider({ text = "Hover height above enemy", key = "DungeonHeight", min = 3, max = 40, step = 1, suffix = " studs" })
    t:Slider({ text = "Target range", key = "DungeonRange", min = 50, max = 3000, step = 50, suffix = " studs" })
    t:Slider({ text = "Minimum dungeon energy to enter", key = "DungeonMinEnergy", min = 1, max = 50, step = 1 })
    t:Slider({ text = "Travel speed", key = "LevelSpeed", min = 30, max = 600, step = 10, suffix = " st/s" })
    Hub.speedMeter(t, "LevelSpeed", 100, 180)
    t:Button({
        text = "Teleport to Simulation Hub",
        callback = function()
            if Config.SimulationHubPos then teleportTo(CFrame.new(Config.SimulationHubPos + Vector3.new(0, 5, 0)), "Simulation Hub")
            else notify("Dungeon", "Config.SimulationHubPos is not set yet", "warn") end
        end,
    })
    t:Section("Status")
    local rows = {}
    for _, key in ipairs({ "State", "Target", "Enemies cleared", "Cards picked", "Last card", "Dungeon energy", "Gate", "Combat style" }) do rows[key] = t:Info(key) end
    t:Note("Rooms: Normal 15, Hard 20, Challenge 100. Boss rooms 5, 10, 15 and 20 are handled only by the shrine/vent priority and the hover height; nothing here reacts to specific boss attacks. Shrine/vent names, the card UI and the enter call are unverified, see the comment above this block.")
    Hub.refreshDungeon = function()
        local e = energyValue()
        local rooms = Config.DungeonRooms[Values.DungeonDifficulty]
        rows["State"](D.Status .. (rooms and (" | " .. Values.DungeonDifficulty .. ": " .. rooms .. " rooms") or ""))
        rows["Target"](D.Target)
        rows["Enemies cleared"](D.Kills)
        rows["Cards picked"](D.Cards)
        rows["Last card"](D.LastCard)
        rows["Dungeon energy"](e and tostring(e) or "not found")
        rows["Gate"](D.Gate)
        rows["Combat style"](Hub.combatStyleName() or "none found (type the name)")
    end
end)() end

-- ---- Chat spammer --------------------------------------------------------------
-- Uses the two real Roblox chat paths: TextChatService channels (SendAsync) or the legacy
-- DefaultChatSystemChatEvents.SayMessageRequest. Which one this game uses is detected at send time.

-- Pure: split "a | b | c" into trimmed, non-empty messages.
function Hub.parseMessages(str)
    local out = {}
    for part in tostring(str):gmatch("[^|]+") do
        local m = trim(part)
        if m ~= "" then out[#out + 1] = m end
    end
    return out
end

-- Pure: prefix + message + suffix, optional anti-duplicate tag, capped at Roblox's 200 character limit.
-- 'rand' is a function(a, b) returning an integer, so this can be tested without randomness.
function Hub.decorateChat(msg, prefix, suffix, tagMode, rand)
    local text = (prefix ~= "" and (prefix .. " ") or "") .. msg .. (suffix ~= "" and (" " .. suffix) or "")
    if tagMode == "Number" then
        text = text .. " [" .. rand(1000, 9999) .. "]"
    elseif tagMode == "Letters" then
        local t = {}
        for i = 1, 4 do t[i] = string.char(rand(97, 122)) end
        text = text .. " [" .. table.concat(t) .. "]"
    end
    return text:sub(1, 200)
end

do (function()
    local C = { Sent = 0, Index = 0, Last = "-", Method = "-", Error = "-", Next = "-" }
    local rng = Random.new()

    local function sendRaw(text)
        local TCS = svc("TextChatService")
        local useNew = false
        pcall(function() useNew = TCS.ChatVersion == Enum.ChatVersion.TextChatService end)
        if useNew then
            local channels = TCS:FindFirstChild("TextChannels")
            local ch = channels and channels:FindFirstChild(Values.ChatChannel == "Team" and "RBXTeam" or "RBXGeneral")
            if not ch then return false, "TextChannels." .. (Values.ChatChannel == "Team" and "RBXTeam" or "RBXGeneral") .. " not found" end
            C.Method = "TextChatService"
            local ok, err = pcall(function() ch:SendAsync(text) end)
            return ok, ok and nil or tostring(err)
        end
        local events = ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")
        local say = events and events:FindFirstChild("SayMessageRequest")
        if not say then return false, "no chat remote found (SayMessageRequest)" end
        C.Method = "legacy chat"
        local ok, err = pcall(function() say:FireServer(text, Values.ChatChannel == "Team" and "Team" or "All") end)
        return ok, ok and nil or tostring(err)
    end

    local function nextText()
        local list = Hub.parseMessages(Values.ChatMessages)
        if #list == 0 then return nil end
        local idx
        if Values.ChatOrder == "Random" then idx = rng:NextInteger(1, #list)
        else
            C.Index = C.Index % #list + 1
            idx = C.Index
        end
        return Hub.decorateChat(list[idx], Values.ChatPrefix, Values.ChatSuffix, Values.ChatTag, function(a, b) return rng:NextInteger(a, b) end)
    end

    local function sendOne()
        local text = nextText()
        if not text then C.Error = "no messages: type some separated by |" return false end
        local ok, err = sendRaw(text)
        if ok then
            C.Sent = C.Sent + (1)
            C.Last = text
            C.Error = "-"
        else
            C.Error = err or "send failed"
        end
        return ok
    end

    task.spawn(function()
        while Hub.Running do
            if Flags.ChatSpam then
                local limit = math.floor(Values.ChatMax)
                if limit > 0 and C.Sent >= limit then
                    Flags.ChatSpam = false
                    if Controls.ChatSpam then Controls.ChatSpam.Set(false, true) end
                    notify("Chat spammer", "Reached " .. limit .. " messages, stopped", "good")
                else
                    for _ = 1, math.floor(Values.ChatBurst) do
                        if not (Flags.ChatSpam and Hub.Running) then break end
                        if not sendOne() then
                            -- a hard failure (no channel, no remote) will not fix itself: stop instead of spinning
                            Flags.ChatSpam = false
                            if Controls.ChatSpam then Controls.ChatSpam.Set(false, true) end
                            notify("Chat spammer stopped", C.Error, "bad")
                            break
                        end
                        sleep(0.35)
                    end
                    local wait = Values.ChatDelay + rng:NextNumber(0, Values.ChatJitter)
                    local t0 = os.clock()
                    while Flags.ChatSpam and Hub.Running and os.clock() - t0 < wait do
                        C.Next = string.format("%.1f s", wait - (os.clock() - t0))
                        task.wait(0.1)
                    end
                end
            else
                C.Next = "-"
                task.wait(0.2)
            end
        end
    end)

    local t = Hub.tChat
    t:Section("Messages")
    t:Input({ text = "Messages (separate with |)", key = "ChatMessages", placeholder = "hello | join my server | gg" })
    t:Input({ text = "Prefix", key = "ChatPrefix", placeholder = "optional text before every message" })
    t:Input({ text = "Suffix", key = "ChatSuffix", placeholder = "optional text after every message" })
    t:Dropdown({ text = "Order", key = "ChatOrder", options = function() return { "In order", "Random" } end })
    t:Dropdown({ text = "Anti-duplicate tag", key = "ChatTag", options = function() return { "None", "Number", "Letters" } end })
    t:Dropdown({ text = "Channel", key = "ChatChannel", options = function() return { "All", "Team" } end })
    t:Section("Timing")
    t:Slider({ text = "Delay between rounds", key = "ChatDelay", min = 1, max = 60, step = 0.5, suffix = " s" })
    t:Slider({ text = "Random extra delay", key = "ChatJitter", min = 0, max = 20, step = 0.5, suffix = " s" })
    t:Slider({ text = "Messages per round", key = "ChatBurst", min = 1, max = 5, step = 1 })
    t:Slider({ text = "Stop after (0 = never)", key = "ChatMax", min = 0, max = 500, step = 1 })
    t:Section("Control")
    t:Toggle({ text = "Chat spammer", flag = "ChatSpam", desc = "Stops by itself if sending fails" })
    t:Button({ text = "Send one now", callback = function() task.spawn(sendOne) end })
    t:Button({ text = "Reset counter", callback = function() C.Sent = 0 C.Index = 0 end })
    t:Section("Status")
    local rows = {}
    for _, key in ipairs({ "Sent", "Last message", "Next round in", "Method", "Last error" }) do rows[key] = t:Info(key) end
    t:Note("Short delays and repeated text get filtered or muted by the game's own chat limits; the tag option makes every line unique. Sending is checked only by the call not erroring, not by the message showing up.")
    Hub.refreshChat = function()
        rows["Sent"](C.Sent)
        rows["Last message"](C.Last)
        rows["Next round in"](C.Next)
        rows["Method"](C.Method)
        rows["Last error"](C.Error)
    end
end)() end

-- ---- PvP combat -----------------------------------------------------------------
-- Flies to another player and attacks them with the same remote-attack call the farms use
-- (RegisterHit with the target's HumanoidRootPart, the shape you gave for NPCs). Whether the server accepts
-- that call against players is UNVERIFIED; the Combo hit counter on the Combat tab shows if hits land.
-- Invisibility is client side only: it hides YOUR character on YOUR screen, other players still see you.
do (function()
    local P = { Status = "Off", Target = "-", TargetHp = "-", Kills = 0, Orig = setmetatable({}, { __mode = "k" }) }

    local function ignoredName(plr, list)
        local n, d = plr.Name:lower(), plr.DisplayName:lower()
        for _, k in ipairs(list) do
            if n == k or d == k then return true end
        end
        return false
    end

    local function candidates()
        local ignore = Hub.parsePriority(Values.PvpIgnore)
        local out = {}
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and not ignoredName(plr, ignore) then
                local ch = plr.Character
                local hum = ch and ch:FindFirstChildOfClass("Humanoid")
                local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
                local sameTeam = Flags.PvpSkipTeam and plr.Team ~= nil and plr.Team == LocalPlayer.Team
                if hum and hrp and hum.Health > 0 and not sameTeam and not ch:FindFirstChildOfClass("ForceField") then
                    out[#out + 1] = { plr = plr, hum = hum, hrp = hrp, pos = hrp.Position }
                end
            end
        end
        return out
    end

    local function choose(root)
        local list = candidates()
        if Values.PvpMode == "Selected player" then
            for _, c in ipairs(list) do
                if c.plr.Name == Values.PvpPick then return c end
            end
            return nil
        end
        if Values.PvpMode == "Lowest health" then
            local best
            for _, c in ipairs(list) do
                if (c.pos - root.Position).Magnitude <= Values.PvpRange and (not best or c.hum.Health < best.hum.Health) then best = c end
            end
            return best
        end
        return (pickNearest(list, root.Position, Values.PvpRange))
    end

    local function stand(hrp)
        if Values.PvpStand == "Behind" then
            local p = hrp.Position - hrp.CFrame.LookVector * Values.PvpDistance + Vector3.new(0, 1.5, 0)
            return Hub.faceFlat(p, hrp.Position, hrp.CFrame.LookVector)
        end
        return Hub.faceFlat(hrp.Position + Vector3.new(0, Values.PvpHeight, 0), hrp.Position, hrp.CFrame.LookVector)
    end

    local function pvpStep()
        local root = getRoot()
        if not root then sleep(0.5) return end
        local c = choose(root)
        if not c then
            P.Target, P.TargetHp = "-", "-"
            P.Status = Values.PvpMode == "Selected player" and "Selected player not available" or "No valid player in range"
            sleep(0.5)
            return
        end
        P.Target = c.plr.DisplayName .. " (@" .. c.plr.Name .. ")"
        P.Status = "Attacking"
        local t0, nextAtk = os.clock(), 0
        while Hub.Running and Flags.PvpFarm and os.clock() - t0 < 25 do
            local ch = c.plr.Character
            local hum = ch and ch:FindFirstChildOfClass("Humanoid")
            local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
            local r = getRoot()
            if not (r and hum and hrp and hum.Health > 0) or ch:FindFirstChildOfClass("ForceField") then break end
            P.TargetHp = string.format("%d / %d", math.floor(hum.Health), math.floor(hum.MaxHealth))
            local cf = stand(hrp)
            if (r.Position - cf.Position).Magnitude > 150 then
                travel(cf, function() return Flags.PvpFarm end, Values.LevelSpeed)
            else
                r.CFrame = cf
                r.AssemblyLinearVelocity = Vector3.zero
            end
            if os.clock() >= nextAtk then
                attack(hrp)
                nextAtk = os.clock() + math.max(Values.AttackDelay, 0.02)
            end
            RunService.Heartbeat:Wait()
        end
        local ch = c.plr.Character
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then P.Kills = P.Kills + (1) end
    end

    task.spawn(function()
        while Hub.Running do
            if Flags.PvpFarm then
                local ok, err = pcall(pvpStep)
                if not ok then
                    warn("[VoidHub] pvp error: " .. tostring(err))
                    sleep(1)
                end
            else
                P.Status = "Off"
            end
            RunService.Heartbeat:Wait()
        end
    end)

    local t = Hub.tPvp
    t:Section("Automation")
    t:Toggle({ text = "Hunt players", flag = "PvpFarm", desc = "Flies to the chosen player and attacks until they die", onChange = exclusive("PvpFarm") })
    t:Dropdown({ text = "Target", key = "PvpMode", options = function() return { "Nearest", "Lowest health", "Selected player" } end })
    t:Dropdown({
        text = "Selected player", key = "PvpPick",
        options = function()
            local o = {}
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer then table.insert(o, plr.Name) end
            end
            table.sort(o)
            return o
        end,
    })
    t:Toggle({ text = "Skip my own team", flag = "PvpSkipTeam" })
    t:Input({ text = "Never attack (names, comma separated)", key = "PvpIgnore", placeholder = "friend1, friend2" })
    t:Dropdown({ text = "Stand position", key = "PvpStand", options = function() return { "Above", "Behind" } end })
    t:Slider({ text = "Height above target", key = "PvpHeight", min = 2, max = 25, step = 1, suffix = " studs" })
    t:Slider({ text = "Distance behind target", key = "PvpDistance", min = 2, max = 15, step = 1, suffix = " studs" })
    t:Slider({ text = "Search range", key = "PvpRange", min = 50, max = 5000, step = 50, suffix = " studs" })
    t:Slider({ text = "Travel speed", key = "LevelSpeed", min = 30, max = 600, step = 10, suffix = " st/s" })
    Hub.speedMeter(t, "LevelSpeed", 100, 180)
    t:Slider({ text = "Attack delay", key = "AttackDelay", min = 0.03, max = 1, step = 0.01, suffix = " s" })
    t:Section("Status")
    local rows = {}
    for _, key in ipairs({ "State", "Target", "Target health", "Kills", "Hits confirmed" }) do rows[key] = t:Info(key) end
    t:Note("Switch it off and it stops at once and stands you upright. Hits are only confirmed if the Hits confirmed row climbs; if it stays at 0 the remote attack is not accepted against players. Players with a force field, on your team (option) or on the ignore list are skipped.")
    Hub.refreshPvp = function()
        rows["State"](P.Status)
        rows["Target"](P.Target)
        rows["Target health"](P.TargetHp)
        rows["Kills"](P.Kills)
        rows["Hits confirmed"](Combat.Hits)
    end
end)() end

-- ---- Materials farm and bring-enemies (v1.4) ------------------------------------
-- Which enemy drops which material is RECALLED from memory, not read from your game. The farm only needs the
-- enemy NAMES to match the models in Workspace.Enemies (spawns are looked up in _WorldOrigin/EnemySpawns, which your
-- own dump confirmed). Edit this table, or type enemy names into the custom box on the Materials tab.
Config.MaterialSources = {
    ["Magma Ore"] = { "Military Soldier", "Military Spy", "Magma Admiral" },
    ["Angel Wings"] = { "God's Guard", "Shanda" },
    ["Radioactive Material"] = { "Factory Staff" },
    ["Vampire Fang"] = { "Vampire" },
    ["Demonic Wisp"] = { "Demonic Soul" },
    ["Bones"] = { "Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy" },
    ["Conjured Cocoa"] = { "Cocoa Warrior", "Chocolate Bar Battler" },
    ["Dragon Scale"] = { "Dragon Crew Warrior", "Dragon Crew Archer", "Hydra Enforcer", "Venomous Assailant" },
    ["Gunpowder"] = { "Pistol Billionaire" },
    ["Fish Tail"] = { "Fishman Warrior", "Fishman Commando" },
    ["Ectoplasm"] = { "Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer" },
    ["Leather and Scrap Metal"] = { "Pirate", "Brute" },
}
Config.HazardNames = { "lava", "magma" }

-- Horizontal push (plus a little height) that moves a hover point away from lava near 'center', or nil.
-- One spatial query, cached for 0.25 s, so it is safe to call every frame.
function Hub.hazardPush(center, radius)
    local now = os.clock()
    local c = Hub.HazardCache
    if c and now - c.at < 0.25 and (c.center - center).Magnitude < 4 then return c.push end
    local params = OverlapParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    local skip = {}
    if getChar() then skip[#skip + 1] = getChar() end
    local enemies = Workspace:FindFirstChild(Config.EnemyFolder)
    if enemies then skip[#skip + 1] = enemies end
    params.FilterDescendantsInstances = skip
    params.MaxParts = 80
    local push, n = Vector3.zero, 0
    local ok, parts = pcall(function() return Workspace:GetPartBoundsInRadius(center, radius, params) end)
    if ok then
        for _, p in ipairs(parts) do
            local hot = p.Material == Enum.Material.CrackedLava or Hub.nameHasWord(p.Name, Config.HazardNames)
                or (p.Parent and Hub.nameHasWord(p.Parent.Name, Config.HazardNames))
            if hot then
                local d = Vector3.new(center.X - p.Position.X, 0, center.Z - p.Position.Z)
                push = push + ((d.Magnitude < 0.1) and Vector3.new(1, 0, 0) or d.Unit)
                n = n + (1)
            end
        end
    end
    local result
    if n > 0 then
        local h = Vector3.new(push.X, 0, push.Z)
        h = (h.Magnitude < 0.1) and Vector3.new(1, 0, 0) or h.Unit
        result = h * radius * 0.8 + Vector3.new(0, 6, 0)
    end
    Hub.HazardCache = { at = now, center = center, push = result }
    return result
end

do (function()
    local M = { Status = "Off", Target = "-", Kills = 0 }

    local function sourceSet()
        local set, any = {}, false
        local custom = Hub.parsePriority(Values.MatCustom)
        local names = {}
        if #custom > 0 then names = custom
        else
            for _, n in ipairs(Config.MaterialSources[Values.MatChoice] or {}) do names[#names + 1] = n:lower() end
        end
        for _, n in ipairs(names) do set[n] = true any = true end
        return set, any, names
    end

    local function matStep()
        local root = getRoot()
        if not root then sleep(0.5) return end
        local set, any, names = sourceSet()
        if not any then M.Status = "Pick a material or type enemy names" sleep(0.5) return end
        local list = {}
        for _, c in ipairs(enemyCandidates("")) do
            if set[c.model.Name:lower()] then list[#list + 1] = c end
        end
        local pick = pickNearest(list, root.Position, Values.MatRange)
        if not pick then
            -- nothing loaded: fly to the nearest enemy spawn of any source enemy so it streams in
            local best, bestD
            for _, n in ipairs(names) do
                local sp
                for _, real in ipairs(spawnEnemyNames()) do
                    if real:lower() == n then sp = findSpawn(real) end
                end
                if sp then
                    local d = (sp.Position - root.Position).Magnitude
                    if not bestD or d < bestD then best, bestD = sp, d end
                end
            end
            if best then
                M.Status = "Flying to " .. best.Name
                travel(best.CFrame * CFrame.new(0, Values.HoverHeight + 4, 0), function() return Flags.MatFarm end, Values.LevelSpeed)
            else
                M.Status = "No source enemy or spawn found in this sea"
            end
            sleep(0.4)
            return
        end
        local enemy = pick.model
        M.Target = enemy.Name
        M.Status = "Farming " .. enemy.Name
        local t0, nextAtk, lastHum = os.clock(), 0, nil
        while Hub.Running and Flags.MatFarm do
            local hum = enemy:FindFirstChildOfClass("Humanoid")
            local hrp = enemy:FindFirstChild("HumanoidRootPart")
            local r = getRoot()
            lastHum = hum or lastHum
            if not (enemy.Parent and hum and hrp and hum.Health > 0 and r) then break end
            local cf = Hub.faceFlat(hrp.Position + Vector3.new(0, Values.HoverHeight, 0), hrp.Position, hrp.CFrame.LookVector)
            if (r.Position - cf.Position).Magnitude > 150 then
                travel(cf, function() return Flags.MatFarm end, Values.LevelSpeed)
            else
                r.CFrame = cf
                r.AssemblyLinearVelocity = Vector3.zero
                attack(hrp)
            end
            RunService.Heartbeat:Wait()
            if os.clock() - t0 > 60 then break end
        end
        if lastHum and lastHum.Health <= 0 then M.Kills = M.Kills + (1) end
    end

    task.spawn(function()
        while Hub.Running do
            if Flags.MatFarm then
                local ok, err = pcall(matStep)
                if not ok then
                    Hub.lastErr = "materials: " .. tostring(err)
                    sleep(0.03)
                end
            else
                M.Status = "Off"
            end
            RunService.Heartbeat:Wait()
        end
    end)

    local t = Hub.tMat
    t:Section("Material")
    t:Dropdown({
        text = "Material", key = "MatChoice",
        options = function()
            local o = {}
            for k in pairs(Config.MaterialSources) do o[#o + 1] = k end
            table.sort(o)
            return o
        end,
    })
    t:Input({ text = "Or custom enemy names (comma separated)", key = "MatCustom", placeholder = "overrides the dropdown" })
    t:Toggle({ text = "Farm material", flag = "MatFarm", desc = "Kills the source enemies, flying to their spawn when none are loaded", onChange = exclusive("MatFarm") })
    t:Dropdown({ text = "Weapon", key = "Weapon", options = toolNames })
    t:Slider({ text = "Search range", key = "MatRange", min = 200, max = 50000, step = 100, suffix = " studs" })
    t:Slider({ text = "Hover height", key = "HoverHeight", min = 2, max = 30, step = 1, suffix = " studs" })
    t:Slider({ text = "Travel speed", key = "LevelSpeed", min = 30, max = 600, step = 10, suffix = " st/s" })
    Hub.speedMeter(t, "LevelSpeed", 100, 180)
    t:Section("Status")
    local rows = {}
    for _, key in ipairs({ "State", "Target", "Kills", "Enemies used" }) do rows[key] = t:Info(key) end
    t:Note("The enemy list per material is recalled, not verified. If 'No source enemy or spawn found' shows, the material comes from other enemies in your sea: type their names in the custom box. Inventory counts are not read.")
    Hub.refreshMat = function()
        local _, _, names = sourceSet()
        rows["State"](M.Status)
        rows["Target"](M.Target)
        rows["Kills"](M.Kills)
        rows["Enemies used"](#names > 0 and table.concat(names, ", ") or "-")
    end
end)() end


-- Christmas candy farm. Candies go straight to the inventory (your report), so there is nothing to pick up.
-- FROM YOUR LOGS: boxes are Workspace.ChristmasGiftBoxes.ChristmasGiftBox.GiftBox.{BoxBody,BoxLid,Ribbon*}, all
-- tagged "M1HitRegistry"; a box is broken with RegisterAttack(0.9, 4) then RegisterHit(boxPart, {}, nil, token).
-- UNVERIFIED: which candy enemies exist (only "Sweet Thief" was seen in your hit log), how many hits a box takes,
-- whether a broken box is destroyed or only hidden (both are handled by a per-box timeout).
do (function()
    local CS = game:GetService("CollectionService")
    local C = { Status = "Off", Target = "-", Boxes = 0, Kills = 0, Skip = setmetatable({}, { __mode = "k" }), WpIdx = 1, Spawned = setmetatable({}, { __mode = "k" }), Body = setmetatable({}, { __mode = "k" }), Parts = setmetatable({}, { __mode = "k" }), Known = { ["present thief"] = true, ["evil elf"] = true }, BoxPos = nil, BoxAt = 0, Learned = 0 }
    Hub.CandyState = C

    local function boxCandidates()
        local out = {}
        local folder = Workspace:FindFirstChild("ChristmasGiftBoxes")
        if not folder then return out end
        local now = os.clock()
        for _, m in ipairs(folder:GetChildren()) do
            if (C.Skip[m] or 0) < now then
                local body = C.Body[m]
                if not (body and body.Parent) then
                    body = m:FindFirstChild("BoxBody", true)
                    C.Body[m] = body
                end
                if body and body:IsA("BasePart") then
                    out[#out + 1] = { kind = "box", model = m, part = body, pos = body.Position }
                end
            end
        end
        return out
    end

    -- Enemies that appear in Workspace.Enemies shortly after you hit a box, close to that box, are treated as the
    -- box's spawn. This timing/distance rule is MY ASSUMPTION about how the event spawns them (not read from the game).
    local function watchEnemies()
        local folder = Workspace:FindFirstChild(Config.EnemyFolder)
        while Hub.Running and not folder do
            task.wait(1)
            folder = Workspace:FindFirstChild(Config.EnemyFolder)
        end
        if not folder then return end
        track(folder.ChildAdded:Connect(function(m)
            if not m:IsA("Model") then return end
            task.wait(0.25)
            local hrp = m.Parent and m:FindFirstChild("HumanoidRootPart")
            if hrp and C.BoxPos and os.clock() - C.BoxAt < 12 and (hrp.Position - C.BoxPos).Magnitude < 120 then
                C.Spawned[m] = true
                C.Learned = C.Learned + (1)
            end
        end))
    end
    task.spawn(watchEnemies)

    local function enemyList()
        -- empty name box = every loaded enemy counts
        local set, any = {}, false
        for _, n in ipairs(Hub.parsePriority(Values.CandyEnemyNames)) do set[n] = true any = true end
        local out = {}
        for _, c in ipairs(enemyCandidates("")) do
            local ok
            if Flags.CandyAnyEnemy then ok = (not any) or set[c.model.Name:lower()]
            else ok = C.Spawned[c.model] or C.Known[c.model.Name:lower()] end
            local hum = ok and c.model:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                out[#out + 1] = { kind = "enemy", model = c.model, pos = c.pos }
            end
        end
        return out
    end

    -- tagged parts of one box, cached and refreshed once a second or when a part was removed
    local function hitParts(model)
        local c = C.Parts[model]
        local stale = not c or os.clock() - c.at > 1
        if c and not stale then
            for _, p in ipairs(c.list) do
                if not p.Parent then stale = true break end
            end
        end
        if stale then
            local parts = {}
            for _, d in ipairs(model:GetDescendants()) do
                if d:IsA("BasePart") and CS:HasTag(d, "M1HitRegistry") then parts[#parts + 1] = d end
            end
            c = { at = os.clock(), list = parts }
            C.Parts[model] = c
        end
        return c.list
    end

    -- Hold the weapon ONCE (fighting style unless a weapon is picked) instead of re-equipping every frame, then
    -- press M1 with Tool:Activate so the game's own hit registry (the M1HitRegistry tag) fires the real remotes.
    local lastEquip = 0
    local function holdWeapon()
        local ch = getChar()
        local hum = getHum()
        if not ch or not hum then return nil end
        -- default style is "Combat" when you own a tool with that name; otherwise your own fighting style
        local bp0 = LocalPlayer:FindFirstChildOfClass("Backpack")
        local hasCombat = ch:FindFirstChild("Combat") or (bp0 and bp0:FindFirstChild("Combat"))
        local want = (not Flags.CandyStyle and Values.Weapon ~= "" and Values.Weapon) or (hasCombat and "Combat") or Hub.combatStyleName() or ""
        local tool = ch:FindFirstChildOfClass("Tool")
        if want ~= "" and (not tool or tool.Name ~= want) and os.clock() - lastEquip > 1.5 then
            lastEquip = os.clock()
            local bp = LocalPlayer:FindFirstChildOfClass("Backpack")
            local pick = bp and bp:FindFirstChild(want)
            if pick and pick:IsA("Tool") then Hub.gameEquip(hum, pick) end
            tool = ch:FindFirstChildOfClass("Tool")
        elseif not tool and os.clock() - lastEquip > 1.5 then
            lastEquip = os.clock()
            local bp = LocalPlayer:FindFirstChildOfClass("Backpack")
            local pick = bp and bp:FindFirstChildOfClass("Tool")
            if pick then Hub.gameEquip(hum, pick) end
            tool = ch:FindFirstChildOfClass("Tool")
        end
        return tool
    end

    local lastActivate = 0
    local function pressM1()
        if os.clock() - lastActivate < 0.06 then return end
        lastActivate = os.clock()
        local tool = holdWeapon()
        if tool and Hub.handsAllowed() then pcall(tool.Activate, tool) end
    end

    -- Box burst: one RegisterAttack, then one RegisterHit for every tagged part of the box (up to 6), every frame.
    -- The real M1 sent two hits per swing in your log, so hitting all parts at once breaks a box faster.
    local function boxBurst(parts)
        if not (Hub.netAtk and Hub.netAtk.Parent and (Flags.ForgeHit or (Hub.netHit and Hub.netHit.Parent))) then
            local net = findRemote(Config.NetPath)
            if not net then return end
            Hub.netAtk = net:FindFirstChild("RE/RegisterAttack")
            Hub.netHit = net:FindFirstChild("RE/RegisterHit")
        end
        if not Hub.netAtk then return end
        pcall(Hub.netAtk.FireServer, Hub.netAtk, Config.AttackArg, Config.AttackArg2)
        if Flags.ForgeHit and Hub.hlForgeParts(parts, 8) then return end
        if not Hub.netHit then return end
        for i = 1, math.min(#parts, 6) do
            local a, b, c, d = Config.HitArgs(parts[i])
            pcall(Hub.netHit.FireServer, Hub.netHit, a, b, c, d)
        end
    end

    local function fireHit(part)
        pressM1()
        netAttack(part)
    end

    local function candyStep()
        local root = getRoot()
        if not root then sleep(0.5) return end
        local list = {}
        if Flags.CandyBoxes then for _, c in ipairs(boxCandidates()) do list[#list + 1] = c end end
        if Flags.CandyKill then for _, c in ipairs(enemyList()) do list[#list + 1] = c end end
        -- an enemy close to you wins over a box, otherwise the nearest target of either kind
        local close = {}
        for _, c in ipairs(list) do
            if c.kind == "enemy" and (c.pos - root.Position).Magnitude <= 80 then close[#close + 1] = c end
        end
        local pick = pickNearest(close, root.Position, 80) or pickNearest(list, root.Position, Values.CandyRange)
        if not pick then
            if Flags.CandyScan and Hub.chestWaypoints then
                Hub.cwp2 = Hub.cwp2 or Hub.chestWaypoints()
                if #Hub.cwp2 > 0 then
                    if C.WpIdx > #Hub.cwp2 then C.WpIdx = 1 end
                    local dest = Hub.cwp2[C.WpIdx]
                    C.WpIdx = C.WpIdx + (1)
                    C.Status = string.format("Nothing loaded, scanning %d/%d", C.WpIdx - 1, #Hub.cwp2)
                    travel(CFrame.new(dest), function() return Flags.CandyFarm end, Values.ChestSpeed)
                    sleep(0.35)
                    return
                end
            end
            C.Status = "No gift box or candy enemy loaded in range"
            C.Target = "-"
            sleep(0.2)
            return
        end

        local t0, nextAtk, partIdx = os.clock(), 0, 1
        local second, secondAt = nil, 0
        C.Target = pick.model.Name
        C.Status = (pick.kind == "box" and "Breaking " or "Fighting ") .. pick.model.Name
        local broke = false
        local lastHum
        while Hub.Running and Flags.CandyFarm do
            local r = getRoot()
            local m = pick.model
            if not (m.Parent and r) then broke = true break end
            local target, aim, boxParts
            if pick.kind == "box" then
                C.BoxPos, C.BoxAt = pick.pos, os.clock()
                local parts = hitParts(m)
                boxParts = parts
                if #parts == 0 then broke = true break end
                partIdx = (math.floor((os.clock() - t0) / 0.15) % #parts) + 1
                target = parts[partIdx]
                aim = target.Position
            else
                local hum = m:FindFirstChildOfClass("Humanoid")
                target = m:FindFirstChild("HumanoidRootPart")
                lastHum = hum or lastHum
                if not (hum and target and hum.Health > 0) then break end
                aim = target.Position
            end
            local near = Vector3.new(0, Values.CandyHeight, Values.CandyDistance)
            local cf = Hub.faceFlat(aim + near, aim, Vector3.zAxis)
            if (r.Position - cf.Position).Magnitude > 150 then
                travel(cf, function() return Flags.CandyFarm end, Values.LevelSpeed)
            else
                r.CFrame = cf
                r.AssemblyLinearVelocity = Vector3.zero
                if pick.kind == "box" then
                    if os.clock() >= nextAtk then
                        pressM1()
                        boxBurst(boxParts)
                        nextAtk = os.clock() + Values.CandyBoxDelay
                    end
                elseif os.clock() >= nextAtk then
                    fireHit(target)
                    if pick.kind == "enemy" and Flags.CandyMulti then
                        -- second enemy: re-pick every 0.3 s, nearest other candy enemy within 40 studs of you
                        if os.clock() - secondAt > 0.3 then
                            secondAt = os.clock()
                            second = nil
                            local bestD = 40
                            for _, e in ipairs(enemyList()) do
                                if e.model ~= pick.model then
                                    local d = (e.pos - r.Position).Magnitude
                                    if d < bestD then second, bestD = e.model, d end
                                end
                            end
                        end
                        local h2 = second and second.Parent and second:FindFirstChild("HumanoidRootPart")
                        if h2 then netAttack(h2) end
                    end
                    nextAtk = os.clock()
                end
            end
            RunService.Heartbeat:Wait()
            if os.clock() - t0 > 4 and hitsSince(t0) == 0 then
                C.Status = "No hit confirmations from Remotes.Combo on " .. pick.model.Name
            end
            local limit = pick.kind == "box" and 10 or 60
            if os.clock() - t0 > limit then
                if pick.kind == "box" then C.Skip[pick.model] = os.clock() + 30 end
                break
            end
        end
        if pick.kind == "box" then
            if broke then C.Boxes = C.Boxes + (1) end
        elseif lastHum and lastHum.Health <= 0 then
            C.Kills = C.Kills + (1)
        end
    end

    task.spawn(function()
        while Hub.Running do
            if Flags.CandyFarm then
                local ok, err = pcall(candyStep)
                if not ok then
                    Hub.lastErr = "candy farm: " .. tostring(err)
                    sleep(0.03)
                end
            else
                C.Status = "Off"
            end
            RunService.Heartbeat:Wait()
        end
    end)

    -- ---- Krampus boss helper ----------------------------------------------------------------------------------
    -- From your notes: quest giver "Tree Elf" at 182, 36, -3820 (talk = Remotes.OnTalkToNPC:FireServer(Workspace.NPCs["Tree Elf"])),
    -- boss at 402, 26, -3651, summon needs 10 Christmas Stockings and 30 Christmas Ornaments. NOT known to me: where
    -- those items are stored (so the counts are a best-effort search of your player data) and how the boss is summoned
    -- (assumed: talk to the Tree Elf again once you have everything).
    local GIVER, BOSS = Vector3.new(182, 36, -3820), Vector3.new(402, 26, -3651)
        local K = { Stage = 0, Status = "Off" }

    local function talkTreeElf()
        local npcs = Workspace:FindFirstChild("NPCs")
        local npc = npcs and npcs:FindFirstChild("Tree Elf")
        local remotes = ReplicatedStorage:FindFirstChild("Remotes")
        local rf = remotes and remotes:FindFirstChild("OnTalkToNPC")
        if not (npc and rf) then return false, "Tree Elf or OnTalkToNPC is not loaded here (fly closer first)" end
        rf:FireServer(npc)
        return true
    end

    local function krampusStep()
        local alive = function() return Flags.KrampusAuto end
        if K.Stage == 0 then
            K.Status = "Flying to the Tree Elf"
            if not travel(CFrame.new(GIVER + Vector3.new(0, 3, 0)), alive, Values.LevelSpeed) then return end
            sleep(0.6)
            local ok, err = talkTreeElf()
            if not ok then K.Status = err sleep(2) return end
            K.Stage = 1
            if Controls.CandyBoxes then Controls.CandyBoxes.Set(true, true) end
            if Controls.CandyFarm then Controls.CandyFarm.Set(true) end
            K.Status = "Talked to the Tree Elf, farming boxes"
        elseif K.Stage == 1 then
            K.Status = "Farming boxes: press 'I have everything' when you have 10 stockings and 30 ornaments"
            if not Flags.CandyFarm then K.Status = K.Status .. " (Farm candy is off)" end
            sleep(1)
        elseif K.Stage == 2 then
            if Controls.CandyFarm and Flags.CandyFarm then Controls.CandyFarm.Set(false) end
            K.Status = "Back to the Tree Elf to summon"
            if not travel(CFrame.new(GIVER + Vector3.new(0, 3, 0)), alive, Values.LevelSpeed) then return end
            sleep(0.6)
            talkTreeElf()
            K.Status = "Flying to Krampus"
            travel(CFrame.new(BOSS + Vector3.new(0, 5, 0)), alive, Values.LevelSpeed)
            K.Status = "At Krampus: fight it yourself (summon step is an assumption)"
            K.Stage = 3
            if Controls.KrampusAuto then Controls.KrampusAuto.Set(false, true) end
        end
    end

    task.spawn(function()
        while Hub.Running do
            if Flags.KrampusAuto then
                local ok, err = pcall(krampusStep)
                if not ok then K.Status = "error: " .. tostring(err) warn("[VoidHub] krampus: " .. tostring(err)) sleep(1) end
            elseif K.Status ~= "Off" and K.Stage ~= 3 then
                K.Status = "Off"
            end
            RunService.Heartbeat:Wait()
        end
    end)

    local t = Hub.tCandy
    t:Section("Candy farm")
    t:Toggle({ text = "Farm candy", flag = "CandyFarm", desc = "Breaks gift boxes and kills candy enemies, nearest first", onChange = exclusive("CandyFarm") })
    t:Toggle({ text = "Break gift boxes", flag = "CandyBoxes" })
    t:Toggle({ text = "Kill enemies spawned by boxes", flag = "CandyKill", desc = "Enemies that appear next to a box right after you hit it" })
    t:Toggle({ text = "Scan the map when nothing is loaded", flag = "CandyScan", desc = "Flies through island points of the mob database (first sea coordinates only)" })
    t:Toggle({ text = "Always use my fighting style", flag = "CandyStyle", desc = "Equips your fighting style instead of the weapon below" })
    t:Dropdown({ text = "Weapon (only when the switch above is off)", key = "Weapon", options = toolNames })
    t:Slider({ text = "Search range", key = "CandyRange", min = 200, max = 50000, step = 100, suffix = " studs" })
    t:Slider({ text = "Box hit delay (0 = every frame)", key = "CandyBoxDelay", min = 0, max = 0.5, step = 0.01, suffix = " s" })
    t:Slider({ text = "Height above box", key = "CandyHeight", min = 0, max = 15, step = 0.5, suffix = " studs" })
    t:Slider({ text = "Distance to box", key = "CandyDistance", min = 1, max = 10, step = 0.5, suffix = " studs" })
    t:Slider({ text = "Hover height (enemies)", key = "HoverHeight", min = 2, max = 30, step = 1, suffix = " studs" })
    t:Slider({ text = "Travel speed", key = "LevelSpeed", min = 30, max = 600, step = 10, suffix = " st/s" })
    Hub.speedMeter(t, "LevelSpeed", 100, 180)
    t:Section("Krampus boss")
    local krRows = {}
    for _, key in ipairs({ "Quest giver: Tree Elf (182, 36, -3820)", "Krampus boss: (402, 26, -3651)", "Krampus state" }) do krRows[key] = t:Info(key) end
    krRows["Quest giver: Tree Elf (182, 36, -3820)"]("182, 36, -3820")
    krRows["Krampus boss: (402, 26, -3651)"]("402, 26, -3651")
    t:Toggle({ text = "Krampus helper", flag = "KrampusAuto", desc = "Flies to the Tree Elf, talks once, farms gift boxes until you have 10 stockings and 30 ornaments, then talks again and flies to Krampus",
        onChange = function(on)
            if on then
                K.Stage = 0 K.Status = "Starting"
            else
                K.Status = "Off"
                if Controls.CandyFarm and Flags.CandyFarm then Controls.CandyFarm.Set(false) end
                if Controls.CandyBoxes and Flags.CandyBoxes then Controls.CandyBoxes.Set(false, true) end
            end
        end })
    t:Button({ text = "Fly to the Tree Elf", callback = function()
        task.spawn(function() travel(CFrame.new(GIVER + Vector3.new(0, 3, 0)), function() return true end, Values.LevelSpeed) end)
    end })
    t:Button({ text = "Talk to the Tree Elf (once)", callback = function()
        local ok, err = talkTreeElf()
        notify("Krampus", ok and "Talked to the Tree Elf" or err, ok and "good" or "warn")
    end })
    t:Button({ text = "Fly to Krampus", callback = function()
        task.spawn(function() travel(CFrame.new(BOSS + Vector3.new(0, 5, 0)), function() return true end, Values.LevelSpeed) end)
    end })
    t:Button({ text = "I have everything: talk and fly to Krampus", callback = function()
        K.Stage = 2
        if Controls.KrampusAuto and not Flags.KrampusAuto then Controls.KrampusAuto.Set(true, true) end
        notify("Krampus", "Going to the Tree Elf, then Krampus", "good")
    end })
    t:Note("The coordinates and the Tree Elf call come from your notes. The helper farms boxes until you press the I have everything button. How Krampus is summoned is an assumption: talking to the Tree Elf again.")
    t:Section("Status")
    local rows = {}
    for _, key in ipairs({ "State", "Target", "Boxes broken", "Enemies killed", "Box enemies seen", "Boxes loaded", "Hit relay" }) do rows[key] = t:Info(key) end
    t:Note("Candies go straight to your inventory, so no pickup is needed. Boxes only exist where they are streamed in near you: if 'Boxes loaded' stays 0, fly around or turn on the map scan. If a box never breaks, the status skips it after 8 seconds; check that the Combat tab hit token matches Simple Spy.")
    Hub.refreshCandy = function()
        do
            krRows["Quest giver: Tree Elf (182, 36, -3820)"]("182, 36, -3820")
            krRows["Krampus boss: (402, 26, -3651)"]("402, 26, -3651")
            krRows["Krampus state"](K.Status)
        end
        rows["State"](C.Status)
        rows["Target"](C.Target)
        rows["Boxes broken"](C.Boxes)
        rows["Enemies killed"](C.Kills)
        rows["Box enemies seen"](C.Learned)
        rows["Hit relay"](Hub.hlStatus() .. "; hits sent " .. tostring(Hub.hl.hits))
        local f = Workspace:FindFirstChild("ChristmasGiftBoxes")
        rows["Boxes loaded"](f and #f:GetChildren() or 0)
    end
end)() end

-- Katakuri tab: farms the enemies named in the Cake Prince / Dough King guide, finds and visits drip_mama, and fights
-- the boss once it is loaded. Enemy names come from the guide you pasted (NOT read from the game): matching is by
-- lowercase substring against model names in Workspace.Enemies. The shared 500-kill counter and the Conjured Cocoa
-- count are not readable from here, so progress is only your own kills this session.
do (function()
    local K = { Status = "Off", Target = "-", Kills = 0 }
    local MODES = {
        ["Cake Land enemies"] = { "cookie crafter", "cake guard", "baking staff", "head baker" },
        ["Conjured Cocoa enemies"] = { "cocoa warrior", "chocolate bar battler" },
        ["Boss (Cake Prince / Dough King)"] = { "cake prince", "dough king" },
    }
    local MODE_ORDER = { "Cake Land enemies", "Conjured Cocoa enemies", "Boss (Cake Prince / Dough King)" }

    local function wanted()
        local names = Hub.parsePriority(Values.KatCustom)
        if #names == 0 then names = MODES[Values.KatMode] or {} end
        return names
    end
    local function matches(name, names)
        name = name:lower()
        for _, n in ipairs(names) do
            if name:find(n, 1, true) then return true end
        end
        return false
    end

    local function katStep()
        local root = getRoot()
        if not root then sleep(0.5) return end
        local names = wanted()
        if #names == 0 then K.Status = "Pick a mode or type enemy names" sleep(0.5) return end
        local list = {}
        for _, c in ipairs(enemyCandidates("")) do
            if matches(c.model.Name, names) then list[#list + 1] = c end
        end
        local isBoss = Values.KatMode == MODE_ORDER[3] and #Hub.parsePriority(Values.KatCustom) == 0
        local pick = pickNearest(list, root.Position, Values.KatRange)
        if not pick then
            -- nothing loaded: fly to the nearest enemy spawn marker of a wanted enemy so it streams in
            local best, bestD
            for _, real in ipairs(spawnEnemyNames()) do
                if matches(real, names) then
                    local sp = findSpawn(real)
                    if sp then
                        local d = (sp.Position - root.Position).Magnitude
                        if not bestD or d < bestD then best, bestD = sp, d end
                    end
                end
            end
            if best then
                K.Status = "Flying to " .. best.Name
                travel(best.CFrame * CFrame.new(0, Values.HoverHeight + 4, 0), function() return Flags.KatFarm end, Values.LevelSpeed)
            elseif isBoss then
                K.Status = "Boss not loaded: summon it with drip_mama and enter the portal"
            else
                K.Status = "No matching enemy or spawn marker found (are you on Cake Land / Chocolate Land?)"
            end
            sleep(0.5)
            return
        end
        local enemy = pick.model
        K.Target = enemy.Name
        K.Status = "Fighting " .. enemy.Name
        local t0, lastHum = os.clock(), nil
        local limit = isBoss and 900 or 60
        while Hub.Running and Flags.KatFarm do
            local hum = enemy:FindFirstChildOfClass("Humanoid")
            local hrp = enemy:FindFirstChild("HumanoidRootPart")
            local r = getRoot()
            lastHum = hum or lastHum
            if not (enemy.Parent and hum and hrp and hum.Health > 0 and r) then break end
            local cf = Hub.faceFlat(hrp.Position + Vector3.new(0, Values.HoverHeight, 0), hrp.Position, hrp.CFrame.LookVector)
            if (r.Position - cf.Position).Magnitude > 150 then
                travel(cf, function() return Flags.KatFarm end, Values.LevelSpeed)
            else
                r.CFrame = cf
                r.AssemblyLinearVelocity = Vector3.zero
                attack(hrp)
            end
            RunService.Heartbeat:Wait()
            if os.clock() - t0 > limit then break end
        end
        if lastHum and lastHum.Health <= 0 then K.Kills = K.Kills + (1) end
    end

    task.spawn(function()
        while Hub.Running do
            if Flags.KatFarm then
                local ok, err = pcall(katStep)
                if not ok then
                    Hub.lastErr = "katakuri: " .. tostring(err)
                    sleep(0.03)
                end
            else
                K.Status = "Off"
            end
            RunService.Heartbeat:Wait()
        end
    end)

    -- drip_mama lookup: Workspace.NPCs first, then the direct children of Workspace (no deep scan)
    local function findMama()
        local want = "drip_mama"
        for _, folder in ipairs({ Workspace:FindFirstChild(Config.NpcFolder), Workspace }) do
            if folder then
                for _, c in ipairs(folder:GetChildren()) do
                    if c.Name:lower():find(want, 1, true) and (c:IsA("Model") or c:IsA("BasePart")) then return c end
                end
            end
        end
        return nil
    end
    local function mamaCFrame(npc)
        local ok, cf = pcall(function() return npc:IsA("Model") and npc:GetPivot() or npc.CFrame end)
        return ok and cf or nil
    end

    local t = Hub.tKat
    t:Section("Farm")
    t:Dropdown({ text = "What to farm", key = "KatMode", options = function() return MODE_ORDER end })
    t:Input({ text = "Or custom enemy names (comma separated)", key = "KatCustom", placeholder = "overrides the mode" })
    t:Toggle({ text = "Start farming", flag = "KatFarm", desc = "Nearest matching enemy first, flies to its spawn when none is loaded", onChange = exclusive("KatFarm") })
    t:Dropdown({ text = "Weapon", key = "Weapon", options = toolNames })
    t:Slider({ text = "Search range", key = "KatRange", min = 200, max = 50000, step = 100, suffix = " studs" })
    t:Slider({ text = "Hover height", key = "HoverHeight", min = 2, max = 30, step = 1, suffix = " studs" })
    t:Slider({ text = "Travel speed", key = "LevelSpeed", min = 30, max = 600, step = 10, suffix = " st/s" })
    Hub.speedMeter(t, "LevelSpeed", 100, 180)
    t:Section("drip_mama")
    t:Button({ text = "Teleport to drip_mama", callback = function()
        local npc = findMama()
        local cf = npc and mamaCFrame(npc)
        if not cf then
            notify("Katakuri", "drip_mama is not loaded. Fly to Cake Land (Sea of Treats) first.", "warn")
            return
        end
        teleportTo(CFrame.new(cf.Position + Vector3.new(0, 3, 6)), "drip_mama")
    end })
    t:Button({ text = "Talk to drip_mama (when next to her)", callback = function()
        local npc = findMama()
        if not npc then notify("Katakuri", "drip_mama is not loaded", "warn") return end
        local prompt = npc:FindFirstChildWhichIsA("ProximityPrompt", true)
        local click = npc:FindFirstChildWhichIsA("ClickDetector", true)
        if prompt and type(fireproximityprompt) == "function" then
            pcall(fireproximityprompt, prompt)
            notify("Katakuri", "Prompt triggered. Pick the dialogue option yourself.", "good")
        elseif click and type(fireclickdetector) == "function" then
            pcall(fireclickdetector, click)
            notify("Katakuri", "Click sent. Pick the dialogue option yourself.", "good")
        else
            notify("Katakuri", "No prompt or click function available: press the NPC's prompt yourself", "warn")
        end
    end })
    t:Section("Status")
    local rows = {}
    for _, key in ipairs({ "State", "Target", "Kills this session", "drip_mama" }) do rows[key] = t:Info(key) end
    Hub.refreshKat = function()
        rows["State"](K.Status)
        rows["Target"](K.Target)
        rows["Kills this session"](K.Kills)
        rows["drip_mama"](findMama() and "loaded" or "not loaded")
    end
    t:Section("Katakuri V1 (Cake Prince)")
    t:Note("No special items. 1) Go to Cake Land (Sea of Treats, third sea). 2) Talk to drip_mama behind the Cake Quest Giver to see the kills left (starts at 500, shared by the whole server). 3) Kill 500 Cake Land enemies: Cookie Crafters, Cake Guards, Baking Staff, Head Bakers (mode 'Cake Land enemies'). 4) At zero, talk to drip_mama again: the screen shakes and a portal opens behind her. 5) Walk into the portal to fight Cake Prince (mode 'Boss').")
    t:Section("Katakuri V2 (Dough King)")
    t:Note("Needed for the Mirror Fractal and the Red Key. 1) Farm 10 Conjured Cocoa from Cocoa Warriors and Chocolate Bar Battlers on Chocolate Land (mode 'Conjured Cocoa enemies'). 2) Get a God's Chalice: Elite Pirate drop (2%), Haunted Castle gravestone at night (1%), or chests in a server at least 4 hours old. 3) Bring the chalice and 10 Conjured Cocoa to the Sweet Crafter on Chocolate Land (behind the Door of Time) to craft a Sweet Chalice. 4) Kill 500 Cake Land enemies and keep the chalice safe: do not die, switch teams or leave the server. 5) HOLD the Sweet Chalice and talk to drip_mama yourself; if someone without a chalice talks to her, the normal Cake Prince spawns. 6) Walk through the portal behind her to fight the Dough King.")
    t:Note("Not automated: the drip_mama dialogue choice, crafting, holding the chalice and entering the portal (their remotes and names are not known to me). The enemy and NPC names come from the guide text, so if 'No matching enemy' shows, type the real names in the custom box. Progress counters and your Conjured Cocoa count are not read.")
end)() end

-- Bring enemies: moves nearby enemy root parts under you. Client side; it only sticks if your client owns the
-- enemy's physics (UNVERIFIED). SimulationRadius is raised when the executor allows it.
do (function()
    function Hub.bringEnemies()
        local root = getRoot()
        local folder = Workspace:FindFirstChild(Config.EnemyFolder)
        if not root or not folder then return 0 end
        if type(sethiddenproperty) == "function" then
            pcall(sethiddenproperty, LocalPlayer, "SimulationRadius", math.huge)
        end
        local gather = root.Position - Vector3.new(0, Values.BringDown, 0)
        local n = 0
        for _, m in ipairs(folder:GetChildren()) do
            if n >= 30 then break end
            if m:IsA("Model") then
                local hum = m:FindFirstChildOfClass("Humanoid")
                local hrp = m:FindFirstChild("HumanoidRootPart")
                if hum and hrp and hum.Health > 0 and (hrp.Position - root.Position).Magnitude <= Values.BringEnemyRange then
                    n = n + (1)
                    local ang = n * 2.4
                    hrp.CFrame = CFrame.new(gather + Vector3.new(math.cos(ang) * 2.5, 0, math.sin(ang) * 2.5))
                    hrp.AssemblyLinearVelocity = Vector3.zero
                end
            end
        end
        return n
    end
end)() end

-- ---- Stats ------------------------------------------------------------
-- RECALLED, UNVERIFIED: CommF_:InvokeServer("AddPoint", statName, amount) and an unspent-points value under
-- Data or leaderstats. Success is judged by that value dropping, so a wrong call shows up as a failure.
Config.StatNames = { Melee = "Melee", Fruit = "Demon Fruit", Defense = "Defense", Sword = "Sword", Gun = "Gun" }
Config.StatOrder = { "Melee", "Fruit", "Defense", "Sword", "Gun" }
Config.StatPointsNames = { "Points", "StatPoints", "AvailablePoints" }

-- Pure: split 'points' between stats by weight (largest remainder: nothing left over, nothing negative).
function Hub.splitPoints(points, weights, order)
    local total = 0
    for _, n in ipairs(order) do total = total + (math.max(weights[n] or 0, 0)) end
    local out = {}
    if points <= 0 or total <= 0 then return out end
    local given, rema = 0, {}
    for _, n in ipairs(order) do
        local w = math.max(weights[n] or 0, 0)
        local exact = points * w / total
        local fl = math.floor(exact)
        out[n] = fl
        given = given + (fl)
        table.insert(rema, { n = n, r = exact - fl, w = w })
    end
    table.sort(rema, function(a, b)
        if a.r ~= b.r then return a.r > b.r end
        return a.n < b.n
    end)
    local i = 1
    while given < points do
        local e = rema[i]
        if e.w > 0 then
            out[e.n] = out[e.n] + (1)
            given = given + (1)
        end
        i = i % #rema + 1
    end
    return out
end

do (function()
    local St = { Status = "Off", Last = "-", Fails = 0 }
    local function pointsValue()
        for _, folderName in ipairs({ "Data", "leaderstats" }) do
            local f = LocalPlayer:FindFirstChild(folderName)
            if f then
                for _, n in ipairs(Config.StatPointsNames) do
                    local v = f:FindFirstChild(n)
                    if v and v:IsA("ValueBase") and tonumber(v.Value) then return v end
                end
            end
        end
        return nil
    end

    local function distribute()
        local pv = pointsValue()
        if not pv then St.Status = "No unspent-points value found under Data or leaderstats" return false end
        local pts = math.floor(tonumber(pv.Value) or 0)
        if pts < math.max(Values.StatMinPoints, 1) then St.Status = "Waiting for points (" .. pts .. ")" return true end
        local plan = Hub.splitPoints(pts, {
            Melee = Values.StatWMelee, Fruit = Values.StatWFruit, Defense = Values.StatWDefense,
            Sword = Values.StatWSword, Gun = Values.StatWGun,
        }, Config.StatOrder)
        local any = false
        for _, key in ipairs(Config.StatOrder) do
            local amt = plan[key]
            if amt and amt > 0 and Hub.Running then
                any = true
                local before = tonumber(pv.Value) or 0
                St.Status = string.format("Adding %d to %s", amt, key)
                task.spawn(callComm, "AddPoint", Config.StatNames[key], amt)
                local t0 = os.clock()
                while Hub.Running and os.clock() - t0 < 2 and (tonumber(pv.Value) or 0) >= before do task.wait(0.1) end
                local after = tonumber(pv.Value) or 0
                if after < before then
                    St.Fails = 0
                    St.Last = string.format("%s +%d (points %d -> %d)", key, before - after, before, after)
                else
                    St.Fails = St.Fails + (1)
                    St.Last = key .. ": points did not change, call unverified"
                    if St.Fails >= 3 then return false end
                end
            end
        end
        if not any then St.Status = "All weights are 0" end
        return true
    end

    task.spawn(function()
        while Hub.Running do
            if Flags.AutoStats then
                local ok, res = pcall(distribute)
                if not ok or res == false then
                    Flags.AutoStats = false
                    if Controls.AutoStats then Controls.AutoStats.Set(false, true) end
                    St.Status = ok and "Stopped: the server did not accept AddPoint" or ("Error " .. tostring(res))
                    notify("Auto stats", St.Status, "bad")
                    St.Fails = 0
                end
                sleep(2)
            else
                St.Status = "Off"
                sleep(0.5)
            end
        end
    end)

    local t = Hub.tStats
    t:Section("Automation")
    t:Toggle({ text = "Auto distribute stat points", flag = "AutoStats", desc = "Splits new points by the weights below" })
    t:Slider({ text = "Melee weight", key = "StatWMelee", min = 0, max = 100, step = 1 })
    t:Slider({ text = "Blox fruit weight", key = "StatWFruit", min = 0, max = 100, step = 1 })
    t:Slider({ text = "Defense weight", key = "StatWDefense", min = 0, max = 100, step = 1 })
    t:Slider({ text = "Sword weight", key = "StatWSword", min = 0, max = 100, step = 1 })
    t:Slider({ text = "Gun weight", key = "StatWGun", min = 0, max = 100, step = 1 })
    t:Slider({ text = "Minimum points before spending", key = "StatMinPoints", min = 1, max = 50, step = 1 })
    t:Button({ text = "Distribute now", callback = function() task.spawn(function() safe(distribute) end) end })
    t:Section("Status")
    local rows = {}
    for _, key in ipairs({ "State", "Unspent points", "Last result" }) do rows[key] = t:Info(key) end
    t:Note("Weights are shares, not points: 34/33/33 gives about a third each. For a sword build, raise Sword and set Blox fruit to 0. The AddPoint call and the points value are recalled, not captured; if the points do not drop, auto stats turns itself off after 3 tries.")
    Hub.refreshStats = function()
        local pv = pointsValue()
        rows["State"](St.Status)
        rows["Unspent points"](pv and fmtNum(pv.Value) or "not found")
        rows["Last result"](St.Last)
    end
end)() end

-- ---- Shop ------------------------------------------------------------------
-- Item names and the buy call are RECALLED, not captured. CommF_:InvokeServer("BuyItem", name) is a guess;
-- each purchase shows the raw server reply and your Beli before and after so you can see whether it worked.
-- Override the call with Config.ShopCall(name), and edit Config.Shop freely.
Config.ShopCall = nil
Config.Shop = {
    { cat = "Swords", items = { "Cutlass", "Katana", "Iron Mace", "Duel Katana", "Triple Katana", "Pipe", "Dual-Headed Blade", "Soul Cane", "Bisento" } },
    { cat = "Guns", items = { "Slingshot", "Musket", "Flintlock", "Refined Slingshot", "Dual Flintlock", "Cannon", "Bazooka" } },
    { cat = "Accessories", items = { "Black Cape", "Pink Coat", "Tomoe Ring", "Swordsman Hat" } },
}

do (function()
    local lines, busy, stop = {}, false, false
    local setLog

    local function show()
        setLog(#lines > 0 and table.concat(lines, "\n") or "Nothing bought yet.")
    end
    local function beli()
        for _, folderName in ipairs({ "Data", "leaderstats" }) do
            local f = LocalPlayer:FindFirstChild(folderName)
            local v = f and f:FindFirstChild("Beli")
            if v and v:IsA("ValueBase") and tonumber(v.Value) then return tonumber(v.Value) end
        end
        return nil
    end
    local function itemsOf(cat)
        for _, c in ipairs(Config.Shop) do
            if c.cat == cat then return c.items end
        end
        return {}
    end

    local function buy(name)
        local before = beli()
        local done, ok, res = false, false, nil
        task.spawn(function()
            ok, res = pcall(function()
                if Config.ShopCall then return Config.ShopCall(name) end
                local r = findRemote(Config.QuestRemotePath)
                if not r then error("CommF_ not found") end
                if r.ClassName == "RemoteFunction" then return r:InvokeServer("BuyItem", name) end
                r:FireServer("BuyItem", name)
                return "fired, no reply expected"
            end)
            done = true
        end)
        local t0 = os.clock()
        while not done and os.clock() - t0 < 8 and Hub.Running do RunService.Heartbeat:Wait() end
        sleep(0.4)
        local after = beli()
        local reply = not done and "no reply in 8 s" or (not ok and ("error: " .. tostring(res):sub(1, 70)) or tostring(res):sub(1, 70))
        local money = (before and after) and string.format(" | Beli %s -> %s", fmtNum(before), fmtNum(after)) or ""
        lines[#lines + 1] = string.format("%s: %s%s", name, reply, money)
        while #lines > 40 do table.remove(lines, 1) end
        show()
    end

    local function run(list)
        if busy then notify("Shop", "Already buying", "warn") return end
        busy, stop = true, false
        for i, name in ipairs(list) do
            if stop or not Hub.Running then break end
            buy(name)
            if i < #list then sleep(1) end
        end
        busy = false
        notify("Shop", "Finished. Read the replies in the list.", "good")
    end

    local t = Hub.tShop
    t:Section("Buy one item")
    t:Dropdown({ text = "Category", key = "ShopCategory", options = function()
        local o = {}
        for _, c in ipairs(Config.Shop) do table.insert(o, c.cat) end
        return o
    end })
    t:Dropdown({ text = "Item", key = "ShopItem", options = function() return itemsOf(Values.ShopCategory) end })
    t:Button({
        text = "Buy selected item",
        callback = function()
            if Values.ShopItem == "" then notify("Shop", "Pick an item first", "warn") return end
            task.spawn(run, { Values.ShopItem })
        end,
    })
    t:Input({ text = "Any item by name", key = "ShopCustom", placeholder = "exact in-game name" })
    t:Button({
        text = "Buy that name",
        callback = function()
            if Values.ShopCustom == "" then notify("Shop", "Type an item name first", "warn") return end
            task.spawn(run, { Values.ShopCustom })
        end,
    })
    t:Section("Buy in bulk (spends Beli)")
    t:Button({
        text = "Buy everything in the category",
        callback = function()
            local list = itemsOf(Values.ShopCategory)
            confirm("Buy " .. #list .. " items?", "Tries to buy every " .. Values.ShopCategory .. " item in the list, one per second.", "Buy", function()
                task.spawn(run, list)
            end)
        end,
    })
    t:Button({
        text = "Buy EVERYTHING in the shop list",
        callback = function()
            local all = {}
            for _, c in ipairs(Config.Shop) do
                for _, n in ipairs(c.items) do table.insert(all, n) end
            end
            confirm("Buy " .. #all .. " items?", "Tries to buy every item in every category, one per second.", "Buy all", function()
                task.spawn(run, all)
            end)
        end,
    })
    t:Button({ text = "Stop", callback = function() stop = true end })
    t:Section("Replies")
    setLog = t:Block()
    show()
    t:Note("Names and the buy call are recalled, not captured. The reply and your Beli change are shown for each item; an item you already own or cannot afford will say so, or the call is wrong if every reply looks the same. Edit Config.Shop to add or fix names.")
end)() end

-- ---- Codes ----------------------------------------------------------
do (function()
    local tCodes = Hub.tCodes
    -- Code list from your blox_fruits_codes.txt (December 2026). Expired codes simply return an error text.
    local CODES = {
    { "SUB2GAMERROBOT_EXP1", "exp", "2x EXP, 30 min" },
    { "EASTEREXP", "exp", "2x EXP, 20 min" },
    { "AXIORE", "exp", "2x EXP, 20 min" },
    { "BLUXXY", "exp", "2x EXP, 20 min" },
    { "ENYU_IS_PRO", "exp", "2x EXP, 20 min" },
    { "JCWK", "exp", "2x EXP, 20 min" },
    { "KITTGAMING", "exp", "2x EXP, 20 min" },
    { "MAGICBUS", "exp", "2x EXP, 20 min" },
    { "STARCODEHEO", "exp", "2x EXP, 20 min" },
    { "SUB2CAPTAINMAUI", "exp", "2x EXP, 20 min" },
    { "SUB2FER999", "exp", "2x EXP, 20 min" },
    { "SUB2OFFICIALNOOBIE", "exp", "2x EXP, 20 min" },
    { "THEGREATACE", "exp", "2x EXP, 20 min" },
    { "STRAWHATMAINE", "exp", "2x EXP, 15-20 min" },
    { "SUB2DAIGROCK", "exp", "2x EXP, 15-20 min" },
    { "SUB2NOOBMASTER123", "exp", "2x EXP, 15-20 min" },
    { "TANTAIGAMING", "exp", "2x EXP, 15 min" },
    { "LIGHTNINGABUSE", "exp", "2x EXP, 20 min" },
    { "KITT_RESET", "reset", "free stat reset" },
    { "SUB2GAMERROBOT_RESET1", "reset", "free stat reset" },
    { "SUB2UNCLEKIZARU", "reset", "free stat reset" },
    { "BIGNEWS", "misc", "Big News title" },
    { "FUDD10_V2", "misc", "2 Beli" },
    { "FUDD10", "misc", "1 Beli" },
    { "CHANDLER", "misc", "joke code, 0 Beli" },
    }
    -- Remotes.Redeem exists as a RemoteFunction in your dump. The call shape Redeem:InvokeServer(code) is
    -- RECALLED and UNVERIFIED, so the raw server reply is shown for every code instead of a guessed verdict.
    local lines, busy, stop = {}, false, false
    local setLog

    local function show()
        setLog(#lines > 0 and table.concat(lines, "\n") or "Nothing redeemed yet.")
    end

    local function redeem(code)
        local r = findRemote({ "Remotes", "Redeem" })
        if not r then return "Remotes.Redeem not found" end
        local done, ok, res = false, false, nil
        task.spawn(function()
            ok, res = pcall(function()
                if r.ClassName == "RemoteFunction" then return r:InvokeServer(code) end
                r:FireServer(code)
                return "fired, no reply expected"
            end)
            done = true
        end)
        local t0 = os.clock()
        while not done and os.clock() - t0 < 8 and Hub.Running do RunService.Heartbeat:Wait() end
        if not done then return "no reply in 8 s" end
        if not ok then return "error: " .. tostring(res):sub(1, 80) end
        if type(res) == "table" then
            local okJ, j = pcall(HttpService.JSONEncode, HttpService, res)
            return okJ and j:sub(1, 90) or "table reply"
        end
        return tostring(res)
    end

    local function run(list)
        if busy then notify("Codes", "Already redeeming", "warn") return end
        busy, stop = true, false
        lines = {}
        local n = 0
        for i, c in ipairs(list) do
            if stop or not Hub.Running then break end
            local reply = redeem(c[1])
            n = n + (1)
            lines[#lines + 1] = string.format("%s (%s): %s", c[1], c[3], reply)
            show()
            if i < #list then sleep(1.5) end
        end
        busy = false
        notify("Codes", string.format("%d code(s) sent. Read the replies in the list.", n), "good")
    end

    tCodes:Section("Redeem")
    tCodes:Button({
        text = "Redeem all codes",
        callback = function()
            local list = {}
            for _, c in ipairs(CODES) do
                if c[2] ~= "reset" or Flags.CodesReset then table.insert(list, c) end
            end
            task.spawn(run, list)
        end,
    })
    tCodes:Toggle({ text = "Include stat reset codes", flag = "CodesReset", desc = "Off by default: these codes reset your allocated stats" })
    tCodes:Button({ text = "Stop", callback = function() stop = true end })
    tCodes:Input({ text = "Single code", key = "CodeInput", placeholder = "type a code" })
    tCodes:Button({
        text = "Redeem this code",
        callback = function()
            local c = Values.CodeInput
            if c == "" then notify("Codes", "Type a code first", "warn") return end
            task.spawn(run, { { c, "custom", "typed" } })
        end,
    })
    tCodes:Section("Replies")
    setLog = tCodes:Block()
    show()
    tCodes:Note("Codes: " .. #CODES .. " loaded from your list. EXP codes are 2x for 15 to 30 minutes each and, per your list, their time stacks. The replies are the server's raw answers; this hub does not guess whether a code worked.")
end)() end

-- ---- Settings -------------------------------------------------------
tSet:Section("Interface")
tSet:Keybind({ text = "Menu key" })
tSet:Accents()
tSet:Toggle({ text = "Notifications", flag = "Notifications" })
tSet:Section("Key")
do (function()
    local env = (type(getgenv) == "function" and getgenv()) or _G
    local running, expires, status = tSet:Info("Key running for"), tSet:Info("Key expires in"), tSet:Info("Key status")
    local function fmt(sec)
        sec = math.max(0, math.floor(sec))
        local d, h, m, s2 = math.floor(sec / 86400), math.floor((sec % 86400) / 3600), math.floor((sec % 3600) / 60), sec % 60
        if d > 0 then return string.format("%dd %02d:%02d:%02d", d, h, m, s2) end
        return string.format("%02d:%02d:%02d", h, m, s2)
    end
    -- The key service reply is not documented to me: look for a field that looks like an expiry.
    local function findExpiry(res)
        local function scan(t, depth)
            for k, v in pairs(t) do
                local name = tostring(k):lower()
                if (name:find("expir", 1, true) or name:find("remain", 1, true) or name:find("timeleft", 1, true)
                    or name:find("time_left", 1, true) or name:find("ttl", 1, true)) and type(v) ~= "table" and type(v) ~= "boolean" then
                    return k, v
                end
                if type(v) == "table" and depth < 2 then
                    local a, b = scan(v, depth + 1)
                    if a then return a, b end
                end
            end
        end
        return scan(res, 0)
    end
    task.spawn(function()
        while Hub.Running do
            local info = env.VoidHubKeyInfo
            if not win.Visible or minimized then
                -- nothing to refresh while the menu is hidden or minimized
            elseif not info then
                running("-")
                expires("-")
                status("No key was verified this session")
            else
                running(fmt(os.time() - info.at))
                local k, v = findExpiry(info.res)
                local n = tonumber(v)
                if n then
                    local left
                    if n > 1000000000000 then left = n / 1000 - os.time()
                    elseif n > 1000000000 then left = n - os.time()
                    else left = n - (os.time() - info.at) end
                    if left > 3153600000 then expires("Lifetime") else expires(left > 0 and fmt(left) or "Expired") end
                    status("Valid (" .. tostring(k) .. ")")
                elseif v ~= nil then
                    expires(tostring(v))
                    status("Valid (" .. tostring(k) .. ")")
                else
                    expires("Not reported by the key service")
                    local names = {}
                    for key in pairs(info.res) do names[#names + 1] = tostring(key) end
                    table.sort(names)
                    status("Valid. Reply fields: " .. table.concat(names, ", "))
                end
            end
            task.wait(1)
        end
    end)
end)() end
tSet:Section("Saved settings")
tSet:Button({
    text = "Save settings now",
    callback = function()
        if saveSettings() then notify("Settings", "Saved to " .. Config.SaveFile, "good")
        else notify("Settings", "This executor cannot write files", "warn") end
    end,
})
tSet:Button({
    text = "Delete saved settings",
    callback = function()
        local ok = pcall(function()
            if delfile and isfile and isfile(Config.SaveFile) then delfile(Config.SaveFile) end
        end)
        notify("Settings", ok and "Saved file removed. Defaults load next time." or "Could not delete the file", ok and "good" or "warn")
    end,
})
tSet:Section("Exit")
tSet:Button({
    text = "Exit Void Hub",
    danger = true,
    callback = function()
        confirm("Exit Void Hub?", "This turns everything off, restores your character and removes the menu.", "Exit", function()
            Hub.Unload()
        end)
    end,
})
tSet:Note("Settings that persist: sliders, text fields, ESP toggles, Anti-AFK, notifications, accent color and menu key. Farms, fly, noclip and teleport never start on their own.")

----------------------------------------------------------------------
-- Unload
----------------------------------------------------------------------
function Hub.Unload()
    if not Hub.Running then return end
    -- every step is protected, so one failing step can never leave the menu on screen
    pcall(saveSettings)
    local hadSpeed, hadJump = Flags.Speed, Flags.Jump
    Hub.Running = false
    for k in pairs(Flags) do Flags[k] = false end
    pcall(stopFly)
    pcall(restoreLighting)
    pcall(restoreNoclip)
    pcall(restoreExtras)
    pcall(function()
        local hum = getHum()
        if hum then
            if hadSpeed then hum.WalkSpeed = Orig.Speed end
            if hadJump then hum.JumpPower = Orig.Jump end
        end
    end)
    pcall(function() for inst in pairs(ESP.Objects) do destroyEntry(inst) end end)
    pcall(cleanup)
    pcall(function()
        local g = (type(getgenv) == "function" and getgenv()) or _G
        g.__VOIDHUB_HL = nil
        g.__VOIDHUB_BOATCAP = nil
        if g.__VOIDHUB_LOGOVERLAY then pcall(function() g.__VOIDHUB_LOGOVERLAY:Destroy() end) g.__VOIDHUB_LOGOVERLAY = nil end
        if g.__VOIDHUB == Hub then g.__VOIDHUB = nil end
    end)
    pcall(function() gui:Destroy() end)
    pcall(function() if genv.__VOIDHUB == Hub then genv.__VOIDHUB = nil end end)
end

----------------------------------------------------------------------
-- Live refresh loops and launch
----------------------------------------------------------------------
task.spawn(function()
    while Hub.Running do
        if win.Visible and not minimized and activeTab then
            safe(Hub.refreshSpeedRows)
            if activeTab == tInfo then safe(refreshInfo)
            elseif activeTab == tLevel then safe(refreshLevel)
            elseif activeTab == tChest then safe(refreshChest)
            elseif activeTab == tNear then safe(refreshNearest)
            elseif activeTab == tSniper then safe(refreshSniper)
            elseif activeTab == tBoss then safe(refreshBosses)
            elseif activeTab == tRaid then safe(refreshRaid)
            elseif activeTab == tCombat then safe(Hub.refreshCombat)
            elseif activeTab == tFish then safe(Hub.refreshFish)
            elseif activeTab == Hub.tStats then safe(Hub.refreshStats)
            elseif activeTab == Hub.tChat then safe(Hub.refreshChat)
            elseif activeTab == Hub.tPvp then safe(Hub.refreshPvp)
            elseif activeTab == Hub.tMat then safe(Hub.refreshMat)
            elseif activeTab == Hub.tCandy then safe(Hub.refreshCandy)
            elseif activeTab == Hub.tKat then safe(Hub.refreshKat)
            elseif activeTab == Hub.tDungeon then safe(Hub.refreshDungeon)
            elseif activeTab == tPlayers then safe(refreshPlayers) end
        end
        task.wait(0.4)
    end
end)


----------------------------------------------------------------------
-- Header buttons, tab search, credits and key gate
----------------------------------------------------------------------
do (function()
    Hub.settingsBtn.MouseButton1Click:Connect(function() selectTab(tSet) end)

    local searchBox = Hub.searchBox
    searchBox:GetPropertyChangedSignal("Text"):Connect(function()
        local q = searchBox.Text:lower()
        for _, t in ipairs(tabs) do
            t.btn.Visible = q == "" or t.name:lower():find(q, 1, true) ~= nil
        end
    end)

    local function modal(titleText, w, h)
        local overlay = create("Frame", {
            Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.45,
            BorderSizePixel = 0, ZIndex = 80, Active = true,
        }, gui)
        local card = create("Frame", {
            Size = UDim2.fromOffset(w, h), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
            BackgroundColor3 = Theme.Panel, BorderSizePixel = 0, ZIndex = 81,
        }, overlay)
        corner(card, 12)
        stroke(card, Theme.Accent, 1)
        create("UIScale", { Scale = math.clamp(math.min(workspace.CurrentCamera.ViewportSize.X / (w + 30), workspace.CurrentCamera.ViewportSize.Y / (h + 30)), 0.5, 1) }, card)
        create("TextLabel", {
            Size = UDim2.new(1, -24, 0, 30), Position = UDim2.fromOffset(14, 6), BackgroundTransparency = 1, Text = titleText,
            TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 82,
        }, card)
        return overlay, card
    end
    Hub.modal = modal

    -- Credits
    Hub.creditsBtn.MouseButton1Click:Connect(function()
        local overlay, card = modal("Credits", 300, 250)
        local row = create("Frame", {
            Size = UDim2.new(1, -28, 0, 56), Position = UDim2.fromOffset(14, 48), BackgroundColor3 = Theme.Card, BorderSizePixel = 0, ZIndex = 82,
        }, card)
        corner(row, 9)
        stroke(row, Color3.fromRGB(240, 182, 72), 1)
        local av = create("TextLabel", {
            Size = UDim2.fromOffset(36, 36), Position = UDim2.fromOffset(10, 10), BackgroundColor3 = Theme.Bg, Text = "D",
            TextColor3 = Color3.fromRGB(240, 182, 72), Font = Enum.Font.GothamBlack, TextSize = 18, ZIndex = 83,
        }, row)
        corner(av, 18)
        do
            local pic = create("ImageLabel", {
                Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = "", ScaleType = Enum.ScaleType.Crop,
                BorderSizePixel = 0, ZIndex = 84,
            }, av)
            corner(pic, 18)
            Hub.applyIcon(pic, nil, "rbxassetid://103672260889411")
        end
        create("TextLabel", {
            Size = UDim2.new(1, -170, 0, 20), Position = UDim2.fromOffset(54, 10), BackgroundTransparency = 1, Text = "Darshith",
            TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 83,
        }, row)
        create("TextLabel", {
            Size = UDim2.new(1, -170, 0, 16), Position = UDim2.fromOffset(54, 30), BackgroundTransparency = 1, Text = "Void Hub",
            TextColor3 = Theme.Sub, Font = Enum.Font.Gotham, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 83,
        }, row)
        local tag = create("TextLabel", {
            Size = UDim2.fromOffset(106, 22), Position = UDim2.new(1, -116, 0, 17), BackgroundColor3 = Theme.Bg, Text = "Script Developer",
            TextColor3 = Theme.Accent, Font = Enum.Font.GothamBold, TextSize = 10, ZIndex = 83,
        }, row)
        corner(tag, 6)
        stroke(tag, Theme.Accent, 1)
        local row2 = create("Frame", {
            Size = UDim2.new(1, -28, 0, 56), Position = UDim2.fromOffset(14, 112), BackgroundColor3 = Theme.Card, BorderSizePixel = 0, ZIndex = 82,
        }, card)
        corner(row2, 9)
        stroke(row2, Color3.fromRGB(240, 182, 72), 1)
        local av2 = create("TextLabel", {
            Size = UDim2.fromOffset(36, 36), Position = UDim2.fromOffset(10, 10), BackgroundColor3 = Theme.Bg, Text = "X",
            TextColor3 = Color3.fromRGB(240, 182, 72), Font = Enum.Font.GothamBlack, TextSize = 18, ZIndex = 83,
        }, row2)
        corner(av2, 18)
        do
            local pic = create("ImageLabel", {
                Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = "", ScaleType = Enum.ScaleType.Crop,
                BorderSizePixel = 0, ZIndex = 84,
            }, av2)
            corner(pic, 18)
            Hub.applyIcon(pic, nil, "rbxassetid://113809648254741")
        end
        create("TextLabel", {
            Size = UDim2.new(1, -170, 0, 20), Position = UDim2.fromOffset(54, 10), BackgroundTransparency = 1, Text = "XRAVAN",
            TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 83,
        }, row2)
        create("TextLabel", {
            Size = UDim2.new(1, -170, 0, 16), Position = UDim2.fromOffset(54, 30), BackgroundTransparency = 1, Text = "Void Hub",
            TextColor3 = Theme.Sub, Font = Enum.Font.Gotham, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 83,
        }, row2)
        local tag2 = create("TextLabel", {
            Size = UDim2.fromOffset(106, 22), Position = UDim2.new(1, -116, 0, 17), BackgroundColor3 = Theme.Bg, Text = "Managing Director",
            TextColor3 = Theme.Accent, Font = Enum.Font.GothamBold, TextSize = 10, ZIndex = 83,
        }, row2)
        corner(tag2, 6)
        stroke(tag2, Theme.Accent, 1)
        local close = create("TextButton", {
            Size = UDim2.new(1, -28, 0, 30), Position = UDim2.new(0, 14, 1, -44), BackgroundColor3 = Theme.Card, Text = "Close",
            TextColor3 = Theme.Text, Font = Enum.Font.GothamMedium, TextSize = 13, AutoButtonColor = true, BorderSizePixel = 0, ZIndex = 82,
        }, card)
        corner(close, 8)
        close.MouseButton1Click:Connect(function() overlay:Destroy() end)
    end)

    Hub.Unlocked = true

    -- Update log, shown on every load. Reopen it from Settings > "Show update log".
    Hub.UpdateLog = {
        { "What's new", {
            "Version 1.1.5: faster hits (12 per burst, 5 ms gap), hover height now 8 studs by default for Level, Nearest, Raid and Candy, and extra enemies next to your target are hit at the same time (Combat tab: Hit nearby enemies too). Candy farm rescans faster, rotates box parts faster, and equips the weapon like the game. The key window has a pulsing JOIN DISCORD FOR FREE KEYS button.",
            "Version 1.1.4: the script now loads from the Void Hub API and reads its settings (attack arguments, mob database, announcement) from it. The Info tab shows the API state. If the API is offline the built-in defaults are used.",
            "Fixed the farm standing above the enemy doing nothing: the game rejected a weapon equipped by the script (LocalEquippedWeaponPointer error), so no swing ever reached the server. The weapon is now equipped by pressing its hotbar number, like a player (switch: Equip like the game). While the hit call is not learned the script swings once every few seconds; once learned the hands stay still.",
            "Fixed buttons not clicking and toggles switching themselves off: the hit-learning click used to land on the middle of the screen, which is where the Void Hub window sits. Synthetic clicks now avoid the Void Hub window and launcher, and the held tool is swung without the mouse.",
            "The script now starts with --!nocheck and --!nolint so editors and obfuscators do not flag Roblox type warnings, and the unknown global syn is read safely.",
            "Farm loops no longer pause or print when something errors: the farm keeps going on the next frame. The last error text shows in the Combat tab Hit relay status.",
            "Quest cancel fixed: a quest is only cancelled when the server refuses a new one (an old quest taken before the script loaded blocks it), at most twice, then the new one is taken. A quest you are working on is never cancelled. The cancel call is recalled and unverified.",
            "Hand movement removed: the hands never swing or click on their own now. Hit one enemy or box by hand once so the hit call is learned (the status row says WAITING until then). The old behaviour is the Allow hand swing fallback switch.",
            "Fixed the attack stopping after the first damage: the relay no longer throws away its working key between two enemies, remembers the key that worked, and only asks the game for a fresh hit call when the same target takes no damage for 2.5 s.",
            "Hands stay completely still once the hit call is learned (new switch: Allow hand swing fallback, off by default). The old 4 second refresh click is gone. New experimental slider Counter step per hit.",
            "Fixed the hit relay for the new game build: the game now keeps its hit remote (a number like 288) parented to nil, and the relay used to treat that as removed and never attack. It now accepts nil-parented remotes.",
            "Hit relay status now says WHY hits stop (no hook, nothing learned, remote removed, too far from the target, no token, wrong key). More hits per burst (default 10, up to 20).",
            "The hit relay refreshes its learned call every 4 seconds with one quick click (slider in the Combat tab, 0 = off) so the game never sees a stale call. Raid and Nearest farms use exactly the same attack and loop as Level farm.",
            "Fixed attacks stopping in the middle of a farm: when the game changes its hit call, the relay now relearns within about 2 seconds, probes keys 2x faster, and sends 6 hits per burst with a shorter delay.",
            "Hands stay still: once the hit relay lands damage, no click or tool swing is used at all. They only come back as a short fallback when the relay stops working. Raid, Nearest, Materials and Candy farms use the same rules.",
            "Mob database level farm stays with the enemies around the database position and waits there for respawns instead of flying back and forth.",
            "Faster and smoother attacks: the backup click no longer teleports you when you are already in reach, the camera turns only when it looks away, and click and swing speed went up.",
            "Candy farm: the real swing keeps running until the relay proves it breaks boxes, and the hit key is no longer changed while the game's own key is fresh.",
            "Level farm now always uses your real level from the game. The Manual level slider is only a fallback (a leftover manual level could send you to the wrong island).",
            "Version 1.1.3: farm safety net. If the hit relay has not proven that it lands damage, the farm also clicks for real (like before) until the relay works, so auto farm never stops.",
            "Hit relay now hooks the game two ways (the same way Void Spy sees calls), so it also learns on executors where one way fails. The status row shows which hooks are on.",
            "Version 1.1.2: Happy New Year from the Void Hub Limited Team!",
            "New Hit relay: every farm now sends its hits by remote, on any body part of the enemy, with no swinging hands, no clicking and no camera movement.",
            "The relay learns the game's hit call by itself. It sends a few real clicks at the start, then stops. You can also hit something once by hand.",
            "Candy farm fixed for the latest game update: gift boxes use their own hit format, enemies use theirs, and attacks are much faster.",
            "Two new Combat sliders set the relay speed: delay between bursts and hits per burst.",
            "Native click attack stays as a backup and is off by default.",
            "The exit button is more reliable: every cleanup step runs on its own and the menu always closes.",
            "The Sea and Secret Quest tabs were removed.",
            "A New Year banner flashes once a day when the script is updated.",
            "Version 1.1.1: the Krampus boss was added. Find it in the Candy tab.",
            "Candy tab: the Krampus helper flies to the Tree Elf, talks to it, farms gift boxes until you press I have everything (10 Christmas Stockings and 30 Christmas Ornaments), then goes to Krampus.",
            "New Katakuri tab: farm the Cake Land or Chocolate Land enemies, visit drip_mama and fight Cake Prince or Dough King.",
            "A compact menu with tabs along the top and a search box to find any tab fast.",
            "Fly is easier: press F to start or stop flying. You fly in the direction you are looking.",
            "Speed is smoother and holds even when the game tries to slow you down.",
            "Level farm goes after the closest enemy for your quest. Choose the Farm method and turn Auto retake quest on or off.",
            "The Dungeon, Fishing and Bosses tabs were removed, and invisibility was removed from the PvP tab.",
        } },
        { "Good to know", {
            "Open Settings any time to see this list again with Show update log.",
            "Credits: Darshith, Script Developer. XRAVAN, Managing Director.",
            "Questions or ideas? Join our Discord: https://discord.gg/EhMmF5Yafe",
        } },
    }
    function Hub.showUpdateLog()
        -- only one update log can exist at a time, even if the script was started twice
        local genvLog = (type(getgenv) == "function" and getgenv()) or _G
        local prev = genvLog.__VOIDHUB_LOGOVERLAY
        if prev and prev.Parent then pcall(function() prev:Destroy() end) end
        local overlay, card = Hub.modal("Void Hub - Update log  v" .. Hub.Version, 420, 330)
        genvLog.__VOIDHUB_LOGOVERLAY = overlay
        local scroll = create("ScrollingFrame", {
            Size = UDim2.new(1, -28, 1, -96), Position = UDim2.fromOffset(14, 44), BackgroundColor3 = Theme.Card,
            BorderSizePixel = 0, ScrollBarThickness = 4, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ZIndex = 82,
        }, card)
        corner(scroll, 8)
        create("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10), PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8) }, scroll)
        create("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, scroll)
        local order = 0
        local function line(text, color, font, size)
            order = order + (1)
            create("TextLabel", {
                Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Text = text,
                TextColor3 = color, Font = font, TextSize = size, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top, LayoutOrder = order, ZIndex = 83,
            }, scroll)
        end
        for _, group in ipairs(Hub.UpdateLog) do
            line(group[1], Theme.Accent, Enum.Font.GothamBold, 13)
            for _, item in ipairs(group[2]) do
                line("-  " .. item, Theme.Text, Enum.Font.Gotham, 11)
            end
        end
        local close = create("TextButton", {
            Size = UDim2.new(1, -28, 0, 30), Position = UDim2.new(0, 14, 1, -42), BackgroundColor3 = Theme.Accent, Text = "Close",
            TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 13, AutoButtonColor = true, BorderSizePixel = 0, ZIndex = 82,
        }, card)
        corner(close, 8)
        close.MouseButton1Click:Connect(function() overlay:Destroy() end)
    end
    tSet:Button({ text = "Show update log", callback = Hub.showUpdateLog })

    -- Fishing, Dungeon and Bosses tabs are removed from the menu; their switches are forced off.
    for _, f in ipairs({ "AutoFish", "DungeonFarm", "DungeonCards", "DungeonAutoEnter" }) do
        if Controls[f] then pcall(Controls[f].Set, false, true) end
        Flags[f] = false
    end
    for i = #tabs, 1, -1 do
        local t = tabs[i]
        if t.name == "Fishing" or t.name == "Bosses" or t.name == "Dungeon" then
            pcall(function() t.btn:Destroy() end)
            pcall(function() t.page:Destroy() end)
            table.remove(tabs, i)
        end
    end

    -- Timed notifications
    task.spawn(function()
        while Hub.Running do
            task.wait(300)
            if not Hub.Running then break end
            notify("VOID HUB", "[SECURED BY KNOX SECURITY]", "good")
        end
    end)
    task.spawn(function()
        task.wait(5)
        while Hub.Running do
            task.wait(600)
            if not Hub.Running then break end
            notify("VOID HUB", "We would love to connect with our players. Join our Discord: https://discord.gg/EhMmF5Yafe", "good")
        end
    end)
    -- Void Hub API (your Render service): config.json carries the attack arguments, the mob database, the latest version and an
    -- announcement. Anything missing or invalid is ignored and the built-in defaults stay, so an offline API never breaks the script.
    Hub.API = "https://blox-fruits-api-blji.onrender.com"
    function Hub.apiLoad()
        local function show(text) if Hub.infoRows and Hub.infoRows["API"] then Hub.infoRows["API"](text) end end
        show("connecting...")
        local body = httpGet(Hub.API .. "/config.json")
        if not body then show("offline (built-in defaults)") return end
        local okJ, cfg = pcall(HttpService.JSONDecode, HttpService, body)
        if not okJ or type(cfg) ~= "table" then show("bad config.json (built-in defaults)") return end
        local applied = {}
        if type(cfg.attack) == "table" and tonumber(cfg.attack.arg1) and tonumber(cfg.attack.arg2) then
            Config.AttackArg, Config.AttackArg2 = tonumber(cfg.attack.arg1), tonumber(cfg.attack.arg2)
            applied[#applied + 1] = "attack args"
        end
        if type(cfg.mobDatabase) == "table" and #cfg.mobDatabase > 0 then
            local good = {}
            for _, e in ipairs(cfg.mobDatabase) do
                if type(e) == "table" and tonumber(e.Level) and type(e.Name) == "string" and type(e.Quest) == "string"
                    and type(e.MobLocation) == "string" and type(e.QuestGiverLocation) == "string" and tonumber(e.QuestOrder) then
                    good[#good + 1] = { Level = tonumber(e.Level), Name = e.Name, Quest = e.Quest, MobLocation = e.MobLocation,
                        QuestGiverLocation = e.QuestGiverLocation, QuestOrder = tonumber(e.QuestOrder) }
                end
            end
            if #good == #cfg.mobDatabase then
                Config.MobDatabase = good
                Farm.Memory = nil
                applied[#applied + 1] = "mob database (" .. #good .. " rows)"
            end
        end
        local ver = type(cfg.version) == "string" and cfg.version or "?"
        show("connected, API version " .. ver .. (#applied > 0 and (", applied: " .. table.concat(applied, ", ")) or ""))
        if type(cfg.announcement) == "string" and cfg.announcement ~= "" then notify("Void Hub", cfg.announcement:sub(1, 160), "good") end
    end
    task.defer(function() pcall(Hub.apiLoad) end)
    task.defer(function() pcall(Hub.showUpdateLog) end)
    -- Flashing update banner, once per day (date kept in a small file; falls back to once per session)
    task.defer(function()
        local today = os.date("%Y-%m-%d") .. "|" .. Hub.Version
        local file = "VoidHub_lastupdate.txt"
        local genvB = (type(getgenv) == "function" and getgenv()) or _G
        if genvB.__VOIDHUB_BANNER == today then return end
        local seen = nil
        pcall(function() if type(isfile) == "function" and isfile(file) then seen = readfile(file):match("^%s*(.-)%s*$") end end)
        if seen == today then return end
        genvB.__VOIDHUB_BANNER = today
        pcall(function() if type(writefile) == "function" then writefile(file, today) end end)
        local GOLD, PINK, CYAN = Color3.fromRGB(255, 215, 90), Color3.fromRGB(255, 90, 170), Color3.fromRGB(90, 220, 255)
        local banner = create("TextButton", {
            Size = UDim2.fromOffset(430, 160), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
            BackgroundColor3 = Color3.fromRGB(14, 12, 34), BorderSizePixel = 0, Text = "", AutoButtonColor = false, ZIndex = 95, ClipsDescendants = true,
        }, gui)
        corner(banner, 12)
        local st = stroke(banner, GOLD, 3)
        local palette = { GOLD, PINK, CYAN, Color3.fromRGB(150, 255, 120), Color3.fromRGB(190, 130, 255), Color3.new(1, 1, 1) }
        local confetti = {}
        for i = 1, 30 do
            local f = create("Frame", {
                Size = UDim2.fromOffset(4 + (i % 3) * 2, 6 + (i % 4) * 2), BackgroundColor3 = palette[(i % #palette) + 1], BorderSizePixel = 0, ZIndex = 96,
                Position = UDim2.fromOffset((i * 41) % 420, -((i * 29) % 160)),
            }, banner)
            confetti[i] = { f = f, x = (i * 41) % 420, y = -((i * 29) % 160), v = 60 + (i % 6) * 22, sway = (i % 7) + 1, spin = (i % 5) * 30 - 60 }
        end
        local function label(text, y, h, size, color, font)
            return create("TextLabel", {
                Size = UDim2.new(1, -20, 0, h), Position = UDim2.fromOffset(10, y), BackgroundTransparency = 1, Text = text,
                TextColor3 = color, Font = font, TextSize = size, ZIndex = 97,
            }, banner)
        end
        label("SCRIPT UPDATED  v" .. Hub.Version, 8, 26, 20, Theme.Accent, Enum.Font.GothamBlack)
        local ny = label("HAPPY NEW YEAR!", 36, 40, 32, GOLD, Enum.Font.GothamBlack)
        label("New: auto farm safety net + stronger hit hooks", 82, 20, 13, Theme.Text, Enum.Font.GothamMedium)
        label("From the Void Hub Limited Team", 108, 20, 13, PINK, Enum.Font.GothamBold)
        label("(click to close)", 134, 16, 10, Theme.Sub, Enum.Font.Gotham)
        local alive = true
        banner.MouseButton1Click:Connect(function() alive = false end)
        local t0, last = os.clock(), os.clock()
        while alive and Hub.Running and os.clock() - t0 < 10 and banner.Parent do
            local now = os.clock()
            local dt = now - last
            last = now
            local idx = math.floor((now - t0) * 4)
            pcall(function()
                st.Color = palette[(idx % #palette) + 1]
                ny.TextColor3 = palette[((idx + 1) % #palette) + 1]
                for _, c in ipairs(confetti) do
                    c.y = c.y + c.v * dt
                    if c.y > 160 then c.y = -10 end
                    c.f.Position = UDim2.fromOffset(c.x + math.sin(now * 2 + c.sway) * 10, c.y)
                    c.f.Rotation = (now * c.spin) % 360
                end
            end)
            task.wait()
        end
        pcall(function() banner:Destroy() end)
    end)
end)() end
selectTab(tInfo)
safe(refreshInfo)
notify("Void Hub loaded", "Press " .. ToggleKey.Name .. " or the V button to show or hide the menu.", "good")
