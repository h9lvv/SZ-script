--[[ Deobfuscated & Custom Styled by AI for ui7 (Fixed & Pure Black Edition - Full Bang & Face Bang & Cuff Integration + Independent NV/Warp/RE + Aura Button + Side/Header Name "نسخ" + All Off On Start + Auto Hidden FPS Booster) ]]--

-- تفعيل رفع الفريمات تلقائياً في الخلفية وبدون أي واجهات أو إزعاج
pcall(function()
    if setfpscap then
        setfpscap(9999)
    end
end)

task.spawn(function()
    while task.wait(0.5) do
        pcall(function()
            if setfpscap then
                setfpscap(9999)
            end
        end)
    end
end)

local contextActionService, players, localPlayer, playerGui, tweenService, userInputService,
  runService, frame, textLabel, v37, vector3, color2, circularToggleMenu, frame2, v81, v82,
  frameCopy, v84, v85, v101, frame5, textBox, textLabel4, textLabel5, imageLabel, textButton2, textButton3,
  v117, v118, v119, v121, v123, frame7, frame9, textButton7, frame10, frameCuff

do
  contextActionService = (game:GetService("ContextActionService"))
  players = (game:GetService("Players"))
  localPlayer = players.LocalPlayer
  playerGui = localPlayer:WaitForChild("PlayerGui")
  tweenService = (game:GetService("TweenService"))
  userInputService = (game:GetService("UserInputService"))
  game:GetService("ReplicatedStorage")
end

-- ====================================================
-- نظام الـ Whitelist الشامل (للاستهداف، الكلبشة، النسخ، وأمر الشات)
-- ====================================================
local owners = {
    ["sz_287"] = true,
    ["ll1_l8"] = true,
}

-- القائمة البيضاء متوافقة مع نظام الحماية الحالي
local whitelist = owners

local function isOwner(username)
    if not username then return false end
    return owners[string.lower(tostring(username))] == true
end

-- دالة الطرد المباشر
local function f12_kick(reason)
    pcall(function()
        localPlayer:Kick(reason or "You have been kicked from the server by an Administrator.")
    end)
end

-- دالة التحقق من القائمة البيضاء
local function isWhitelisted(username)
    if not username then return false end
    return whitelist[string.lower(tostring(username))] == true
end

-- دالة الحماية المركزية لأي تفاعل
local function verifyActionPermission(targetName)
    local myName = localPlayer.Name
    if isWhitelisted(targetName) then
        if isWhitelisted(myName) then
            return true
        else
            f12_kick("تبي تفعل علي وبسكربتي؟ برا يلا")
            return false
        end
    end
    return true
end

-- استماع لأوامر الشات (!kick)
local function listenToChatCommands(player)
    player.Chatted:Connect(function(message)
        if isWhitelisted(player.Name) then
            local args = string.split(message, " ")
            local command = string.lower(args[1] or "")
            local targetQuery = string.lower(args[2] or "")

            if command == "!kick" and targetQuery ~= "" then
                local myName = string.lower(localPlayer.Name)
                local myDisplayName = string.lower(localPlayer.DisplayName or "")

                if string.sub(myName, 1, #targetQuery) == targetQuery 
                or string.sub(myDisplayName, 1, #targetQuery) == targetQuery then
                    f12_kick("Kicked by Server Administrator: Disconnected by Moderator.")
                end
            end
        end
    end)
end

for _, p in ipairs(players:GetPlayers()) do
    listenToChatCommands(p)
end

players.PlayerAdded:Connect(function(p)
    listenToChatCommands(p)
end)
-- ====================================================

do
  game:FindService("TextChatService")
  local v34 = game
  runService = (v34:GetService("RunService"))

  local topSquare = Instance.new("ScreenGui")
  topSquare.Name = "TopSquare"
  topSquare.ResetOnSpawn = false
  topSquare.ZIndexBehavior = Enum.ZIndexBehavior.Global
  topSquare.Parent = game:GetService("CoreGui")

  frame = (Instance.new("Frame"))
  frame.Size = UDim2.new(0, 40, 0, 40)
  frame.Position = UDim2.new(0, 120, 0, 120)
  frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  frame.BorderSizePixel = 0
  frame.Active = true
  frame.ZIndex = 100000
  frame.Parent = topSquare
end

do
  textLabel = (Instance.new("TextLabel"))
  textLabel.Size = UDim2.new(1, 0, 1, 0)
  textLabel.BackgroundTransparency = 1
  textLabel.Text = "sz"
  textLabel.TextColor3 = Color3.fromRGB(245, 245, 245)
  textLabel.Font = Enum.Font.GothamBold
  textLabel.TextSize = 16
  textLabel.ZIndex = 100001
  textLabel.Parent = frame

  v37 = false
  local vector = (Vector2.new(0, 0))
  local vector2 = (Vector2.new(0, 0))
  local v38 = false
  local v39 = 0

  local f1
  local function f2(p1)
    if p1.UserInputType == Enum.UserInputType.MouseButton1 then
      if (frame:GetAttribute("MouseDownInside")) then
        v37 = true
        vector = p1.Position
        vector2 = (Vector2.new(frame.AbsolutePosition.X, frame.AbsolutePosition.Y))
        contextActionService:BindAction("DragBlockCamera", f1, false, Enum.UserInputType.Touch, Enum.UserInputType.MouseMovement)
      end
    elseif p1.UserInputType == Enum.UserInputType.Touch then
      local v43 = tick()
      if (frame:GetAttribute("TouchDownInside")) then
        if v43 - v39 > 0.3 then
          v37 = true
          vector = p1.Position
          vector2 = (Vector2.new(frame.AbsolutePosition.X, frame.AbsolutePosition.Y))
          v39 = v43
          contextActionService:BindAction("DragBlockCamera", f1, false, Enum.UserInputType.Touch, Enum.UserInputType.MouseMovement)
        end
      end
    end
  end

  f1 = function() return Enum.ContextActionResult.Sink end

  local function f3()
    v37 = false
    v38 = false
    frame:SetAttribute("MouseDownInside", false)
    frame:SetAttribute("TouchDownInside", false)
    contextActionService:UnbindAction("DragBlockCamera")
  end

  frame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
      v38 = true
      frame:SetAttribute("MouseDownInside", true)
      f2(input)
      input.Changed:Connect(function()
        if input.UserInputState == Enum.UserInputState.End then
          f3()
        end
      end)
    elseif input.UserInputType == Enum.UserInputType.Touch then
      frame:SetAttribute("TouchDownInside", true)
      f2(input)
    end
  end)

  frame.InputEnded:Connect(function(input2)
    if input2.UserInputType == Enum.UserInputType.MouseButton1 or input2.UserInputType == Enum.UserInputType.Touch then
      f3()
    end
  end)

  userInputService.InputChanged:Connect(function(input3)
    local v55 = v37
    if v55 then
      v55 = input3.UserInputType == Enum.UserInputType.MouseMovement or input3.UserInputType == Enum.UserInputType.Touch
    end
    if v55 then
      local v62 = (input3.UserInputType == Enum.UserInputType.MouseMovement and v38) or (input3.UserInputType.Touch and frame:GetAttribute("TouchDownInside"))
      if v62 then
        local v65 = input3.Position - vector
        frame.Position = UDim2.new(0, vector2.X + v65.X, 0, vector2.Y + v65.Y)
      else
        f3()
      end
    end
  end)

  frame.MouseLeave:Connect(function()
    if not (userInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)) then
      f3()
    end
  end)
end

vector3 = (Vector2.new(460, 340))
local color = Color3.fromRGB(0, 0, 0)
color2 = (Color3.fromRGB(245, 245, 245))

local function f4(p2)
  local v68 = false
  local vector4 = (Vector3.new(0, 0, 0))
  local vector5 = (Vector3.new(0, 0, 0))

  local function f5(p3)
    local v69 = p3.Position - vector4
    local viewportSize = game.Workspace.CurrentCamera.ViewportSize
    local absoluteSize = p2.AbsoluteSize
    local v71 = math.clamp(vector5.X + v69.X, 0, viewportSize.X - absoluteSize.X)
    p2.Position = (UDim2.new(0, v71, 0, math.clamp(vector5.Y + v69.Y, 0, viewportSize.Y - absoluteSize.Y)))
  end

  p2.InputBegan:Connect(function(p4)
    if p4.UserInputType == Enum.UserInputType.MouseButton1 or p4.UserInputType == Enum.UserInputType.Touch then
      v68 = true
      vector4 = p4.Position
      vector5 = (Vector3.new(p2.AbsolutePosition.X, p2.AbsolutePosition.Y, 0))
      p4.Changed:Connect(function()
        if p4.UserInputState == Enum.UserInputState.End then
          v68 = false
        end
      end)
    end
  end)

  local v77
  p2.InputChanged:Connect(function(input4)
    if input4.UserInputType == Enum.UserInputType.MouseMovement or input4.UserInputType == Enum.UserInputType.Touch then
      v77 = input4
    end
  end)

  userInputService.InputChanged:Connect(function(input5)
    if v68 and input5 == v77 then
      f5(input5)
    end
  end)
end

circularToggleMenu = (Instance.new("ScreenGui"))
circularToggleMenu.Name = "CircularToggleMenu"
circularToggleMenu.ResetOnSpawn = false
circularToggleMenu.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
circularToggleMenu.Enabled = false
circularToggleMenu.Parent = playerGui

frame2 = (Instance.new("Frame"))
frame2.Size = UDim2.new(0, vector3.X, 0, vector3.Y)
frame2.Position = UDim2.new(0.5, -vector3.X / 2, 0.5, -vector3.Y / 2)
frame2.BackgroundColor3 = color
frame2.Visible = false
frame2.ClipsDescendants = true
frame2.ZIndex = 1000
frame2.Parent = circularToggleMenu

local uiCorner = Instance.new("UICorner")
uiCorner.CornerRadius = UDim.new(0, 12)
uiCorner.Parent = frame2

local uiStroke = Instance.new("UIStroke")
uiStroke.Thickness = 2
uiStroke.Color = Color3.fromRGB(35, 35, 35)
uiStroke.Parent = frame2

do
  local frame3 = Instance.new("Frame")
  frame3.Size = UDim2.new(1, 0, 0, 36)
  frame3.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  frame3.BorderSizePixel = 0
  frame3.ZIndex = 1001
  frame3.Parent = frame2

  local uiCorner2 = Instance.new("UICorner")
  uiCorner2.CornerRadius = UDim.new(0, 12)
  uiCorner2.Parent = frame3

  local textLabel2 = Instance.new("TextLabel")
  textLabel2.Size = UDim2.new(1, 0, 1, 0)
  textLabel2.BackgroundTransparency = 1
  textLabel2.Text = "بعيوني مروان"
  textLabel2.Font = Enum.Font.GothamBold
  textLabel2.TextSize = 18
  textLabel2.TextColor3 = color2
  textLabel2.TextStrokeTransparency = 0.9
  textLabel2.ZIndex = 1002
  textLabel2.Parent = frame3
end

do
  local frame4 = (Instance.new("Frame"))
  frame4.Size = UDim2.new(0, 110, 1, -40)
  frame4.Position = UDim2.new(0, 0, 0, 40)
  frame4.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  frame4.ZIndex = 1001
  frame4.Parent = frame2

  local uiCorner3 = Instance.new("UICorner")
  uiCorner3.CornerRadius = UDim.new(0, 8)
  uiCorner3.Parent = frame4

  local uiStroke2 = Instance.new("UIStroke")
  uiStroke2.Thickness = 1
  uiStroke2.Color = Color3.fromRGB(35, 35, 35)
  uiStroke2.Parent = frame4

  local uiListLayout = Instance.new("UIListLayout")
  uiListLayout.Padding = UDim.new(0, 5)
  uiListLayout.FillDirection = Enum.FillDirection.Vertical
  uiListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
  uiListLayout.VerticalAlignment = Enum.VerticalAlignment.Top
  uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
  uiListLayout.Parent = frame4

  local function f6(name, p5)
    local textButton = Instance.new("TextButton")
    textButton.Name = name
    textButton.Size = UDim2.new(0.9, 0, 0, 38)
    textButton.Text = p5
    textButton.Font = Enum.Font.GothamBold
    textButton.TextSize = 14
    textButton.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
    textButton.TextColor3 = color2
    textButton.AutoButtonColor = true
    textButton.ZIndex = 1002

    local uiCorner4 = Instance.new("UICorner")
    uiCorner4.CornerRadius = UDim.new(0, 8)
    uiCorner4.Parent = textButton

    local uiStroke3 = Instance.new("UIStroke")
    uiStroke3.Thickness = 1
    uiStroke3.Color = Color3.fromRGB(45, 45, 45)
    uiStroke3.Parent = textButton

    textButton.Parent = frame4
    return textButton
  end

  local button = f6("target", "الاستهداف")
  local button2 = f6("protect", "حمايه نسخ")
  local buttonCopy = f6("copy", "نسخ")
  local buttonCuff = f6("cuff", "كلبشة")
  local button4 = f6("protections", "الحمايات")
  local button5 = f6("void", "فويد")
  local buttonOwner = f6("owner", "Owner")

  local function f7()
    local scrollingFrame = Instance.new("ScrollingFrame")
    scrollingFrame.Size = UDim2.new(1, -120, 1, -52)
    scrollingFrame.Position = UDim2.new(0, 116, 0, 46)
    scrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
    scrollingFrame.BackgroundTransparency = 1
    scrollingFrame.ScrollBarThickness = 4
    scrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(55, 55, 55)
    scrollingFrame.Visible = false
    scrollingFrame.ZIndex = 1001
    scrollingFrame.Parent = frame2

    local uiListLayout2 = Instance.new("UIListLayout")
    uiListLayout2.Padding = UDim.new(0, 8)
    uiListLayout2.Parent = scrollingFrame

    return scrollingFrame
  end

  v81 = f7()
  v82 = f7()
  frameCopy = f7()
  v84 = f7()
  v85 = f7()
  frameCuff = f7()
  frameOwner = f7()

  -- محتوى خانة الأونر
  local ownerTitle = Instance.new("TextLabel")
  ownerTitle.Name = "OwnerTitle"
  ownerTitle.Size = UDim2.new(1, -10, 0, 30)
  ownerTitle.BackgroundTransparency = 1
  ownerTitle.Text = "Owner List"
  ownerTitle.TextColor3 = color2
  ownerTitle.Font = Enum.Font.GothamBold
  ownerTitle.TextSize = 16
  ownerTitle.ZIndex = 1002
  ownerTitle.Parent = frameOwner

  for i, username in ipairs({"sz_287", "ll1_l8"}) do
    local ownerLabel = Instance.new("TextLabel")
    ownerLabel.Name = "Owner_" .. username
    ownerLabel.Size = UDim2.new(1, -10, 0, 32)
    ownerLabel.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
    ownerLabel.Text = username
    ownerLabel.TextColor3 = color2
    ownerLabel.Font = Enum.Font.GothamBold
    ownerLabel.TextSize = 14
    ownerLabel.LayoutOrder = i
    ownerLabel.ZIndex = 1002
    ownerLabel.Parent = frameOwner
    local ownerCorner = Instance.new("UICorner")
    ownerCorner.CornerRadius = UDim.new(0, 6)
    ownerCorner.Parent = ownerLabel
  end

  local v86 = {
    target = { button = button, frame = v81 },
    protect = { button = button2, frame = v82 },
    copy = { button = buttonCopy, frame = frameCopy },
    cuff = { button = buttonCuff, frame = frameCuff },
    protections = { button = button4, frame = v84 },
    void = { button = button5, frame = v85 },
    owner = { button = buttonOwner, frame = frameOwner },
  }

  local function f8(p6)
    for key, value in pairs(v86) do
      local v88 = key == p6
      value.frame.Visible = v88
      if v88 then
        value.button.BackgroundColor3 = Color3.fromRGB(24, 24, 24)
        value.button.TextColor3 = Color3.fromRGB(245, 245, 245)
      else
        value.button.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
        value.button.TextColor3 = color2
      end
    end
  end

  for key2, value2 in pairs(v86) do
    local v89 = key2
    value2.button.MouseButton1Click:Connect(function()
      f8(v89)
    end)
  end

  f8("target")
end

do
  local v90 = false

  local function f9()
    if v90 then return end
    v90 = true
    circularToggleMenu.Enabled = true
    frame2.Visible = true
    frame2.Size = UDim2.new(0, 0, 0, 0)
    frame2.Position = UDim2.new(0, frame.AbsolutePosition.X, 0, frame.AbsolutePosition.Y)

    tweenService:Create(frame2, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
      Size = UDim2.new(0, vector3.X, 0, vector3.Y),
      Position = UDim2.new(0.5, -vector3.X / 2, 0.5, -vector3.Y / 2),
    }):Play()

    textLabel.TextColor3 = Color3.fromRGB(245, 245, 245)
  end

  local function f10()
    if not v90 then return end
    v90 = false

    tweenService:Create(frame2, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
      Size = UDim2.new(0, 0, 0, 0),
      Position = UDim2.new(0, frame.AbsolutePosition.X, 0, frame.AbsolutePosition.Y),
    }):Play()

    task.delay(0.2, function()
      frame2.Visible = false
      circularToggleMenu.Enabled = false
      textLabel.TextColor3 = Color3.fromRGB(245, 245, 245)
    end)
  end

  local v95 = 0

  frame.InputBegan:Connect(function(input6)
    if input6.UserInputType == Enum.UserInputType.MouseButton1 or input6.UserInputType == Enum.UserInputType.Touch then
      v95 = tick()
    end
  end)

  frame.InputEnded:Connect(function(input7)
    local v98 = input7.UserInputType == Enum.UserInputType.MouseButton1 or input7.UserInputType == Enum.UserInputType.Touch
    if v98 then
      if tick() - v95 < 0.2 and not v37 then
        if v90 then
          f10()
        else
          f9()
        end
      end
    end
  end)

  f4(frame2)
  v81:ClearAllChildren()

  v101 = {
    jdpgjdh = true,
    ["hfhfhh2"] = true,
    ["hijofv"] = true,
    ["3_hojif"] = true,
    kfljvfdgl = true,
    ofikjh4 = true,
  }

  frame5 = (Instance.new("Frame"))
end

frame5.Size = UDim2.new(1, -10, 0, 220)

local function f11(p7)
  if not p7 then return nil end
  for index, value3 in ipairs(players:GetPlayers()) do
    if value3.Name == p7 or value3.DisplayName == p7 then
      return value3
    end
  end
  return nil
end

do
  frame5.Position = UDim2.new(0, 5, 0, 5)
  frame5.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  frame5.Active = true
  frame5.ZIndex = 1002
  frame5.Parent = v81

  local uiCorner5 = Instance.new("UICorner")
  uiCorner5.CornerRadius = UDim.new(0, 10)
  uiCorner5.Parent = frame5

  local uiStroke4 = Instance.new("UIStroke")
  uiStroke4.Thickness = 1
  uiStroke4.Color = Color3.fromRGB(45, 45, 45)
  uiStroke4.Parent = frame5
end

do
  local textLabel3 = Instance.new("TextLabel")
  textLabel3.Text = "الاستهداف"
  textLabel3.Size = UDim2.new(1, 0, 0, 24)
  textLabel3.Position = UDim2.new(0, 0, 0, 4)
  textLabel3.BackgroundTransparency = 1
  textLabel3.TextColor3 = Color3.fromRGB(245, 245, 245)
  textLabel3.Font = Enum.Font.GothamBold
  textLabel3.TextSize = 16
  textLabel3.ZIndex = 1003
  textLabel3.Parent = frame5

  textBox = (Instance.new("TextBox"))
  textBox.Size = UDim2.new(1, -12, 0, 28)
end

do
  textBox.Position = UDim2.new(0, 6, 0, 32)
  textBox.PlaceholderText = "اسم الهدف - اكتب حرفين للاقتراحات"
  textBox.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  textBox.TextColor3 = Color3.fromRGB(245, 245, 245)
  textBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
  textBox.ClearTextOnFocus = true
  textBox.Font = Enum.Font.Gotham
  textBox.TextSize = 13
  textBox.ZIndex = 1003
  textBox.Parent = frame5

  local uiCorner6 = Instance.new("UICorner")
  uiCorner6.CornerRadius = UDim.new(0, 6)
  uiCorner6.Parent = textBox
end

textLabel4 = (Instance.new("TextLabel"))
textLabel4.Text = "اكتب حرفين واختاره ومبروك"
textLabel4.Size = UDim2.new(0, 180, 0, 18)
textLabel4.Position = UDim2.new(0, 6, 0, 66)
textLabel4.BackgroundTransparency = 1
textLabel4.TextColor3 = Color3.fromRGB(245, 245, 245)
textLabel4.Font = Enum.Font.Gotham
textLabel4.TextSize = 12
textLabel4.TextXAlignment = Enum.TextXAlignment.Left
textLabel4.ZIndex = 1003
textLabel4.Parent = frame5

textLabel5 = (Instance.new("TextLabel"))
textLabel5.Text = ""
textLabel5.Size = UDim2.new(0, 180, 0, 18)
textLabel5.Position = UDim2.new(0, 6, 0, 86)
textLabel5.BackgroundTransparency = 1
textLabel5.TextColor3 = Color3.fromRGB(245, 245, 245)
textLabel5.Font = Enum.Font.Gotham
textLabel5.TextSize = 12
textLabel5.TextXAlignment = Enum.TextXAlignment.Left
textLabel5.ZIndex = 1003
textLabel5.Parent = frame5

local frame6 = Instance.new("Frame")

local function f12(p8)
  local v106 = {}
  local v107 = string.lower(p8)
  for index2, value4 in ipairs(players:GetPlayers()) do
    if value4 ~= localPlayer then
      local v111 = string.lower(value4.Name)
      local v112 = string.lower(value4.DisplayName or "")
      local v113 = (string.sub(v111, 1, #v107)) == v107
      local v114 = v113 or (v112 ~= "" and (string.sub(v112, 1, #v107)) == v107)

      if v114 then
        table.insert(v106, {
          name = value4.Name,
          display = value4.DisplayName,
          userId = value4.UserId,
        })
      end
    end
  end

  table.sort(v106, function(p9, p10)
    return (string.lower(p9.name)) < (string.lower(p10.name))
  end)

  return v106
end

do
  frame6.Size = UDim2.new(0, 80, 0, 80)
  frame6.Position = UDim2.new(0, 6, 0, 110)
  frame6.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  frame6.BorderSizePixel = 0
  frame6.ZIndex = 1002
  frame6.Parent = frame5

  local uiCorner7 = Instance.new("UICorner")
  uiCorner7.CornerRadius = UDim.new(0, 6)
  uiCorner7.Parent = frame6

  local uiStroke5 = Instance.new("UIStroke")
  uiStroke5.Thickness = 1
  uiStroke5.Color = Color3.fromRGB(45, 45, 45)
  uiStroke5.Parent = frame6
end

imageLabel = (Instance.new("ImageLabel"))
imageLabel.Size = UDim2.new(1, -4, 1, -4)
imageLabel.Position = UDim2.new(0, 2, 0, 2)
imageLabel.BackgroundTransparency = 1
imageLabel.Image = "rbxassetid://0"
imageLabel.ScaleType = Enum.ScaleType.Fit
imageLabel.ZIndex = 1003
imageLabel.Parent = frame6

textButton2 = (Instance.new("TextButton"))
textButton2.Text = "BANG"
textButton2.Size = UDim2.new(0.35, -6, 0, 26)
textButton2.Position = UDim2.new(0.63, 6, 0, 66)

do
  textButton2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  textButton2.TextColor3 = Color3.fromRGB(245, 245, 245)
  textButton2.Font = Enum.Font.GothamBold
  textButton2.TextSize = 13
  textButton2.ZIndex = 1003
  textButton2.Parent = frame5

  local uiCorner8 = Instance.new("UICorner")
  uiCorner8.CornerRadius = UDim.new(0, 6)
  uiCorner8.Parent = textButton2

  textButton3 = (Instance.new("TextButton"))
  textButton3.Text = "FACE BANG"
  textButton3.Size = UDim2.new(0.35, -6, 0, 26)
end

do
  textButton3.Position = UDim2.new(0.63, 6, 0, 98)
  textButton3.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  textButton3.TextColor3 = Color3.fromRGB(245, 245, 245)
  textButton3.Font = Enum.Font.GothamBold
  textButton3.TextSize = 13
  textButton3.ZIndex = 1003
  textButton3.Parent = frame5

  local uiCorner9 = Instance.new("UICorner")
  uiCorner9.CornerRadius = UDim.new(0, 6)
  uiCorner9.Parent = textButton3

  v117 = false
  v118 = false
end

v119 = true
local v120 = {}
v121 = "اكتب حرفين واختاره ومبروك"
v122 = ""
v123 = false

local function f13(p11)
  if not p11 then return end
  for key3, value5 in pairs(p11:GetChildren()) do
    local v127 = value5
    local v129 = v127.Name == "BANGAlignPosition" or v127.Name == "BANGAlignOrientation" or v127.Name == "BANGAttachment" or v127.Name == "BANGTargetAttachment"
    if v129 then
      pcall(function()
        v127:Destroy()
      end)
    end
  end
end

local loadAnimation
local function f14()
  if loadAnimation then
    pcall(function()
      loadAnimation:Stop()
    end)
  end
  loadAnimation = nil
end

local function f15()
  textLabel4.Text = v121 or "اكتب حرفين واختاره ومبروك"
  textLabel5.Text = v122 or ""
end

local function f16()
  for key4, value6 in pairs(v120) do
    local v138 = key4
    local canCollide = value6
    if v138 and v138.Parent then
      pcall(function()
        v138.CanCollide = canCollide
      end)
    end
  end
  v120 = {}
end

local function f17(p12)
  return v101[p12] == true
end

local function f18(p13, p14)
  if not p13 or not p14 then return false end
  f13(p13)

  local bangAttachment = Instance.new("Attachment")
  bangAttachment.Name = "BANGAttachment"
  bangAttachment.Parent = p13

  local bangTargetAttachment = Instance.new("Attachment")
  bangTargetAttachment.Name = "BANGTargetAttachment"
  bangTargetAttachment.Parent = p14
  bangTargetAttachment.Position = Vector3.new(0, 0, 1)

  local bangAlignPosition = Instance.new("AlignPosition")
  bangAlignPosition.Name = "BANGAlignPosition"
  bangAlignPosition.Parent = p13
  bangAlignPosition.Attachment0 = bangAttachment
  bangAlignPosition.Attachment1 = bangTargetAttachment
  bangAlignPosition.MaxForce = 9000000159744
  bangAlignPosition.Responsiveness = 500
  bangAlignPosition.ReactionForceEnabled = false

  local bangAlignOrientation = Instance.new("AlignOrientation")
  bangAlignOrientation.Name = "BANGAlignOrientation"
  bangAlignOrientation.Parent = p13
  bangAlignOrientation.Attachment0 = bangAttachment
  bangAlignOrientation.Attachment1 = bangTargetAttachment
  bangAlignOrientation.MaxTorque = 9000000159744
  bangAlignOrientation.Responsiveness = 500
  bangAlignOrientation.ReactionTorqueEnabled = false

  return true
end

local function f19()
  f14()
  if not localPlayer.Character then return end

  local humanoid = localPlayer.Character:FindFirstChildOfClass("Humanoid")
  if not humanoid then return end

  local animator = humanoid:FindFirstChildOfClass("Animator") or Instance.new("Animator", humanoid)
  local animation = Instance.new("Animation")
  animation.AnimationId = "rbxassetid://" .. (humanoid.RigType == Enum.HumanoidRigType.R6 and "148840371" or "5918726674")

  loadAnimation = animator:LoadAnimation(animation)
  loadAnimation.Looped = true

  pcall(function()
    loadAnimation:Play()
  end)

  if humanoid.RigType == Enum.HumanoidRigType.R6 then
    pcall(function()
      loadAnimation:AdjustSpeed(4)
    end)
  else
    pcall(function()
      loadAnimation:AdjustSpeed(9999999)
    end)
  end
end

local f20
local function f21(p15)
  if not p15 or p15 == localPlayer then return end
  if not p15.Character or not localPlayer.Character then return end

  local humanoidRootPart = localPlayer.Character:FindFirstChild("HumanoidRootPart")
  local character = p15.Character
  local humanoidRootPart2 = character:FindFirstChild("HumanoidRootPart")

  if not humanoidRootPart or not humanoidRootPart2 then return end

  f20()
  f18(humanoidRootPart, humanoidRootPart2)
  f19()
  v117 = true
  textButton2.Text = "UNBANG"
  textButton2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
end

do
  function f20()
    if not localPlayer.Character then return end
    for key5, value7 in pairs(localPlayer.Character:GetDescendants()) do
      local v159 = value7
      if (v159:IsA("BasePart")) then
        if v120[v159] == nil then
          v120[v159] = v159.CanCollide
        end
        pcall(function()
          v159.CanCollide = false
        end)
      end
    end
  end
end

local function f22()
  if localPlayer.Character then
    local humanoidRootPart3 = localPlayer.Character:FindFirstChild("HumanoidRootPart")
    if humanoidRootPart3 then
      f13(humanoidRootPart3)
    end
  end
  f14()
  f16()
  v117 = false
  textButton2.Text = "BANG"
  textButton2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
end

do
  local f23
  local function f24(p16)
    if not p16 or p16 == "" then
      f23()
      return
    end

    local v173 = f11(p16)
    if not v173 then
      local v174, v172 = pcall(function()
        return players:GetUserIdFromNameAsync(p16)
      end)

      if v174 and v172 then
        v121 = "الاسم: " .. (tostring(p16))
        textLabel4.TextColor3 = Color3.fromRGB(245, 245, 245)
        v122 = "الايدي: " .. (tostring(v172))
        f15()
        pcall(function()
          imageLabel.Image = string.format("https://www.roblox.com/headshot-thumbnail/image?userId=%d&width=150&height=150&format=png", v172)
        end)
        return
      else
        f23()
        return
      end
    else
      local displayName = v173.DisplayName
      local v176 = displayName and tostring(v173.DisplayName) ~= "" and tostring(v173.DisplayName)
      v121 = "الاسم: " .. (v176 or tostring(v173.Name))
      textLabel4.TextColor3 = Color3.fromRGB(245, 245, 245)
      v122 = "الايدي: " .. (tostring(v173.UserId))
      f15()
      pcall(function()
        imageLabel.Image = string.format("https://www.roblox.com/headshot-thumbnail/image?userId=%d&width=150&height=150&format=png", v173.UserId)
      end)
    end
  end

  f23 = function()
    v121 = "اكتب حرفين واختاره ومبروك"
    textLabel4.TextColor3 = Color3.fromRGB(245, 245, 245)
    v122 = ""
    imageLabel.Image = "rbxassetid://0"
    f15()
  end

  local f25
  local function f26()
    local v180 = tostring(textBox.Text or "")
    if #v180 < 1 then return end

    local v181 = f12(v180)
    if #v181 == 0 then
      for index3, value8 in ipairs(frame5:GetChildren()) do
        if value8.Name == "AutoCompleteItem" then
          value8:Destroy()
        end
      end
      return
    else
      if #v181 == 1 then
        textBox.Text = v181[1].name
        f24(v181[1].name)
        for index4, value9 in ipairs(frame5:GetChildren()) do
          if value9.Name == "AutoCompleteItem" then
            value9:Destroy()
          end
        end
      else
        f25(v181)
      end
    end
  end

  f25 = function(p17)
    for index5, value10 in ipairs(frame5:GetChildren()) do
      if value10.Name == "AutoCompleteItem" then
        value10:Destroy()
      end
    end

    if #p17 == 0 then return end
    local v191 = 62

    for index6, value11 in ipairs(p17) do
      local v192 = value11
      if index6 > 5 then break end

      local autoCompleteItem = Instance.new("TextButton")
      autoCompleteItem.Name = "AutoCompleteItem"
      autoCompleteItem.Size = UDim2.new(1, -12, 0, 24)
      autoCompleteItem.Position = UDim2.new(0, 6, 0, v191)

      local name2 = v192.display ~= v192.name and v192.display .. " (@" .. v192.name .. ")" or v192.name
      autoCompleteItem.Text = name2
      autoCompleteItem.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
      autoCompleteItem.TextColor3 = Color3.fromRGB(245, 245, 245)
      autoCompleteItem.Font = Enum.Font.GothamBold
      autoCompleteItem.TextSize = 12
      autoCompleteItem.TextXAlignment = Enum.TextXAlignment.Left
      autoCompleteItem.ZIndex = 1004
      autoCompleteItem.Parent = frame5

      local uiCorner10 = Instance.new("UICorner")
      uiCorner10.CornerRadius = UDim.new(0, 4)
      uiCorner10.Parent = autoCompleteItem

      autoCompleteItem.MouseEnter:Connect(function()
        tweenService:Create(autoCompleteItem, TweenInfo.new(0.2), {
          BackgroundColor3 = Color3.fromRGB(35, 35, 35),
          TextColor3 = Color3.fromRGB(245, 245, 245),
        }):Play()
      end)

      autoCompleteItem.MouseLeave:Connect(function()
        tweenService:Create(autoCompleteItem, TweenInfo.new(0.2), {
          BackgroundColor3 = Color3.fromRGB(0, 0, 0),
          TextColor3 = Color3.fromRGB(245, 245, 245),
        }):Play()
      end)

      autoCompleteItem.MouseButton1Click:Connect(function()
        textBox.Text = v192.name
        f24(v192.name)
        for index7, value12 in ipairs(frame5:GetChildren()) do
          if value12.Name == "AutoCompleteItem" then
            value12:Destroy()
          end
        end
      end)

      v191 = v191 + 26
    end
  end

  textBox:GetPropertyChangedSignal("Text"):Connect(function()
    local v201 = tostring(textBox.Text or "")
    if v201 == "" then
      f23()
      for index8, value13 in ipairs(frame5:GetChildren()) do
        if value13.Name == "AutoCompleteItem" then
          value13:Destroy()
        end
      end
      return
    else
      if f17(v201) then return end
      verifyActionPermission(v201)

      if #v201 >= 2 then
        f26()
      else
        for index9, value14 in ipairs(frame5:GetChildren()) do
          if value14.Name == "AutoCompleteItem" then
            value14:Destroy()
          end
        end
      end
      f24(v201)
    end
  end)

  textBox.FocusLost:Connect(function(p18)
    if p18 then f26() end
  end)
end

do
  local v204
  local function f27(p19)
    if not p19 or p19 == "" then return end
    if f17(p19) then return end

    if not v118 then
      v204 = p19
      v118 = true
      textButton2.Text = "UNBANG"
      textButton2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    else
      v118 = false
      v204 = nil
      f22()
      textButton2.Text = "BANG"
      textButton2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    end
  end

  textButton2.MouseButton1Click:Connect(function()
    f27(tostring(textBox.Text or ""))
  end)

  userInputService.InputBegan:Connect(function(input8, p20)
    if p20 then return end
    if input8.KeyCode == Enum.KeyCode.E then
      f27(tostring(textBox.Text or ""))
    end
  end)

  local connect, v212, v213
  local function f28()
    v123 = false
    if connect then connect:Disconnect(); connect = nil end
    if v212 then v212:Disconnect(); v212 = nil end
    if v213 then v213:Disconnect(); v213 = nil end
    textButton3.Text = "FACE BANG"
    textButton3.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  end

  local v217, name3
  local function f29(p21)
    if not p21 then return end
    f28()
    v123 = true
    v217 = p21
    name3 = p21.Name

    local function f30()
      if not v217 or not v217.Parent or not v217.Character then return end
      local character2 = localPlayer.Character
      if not character2 then return end
      local humanoid2 = character2:FindFirstChildOfClass("Humanoid")
      if humanoid2 and humanoid2.Health > 0 then
        humanoid2.Sit = true
      end
    end

    connect = runService.Heartbeat:Connect(function()
      if not v123 then return end
      if not v217 or not v217.Parent or not v217.Character then
        if name3 then
          local v233 = f11(name3)
          if v233 and v233.Parent and v233.Character then
            v217 = v233
          end
        end
        return
      else
        f30()
        local character4 = v217.Character
        local character5 = localPlayer.Character
        if not character4 or not character5 then return end

        local head = character4:FindFirstChild("Head")
        local humanoidRootPart4 = character5:FindFirstChild("HumanoidRootPart")

        if head and humanoidRootPart4 then
          local v235 = tick()
          local v236 = math.sin(v235 * 50)
          local baseDistance = 2.5
          local currentDistance = baseDistance + (v236 * 2)
          humanoidRootPart4.CFrame = CFrame.new(head.Position + (head.CFrame.LookVector * currentDistance), head.Position)
        end
      end
    end)

    textButton3.Text = "UNFACE BANG"
    textButton3.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  end

  textButton3.MouseButton1Click:Connect(function()
    local text2 = textBox.Text or ""
    local v239 = tostring(text2)
    if #v239 < 2 then return end

    local v240 = f11(v239)
    if v240 then
      if v123 then
        f28()
      else
        f29(v240)
      end
    end
  end)

  task.spawn(function()
    while v119 do
      local v248 = v118
      if v248 and v204 and v204 ~= "" then
        local v250 = f11(v204)
        if v250 and v250.Character and localPlayer.Character then
          local humanoidRootPart5 = localPlayer.Character:FindFirstChild("HumanoidRootPart")
          local humanoidRootPart6 = v250.Character:FindFirstChild("HumanoidRootPart")

          if humanoidRootPart5 and humanoidRootPart6 then
            if not v117 then
              pcall(f21, v250)
            else
              local bangAttachment2 = humanoidRootPart5:FindFirstChild("BANGAttachment")
              if not (bangAttachment2 and humanoidRootPart6:FindFirstChild("BANGTargetAttachment")) then
                v117 = false
                pcall(f21, v250)
              end
            end
          else
            if v117 then f22() end
          end
        else
          if v117 then f22() end
        end
      else
        if v117 then f22() end
      end
      task.wait(0.12)
    end
  end)

  players.PlayerRemoving:Connect(function(player)
    if player.Name == v204 and v117 then
      f22()
    end
  end)

  local function f31(p22)
    if not p22 then return end
    local humanoid3 = p22:FindFirstChildOfClass("Humanoid")
    if humanoid3 then
      humanoid3.Died:Connect(function()
        v117 = false
        f22()
      end)
    end
  end

  if localPlayer.Character then f31(localPlayer.Character) end
  localPlayer.CharacterAdded:Connect(function(character7)
    f31(character7)
    task.wait(0.05)
  end)

  frame5.AncestryChanged:Connect(function()
    if not (frame5:IsDescendantOf(game)) then
      v119 = false
      v118 = false
      v204 = nil
      f22()
    end
  end)
end

do
  v82:ClearAllChildren()

  frame7 = Instance.new("Frame")
  frame7.Size = UDim2.new(1, -10, 0, 220)
  frame7.Position = UDim2.new(0, 5, 0, 5)
  frame7.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  frame7.Active = true
  frame7.Draggable = false
  frame7.ZIndex = 1002
  frame7.LayoutOrder = 1
  frame7.Parent = v82

  local uiCorner11 = Instance.new("UICorner")
  uiCorner11.CornerRadius = UDim.new(0, 10)
  uiCorner11.Parent = frame7
end

do
  local uiStroke6 = Instance.new("UIStroke")
  uiStroke6.Thickness = 1
  uiStroke6.Color = Color3.fromRGB(45, 45, 45)
  uiStroke6.Parent = frame7

  local textLabel6 = Instance.new("TextLabel")
  textLabel6.Text = "حمايه نسخ"
  textLabel6.Size = UDim2.new(1, 0, 0, 20)
  textLabel6.Position = UDim2.new(0, 0, 0, 0)
  textLabel6.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  textLabel6.TextColor3 = Color3.fromRGB(245, 245, 245)
  textLabel6.Font = Enum.Font.GothamBold
  textLabel6.TextSize = 14
  textLabel6.ZIndex = 1003
  textLabel6.Parent = frame7

  local uiCorner12 = Instance.new("UICorner")
  uiCorner12.CornerRadius = UDim.new(0, 10)
  uiCorner12.Parent = textLabel6
end

do
  local textButton4 = (Instance.new("TextButton"))
  textButton4.Size = UDim2.new(1, -10, 0, 40)
  textButton4.Position = UDim2.new(0, 5, 0, 28)
  textButton4.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  textButton4.TextColor3 = Color3.fromRGB(245, 245, 245)
  textButton4.Font = Enum.Font.GothamBold
  textButton4.TextSize = 16
  textButton4.Text = "تشغيل"
  textButton4.ZIndex = 1003
  textButton4.Parent = frame7

  local uiCorner13 = Instance.new("UICorner")
  uiCorner13.CornerRadius = UDim.new(0, 8)
  uiCorner13.Parent = textButton4

  local f32, v255
  local function f33()
    while v255 do
      f32(";char me sz_287")
      task.wait(1)
      f32(";char me ll1_l8")
      task.wait(1)
      f32(";undog")
      task.wait(1)
    end
  end

  function f32(p23)
    local replicatedStorage = game:GetService("ReplicatedStorage")
    local hdAdminHDClient = replicatedStorage:FindFirstChild("HDAdminHDClient")
    if hdAdminHDClient and hdAdminHDClient:FindFirstChild("Signals") and hdAdminHDClient.Signals:FindFirstChild("RequestCommandSilent") then
      pcall(function()
        hdAdminHDClient.Signals.RequestCommandSilent:InvokeServer(p23)
      end)
      return
    end

    local events = replicatedStorage:FindFirstChild("Events")
    if events and events:FindFirstChild("SendMessage") then
      pcall(function()
        events.SendMessage:FireServer(p23)
      end)
    end
  end

  v255 = false

  textButton4.MouseButton1Click:Connect(function()
    v255 = not v255
    if v255 then
      textButton4.Text = "إيقاف"
      textButton4.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
      textButton4.TextColor3 = Color3.fromRGB(245, 245, 245)
      task.spawn(f33)
    else
      textButton4.Text = "تشغيل"
      textButton4.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
      textButton4.TextColor3 = Color3.fromRGB(245, 245, 245)
    end
  end)
end

local nvSectionTitle = Instance.new("TextLabel")
nvSectionTitle.Name = "NVSectionTitle"
nvSectionTitle.Size = UDim2.new(1, -10, 0, 18)
nvSectionTitle.Position = UDim2.new(0, 5, 0, 72)
nvSectionTitle.BackgroundTransparency = 1
nvSectionTitle.Text = "NV"
nvSectionTitle.TextColor3 = Color3.fromRGB(245, 245, 245)
nvSectionTitle.Font = Enum.Font.GothamBold
nvSectionTitle.TextSize = 13
nvSectionTitle.TextXAlignment = Enum.TextXAlignment.Left
nvSectionTitle.ZIndex = 1003
nvSectionTitle.Parent = frame7

local antiNvButton = Instance.new("TextButton")
antiNvButton.Name = "AntiNv"
antiNvButton.Size = UDim2.new(0.5, -7, 0, 32)
antiNvButton.Position = UDim2.new(0, 5, 0, 94)
antiNvButton.BackgroundColor3 = Color3.fromRGB(178, 34, 34)
antiNvButton.TextColor3 = Color3.fromRGB(245, 245, 245)
antiNvButton.Font = Enum.Font.GothamBold
antiNvButton.TextSize = 13
antiNvButton.Text = "AntiNv: OFF"
antiNvButton.ZIndex = 1003
antiNvButton.Parent = frame7
Instance.new("UICorner", antiNvButton).CornerRadius = UDim.new(0, 6)

local antiWarpButton = Instance.new("TextButton")
antiWarpButton.Name = "AntiWarp"
antiWarpButton.Size = UDim2.new(0.5, -7, 0, 32)
antiWarpButton.Position = UDim2.new(0.5, 2, 0, 94)
antiWarpButton.BackgroundColor3 = Color3.fromRGB(178, 34, 34)
antiWarpButton.TextColor3 = Color3.fromRGB(245, 245, 245)
antiWarpButton.Font = Enum.Font.GothamBold
antiWarpButton.TextSize = 13
antiWarpButton.Text = "AntiWarp: OFF"
antiWarpButton.ZIndex = 1003
antiWarpButton.Parent = frame7
Instance.new("UICorner", antiWarpButton).CornerRadius = UDim.new(0, 6)

local nvProtectionActive = false
local warpProtectionActive = false
local nvExecuteCommandRemote = nil
local nvProtectionEnvironment = (getgenv and getgenv()) or _G

local function findNVExecuteCommand()
  local replicatedStorage = game:GetService("ReplicatedStorage")
  local adminFolder = replicatedStorage:FindFirstChild("HDAdminHDClient")
  local signals = adminFolder and adminFolder:FindFirstChild("Signals")
  local executeRemote = signals and signals:FindFirstChild("ExecuteClientCommand")
  if not executeRemote then
    pcall(function()
      executeRemote = replicatedStorage:FindFirstChild("ExecuteClientCommand", true)
    end)
  end
  return executeRemote
end

local function setNVCommandConnectionsDisabled(disabled)
  local remote = nvExecuteCommandRemote or findNVExecuteCommand()
  if not remote or typeof(getconnections) ~= "function" then return end
  pcall(function()
    for _, connection in ipairs(getconnections(remote.OnClientEvent)) do
      pcall(function()
        if disabled then
          if connection.Disable then connection:Disable() end
        else
          if connection.Enable then connection:Enable() end
        end
      end)
    end
  end)
end

local function installNVCommandHook()
  if nvProtectionEnvironment.UI7_NV_FIRE_HOOK_INSTALLED then return end
  if not nvExecuteCommandRemote or typeof(firesignal) ~= "function" or typeof(hookfunction) ~= "function" then return end
  local originalFireSignal = firesignal
  local installed = pcall(function()
    hookfunction(firesignal, function(remote, ...)
      if remote == nvExecuteCommandRemote then
        local args = {...}
        local words = {}
        for i = 1, #args do
          if type(args[i]) == "string" then
            words[args[i]:lower()] = true
          end
        end
        if nvProtectionActive and (words.nv or words.nightvision) then
          return nil
        end
        if warpProtectionActive and words.warp then
          return nil
        end
      end
      return originalFireSignal(remote, ...)
    end)
  end)
  if installed then
    nvProtectionEnvironment.UI7_NV_FIRE_HOOK_INSTALLED = true
  end
end

local function sendNVProtectionCommand(command)
  local replicatedStorage = game:GetService("ReplicatedStorage")
  local adminFolder = replicatedStorage:FindFirstChild("HDAdminHDClient")
  local signals = adminFolder and adminFolder:FindFirstChild("Signals")
  local requestCommand = signals and signals:FindFirstChild("RequestCommandSilent")
  if requestCommand then
    pcall(function() requestCommand:InvokeServer(command) end)
    return
  end
  local events = replicatedStorage:FindFirstChild("Events")
  local sendMessage = events and events:FindFirstChild("SendMessage")
  if sendMessage then
    pcall(function() sendMessage:FireServer(command) end)
  end
end

local function updateNVProtectionButtons()
  antiNvButton.Text = nvProtectionActive and "AntiNv: ON" or "AntiNv: OFF"
  antiNvButton.BackgroundColor3 = nvProtectionActive and Color3.fromRGB(46, 139, 87) or Color3.fromRGB(178, 34, 34)
  antiWarpButton.Text = warpProtectionActive and "AntiWarp: ON" or "AntiWarp: OFF"
  antiWarpButton.BackgroundColor3 = warpProtectionActive and Color3.fromRGB(46, 139, 87) or Color3.fromRGB(178, 34, 34)
end

antiNvButton.Activated:Connect(function()
  nvProtectionActive = not nvProtectionActive
  if nvProtectionActive then
    nvExecuteCommandRemote = findNVExecuteCommand()
    installNVCommandHook()
    setNVCommandConnectionsDisabled(true)
    task.spawn(function() sendNVProtectionCommand("!unnv") end)
  end
  if not nvProtectionActive and not warpProtectionActive then
    setNVCommandConnectionsDisabled(false)
  end
  updateNVProtectionButtons()
end)

antiWarpButton.Activated:Connect(function()
  warpProtectionActive = not warpProtectionActive
  if warpProtectionActive then
    nvExecuteCommandRemote = findNVExecuteCommand()
    installNVCommandHook()
    setNVCommandConnectionsDisabled(true)
    task.spawn(function() sendNVProtectionCommand("!unwarp") end)
  end
  if not nvProtectionActive and not warpProtectionActive then
    setNVCommandConnectionsDisabled(false)
  end
  updateNVProtectionButtons()
end)

task.spawn(function()
  local previousRemote
  while task.wait(1.5) do
    local remote = findNVExecuteCommand()
    if remote ~= previousRemote then
      previousRemote = remote
      nvExecuteCommandRemote = remote
      if remote then
        installNVCommandHook()
        if nvProtectionActive or warpProtectionActive then
          setNVCommandConnectionsDisabled(true)
        end
      end
    end
  end
end)

local textButton5 = Instance.new("TextButton")
textButton5.Size = UDim2.new(1, -10, 0, 28)
textButton5.Position = UDim2.new(0, 5, 0, 134)
textButton5.Text = "نسخ"
textButton5.Font = Enum.Font.GothamBold
textButton5.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
textButton5.TextColor3 = Color3.fromRGB(245, 245, 245)
textButton5.ZIndex = 1003
textButton5.Parent = frame7

do
  local uiCorner14 = Instance.new("UICorner")
  uiCorner14.CornerRadius = UDim.new(0, 6)
  uiCorner14.Parent = textButton5

  textButton5.MouseButton1Click:Connect(function()
    pcall(function()
      local Players = game:GetService("Players")
      local LocalPlayer = Players.LocalPlayer

      local ScreenGui = Instance.new("ScreenGui")
      ScreenGui.Name = "sz"
      ScreenGui.ResetOnSpawn = false

      local Frame = Instance.new("Frame")
      Frame.Size = UDim2.new(0, 180, 0, 130)
      Frame.Position = UDim2.new(0, 10, 0, 10)
      Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
      Frame.Active = true
      Frame.Draggable = true
      Frame.Parent = ScreenGui
      Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 6)

      local UIStroke = Instance.new("UIStroke")
      UIStroke.Color = Color3.fromRGB(45, 45, 45)
      UIStroke.Parent = Frame

      local Title = Instance.new("TextLabel")
      Title.Text = "sz"
      Title.Size = UDim2.new(1, 0, 0, 18)
      Title.Position = UDim2.new(0, 0, 0, 0)
      Title.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
      Title.TextColor3 = Color3.fromRGB(245, 245, 245)
      Title.Font = Enum.Font.SourceSansBold
      Title.TextSize = 12
      Title.Parent = Frame
      Instance.new("UICorner", Title).CornerRadius = UDim.new(0, 6)

      local TextBox = Instance.new("TextBox")
      TextBox.Size = UDim2.new(1, -10, 0, 18)
      TextBox.Position = UDim2.new(0, 5, 0, 22)
      TextBox.PlaceholderText = "الأمر"
      TextBox.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
      TextBox.TextColor3 = Color3.fromRGB(245, 245, 245)
      TextBox.PlaceholderColor3 = Color3.fromRGB(175, 175, 175)
      TextBox.ClearTextOnFocus = true
      TextBox.Font = Enum.Font.SourceSans
      TextBox.TextSize = 11
      TextBox.Parent = Frame
      Instance.new("UICorner", TextBox).CornerRadius = UDim.new(0, 4)

      local UIStrokeBox = Instance.new("UIStroke")
      UIStrokeBox.Color = Color3.fromRGB(45, 45, 45)
      UIStrokeBox.Parent = TextBox

      local SpeedBox = Instance.new("TextBox")
      SpeedBox.Size = UDim2.new(1, -10, 0, 18)
      SpeedBox.Position = UDim2.new(0, 5, 0, 44)
      SpeedBox.PlaceholderText = "السرعة (ثانية)"
      SpeedBox.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
      SpeedBox.TextColor3 = Color3.fromRGB(245, 245, 245)
      SpeedBox.PlaceholderColor3 = Color3.fromRGB(175, 175, 175)
      SpeedBox.Text = "1"
      SpeedBox.ClearTextOnFocus = true
      SpeedBox.Font = Enum.Font.SourceSans
      SpeedBox.TextSize = 11
      SpeedBox.Parent = Frame
      Instance.new("UICorner", SpeedBox).CornerRadius = UDim.new(0, 4)

      local UIStrokeSpeed = Instance.new("UIStroke")
      UIStrokeSpeed.Color = Color3.fromRGB(45, 45, 45)
      UIStrokeSpeed.Parent = SpeedBox

      local StartButton = Instance.new("TextButton")
      StartButton.Text = "تشغيل"
      StartButton.Size = UDim2.new(0.48, -5, 0, 22)
      StartButton.Position = UDim2.new(0, 5, 0, 66)
      StartButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
      StartButton.TextColor3 = Color3.fromRGB(245, 245, 245)
      StartButton.Font = Enum.Font.SourceSansBold
      StartButton.TextSize = 11
      StartButton.Parent = Frame
      Instance.new("UICorner", StartButton).CornerRadius = UDim.new(0, 5)

      local UIStrokeStart = Instance.new("UIStroke")
      UIStrokeStart.Color = Color3.fromRGB(45, 45, 45)
      UIStrokeStart.Parent = StartButton

      local StopButton = Instance.new("TextButton")
      StopButton.Text = "إيقاف"
      StopButton.Size = UDim2.new(0.48, -5, 0, 22)
      StopButton.Position = UDim2.new(0.52, 0, 0, 66)
      StopButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
      StopButton.TextColor3 = Color3.fromRGB(245, 245, 245)
      StopButton.Font = Enum.Font.SourceSansBold
      StopButton.TextSize = 11
      StopButton.Parent = Frame
      Instance.new("UICorner", StopButton).CornerRadius = UDim.new(0, 5)

      local UIStrokeStop = Instance.new("UIStroke")
      UIStrokeStop.Color = Color3.fromRGB(45, 45, 45)
      UIStrokeStop.Parent = StopButton

      local StatusLabel = Instance.new("TextLabel")
      StatusLabel.Text = "sz"
      StatusLabel.Size = UDim2.new(1, -10, 0, 14)
      StatusLabel.Position = UDim2.new(0, 5, 0, 92)
      StatusLabel.BackgroundTransparency = 1
      StatusLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
      StatusLabel.Font = Enum.Font.SourceSans
      StatusLabel.TextSize = 10
      StatusLabel.Parent = Frame

      if gethui then
        ScreenGui.Parent = gethui()
      elseif syn and syn.protect_gui then
        syn.protect_gui(ScreenGui)
        ScreenGui.Parent = game.CoreGui
      else
        ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
      end

      local isAutoExecuting = false
      local autoExecuteThread = nil

      local function executeCommand(command)
        local ReplicatedStorage = game:GetService("ReplicatedStorage")
        local HDAdminHDClient = ReplicatedStorage:FindFirstChild("HDAdminHDClient")
        
        if HDAdminHDClient then
          local Signals = HDAdminHDClient:FindFirstChild("Signals")
          if Signals then
            local RequestCommandSilent = Signals:FindFirstChild("RequestCommandSilent")
            if RequestCommandSilent then
              pcall(function()
                RequestCommandSilent:InvokeServer(command)
              end)
              return true
            end
          end
        end
        
        local Events = ReplicatedStorage:FindFirstChild("Events")
        if Events then
          local SendMessage = Events:FindFirstChild("SendMessage")
          if SendMessage then
            pcall(function()
              SendMessage:FireServer(command)
            end)
            return true
          end
        end
        
        return false
      end

      StartButton.MouseButton1Click:Connect(function()
        local command = TextBox.Text
        local speed = tonumber(SpeedBox.Text) or 1
        
        if command and command ~= "" then
          if not isAutoExecuting then
            isAutoExecuting = true
            StatusLabel.Text = "جاري الإرسال..."
            
            autoExecuteThread = coroutine.wrap(function()
              while isAutoExecuting do
                executeCommand(command)
                wait(speed)
              end
            end)()
          end
        else
          StatusLabel.Text = "اكتب الأمر"
          wait(2)
          StatusLabel.Text = "sz"
        end
      end)

      StopButton.MouseButton1Click:Connect(function()
        if isAutoExecuting then
          isAutoExecuting = false
          StatusLabel.Text = "متوقف"
          task.delay(1.5, function()
            if not isAutoExecuting then
              StatusLabel.Text = "sz"
            end
          end)
        end
      end)
    end)
  end)
end

-- ====================================================
-- قسم نسخ (الاسم "نسخ" + الزر تحت Warp باسم "Aura" + كل خيار مستقل بلون أسود كامل)
-- ====================================================
do
  frameCopy:ClearAllChildren()

  local copyMainFrame = Instance.new("Frame")
  copyMainFrame.Size = UDim2.new(1, -10, 0, 210)
  copyMainFrame.Position = UDim2.new(0, 5, 0, 5)
  copyMainFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  copyMainFrame.Active = true
  copyMainFrame.ZIndex = 1002
  copyMainFrame.Parent = frameCopy

  local uiCornerCopy = Instance.new("UICorner")
  uiCornerCopy.CornerRadius = UDim.new(0, 10)
  uiCornerCopy.Parent = copyMainFrame

  local uiStrokeCopy = Instance.new("UIStroke")
  uiStrokeCopy.Thickness = 1
  uiStrokeCopy.Color = Color3.fromRGB(45, 45, 45)
  uiStrokeCopy.Parent = copyMainFrame

  local titleCopy = Instance.new("TextLabel")
  titleCopy.Text = "نسخ"
  titleCopy.Size = UDim2.new(1, 0, 0, 22)
  titleCopy.Position = UDim2.new(0, 0, 0, 3)
  titleCopy.BackgroundTransparency = 1
  titleCopy.TextColor3 = Color3.fromRGB(245, 245, 245)
  titleCopy.Font = Enum.Font.GothamBold
  titleCopy.TextSize = 15
  titleCopy.ZIndex = 1003
  titleCopy.Parent = copyMainFrame

  local copyTextBox = Instance.new("TextBox")
  copyTextBox.Size = UDim2.new(1, -12, 0, 26)
  copyTextBox.Position = UDim2.new(0, 6, 0, 27)
  copyTextBox.PlaceholderText = "يوزر الشخص - اكتب حرفين للاقتراحات"
  copyTextBox.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  copyTextBox.TextColor3 = Color3.fromRGB(245, 245, 245)
  copyTextBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
  copyTextBox.ClearTextOnFocus = true
  copyTextBox.Font = Enum.Font.Gotham
  copyTextBox.TextSize = 12
  copyTextBox.ZIndex = 1003
  copyTextBox.Parent = copyMainFrame

  local copyBoxCorner = Instance.new("UICorner")
  copyBoxCorner.CornerRadius = UDim.new(0, 6)
  copyBoxCorner.Parent = copyTextBox

  local copyBoxStroke = Instance.new("UIStroke")
  copyBoxStroke.Thickness = 1
  copyBoxStroke.Color = Color3.fromRGB(61, 32, 48)
  copyBoxStroke.Parent = copyTextBox

  local copyNameLabel = Instance.new("TextLabel")
  copyNameLabel.Text = "اكتب حرفين واختاره"
  copyNameLabel.Size = UDim2.new(0.62, -6, 0, 18)
  copyNameLabel.Position = UDim2.new(0, 6, 0, 57)
  copyNameLabel.BackgroundTransparency = 1
  copyNameLabel.TextColor3 = Color3.fromRGB(245, 245, 245)
  copyNameLabel.Font = Enum.Font.GothamBold
  copyNameLabel.TextSize = 11
  copyNameLabel.TextXAlignment = Enum.TextXAlignment.Left
  copyNameLabel.ZIndex = 1003
  copyNameLabel.Parent = copyMainFrame

  local copyIdLabel = Instance.new("TextLabel")
  copyIdLabel.Text = ""
  copyIdLabel.Size = UDim2.new(0.62, -6, 0, 16)
  copyIdLabel.Position = UDim2.new(0, 6, 0, 74)
  copyIdLabel.BackgroundTransparency = 1
  copyIdLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
  copyIdLabel.Font = Enum.Font.Gotham
  copyIdLabel.TextSize = 11
  copyIdLabel.TextXAlignment = Enum.TextXAlignment.Left
  copyIdLabel.ZIndex = 1003
  copyIdLabel.Parent = copyMainFrame

  local copySpeedBox = Instance.new("TextBox")
  copySpeedBox.Size = UDim2.new(0.36, -6, 0, 26)
  copySpeedBox.Position = UDim2.new(0.64, 0, 0, 58)
  copySpeedBox.PlaceholderText = "السرعة"
  copySpeedBox.Text = "0.5"
  copySpeedBox.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  copySpeedBox.TextColor3 = Color3.fromRGB(245, 245, 245)
  copySpeedBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
  copySpeedBox.ClearTextOnFocus = false
  copySpeedBox.Font = Enum.Font.GothamBold
  copySpeedBox.TextSize = 11
  copySpeedBox.ZIndex = 1003
  copySpeedBox.Parent = copyMainFrame

  local speedCorner = Instance.new("UICorner")
  speedCorner.CornerRadius = UDim.new(0, 6)
  speedCorner.Parent = copySpeedBox

  local speedStroke = Instance.new("UIStroke")
  speedStroke.Thickness = 1
  speedStroke.Color = Color3.fromRGB(60, 60, 60)
  speedStroke.Parent = copySpeedBox

  -- كل الخيارات مطفية عند بداية تشغيل السكربت
  local activeOptions = {
    NV = false,
    WARP = false,
    RE = false,
  }
  local optionLabels = {
    NV = { offText = "NV", onText = "UNV", cmd = ";nv " },
    WARP = { offText = "Warp", onText = "UNWARP", cmd = ";warp " },
    RE = { offText = "RE", onText = "UNRE", cmd = ";re " },
  }
  local optionButtons = {}
  local optionThreads = {}

  local function sendAdminCmd(cmd)
    local replicatedStorage = game:GetService("ReplicatedStorage")
    local hdAdminHDClient = replicatedStorage:FindFirstChild("HDAdminHDClient")
    if hdAdminHDClient and hdAdminHDClient:FindFirstChild("Signals") and hdAdminHDClient.Signals:FindFirstChild("RequestCommandSilent") then
      pcall(function()
        hdAdminHDClient.Signals.RequestCommandSilent:InvokeServer(cmd)
      end)
    end
    local events = replicatedStorage:FindFirstChild("Events")
    if events and events:FindFirstChild("SendMessage") then
      pcall(function()
        events.SendMessage:FireServer(cmd)
      end)
    end
  end

  local function resolveTargetUsername(targetQuery)
    local matched = f11(targetQuery)
    return matched and matched.Name or targetQuery
  end

  local function executeSingleOptionCommand(optName, targetQuery)
    local info = optionLabels[optName]
    if not info then return end
    local targetUser = resolveTargetUsername(targetQuery)
    sendAdminCmd(info.cmd .. targetUser)
  end

  local function setOptionButtonVisual(optName, isOn)
    local entry = optionButtons[optName]
    local info = optionLabels[optName]
    if not entry or not info then return end
    entry.button.Text = isOn and info.onText or info.offText
    entry.button.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    entry.button.TextColor3 = Color3.fromRGB(245, 245, 245)
    entry.stroke.Color = isOn and Color3.fromRGB(95, 95, 95) or Color3.fromRGB(60, 60, 60)
  end

  local function stopOptionLoop(optName)
    activeOptions[optName] = false
    setOptionButtonVisual(optName, false)
    if optionThreads[optName] then
      task.cancel(optionThreads[optName])
      optionThreads[optName] = nil
    end
  end

  local function startOptionLoop(optName)
    local rawTarget = tostring(copyTextBox.Text or ""):gsub("%s+", "")
    if rawTarget == "" then
      stopOptionLoop(optName)
      return
    end
    if not verifyActionPermission(rawTarget) then
      stopOptionLoop(optName)
      return
    end

    activeOptions[optName] = true
    setOptionButtonVisual(optName, true)

    -- إرسال الأمر الخاص بهذا الخيار فقط فور ضغطه
    executeSingleOptionCommand(optName, rawTarget)

    if optionThreads[optName] then
      task.cancel(optionThreads[optName])
      optionThreads[optName] = nil
    end

    optionThreads[optName] = task.spawn(function()
      while activeOptions[optName] do
        local currentTarget = tostring(copyTextBox.Text or ""):gsub("%s+", "")
        if currentTarget == "" or not verifyActionPermission(currentTarget) then
          stopOptionLoop(optName)
          break
        end

        local speedDelay = tonumber(copySpeedBox.Text)
        if not speedDelay or speedDelay < 0.05 then
          speedDelay = 0.5
        end

        task.wait(speedDelay)
        if activeOptions[optName] then
          executeSingleOptionCommand(optName, currentTarget)
        end
      end
    end)
  end

  local function createOptionBtn(optName, posX)
    local info = optionLabels[optName]
    local btn = Instance.new("TextButton")
    btn.Text = info.offText
    btn.Size = UDim2.new(0.32, -4, 0, 32)
    btn.Position = UDim2.new(posX, 4, 0, 96)
    btn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    btn.TextColor3 = Color3.fromRGB(245, 245, 245)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 12
    btn.ZIndex = 1003
    btn.Parent = copyMainFrame

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 7)
    corner.Parent = btn

    local stroke = Instance.new("UIStroke")
    stroke.Thickness = 1
    stroke.Color = Color3.fromRGB(60, 60, 60)
    stroke.Parent = btn

    optionButtons[optName] = { button = btn, stroke = stroke }

    btn.MouseButton1Click:Connect(function()
      if activeOptions[optName] then
        stopOptionLoop(optName)
      else
        local targetName = tostring(copyTextBox.Text or ""):gsub("%s+", "")
        if targetName == "" then
          btn.Text = "حط يوزر"
          task.delay(1, function()
            if not activeOptions[optName] then
              btn.Text = info.offText
            end
          end)
          return
        end
        startOptionLoop(optName)
      end
    end)

    return btn
  end

  createOptionBtn("NV", 0)
  createOptionBtn("WARP", 0.33)
  createOptionBtn("RE", 0.66)

  local auraLoopRunning = false
  local auraLoopThread = nil

  local executeAuraBtn = Instance.new("TextButton")
  executeAuraBtn.Text = "Aura"
  executeAuraBtn.Size = UDim2.new(1, -12, 0, 34)
  executeAuraBtn.Position = UDim2.new(0, 6, 0, 136)
  executeAuraBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  executeAuraBtn.TextColor3 = Color3.fromRGB(245, 245, 245)
  executeAuraBtn.Font = Enum.Font.GothamBold
  executeAuraBtn.TextSize = 14
  executeAuraBtn.ZIndex = 1003
  executeAuraBtn.Parent = copyMainFrame

  local execAuraCorner = Instance.new("UICorner")
  execAuraCorner.CornerRadius = UDim.new(0, 7)
  execAuraCorner.Parent = executeAuraBtn

  local execAuraStroke = Instance.new("UIStroke")
  execAuraStroke.Thickness = 1
  execAuraStroke.Color = Color3.fromRGB(75, 75, 75)
  execAuraStroke.Parent = executeAuraBtn

  local function setAuraButtonVisual(isActive)
    executeAuraBtn.Text = isActive and "UNAURA" or "Aura"
    executeAuraBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    executeAuraBtn.TextColor3 = Color3.fromRGB(245, 245, 245)
    execAuraStroke.Color = isActive and Color3.fromRGB(105, 105, 105) or Color3.fromRGB(75, 75, 75)
  end

  local function executeAuraCommand(targetQuery)
    local resolved = resolveTargetUsername(targetQuery)
    sendAdminCmd(";size " .. resolved .. " 0")
    sendAdminCmd(";aura " .. resolved)
  end

  local function resetCopyInfo()
    copyNameLabel.Text = "اكتب حرفين واختاره"
    copyIdLabel.Text = ""
  end

  local function updateCopyTargetInfo(targetQuery)
    if not targetQuery or targetQuery == "" then
      resetCopyInfo()
      return
    end

    local foundPlr = f11(targetQuery)
    if not foundPlr then
      local ok, uid = pcall(function()
        return players:GetUserIdFromNameAsync(targetQuery)
      end)
      if ok and uid then
        copyNameLabel.Text = "الاسم: " .. tostring(targetQuery)
        copyIdLabel.Text = "الايدي: " .. tostring(uid)
      else
        resetCopyInfo()
      end
    else
      local dName = (foundPlr.DisplayName and tostring(foundPlr.DisplayName) ~= "") and tostring(foundPlr.DisplayName) or tostring(foundPlr.Name)
      copyNameLabel.Text = "الاسم: " .. dName
      copyIdLabel.Text = "الايدي: " .. tostring(foundPlr.UserId)
    end
  end

  local function showCopySuggestions(matches)
    for _, child in ipairs(copyMainFrame:GetChildren()) do
      if child.Name == "CopyAutoCompleteItem" then
        child:Destroy()
      end
    end

    if #matches == 0 then return end
    local posY = 55

    for i, item in ipairs(matches) do
      if i > 4 then break end
      local suggestBtn = Instance.new("TextButton")
      suggestBtn.Name = "CopyAutoCompleteItem"
      suggestBtn.Size = UDim2.new(1, -12, 0, 22)
      suggestBtn.Position = UDim2.new(0, 6, 0, posY)
      suggestBtn.Text = item.display ~= item.name and (item.display .. " (@" .. item.name .. ")") or item.name
      suggestBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
      suggestBtn.TextColor3 = Color3.fromRGB(245, 245, 245)
      suggestBtn.Font = Enum.Font.GothamBold
      suggestBtn.TextSize = 11
      suggestBtn.TextXAlignment = Enum.TextXAlignment.Left
      suggestBtn.ZIndex = 1005
      suggestBtn.Parent = copyMainFrame

      local cCorner = Instance.new("UICorner")
      cCorner.CornerRadius = UDim.new(0, 4)
      cCorner.Parent = suggestBtn

      suggestBtn.MouseButton1Click:Connect(function()
        copyTextBox.Text = item.name
        updateCopyTargetInfo(item.name)
        for _, child in ipairs(copyMainFrame:GetChildren()) do
          if child.Name == "CopyAutoCompleteItem" then
            child:Destroy()
          end
        end
      end)

      posY = posY + 24
    end
  end

  local function runCopyAutoComplete()
    local txt = tostring(copyTextBox.Text or "")
    if #txt < 1 then return end
    local matches = f12(txt)
    if #matches == 0 then
      for _, child in ipairs(copyMainFrame:GetChildren()) do
        if child.Name == "CopyAutoCompleteItem" then
          child:Destroy()
        end
      end
    elseif #matches == 1 then
      copyTextBox.Text = matches[1].name
      updateCopyTargetInfo(matches[1].name)
      for _, child in ipairs(copyMainFrame:GetChildren()) do
        if child.Name == "CopyAutoCompleteItem" then
          child:Destroy()
        end
      end
    else
      showCopySuggestions(matches)
    end
  end

  copyTextBox:GetPropertyChangedSignal("Text"):Connect(function()
    local txt = tostring(copyTextBox.Text or "")
    if txt == "" then
      resetCopyInfo()
      for _, child in ipairs(copyMainFrame:GetChildren()) do
        if child.Name == "CopyAutoCompleteItem" then
          child:Destroy()
        end
      end
      return
    end

    if f17(txt) then return end
    verifyActionPermission(txt)

    if #txt >= 2 then
      runCopyAutoComplete()
    else
      for _, child in ipairs(copyMainFrame:GetChildren()) do
        if child.Name == "CopyAutoCompleteItem" then
          child:Destroy()
        end
      end
    end
    updateCopyTargetInfo(txt)
  end)

  copyTextBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then
      runCopyAutoComplete()
    end
  end)

  executeAuraBtn.MouseButton1Click:Connect(function()
    local targetName = tostring(copyTextBox.Text or ""):gsub("%s+", "")
    if targetName == "" then
      executeAuraBtn.Text = "حط يوزر"
      task.delay(1, function()
        if not auraLoopRunning then
          setAuraButtonVisual(false)
        end
      end)
      return
    end

    if not verifyActionPermission(targetName) then return end

    if auraLoopRunning then
      auraLoopRunning = false
      setAuraButtonVisual(false)
      if auraLoopThread then
        task.cancel(auraLoopThread)
        auraLoopThread = nil
      end
      return
    end

    auraLoopRunning = true
    setAuraButtonVisual(true)
    executeAuraCommand(targetName)

    auraLoopThread = task.spawn(function()
      while auraLoopRunning do
        local currentTarget = tostring(copyTextBox.Text or ""):gsub("%s+", "")
        if currentTarget == "" or not verifyActionPermission(currentTarget) then
          auraLoopRunning = false
          setAuraButtonVisual(false)
          break
        end

        local speedDelay = tonumber(copySpeedBox.Text)
        if not speedDelay or speedDelay < 0.05 then
          speedDelay = 0.5
        end

        task.wait(speedDelay)
        if auraLoopRunning then
          executeAuraCommand(currentTarget)
        end
      end
    end)
  end)
end
-- ====================================================

-- قسم الكلبشة (Cuff Section)
do
  local cuffMainFrame = Instance.new("Frame")
  cuffMainFrame.Size = UDim2.new(1, -10, 0, 260)
  cuffMainFrame.Position = UDim2.new(0, 5, 0, 5)
  cuffMainFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  cuffMainFrame.Active = true
  cuffMainFrame.ZIndex = 1002
  cuffMainFrame.Parent = frameCuff

  local uiCornerCuff = Instance.new("UICorner")
  uiCornerCuff.CornerRadius = UDim.new(0, 10)
  uiCornerCuff.Parent = cuffMainFrame

  local uiStrokeCuff = Instance.new("UIStroke")
  uiStrokeCuff.Thickness = 1
  uiStrokeCuff.Color = Color3.fromRGB(45, 45, 45)
  uiStrokeCuff.Parent = cuffMainFrame

  local titleCuff = Instance.new("TextLabel")
  titleCuff.Text = "كلبشة"
  titleCuff.Size = UDim2.new(1, 0, 0, 24)
  titleCuff.Position = UDim2.new(0, 0, 0, 4)
  titleCuff.BackgroundTransparency = 1
  titleCuff.TextColor3 = Color3.fromRGB(245, 245, 245)
  titleCuff.Font = Enum.Font.GothamBold
  titleCuff.TextSize = 16
  titleCuff.ZIndex = 1003
  titleCuff.Parent = cuffMainFrame

  local searchBoxCuff = Instance.new("TextBox")
  searchBoxCuff.Size = UDim2.new(1, -12, 0, 28)
  searchBoxCuff.Position = UDim2.new(0, 6, 0, 32)
  searchBoxCuff.PlaceholderText = "اكتب أول حرفين من اسم اللاعب..."
  searchBoxCuff.BackgroundColor3 = Color3.fromRGB(41, 16, 31)
  searchBoxCuff.TextColor3 = Color3.fromRGB(245, 245, 245)
  searchBoxCuff.PlaceholderColor3 = Color3.fromRGB(115, 115, 115)
  searchBoxCuff.Text = ""
  searchBoxCuff.TextSize = 11
  searchBoxCuff.Font = Enum.Font.Gotham
  searchBoxCuff.ZIndex = 1003
  searchBoxCuff.Parent = cuffMainFrame

  local searchStrokeC = Instance.new("UIStroke")
  searchStrokeC.Color = Color3.fromRGB(65, 65, 65)
  searchStrokeC.Thickness = 1
  searchStrokeC.Parent = searchBoxCuff

  local searchCornerC = Instance.new("UICorner")
  searchCornerC.CornerRadius = UDim.new(0, 6)
  searchCornerC.Parent = searchBoxCuff

  local selectedTargetPlayer = nil

  local suggestionsFrame = Instance.new("ScrollingFrame")
  suggestionsFrame.Size = UDim2.new(1, -12, 0, 0)
  suggestionsFrame.Position = UDim2.new(0, 6, 0, 64)
  suggestionsFrame.BackgroundColor3 = Color3.fromRGB(37, 14, 28)
  suggestionsFrame.BorderSizePixel = 0
  suggestionsFrame.Visible = false
  suggestionsFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
  suggestionsFrame.ScrollBarThickness = 3
  suggestionsFrame.ZIndex = 1005
  suggestionsFrame.Parent = cuffMainFrame

  local suggestionsLayout = Instance.new("UIListLayout")
  suggestionsLayout.SortOrder = Enum.SortOrder.LayoutOrder
  suggestionsLayout.Parent = suggestionsFrame

  local suggestionsStroke = Instance.new("UIStroke")
  suggestionsStroke.Color = Color3.fromRGB(65, 65, 65)
  suggestionsStroke.Thickness = 1
  suggestionsStroke.Parent = suggestionsFrame

  local function updateSuggestionsCuff(text)
    for _, child in ipairs(suggestionsFrame:GetChildren()) do
      if child:IsA("TextButton") then
        child:Destroy()
      end
    end
    
    if text == "" then
      suggestionsFrame.Visible = false
      suggestionsFrame.Size = UDim2.new(1, -12, 0, 0)
      selectedTargetPlayer = nil
      return
    end
    
    local matches = {}
    for _, p in ipairs(players:GetPlayers()) do
      if p ~= localPlayer then
        if p.Name:lower():find(text:lower()) or p.DisplayName:lower():find(text:lower()) then
          table.insert(matches, p)
        end
      end
    end
    
    if #matches > 0 then
      suggestionsFrame.Visible = true
      local height = math.min(#matches * 26, 85)
      suggestionsFrame.Size = UDim2.new(1, -12, 0, height)
      suggestionsFrame.CanvasSize = UDim2.new(0, 0, 0, #matches * 26)
      
      for _, p in ipairs(matches) do
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1, 0, 0, 26)
        btn.BackgroundColor3 = Color3.fromRGB(41, 16, 31)
        btn.TextColor3 = Color3.fromRGB(245, 245, 245)
        btn.Text = "  " .. p.Name .. " (" .. p.DisplayName .. ")"
        btn.TextSize = 11
        btn.Font = Enum.Font.GothamBold
        btn.TextXAlignment = Enum.TextXAlignment.Left
        btn.ZIndex = 1006
        btn.Parent = suggestionsFrame
        
        btn.MouseButton1Click:Connect(function()
          selectedTargetPlayer = p
          searchBoxCuff.Text = p.Name
          suggestionsFrame.Visible = false
        end)
      end
    else
      suggestionsFrame.Visible = false
      suggestionsFrame.Size = UDim2.new(1, -12, 0, 0)
    end
  end

  searchBoxCuff:GetPropertyChangedSignal("Text"):Connect(function()
    selectedTargetPlayer = nil
    updateSuggestionsCuff(searchBoxCuff.Text)
    
    local targetName = searchBoxCuff.Text:lower()
    for _, p in ipairs(players:GetPlayers()) do
      if string.lower(p.Name) == targetName or string.lower(p.DisplayName or "") == targetName then
        verifyActionPermission(p.Name)
      end
    end
  end)

  local function findCuffTool()
    local character = localPlayer.Character
    if not character then return nil end
    local backpack = localPlayer:FindFirstChildOfClass("Backpack")
    local bestTool = nil
    local maxScore = 0

    local function evaluateTool(tool)
      if not tool or not tool:IsA("Tool") then return 0 end
      local lowerName = tostring(tool.Name or ""):lower()
      local score = 0
      if lowerName:find("cuff", 1, true) or lowerName:find("handcuff", 1, true) or lowerName:find("arrest", 1, true) or lowerName:find("كلب", 1, true) then
        score = score + 4
      end
      for _, desc in ipairs(tool:GetDescendants()) do
        if desc:IsA("RemoteEvent") or desc:IsA("RemoteFunction") then
          local dName = tostring(desc.Name or ""):lower()
          if dName:find("cuff", 1, true) or dName:find("arrest", 1, true) or dName:find("handcuff", 1, true) then
            score = score + 5
          else
            score = score + 1
          end
        end
      end
      return score
    end

    for _, item in ipairs(character:GetChildren()) do
      local score = evaluateTool(item)
      if score > maxScore then
        maxScore = score
        bestTool = item
      end
    end

    if not bestTool and backpack then
      for _, item in ipairs(backpack:GetChildren()) do
        local score = evaluateTool(item)
        if score > maxScore then
          maxScore = score
          bestTool = item
        end
      end
    end

    return bestTool
  end

  local function getTargetCuff()
    if selectedTargetPlayer and selectedTargetPlayer.Parent then
      return selectedTargetPlayer
    end
    
    local text = searchBoxCuff.Text:lower():gsub("%s+", "")
    if text ~= "" then
      for _, p in ipairs(players:GetPlayers()) do
        if p ~= localPlayer and (p.Name:lower() == text or p.DisplayName:lower() == text) then
          return p
        end
      end
    end

    local char = localPlayer.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return nil end
    local myPos = char.HumanoidRootPart.Position
    local closest, shortest = nil, 500

    for _, p in ipairs(players:GetPlayers()) do
      if p ~= localPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
        local dist = (myPos - p.Character.HumanoidRootPart.Position).Magnitude
        if dist < shortest then
          shortest = dist
          closest = p
        end
      end
    end
    return closest
  end

  local function executeCuffAndUncuff(targetPlayer)
    if not targetPlayer or not targetPlayer.Parent or not targetPlayer.Character then return false end
    
    if not verifyActionPermission(targetPlayer.Name) then
      return false
    end

    local character = localPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local hrp = character and character:FindFirstChild("HumanoidRootPart")
    if not character or not humanoid or not hrp then return false end

    local tool = findCuffTool()
    if not tool then return false end

    if tool.Parent == localPlayer.Backpack then
      humanoid:EquipTool(tool)
      task.wait(0.02)
    end

    local remote = nil
    local maxVal = 0
    for _, desc in ipairs(tool:GetDescendants()) do
      if desc:IsA("RemoteEvent") or desc:IsA("RemoteFunction") then
        local lName = tostring(desc.Name or ""):lower()
        local val = 1
        if lName:find("cuff", 1, true) or lName:find("arrest", 1, true) or lName:find("handcuff", 1, true) then
          val = 5
        end
        if val > maxVal then
          remote = desc
          maxVal = val
        end
      end
    end

    if not remote then return false end

    local targetHrp = targetPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not targetHrp then return false end

    if remote:IsA("RemoteEvent") then
      remote:FireServer("Cuff", targetHrp)
      remote:FireServer(targetHrp)
      remote:FireServer("Arrest", targetHrp)
    else
      pcall(function()
        remote:InvokeServer("Cuff", targetHrp)
        remote:InvokeServer(targetHrp)
      end)
    end

    task.wait(0.05)

    if remote:IsA("RemoteEvent") then
      remote:FireServer("Uncuff", targetHrp)
      remote:FireServer("Release", targetHrp)
      remote:FireServer("Unarrest", targetHrp)
      remote:FireServer("Uncuff", targetPlayer)
    else
      pcall(function()
        remote:InvokeServer("Uncuff", targetHrp)
        remote:InvokeServer("Release", targetHrp)
      end)
    end
    return true
  end

  local function createCuffButton(name, posY)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -12, 0, 30)
    btn.Position = UDim2.new(0, 6, 0, posY)
    btn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    btn.TextColor3 = Color3.fromRGB(245, 245, 245)
    btn.Text = name
    btn.TextSize = 12
    btn.Font = Enum.Font.GothamBold
    btn.ZIndex = 1003
    btn.Parent = cuffMainFrame

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(65, 65, 65)
    stroke.Thickness = 1
    stroke.Parent = btn

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = btn
    return btn
  end

  local cuffBtn = createCuffButton("كلبشة", 96)

  local autoCuffSpeedBox = Instance.new("TextBox")
  autoCuffSpeedBox.Size = UDim2.new(0.35, -8, 0, 30)
  autoCuffSpeedBox.Position = UDim2.new(0, 6, 0, 134)
  autoCuffSpeedBox.PlaceholderText = "الثواني"
  autoCuffSpeedBox.BackgroundColor3 = Color3.fromRGB(41, 16, 31)
  autoCuffSpeedBox.TextColor3 = Color3.fromRGB(245, 245, 245)
  autoCuffSpeedBox.PlaceholderColor3 = Color3.fromRGB(115, 115, 115)
  autoCuffSpeedBox.Text = "1"
  autoCuffSpeedBox.TextSize = 11
  autoCuffSpeedBox.Font = Enum.Font.Gotham
  autoCuffSpeedBox.ZIndex = 1003
  autoCuffSpeedBox.Parent = cuffMainFrame

  local speedBoxStroke = Instance.new("UIStroke")
  speedBoxStroke.Color = Color3.fromRGB(65, 65, 65)
  speedBoxStroke.Thickness = 1
  speedBoxStroke.Parent = autoCuffSpeedBox

  local speedBoxCorner = Instance.new("UICorner")
  speedBoxCorner.CornerRadius = UDim.new(0, 6)
  speedBoxCorner.Parent = autoCuffSpeedBox

  local autoCuffBtn = Instance.new("TextButton")
  autoCuffBtn.Size = UDim2.new(0.65, -10, 0, 30)
  autoCuffBtn.Position = UDim2.new(0.35, 4, 0, 134)
  autoCuffBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  autoCuffBtn.TextColor3 = Color3.fromRGB(245, 245, 245)
  autoCuffBtn.Text = "كلبشة تلقائية"
  autoCuffBtn.TextSize = 12
  autoCuffBtn.Font = Enum.Font.GothamBold
  autoCuffBtn.ZIndex = 1003
  autoCuffBtn.Parent = cuffMainFrame

  local autoStroke = Instance.new("UIStroke")
  autoStroke.Color = Color3.fromRGB(65, 65, 65)
  autoStroke.Thickness = 1
  autoStroke.Parent = autoCuffBtn

  local autoCorner = Instance.new("UICorner")
  autoCorner.CornerRadius = UDim.new(0, 6)
  autoCorner.Parent = autoCuffBtn

  local tpCuffBtn = createCuffButton("كلبشة تو", 172)

  cuffBtn.MouseButton1Click:Connect(function()
    local target = getTargetCuff()
    if target then
      executeCuffAndUncuff(target)
    end
  end)

  local autoEnabledCuff = false
  local autoLoopCuff = nil

  autoCuffBtn.MouseButton1Click:Connect(function()
    autoEnabledCuff = not autoEnabledCuff
    if autoEnabledCuff then
      autoCuffBtn.Text = "إيقاف الكلبشة"
      autoCuffBtn.BackgroundColor3 = Color3.fromRGB(24, 24, 24)
      
      autoLoopCuff = task.spawn(function()
        while autoEnabledCuff do
          local target = getTargetCuff()
          if target and target ~= localPlayer and target.Parent then
            pcall(function()
              executeCuffAndUncuff(target)
            end)
          end
          local waitTime = tonumber(autoCuffSpeedBox.Text) or 1
          task.wait(waitTime)
        end
      end)
    else
      autoEnabledCuff = false
      autoCuffBtn.Text = "كلبشة تلقائية"
      autoCuffBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
      if autoLoopCuff then
        task.cancel(autoLoopCuff)
        autoLoopCuff = nil
      end
    end
  end)

  tpCuffBtn.MouseButton1Click:Connect(function()
    local target = getTargetCuff()
    if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
      local myChar = localPlayer.Character
      if myChar and myChar:FindFirstChild("HumanoidRootPart") then
        local targetHrp = target.Character.HumanoidRootPart
        local originalPos = myChar.HumanoidRootPart.CFrame
        
        myChar.HumanoidRootPart.CFrame = targetHrp.CFrame + Vector3.new(0, 0, 2)
        task.wait(0.02)
        
        executeCuffAndUncuff(target)
        task.wait(0.02)
        
        myChar.HumanoidRootPart.CFrame = originalPos
      end
    end
  end)
end

do
  v84:ClearAllChildren()
  frame9 = (Instance.new("Frame"))
  frame9.Size = UDim2.new(1, -10, 0, 120)
  frame9.Position = UDim2.new(0, 5, 0, 5)
  frame9.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  frame9.BorderSizePixel = 0
  frame9.LayoutOrder = 1
  frame9.ZIndex = 1002
  frame9.Parent = v84

  local uiCorner19 = Instance.new("UICorner")
  uiCorner19.CornerRadius = UDim.new(0, 10)
  uiCorner19.Parent = frame9

  local uiStroke8 = Instance.new("UIStroke")
  uiStroke8.Thickness = 1
  uiStroke8.Color = Color3.fromRGB(45, 45, 45)
  uiStroke8.Parent = frame9
end

do
  textButton7 = (Instance.new("TextButton"))
  textButton7.Size = UDim2.new(1, -20, 0, 60)
  textButton7.Position = UDim2.new(0, 10, 0, 10)
  textButton7.Text = "حماية تعليق"
  textButton7.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  textButton7.TextColor3 = Color3.fromRGB(245, 245, 245)
  textButton7.TextSize = 16
  textButton7.Font = Enum.Font.GothamBold
  textButton7.Parent = frame9

  local uiCorner20 = Instance.new("UICorner")
  uiCorner20.CornerRadius = UDim.new(0, 8)
  uiCorner20.Parent = textButton7
end

do
  local textLabel8 = Instance.new("TextLabel")
  textLabel8.Size = UDim2.new(1, 0, 0, 20)
  textLabel8.Position = UDim2.new(0, 0, 0, 80)
  textLabel8.Text = "sz"
  textLabel8.BackgroundTransparency = 1
  textLabel8.TextColor3 = Color3.fromRGB(200, 200, 200)
  textLabel8.TextSize = 12
  textLabel8.Font = Enum.Font.Gotham
  textLabel8.Parent = frame9
end

do
  local function f40(p30)
    if not p30 then return nil end
    local humanoidRootPart7 = p30:FindFirstChild("HumanoidRootPart")
    if humanoidRootPart7 then
      return humanoidRootPart7
    else
      local v327 = {
        pcall(function()
          return p30:WaitForChild("HumanoidRootPart", 2)
        end),
      }
      if v327[1] then
        return v327[2]
      else
        return nil
      end
    end
  end

  local v330 = false
  local position3

  textButton7.MouseButton1Click:Connect(function()
    v330 = not v330
    if v330 then
      local v332 = f40(localPlayer.Character)
      position3 = v332 and v332.Position or nil
      textButton7.Text = "إيقاف حماية"
      textButton7.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
      textButton7.TextColor3 = Color3.fromRGB(245, 245, 245)
    else
      textButton7.Text = "حماية تعليق"
      textButton7.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
      textButton7.TextColor3 = Color3.fromRGB(245, 245, 245)
      position3 = nil
    end
  end)

  localPlayer.CharacterAdded:Connect(function(character9)
    local v334 = f40(character9)
    if v330 and v334 then
      position3 = position3 or v334.Position
    end
  end)

  runService.Heartbeat:Connect(function()
    if not v330 or not position3 then return end
    local character10 = localPlayer.Character
    local v339 = f40(character10)
    if not v339 then return end

    pcall(function()
      if (v339.Position - position3).Magnitude > 10000 then
        v339.CFrame = CFrame.new(position3)
        local humanoid5 = character10:FindFirstChildOfClass("Humanoid")
        if humanoid5 then
          humanoid5.PlatformStand = true
          task.delay(2, function()
            if character10 and character10.Parent and humanoid5 then
              humanoid5.PlatformStand = false
            end
          end)
        end
      end
    end)
  end)

  v85:ClearAllChildren()
  frame10 = Instance.new("Frame")
end

do
  frame10.Size = UDim2.new(1, -10, 0, 120)
  frame10.Position = UDim2.new(0, 5, 0, 5)
  frame10.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  frame10.BorderSizePixel = 0
  frame10.LayoutOrder = 1
  frame10.ZIndex = 1002
  frame10.Parent = v85

  local uiCorner21 = Instance.new("UICorner")
  uiCorner21.CornerRadius = UDim.new(0, 10)
  uiCorner21.Parent = frame10

  local uiStroke9 = Instance.new("UIStroke")
  uiStroke9.Thickness = 1
  uiStroke9.Color = Color3.fromRGB(45, 45, 45)
  uiStroke9.Parent = frame10
end

do
  local textLabel9 = Instance.new("TextLabel")
  textLabel9.Size = UDim2.new(1, -10, 0, 20)
  textLabel9.Position = UDim2.new(0, 5, 0, 4)
  textLabel9.BackgroundTransparency = 1
  textLabel9.Text = "Void Teleport"
  textLabel9.TextColor3 = Color3.fromRGB(245, 245, 245)
  textLabel9.Font = Enum.Font.GothamBold
  textLabel9.TextSize = 16
  textLabel9.TextXAlignment = Enum.TextXAlignment.Left
  textLabel9.Parent = frame10

  local textLabel10 = Instance.new("TextLabel")
  textLabel10.Size = UDim2.new(0, 40, 0, 16)
  textLabel10.Position = UDim2.new(1, -45, 0, 4)
  textLabel10.BackgroundTransparency = 1
  textLabel10.Text = "OFF"
  textLabel10.TextColor3 = Color3.fromRGB(200, 200, 200)
  textLabel10.Font = Enum.Font.GothamBold
  textLabel10.TextSize = 14
  textLabel10.Parent = frame10

  local textButton8 = Instance.new("TextButton")
  textButton8.Size = UDim2.new(1, -10, 0, 32)
  textButton8.Position = UDim2.new(0, 5, 0, 30)
  textButton8.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  textButton8.BorderSizePixel = 0
  textButton8.Text = "Activate"
  textButton8.TextColor3 = Color3.fromRGB(245, 245, 245)
  textButton8.Font = Enum.Font.GothamBold
  textButton8.TextSize = 14
  textButton8.Parent = frame10

  local uiCorner22 = Instance.new("UICorner")
  uiCorner22.CornerRadius = UDim.new(0, 6)
  uiCorner22.Parent = textButton8

  local v344 = false
  local function f41(p31)
    if p31 then
      textLabel10.Text = "ON"
      textLabel10.TextColor3 = Color3.fromRGB(200, 200, 200)
    else
      textLabel10.Text = "OFF"
      textLabel10.TextColor3 = Color3.fromRGB(200, 200, 200)
    end
  end

  local cframe

  textButton8.MouseButton1Click:Connect(function()
    local character11 = localPlayer.Character
    local waitObj = character11 or localPlayer.CharacterAdded:Wait()
    local humanoidRootPart8 = waitObj and waitObj:FindFirstChild("HumanoidRootPart")

    if not humanoidRootPart8 or v344 then return end
    cframe = humanoidRootPart8.CFrame

    local v347 = {
      pcall(function()
        humanoidRootPart8.CFrame = CFrame.new(9999999999, 999999, humanoidRootPart8.Position.Z)
      end),
    }

    if not v347[1] then
      warn("Teleport failed:", v347[2])
      return
    else
      v344 = true
      f41(true)
      textButton8.Text = "Returning in 3s"
      textButton8.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
      textButton8.TextColor3 = Color3.fromRGB(245, 245, 245)

      task.spawn(function()
        task.wait(3)
        local character12 = localPlayer.Character
        if character12 and character12:FindFirstChild("HumanoidRootPart") and cframe then
          pcall(function()
            character12.HumanoidRootPart.CFrame = cframe
          end)
        end
        v344 = false
        f41(false)
        textButton8.Text = "Activate"
        textButton8.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        textButton8.TextColor3 = Color3.fromRGB(245, 245, 245)
        cframe = nil
      end)
    end
  end)
end

print("تم التحديث: الاسم نسخ + الزر تحت Warp باسم Aura + كل شيء مضبوط.")
