-- This file was generated https://discord.gg/FkvN8UrXzt
-- by dark_cat_dev

local players = game:GetService("Players")
local coreGui = game:GetService("CoreGui")
local tweenService = game:GetService("TweenService")
local runService = game:GetService("RunService")
local userInputService = game:GetService("UserInputService")
local stats = game:GetService("Stats")
local httpService = game:GetService("HttpService")
local v1 = { 372226183 }
local gameId = game.GameId
local v2 = false

if table.find({ 100448435050950, 74436060734791 }, game.PlaceId) then
  v2 = true
end

if table.find(v1, gameId) then
  v2 = true
end

local f1, f2, f3, f4, f5, v3, f6, localPlayer, color, v4, nexVoidIntro, frame, frame2, uiScale,
  v5, uiGradient, uiGradient2, textLabel, connect, nexVoidDashboard, frame3, frame4, uiScale2,
  currentCamera, f7, v6, f8, v7, v8, v9, imageLabel, v10, v11, textLabel2, textLabel3,
  textButton, textButton2, textLabel4, textLabel5, textButton3, textButton4, v12, f9,
  scrollingFrame

if not v2 then
  local localPlayer2 = players.LocalPlayer

  if localPlayer2 then
    localPlayer2:Kick("Segurança: Você não está em um mapa ou servidor permitido.")
  end

  return
else
  function f5()
    task.spawn(function()
      pcall(function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/1D4vid/FTFNexVoid/refs/heads/main/nexvoid2.2.2"))()
      end)
    end)
  end

  v3 = {}

  function f1(p1, p2)
    local v13 = #p1
    local v14 = {}

    for i = 1, v13 do
      local v15 = string.byte(p1, i)
      local v16 = string.byte(p2, (i - 1) % #p2 + 1)
      table.insert(v14, string.format("%02X", (v15 + v16) % 256))
    end

    return table.concat(v14)
  end

  function f6(p3)
    table.insert(v3, p3)
    return p3
  end

  local function f10(p4, p5)
    local v17 = {}
    local v18 = 1

    return pcall(function()
      for j = 1, #p4, 2 do
        local v19 = tonumber(string.sub(p4, j, j + 1), 16)

        if not v19 then
          error()
        end

        local v20 = string.byte(p5, (v18 - 1) % #p5 + 1)
        table.insert(v17, string.char((v19 - v20 + 256) % 256))
        v18 = v18 + 1
      end
    end) and table.concat(v17) or nil
  end

  if type(isfolder) == "function" and not isfolder("NexVoidConfigs") then
    if type(makefolder) == "function" then
      pcall(function() makefolder("NexVoidConfigs") end)
    end
  end

  local v21 = false

  if type(isfile) == "function" and isfile("NexVoidConfigs/NexVoidSecurity.txt") then
    if type(readfile) == "function" then
      local v22, v23 = pcall(readfile, "NexVoidConfigs/NexVoidSecurity.txt")

      if v22 then
        local v24 = f10(v23, "NexVoid_UltraSecure_Key_V2.8")

        if v24 and string.find(v24, "NexVoid_Verified_V2.8") then
          v21 = false
        else
          v21 = true
        end
      else
        v21 = true
      end
    end
  elseif type(getgenv) == "function" then
    if not getgenv()["NexVoid_Update_2.8"] then
      v21 = true
    end
  else
    v21 = true
  end

  if not v21 then
    f5()
    return
  else
    localPlayer = players.LocalPlayer
    local playerGui = runService:IsStudio() and localPlayer:WaitForChild("PlayerGui") or coreGui
    color = Color3.fromRGB(255, 255, 255)
    local color2 = Color3.fromRGB(15, 15, 17)
    local color3 = Color3.fromRGB(140, 140, 145)

    v4 = {
      Bg = Color3.fromRGB(6, 6, 6),
      Surface = Color3.fromRGB(14, 14, 15),
      Stroke = Color3.fromRGB(35, 35, 38),
      TextMain = Color3.fromRGB(255, 255, 255),
      TextSub = Color3.fromRGB(150, 150, 155),
      Accent = Color3.fromRGB(245, 245, 245),
    }

    nexVoidIntro = Instance.new("ScreenGui")
    nexVoidIntro.Name = "NexVoidIntro"
    nexVoidIntro.ResetOnSpawn = false
    nexVoidIntro.IgnoreGuiInset = true
    nexVoidIntro.DisplayOrder = 2147483647
    nexVoidIntro.Parent = playerGui

    frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 1, 0)
    frame.BackgroundColor3 = Color3.fromRGB(6, 6, 6)
    frame.BackgroundTransparency = 1
    frame.ClipsDescendants = true
    frame.Parent = nexVoidIntro

    frame2 = Instance.new("Frame")
    frame2.Size = UDim2.new(0, 240, 0, 240)
    frame2.Position = UDim2.new(0.5, 0, 0.46, 0)
    frame2.AnchorPoint = Vector2.new(0.5, 0.5)
    frame2.BackgroundTransparency = 1
    frame2.Parent = frame

    uiScale = Instance.new("UIScale")
    uiScale.Scale = 0
    uiScale.Parent = frame2

    function f2()
      local v25 = not frame2.Parent or not v5
      local frame5

      if v25 then
        return
      else
        frame5 = Instance.new("Frame")
        local v26 = math.random(5, 9)

        frame5.Size = UDim2.new(0, 0, 0, 0)
        frame5.BackgroundColor3 = color
        frame5.BackgroundTransparency = 0.1
        frame5.Rotation = 45
        frame5.ZIndex = 4

        local v27 = math.random(0, 360) * math.pi / 180
        local v28 = math.random(90, 125)
        local v29 = math.cos(v27) * v28
        local v30 = math.sin(v27) * v28

        frame5.Position = UDim2.new(0.5, v29, 0.5, v30)
        frame5.Parent = frame2

        local uiStroke = Instance.new("UIStroke")
        uiStroke.Color = color
        uiStroke.Thickness = 1.5
        uiStroke.Transparency = 0.4
        uiStroke.Parent = frame5

        local v31 = math.random(12, 18) / 10

        tweenService:Create(frame5, TweenInfo.new(
          v31 * 0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out
        ), { Size = UDim2.new(0, v26, 0, v26) }):Play()

        local v32 = math.cos(v27)
        local v33 = math.random(15, 30)
        local v34 = math.sin(v27)
        local v35 = math.random(15, 30)

        tweenService:Create(frame5, TweenInfo.new(v31, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
          Position = UDim2.new(0.5, v29 + v32 * v33, 0.5, v30 + v34 * v35),
          Rotation = 135,
          BackgroundTransparency = 1,
        }):Play()

        tweenService:Create(
          uiStroke, TweenInfo.new(v31, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
          { Transparency = 1 }
        ):Play()

        task.delay(v31, function() frame5:Destroy() end)
        return
      end
    end

    v5 = true

    function f3()
      local v36 = not frame.Parent or not v5
      local frame6

      if v36 then
        return
      else
        frame6 = Instance.new("Frame")
        frame6.BorderSizePixel = 0
        frame6.BackgroundColor3 = color
        frame6.BackgroundTransparency = 0.92

        local v37 = math.random(120, 280)
        local v38 = math.random(10, 90) / 100
        local v39 = math.random(1, 2) == 1 and 1 or -1

        frame6.Size = UDim2.new(0, v37, 0, 1)
        frame6.Position = UDim2.new(v39 == 1 and -0.3 or 1.3, 0, v38, 0)
        frame6.Parent = frame

        local uiGradient3 = Instance.new("UIGradient")

        uiGradient3.Color = ColorSequence.new({
          ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
          ColorSequenceKeypoint.new(0.5, color),
          ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
        })

        uiGradient3.Parent = frame6

        local v40 = math.random(4, 7)

        tweenService:Create(frame6, TweenInfo.new(v40, Enum.EasingStyle.Linear), {
          Position = UDim2.new(v39 == 1 and 1.3 or -0.3, 0, v38 + math.random(-5, 5) / 100, 0),
        }):Play()

        task.delay(v40, function() frame6:Destroy() end)
        return
      end
    end

    function f4()
      local v41 = not frame.Parent or not v5
      local frame7

      if v41 then
        return
      else
        frame7 = Instance.new("Frame")
        local v42 = math.random(2, 4)

        frame7.Size = UDim2.new(0, v42, 0, v42)
        frame7.BackgroundColor3 = color
        frame7.BackgroundTransparency = math.random(6, 8) / 10

        local uiCorner = Instance.new("UICorner")
        uiCorner.CornerRadius = UDim.new(1, 0)
        uiCorner.Parent = frame7

        frame7.Position = UDim2.new(math.random(5, 95) / 100, 0, 1.1, 0)
        frame7.Parent = frame

        local v43 = math.random(5, 9)

        tweenService:Create(frame7, TweenInfo.new(v43, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
          Position = UDim2.new(frame7.Position.X.Scale + math.random(-15, 15) / 100, 0, -0.1, 0),
          BackgroundTransparency = 1,
        }):Play()

        task.delay(v43, function() frame7:Destroy() end)
        return
      end
    end

    task.spawn(function()
      while v5 do
        f3()
        task.wait(0.6)
      end
    end)

    task.spawn(function()
      while v5 do
        f4()
        task.wait(0.35)
      end
    end)

    task.spawn(function()
      while v5 do
        f2()
        task.wait(0.24)
      end
    end)

    local frame8 = Instance.new("Frame")
    frame8.Size = UDim2.new(0.9, 0, 0.9, 0)
    frame8.Position = UDim2.new(0.5, 0, 0.5, 0)
    frame8.AnchorPoint = Vector2.new(0.5, 0.5)
    frame8.BackgroundTransparency = 1
    frame8.Parent = frame2

    local uiCorner2 = Instance.new("UICorner")
    uiCorner2.CornerRadius = UDim.new(1, 0)
    uiCorner2.Parent = frame8

    local uiStroke2 = Instance.new("UIStroke")
    uiStroke2.Color = Color3.fromRGB(0, 0, 0)
    uiStroke2.Thickness = 12
    uiStroke2.Transparency = 0.5
    uiStroke2.Parent = frame8

    local frame9 = Instance.new("Frame")
    frame9.Size = UDim2.new(0.85, 0, 0.85, 0)
    frame9.Position = UDim2.new(0.5, 0, 0.5, 0)
    frame9.AnchorPoint = Vector2.new(0.5, 0.5)
    frame9.BackgroundTransparency = 1
    frame9.Parent = frame2

    local uiCorner3 = Instance.new("UICorner")
    uiCorner3.CornerRadius = UDim.new(1, 0)
    uiCorner3.Parent = frame9

    local uiStroke3 = Instance.new("UIStroke")
    uiStroke3.Color = color
    uiStroke3.Thickness = 4.5
    uiStroke3.Parent = frame9

    uiGradient = Instance.new("UIGradient")

    uiGradient.Transparency = NumberSequence.new({
      NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.24, 0),
      NumberSequenceKeypoint.new(0.25, 1), NumberSequenceKeypoint.new(0.29, 1),
      NumberSequenceKeypoint.new(0.3, 0), NumberSequenceKeypoint.new(0.57, 0),
      NumberSequenceKeypoint.new(0.58, 1), NumberSequenceKeypoint.new(0.62, 1),
      NumberSequenceKeypoint.new(0.63, 0), NumberSequenceKeypoint.new(0.88, 0),
      NumberSequenceKeypoint.new(0.89, 1), NumberSequenceKeypoint.new(0.93, 1),
      NumberSequenceKeypoint.new(0.94, 0), NumberSequenceKeypoint.new(1, 0),
    })

    uiGradient.Rotation = 35
    uiGradient.Parent = uiStroke3

    local frame10 = Instance.new("Frame")
    frame10.Size = UDim2.new(0.76, 0, 0.76, 0)
    frame10.Position = UDim2.new(0.5, 0, 0.5, 0)
    frame10.AnchorPoint = Vector2.new(0.5, 0.5)
    frame10.BackgroundTransparency = 1
    frame10.Parent = frame2

    local uiCorner4 = Instance.new("UICorner")
    uiCorner4.CornerRadius = UDim.new(1, 0)
    uiCorner4.Parent = frame10

    local uiStroke4 = Instance.new("UIStroke")
    uiStroke4.Color = color
    uiStroke4.Thickness = 2.2
    uiStroke4.Parent = frame10

    uiGradient2 = Instance.new("UIGradient")

    uiGradient2.Transparency = NumberSequence.new({
      NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.45, 0.1),
      NumberSequenceKeypoint.new(0.6, 1), NumberSequenceKeypoint.new(1, 1),
    })

    uiGradient2.Rotation = -45
    uiGradient2.Parent = uiStroke4

    local frame11 = Instance.new("Frame")
    frame11.Size = UDim2.new(0.65, 0, 0.65, 0)
    frame11.Position = UDim2.new(0.5, 0, 0.5, 0)
    frame11.AnchorPoint = Vector2.new(0.5, 0.5)
    frame11.BackgroundTransparency = 1
    frame11.ZIndex = 1
    frame11.Parent = frame2

    local uiCorner5 = Instance.new("UICorner")
    uiCorner5.CornerRadius = UDim.new(1, 0)
    uiCorner5.Parent = frame11

    local uiStroke5 = Instance.new("UIStroke")
    uiStroke5.Color = color
    uiStroke5.Thickness = 8
    uiStroke5.Transparency = 0.82
    uiStroke5.Parent = frame11

    local textLabel6 = Instance.new("TextLabel")
    textLabel6.Size = UDim2.new(0.85, 0, 0.85, 0)
    textLabel6.Position = UDim2.new(0.5, 0, 0.5, 0)
    textLabel6.AnchorPoint = Vector2.new(0.5, 0.5)
    textLabel6.BackgroundTransparency = 1
    textLabel6.Text = "NV"
    textLabel6.Font = Enum.Font.GothamBlack
    textLabel6.TextColor3 = color
    textLabel6.TextSize = 115
    textLabel6.Rotation = -5
    textLabel6.ZIndex = 3
    textLabel6.Parent = frame2

    local uiStroke6 = Instance.new("UIStroke")
    uiStroke6.Color = color2
    uiStroke6.Thickness = 3
    uiStroke6.Transparency = 0.1
    uiStroke6.Parent = textLabel6

    textLabel = Instance.new("TextLabel")
    textLabel.Size = UDim2.new(1, 0, 0, 25)
    textLabel.Position = UDim2.new(0.5, 0, 0.5, 145)
    textLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    textLabel.BackgroundTransparency = 1
    textLabel.Text = ""
    textLabel.Font = Enum.Font.GothamMedium
    textLabel.TextColor3 = color3
    textLabel.TextSize = 10.5
    textLabel.TextTransparency = 1
    textLabel.Parent = frame

    local uiStroke7 = Instance.new("UIStroke")
    uiStroke7.Color = Color3.fromRGB(0, 0, 0)
    uiStroke7.Thickness = 1.5
    uiStroke7.Transparency = 0.4
    uiStroke7.Parent = textLabel

    connect = nil

    connect = runService.RenderStepped:Connect(function(delta)
      if uiGradient.Parent and uiGradient2.Parent then
        uiGradient.Rotation = (uiGradient.Rotation + 45 * delta) % 360
        uiGradient2.Rotation = (uiGradient2.Rotation - 120 * delta) % 360
      else
        connect:Disconnect()
      end
    end)

    nexVoidDashboard = Instance.new("ScreenGui")
    nexVoidDashboard.Name = "NexVoidDashboard"
    nexVoidDashboard.ResetOnSpawn = false
    nexVoidDashboard.IgnoreGuiInset = true
    nexVoidDashboard.DisplayOrder = 2147483646
    nexVoidDashboard.Enabled = false
    nexVoidDashboard.Parent = playerGui

    frame3 = Instance.new("Frame")
    frame3.Size = UDim2.new(1, 0, 1, 0)
    frame3.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    frame3.BackgroundTransparency = 1
    frame3.Parent = nexVoidDashboard

    frame4 = Instance.new("Frame")
    frame4.Size = UDim2.new(0, 840, 0, 420)
    frame4.Position = UDim2.new(0.5, 0, 0.5, 50)
    frame4.AnchorPoint = Vector2.new(0.5, 0.5)
    frame4.BackgroundTransparency = 1
    frame4.Parent = frame3

    local uiListLayout = Instance.new("UIListLayout")
    uiListLayout.FillDirection = Enum.FillDirection.Horizontal
    uiListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    uiListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    uiListLayout.Padding = UDim.new(0, 15)
    uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    uiListLayout.Parent = frame4

    uiScale2 = Instance.new("UIScale")
    uiScale2.Scale = 0.5
    uiScale2.Parent = frame4

    currentCamera = workspace.CurrentCamera or workspace:FindFirstChildOfClass("Camera")

    function f7()
      if not currentCamera then
        return 1
      else
        local viewportSize = currentCamera.ViewportSize
        local v44 = math.min(viewportSize.X / 950, viewportSize.Y / 500)
        return math.clamp(v44, 0.4, 1)
      end
    end

    v6 = f7()
    uiScale2.Scale = v6

    if currentCamera then
      currentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
        if nexVoidDashboard.Parent then
          v6 = f7()
          tweenService:Create(uiScale2, TweenInfo.new(0.2), { Scale = v6 }):Play()
        end
      end)
    end

    local function f11(parent, p6)
      local frame12 = Instance.new("Frame")
      frame12.Size = UDim2.new(1, 0, 0, 1)
      frame12.Position = UDim2.new(0, 0, 0, p6)
      frame12.BackgroundColor3 = v4.Stroke
      frame12.BorderSizePixel = 0
      frame12.Parent = parent
    end

    function f8(p7)
      local uiGradient4 = Instance.new("UIGradient")

      uiGradient4.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(15, 15, 15)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 15, 15)),
      })

      uiGradient4.Parent = p7

      local v45 = 0

      local connect2

      connect2 = runService.RenderStepped:Connect(function(delta2)
        if p7 and p7.Parent then
          v45 = (v45 + 30 * delta2) % 360
          uiGradient4.Rotation = v45
        else
          connect2:Disconnect()
        end
      end)

      f6(connect2)
    end

    local function f12(name, p8, layoutOrder)
      local frame13 = Instance.new("Frame")
      frame13.Name = name
      frame13.Size = UDim2.new(0, p8, 1, 0)
      frame13.BackgroundColor3 = v4.Bg
      frame13.LayoutOrder = layoutOrder
      frame13.Parent = frame4

      local uiCorner6 = Instance.new("UICorner")
      uiCorner6.CornerRadius = UDim.new(0, 6)
      uiCorner6.Parent = frame13

      local uiStroke8 = Instance.new("UIStroke")
      uiStroke8.Color = Color3.fromRGB(255, 255, 255)
      uiStroke8.Thickness = 1.2
      uiStroke8.Parent = frame13

      f8(uiStroke8)
      return frame13
    end

    v7 = {}

    v8 = {
      EN = {
        UserInfo = "User Info",
        Exec = "Executor",
        Dev = "Device",
        Reg = "Timezone",
        MidTitle = "Community & Feedback",
        DTitle = "Official Discord Server",
        DFeat = "• Full Executors Support\n• Key Bypasses & Updates\n• Open Source Scripts & More",
        Copy = "Copy Link",
        Join = "Join Server",
        Copied = "Copied!",
        FeedTitle = "Do you like NexVoid?",
        FeedSub = "Help us improve by submitting your feedback.",
        Yes = "Yes",
        No = "No",
        Sent = "Feedback Sent!",
        ChangeTitle = "Changelog",
        L1 = "• Added translation for notifications\n• Interface image IDs changed\n• Some Reworked Scripts\n• New functions added\n• Improved UI performance\n\nAny bugs that occur will be fixed soon.\nThank you very much for using NexVoid.",
        L2 = "• UI Reworked\n• Added More functions\n• Fixed and reworked ALL scripts in the \"Progress\" category\n• Still undetected and Working\n• Improved UI performance",
        L3 = "• Added Auto Farm features\n• Highlights logic reworked\n• New visual configurations\n• Minor bugs fixed\n• UI performance improvements",
      },
      PT = {
        UserInfo = "Info do Usuário",
        Exec = "Executor",
        Dev = "Dispositivo",
        Reg = "Fuso Horário",
        MidTitle = "Comunidade e Avaliação",
        DTitle = "Servidor Oficial do Discord",
        DFeat = "• Suporte a Todos Executores\n• Bypass de Keys e Updates\n• Scripts Open Source e Mais",
        Copy = "Copiar Link",
        Join = "Entrar no Servidor",
        Copied = "Copiado!",
        FeedTitle = "Você gosta do NexVoid?",
        FeedSub = "Ajude-nos a melhorar enviando sua avaliação.",
        Yes = "Sim",
        No = "Não",
        Sent = "Avaliação Enviada!",
        ChangeTitle = "Histórico de Atualizações",
        L1 = "• Adicionado tradução para notificações\n• IDs de imagem da interface alterados\n• Alguns scripts refeitos\n• Novas funções adicionadas\n• Desempenho da UI aprimorado\n\nQualquer bug que ocorra será corrigido em breve.\nMuito obrigado por usar o NexVoid.",
        L2 = "• Interface Gráfica Refeita\n• Mais funções adicionadas\n• TODOS os scripts da categoria \"Progress\" corrigidos e refeitos\n• Continua indetectável e Funcionando\n• Desempenho da UI melhorado",
        L3 = "• Adicionado Auto Farm\n• Lógica de Highlights refeita\n• Novas configurações visuais\n• Pequenos bugs corrigidos\n• Desempenho da UI melhorado",
      },
      ES = {
        UserInfo = "Info del Usuario",
        Exec = "Ejecutor",
        Dev = "Dispositivo",
        Reg = "Zona Horaria",
        MidTitle = "Comunidad y Opinión",
        DTitle = "Servidor Oficial de Discord",
        DFeat = "• Soporte para Todos los Ejecutores\n• Bypass de Keys y Updates\n• Scripts Open Source y Más",
        Copy = "Copiar Enlace",
        Join = "Unirse al Servidor",
        Copied = "¡Copiado!",
        FeedTitle = "¿Te gusta NexVoid?",
        FeedSub = "Ayúdanos a mejorar enviando tu opinión.",
        Yes = "Sí",
        No = "No",
        Sent = "¡Opinión Enviada!",
        ChangeTitle = "Registro de Cambios",
        L1 = "• Añadido traducción para notificaciones\n• IDs de imagen de interfaz cambiados\n• Algunos scripts rehechos\n• Nuevas funciones añadidas\n• Rendimiento de UI mejorado\n\nCualquier error que ocurra se corregirá pronto.\nMuchas gracias por usar NexVoid.",
        L2 = "• Interfaz Gráfica Rehecha\n• Más funciones añadidas\n• TODOS los scripts de la categoría \"Progress\" corrigidos y rehechos\n• Sigue indetectable y Funcionando\n• Mejoras de rendimiento en la UI",
        L3 = "• Funciones de Auto Farm añadidas\n• Lógica de Highlights rehecha\n• Nuevas configuraciones visuales\n• Pequeños errores corregidos\n• Mejoras de rendimiento",
      },
    }

    v9 = f12("LeftPanel", 220, 1)

    local textLabel7 = Instance.new("TextLabel")
    textLabel7.Size = UDim2.new(1, -30, 0, 45)
    textLabel7.Position = UDim2.new(0, 15, 0, 0)
    textLabel7.BackgroundTransparency = 1
    textLabel7.Text = v8.EN.UserInfo
    textLabel7.Font = Enum.Font.GothamBold
    textLabel7.TextColor3 = v4.TextMain
    textLabel7.TextSize = 13
    textLabel7.TextXAlignment = Enum.TextXAlignment.Left
    textLabel7.Parent = v9

    v7.UserInfo = textLabel7
    f11(v9, 45)

    imageLabel = Instance.new("ImageLabel")
    imageLabel.Size = UDim2.new(0, 65, 0, 65)
    imageLabel.Position = UDim2.new(0.5, 0, 0, 65)
    imageLabel.AnchorPoint = Vector2.new(0.5, 0)
    imageLabel.BackgroundTransparency = 1
    imageLabel.Parent = v9

    local uiCorner7 = Instance.new("UICorner")
    uiCorner7.CornerRadius = UDim.new(0, 6)
    uiCorner7.Parent = imageLabel

    local uiStroke9 = Instance.new("UIStroke")
    uiStroke9.Color = v4.Stroke
    uiStroke9.Parent = imageLabel

    task.spawn(function()
      pcall(function()
        imageLabel.Image = players:GetUserThumbnailAsync(
          localPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150
        )
      end)
    end)

    local textLabel8 = Instance.new("TextLabel")
    textLabel8.Size = UDim2.new(1, -20, 0, 15)
    textLabel8.Position = UDim2.new(0, 10, 0, 140)
    textLabel8.BackgroundTransparency = 1
    textLabel8.Text = localPlayer.Name
    textLabel8.Font = Enum.Font.GothamBold
    textLabel8.TextColor3 = v4.TextMain
    textLabel8.TextSize = 12
    textLabel8.Parent = v9

    f11(v9, 170)

    local function f13(p9, p10)
      local textLabel9 = Instance.new("TextLabel")
      textLabel9.Size = UDim2.new(0, 70, 0, 15)
      textLabel9.Position = UDim2.new(0, 15, 0, p10)
      textLabel9.BackgroundTransparency = 1
      textLabel9.Text = v8.EN[p9] or p9
      textLabel9.Font = Enum.Font.Gotham
      textLabel9.TextColor3 = v4.TextSub
      textLabel9.TextSize = 10
      textLabel9.TextXAlignment = Enum.TextXAlignment.Left
      textLabel9.Parent = v9

      if p9 ~= "FPS" and p9 ~= "Ping" then
        v7[p9] = textLabel9
      end

      local textLabel10 = Instance.new("TextLabel")
      textLabel10.Size = UDim2.new(1, -100, 0, 15)
      textLabel10.Position = UDim2.new(0, 85, 0, p10)
      textLabel10.BackgroundTransparency = 1
      textLabel10.Text = "..."
      textLabel10.Font = Enum.Font.GothamBold
      textLabel10.TextColor3 = v4.TextMain
      textLabel10.TextSize = 11
      textLabel10.TextXAlignment = Enum.TextXAlignment.Right
      textLabel10.Parent = v9

      return textLabel10
    end

    local v46 = f13("Exec", 185)
    local v47 = f13("Dev", 205)
    v10 = f13("FPS", 225)
    f13("Ping", 245)
    local v48 = f13("Reg", 265)
    v46.Text = identifyexecutor and identifyexecutor() or "Unknown"

    v47.Text = userInputService.TouchEnabled and not userInputService.KeyboardEnabled
        and "Mobile"
      or "PC"

    v48.Text = os.date("%Z") or "Local"
    v11 = 0
    f6((runService.RenderStepped:Connect(function() v11 = v11 + 1 end)))

    task.spawn(function()
      while task.wait(1) do
        if not v9.Parent then
          break
        end

        v10.Text = tostring(v11) .. " fps"
        v11 = 0
      end
    end)

    f11(v9, 295)

    textLabel2 = Instance.new("TextLabel")
    textLabel2.Size = UDim2.new(1, 0, 0, 20)
    textLabel2.Position = UDim2.new(0, 0, 0, 320)
    textLabel2.BackgroundTransparency = 1
    textLabel2.Font = Enum.Font.GothamBlack
    textLabel2.TextColor3 = v4.TextMain
    textLabel2.TextSize = 16
    textLabel2.Parent = v9

    textLabel3 = Instance.new("TextLabel")
    textLabel3.Size = UDim2.new(1, 0, 0, 15)
    textLabel3.Position = UDim2.new(0, 0, 0, 345)
    textLabel3.BackgroundTransparency = 1
    textLabel3.Font = Enum.Font.Gotham
    textLabel3.TextColor3 = v4.TextSub
    textLabel3.TextSize = 11
    textLabel3.Parent = v9

    task.spawn(function()
      while task.wait(1) do
        if not v9.Parent then
          break
        end

        textLabel2.Text = os.date("%I:%M:%S %p")
        textLabel3.Text = os.date("%B %d, %Y")
      end
    end)

    local v49 = f12("CenterPanel", 350, 2)

    local textLabel11 = Instance.new("TextLabel")
    textLabel11.Size = UDim2.new(0, 180, 0, 45)
    textLabel11.Position = UDim2.new(0, 15, 0, 0)
    textLabel11.BackgroundTransparency = 1
    textLabel11.Text = v8.EN.MidTitle
    textLabel11.Font = Enum.Font.GothamBold
    textLabel11.TextColor3 = v4.TextMain
    textLabel11.TextSize = 13
    textLabel11.TextXAlignment = Enum.TextXAlignment.Left
    textLabel11.Parent = v49

    v7.MidTitle = textLabel11

    local frame14 = Instance.new("Frame")
    frame14.Size = UDim2.new(0, 95, 0, 45)
    frame14.Position = UDim2.new(1, -165, 0, 0)
    frame14.BackgroundTransparency = 1
    frame14.Parent = v49

    local uiListLayout2 = Instance.new("UIListLayout")
    uiListLayout2.FillDirection = Enum.FillDirection.Horizontal
    uiListLayout2.HorizontalAlignment = Enum.HorizontalAlignment.Right
    uiListLayout2.VerticalAlignment = Enum.VerticalAlignment.Center
    uiListLayout2.Padding = UDim.new(0, 8)
    uiListLayout2.Parent = frame14

    local v50 = {}

    for index, value in ipairs({ "EN", "PT", "ES" }) do
      local v51 = value

      local textButton5 = Instance.new("TextButton")
      textButton5.Size = UDim2.new(0, 20, 0, 20)
      textButton5.BackgroundTransparency = 1
      textButton5.Text = v51
      textButton5.Font = Enum.Font.GothamBold
      textButton5.TextColor3 = v51 == "EN" and v4.TextMain or v4.TextSub
      textButton5.TextSize = 11
      textButton5.Parent = frame14

      v50[v51] = textButton5
      textButton5.MouseButton1Click:Connect(function() setLang(v51) end)
    end

    textButton = Instance.new("TextButton")
    textButton.Size = UDim2.new(0, 40, 0, 45)
    textButton.Position = UDim2.new(1, -40, 0, 0)
    textButton.BackgroundTransparency = 1
    textButton.Text = "X"
    textButton.Font = Enum.Font.GothamBlack
    textButton.TextColor3 = v4.TextSub
    textButton.TextSize = 18
    textButton.Parent = v49

    textButton.MouseEnter:Connect(function()
      tweenService:Create(textButton, TweenInfo.new(0.2), {
        TextColor3 = Color3.fromRGB(255, 80, 80),
      }):Play()
    end)

    textButton.MouseLeave:Connect(function()
      tweenService:Create(textButton, TweenInfo.new(0.2), { TextColor3 = v4.TextSub }):Play()
    end)

    textButton.MouseButton1Click:Connect(function()
      for index2, value2 in ipairs(v3) do
      end

      table.clear(v3)

      tweenService:Create(
        uiScale2, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.In),
        { Scale = v6 * 0.8 }
      ):Play()

      tweenService:Create(frame3, TweenInfo.new(0.3), { BackgroundTransparency = 1 }):Play()

      task.wait(0.3)
      nexVoidDashboard:Destroy()
      f5()
    end)

    f11(v49, 45)

    local frame15 = Instance.new("Frame")
    frame15.Size = UDim2.new(1, -30, 0, 185)
    frame15.Position = UDim2.new(0, 15, 0, 60)
    frame15.BackgroundTransparency = 1
    frame15.Parent = v49

    local uiCorner8 = Instance.new("UICorner")
    uiCorner8.CornerRadius = UDim.new(0, 6)
    uiCorner8.Parent = frame15

    local uiStroke10 = Instance.new("UIStroke")
    uiStroke10.Color = v4.Stroke
    uiStroke10.Parent = frame15

    local imageLabel2 = Instance.new("ImageLabel")
    imageLabel2.Size = UDim2.new(0, 32, 0, 32)
    imageLabel2.Position = UDim2.new(0, 15, 0, 15)
    imageLabel2.BackgroundTransparency = 1
    imageLabel2.Image = "rbxassetid://129831248340415"
    imageLabel2.Parent = frame15

    local textLabel12 = Instance.new("TextLabel")
    textLabel12.Size = UDim2.new(1, -65, 0, 15)
    textLabel12.Position = UDim2.new(0, 60, 0, 15)
    textLabel12.BackgroundTransparency = 1
    textLabel12.Text = v8.EN.DTitle
    textLabel12.Font = Enum.Font.GothamBold
    textLabel12.TextColor3 = v4.TextMain
    textLabel12.TextSize = 12
    textLabel12.TextXAlignment = Enum.TextXAlignment.Left
    textLabel12.Parent = frame15

    v7.DTitle = textLabel12

    local textLabel13 = Instance.new("TextLabel")
    textLabel13.Size = UDim2.new(1, -65, 0, 45)
    textLabel13.Position = UDim2.new(0, 60, 0, 35)
    textLabel13.BackgroundTransparency = 1
    textLabel13.Text = v8.EN.DFeat
    textLabel13.Font = Enum.Font.GothamMedium
    textLabel13.TextColor3 = v4.TextSub
    textLabel13.TextSize = 10
    textLabel13.LineHeight = 1.3
    textLabel13.TextXAlignment = Enum.TextXAlignment.Left
    textLabel13.TextYAlignment = Enum.TextYAlignment.Top
    textLabel13.Parent = frame15

    v7.DFeat = textLabel13

    local frame16 = Instance.new("Frame")
    frame16.Size = UDim2.new(1, -30, 0, 35)
    frame16.Position = UDim2.new(0, 15, 0, 90)
    frame16.BackgroundTransparency = 1
    frame16.Parent = frame15

    local uiCorner9 = Instance.new("UICorner")
    uiCorner9.CornerRadius = UDim.new(0, 4)
    uiCorner9.Parent = frame16

    local uiStroke11 = Instance.new("UIStroke")
    uiStroke11.Color = v4.Stroke
    uiStroke11.Parent = frame16

    local textLabel14 = Instance.new("TextLabel")
    textLabel14.Size = UDim2.new(1, -20, 1, 0)
    textLabel14.Position = UDim2.new(0, 10, 0, 0)
    textLabel14.BackgroundTransparency = 1
    textLabel14.Text = "discord.gg/ATXbsv8aM7"
    textLabel14.Font = Enum.Font.GothamMedium
    textLabel14.TextColor3 = v4.TextSub
    textLabel14.TextSize = 11
    textLabel14.TextXAlignment = Enum.TextXAlignment.Left
    textLabel14.Parent = frame16

    textButton2 = Instance.new("TextButton")
    textButton2.Size = UDim2.new(0.47, 0, 0, 36)
    textButton2.Position = UDim2.new(0, 15, 1, -50)
    textButton2.BackgroundTransparency = 1
    textButton2.Text = v8.EN.Copy
    textButton2.Font = Enum.Font.GothamBold
    textButton2.TextColor3 = v4.TextMain
    textButton2.TextSize = 11
    textButton2.Parent = frame15

    local uiCorner10 = Instance.new("UICorner")
    uiCorner10.CornerRadius = UDim.new(0, 4)
    uiCorner10.Parent = textButton2

    local uiStroke12 = Instance.new("UIStroke")
    uiStroke12.Color = v4.Stroke
    uiStroke12.Parent = textButton2

    v7.Copy = textButton2

    local textButton6 = Instance.new("TextButton")
    textButton6.Size = UDim2.new(0.47, 0, 0, 36)
    textButton6.Position = UDim2.new(1, -15, 1, -50)
    textButton6.AnchorPoint = Vector2.new(1, 0)
    textButton6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    textButton6.Text = v8.EN.Join
    textButton6.Font = Enum.Font.GothamBold
    textButton6.TextColor3 = Color3.fromRGB(15, 15, 15)
    textButton6.TextSize = 11
    textButton6.Parent = frame15

    local uiCorner11 = Instance.new("UICorner")
    uiCorner11.CornerRadius = UDim.new(0, 4)
    uiCorner11.Parent = textButton6

    v7.Join = textButton6

    local uiGradient5 = Instance.new("UIGradient")

    uiGradient5.Color = ColorSequence.new({
      ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
      ColorSequenceKeypoint.new(1, Color3.fromRGB(210, 210, 210)),
    })

    uiGradient5.Rotation = 90
    uiGradient5.Parent = textButton6

    textButton2.MouseButton1Click:Connect(function()
      if setclipboard then
        setclipboard("https://discord.gg/ATXbsv8aM7")
        textButton2.Text = v8.EN.Copied
        task.wait(1.5)
        textButton2.Text = v8.EN.Copy
      end
    end)

    textButton6.MouseButton1Click:Connect(function()
      local v52 = request or http_request or syn.request

      if v52 then
        pcall(function()
          v52({
            Url = "http://127.0.0.1:6463/rpc?v=1",
            Method = "POST",
            Headers = { ["Content-Type"] = "application/json", Origin = "https://discord.com" },
            Body = httpService:JSONEncode({
              cmd = "INVITE_BROWSER",
              args = { code = "ATXbsv8aM7" },
              nonce = httpService:GenerateGUID(false),
            }),
          })
        end)
      end
    end)

    f11(v49, 260)

    local frame17 = Instance.new("Frame")
    frame17.Size = UDim2.new(1, -30, 0, 130)
    frame17.Position = UDim2.new(0, 15, 0, 275)
    frame17.BackgroundTransparency = 1
    frame17.Parent = v49

    local uiCorner12 = Instance.new("UICorner")
    uiCorner12.CornerRadius = UDim.new(0, 6)
    uiCorner12.Parent = frame17

    local uiStroke13 = Instance.new("UIStroke")
    uiStroke13.Color = v4.Stroke
    uiStroke13.Parent = frame17

    local imageLabel3 = Instance.new("ImageLabel")
    imageLabel3.Size = UDim2.new(0, 32, 0, 32)
    imageLabel3.Position = UDim2.new(0, 15, 0, 15)
    imageLabel3.BackgroundTransparency = 1
    imageLabel3.Image = "rbxassetid://138188957887846"
    imageLabel3.Parent = frame17

    textLabel4 = Instance.new("TextLabel")
    textLabel4.Size = UDim2.new(1, -65, 0, 15)
    textLabel4.Position = UDim2.new(0, 60, 0, 15)
    textLabel4.BackgroundTransparency = 1
    textLabel4.Text = v8.EN.FeedTitle
    textLabel4.Font = Enum.Font.GothamBold
    textLabel4.TextColor3 = v4.TextMain
    textLabel4.TextSize = 13
    textLabel4.TextXAlignment = Enum.TextXAlignment.Left
    textLabel4.Parent = frame17

    v7.FeedTitle = textLabel4

    textLabel5 = Instance.new("TextLabel")
    textLabel5.Size = UDim2.new(1, -65, 0, 30)
    textLabel5.Position = UDim2.new(0, 60, 0, 35)
    textLabel5.BackgroundTransparency = 1
    textLabel5.Text = v8.EN.FeedSub
    textLabel5.Font = Enum.Font.Gotham
    textLabel5.TextColor3 = v4.TextSub
    textLabel5.TextSize = 11
    textLabel5.TextWrapped = true
    textLabel5.TextXAlignment = Enum.TextXAlignment.Left
    textLabel5.TextYAlignment = Enum.TextYAlignment.Top
    textLabel5.Parent = frame17

    v7.FeedSub = textLabel5

    textButton3 = Instance.new("TextButton")
    textButton3.Size = UDim2.new(0.47, 0, 0, 36)
    textButton3.Position = UDim2.new(0, 15, 1, -50)
    textButton3.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
    textButton3.Text = v8.EN.Yes
    textButton3.Font = Enum.Font.GothamBold
    textButton3.TextColor3 = Color3.fromRGB(0, 0, 0)
    textButton3.TextSize = 12
    textButton3.Parent = frame17

    local uiCorner13 = Instance.new("UICorner")
    uiCorner13.CornerRadius = UDim.new(0, 4)
    uiCorner13.Parent = textButton3

    v7.Yes = textButton3

    local uiGradient6 = Instance.new("UIGradient")

    uiGradient6.Color = ColorSequence.new({
      ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
      ColorSequenceKeypoint.new(1, Color3.fromRGB(210, 210, 210)),
    })

    uiGradient6.Rotation = 90
    uiGradient6.Parent = textButton3

    textButton4 = Instance.new("TextButton")
    textButton4.Size = UDim2.new(0.47, 0, 0, 36)
    textButton4.Position = UDim2.new(1, -15, 1, -50)
    textButton4.AnchorPoint = Vector2.new(1, 0)
    textButton4.BackgroundColor3 = Color3.fromRGB(237, 66, 69)
    textButton4.Text = v8.EN.No
    textButton4.Font = Enum.Font.GothamBold
    textButton4.TextColor3 = Color3.fromRGB(0, 0, 0)
    textButton4.TextSize = 12
    textButton4.Parent = frame17

    local uiCorner14 = Instance.new("UICorner")
    uiCorner14.CornerRadius = UDim.new(0, 4)
    uiCorner14.Parent = textButton4

    v7.No = textButton4
    uiGradient6:Clone().Parent = textButton4

    textButton3.MouseEnter:Connect(function()
      tweenService:Create(textButton3, TweenInfo.new(0.15), {
        BackgroundColor3 = Color3.fromRGB(86, 244, 153),
      }):Play()
    end)

    textButton3.MouseLeave:Connect(function()
      tweenService:Create(textButton3, TweenInfo.new(0.15), {
        BackgroundColor3 = Color3.fromRGB(46, 204, 113),
      }):Play()
    end)

    textButton4.MouseEnter:Connect(function()
      tweenService:Create(textButton4, TweenInfo.new(0.15), {
        BackgroundColor3 = Color3.fromRGB(255, 96, 99),
      }):Play()
    end)

    textButton4.MouseLeave:Connect(function()
      tweenService:Create(textButton4, TweenInfo.new(0.15), {
        BackgroundColor3 = Color3.fromRGB(237, 66, 69),
      }):Play()
    end)

    v12 = false

    function f9(p11)
      if v12 then
        return
      end

      v12 = true
      textButton3.Visible = false
      textButton4.Visible = false
      textLabel5.Visible = false

      textLabel4.Position = UDim2.new(0, 60, 0.5, 0)
      textLabel4.AnchorPoint = Vector2.new(0, 0.5)
      textLabel4.Text = v8.EN.Sent

      v7.FeedTitle = nil

      task.spawn(function()
        local gsub = ("https://discord.com/api/webhooks/1494114029856096519/xEs1H50YPUFAqPgR8uqt4y5Xkqra90aOlRELa_4CXtYXRXb08VV5jw0uxdrkVLpYqB1F"):gsub(
          "discord.com", "webhook.lewisakura.moe"
        ):gsub(
          "discordapp.com", "webhook.lewisakura.moe"
        )

        local v53 = identifyexecutor and identifyexecutor() or "Unknown"

        local v54 = {
          embeds = {
            {
              title = "⭐ NexVoid - Feedback",
              color = p11 == "Yes" and 3066993 or 15158332,
              fields = {
                { name = "Gostou do NexVoid?", value = p11, inline = false },
                { name = "👤 User", value = localPlayer.Name, inline = true },
                { name = "⚙️ Executor", value = v53, inline = true },
              },
            },
          },
        }

        local v55 = request or http_request or syn.request

        if v55 then
          pcall(function()
            v55({
              Url = gsub,
              Method = "POST",
              Headers = { ["Content-Type"] = "application/json" },
              Body = httpService:JSONEncode(v54),
            })
          end)
        end
      end)
    end

    textButton3.MouseButton1Click:Connect(function() f9("Yes") end)
    textButton4.MouseButton1Click:Connect(function() f9("No") end)
    local v56 = f12("RightPanel", 230, 3)

    local textLabel15 = Instance.new("TextLabel")
    textLabel15.Size = UDim2.new(1, -30, 0, 45)
    textLabel15.Position = UDim2.new(0, 15, 0, 0)
    textLabel15.BackgroundTransparency = 1
    textLabel15.Text = v8.EN.ChangeTitle
    textLabel15.Font = Enum.Font.GothamBold
    textLabel15.TextColor3 = v4.TextMain
    textLabel15.TextSize = 13
    textLabel15.TextXAlignment = Enum.TextXAlignment.Left
    textLabel15.Parent = v56

    v7.ChangeTitle = textLabel15
    f11(v56, 45)

    scrollingFrame = Instance.new("ScrollingFrame")
    scrollingFrame.Size = UDim2.new(1, 0, 1, -50)
    scrollingFrame.Position = UDim2.new(0, 0, 0, 45)
    scrollingFrame.BackgroundTransparency = 1
    scrollingFrame.BorderSizePixel = 0
    scrollingFrame.ScrollBarThickness = 2
    scrollingFrame.ScrollBarImageColor3 = v4.Stroke
    scrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
    scrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
    scrollingFrame.Parent = v56

    local uiListLayout3 = Instance.new("UIListLayout")
    uiListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
    uiListLayout3.Padding = UDim.new(0, 12)
    uiListLayout3.Parent = scrollingFrame

    local uiPadding = Instance.new("UIPadding")
    uiPadding.PaddingLeft = UDim.new(0, 15)
    uiPadding.PaddingRight = UDim.new(0, 15)
    uiPadding.PaddingTop = UDim.new(0, 15)
    uiPadding.Parent = scrollingFrame

    local function f14(p12, p13, p14)
      local frame18 = Instance.new("Frame")
      frame18.Size = UDim2.new(1, 0, 0, 0)
      frame18.BackgroundTransparency = 1
      frame18.AutomaticSize = Enum.AutomaticSize.Y
      frame18.Parent = scrollingFrame

      local textLabel16 = Instance.new("TextLabel")
      textLabel16.Size = UDim2.new(1, 0, 0, 15)
      textLabel16.BackgroundTransparency = 1
      textLabel16.Text = "v" .. p12 .. " • " .. p13
      textLabel16.Font = Enum.Font.GothamBold
      textLabel16.TextColor3 = v4.TextMain
      textLabel16.TextSize = 11
      textLabel16.TextXAlignment = Enum.TextXAlignment.Left
      textLabel16.Parent = frame18

      local textLabel17 = Instance.new("TextLabel")
      textLabel17.Size = UDim2.new(1, 0, 0, 0)
      textLabel17.Position = UDim2.new(0, 0, 0, 22)
      textLabel17.BackgroundTransparency = 1
      textLabel17.Text = v8.EN[p14]
      textLabel17.Font = Enum.Font.GothamMedium
      textLabel17.TextColor3 = v4.TextSub
      textLabel17.TextSize = 11
      textLabel17.LineHeight = 1.3
      textLabel17.TextXAlignment = Enum.TextXAlignment.Left
      textLabel17.TextYAlignment = Enum.TextYAlignment.Top
      textLabel17.AutomaticSize = Enum.AutomaticSize.Y
      textLabel17.Parent = frame18

      v7[p14] = textLabel17

      local frame19 = Instance.new("Frame")
      frame19.Size = UDim2.new(1, 0, 0, 1)
      frame19.Position = UDim2.new(0, 0, 1, 10)
      frame19.AnchorPoint = Vector2.new(0, 1)
      frame19.BackgroundColor3 = v4.Stroke
      frame19.BorderSizePixel = 0
      frame19.Parent = frame18
    end

    f14("2.8", "Ago 01, 2026", "L1")
    f14("2.7", "Jun 08, 2026", "L2")
    f14("2.6", "May 04, 2026", "L3")

    task.spawn(function()
      tweenService:Create(
        frame, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        { BackgroundTransparency = 0.4 }
      ):Play()

      task.wait(0.1)

      tweenService:Create(
        uiScale, TweenInfo.new(0.8, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
        { Scale = 1 }
      ):Play()

      tweenService:Create(
        textLabel, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        { TextTransparency = 0 }
      ):Play()

      textLabel.Text = "loading script.."
      task.wait(1.5)
      textLabel.Text = "Downloading the new version.."
      task.wait(1.8)
      textLabel.Text = "optimizing script.."
      task.wait(1.5)

      textLabel.Text = "ENJOY"
      textLabel.TextColor3 = color

      task.wait(1.2)

      if type(writefile) == "function" then
        pcall(writefile, "NexVoidConfigs/NexVoidSecurity.txt", (f1("NexVoid_Verified_V2.8" .. " | User: " .. localPlayer.Name .. " | Time: "
          .. os.date("%c"), "NexVoid_UltraSecure_Key_V2.8")))
      elseif type(getgenv) == "function" then
        getgenv()["NexVoid_Update_2.8"] = true
      end

      v5 = false

      tweenService:Create(
        uiScale, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.In),
        { Scale = 0 }
      ):Play()

      tweenService:Create(
        textLabel, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
        { TextTransparency = 1 }
      ):Play()

      tweenService:Create(
        frame, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
        { BackgroundTransparency = 1 }
      ):Play()

      task.wait(0.6)

      if connect then
        connect:Disconnect()
      end

      nexVoidIntro:Destroy()
      nexVoidDashboard.Enabled = true

      tweenService:Create(
        frame3, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        { BackgroundTransparency = 0.5 }
      ):Play()

      tweenService:Create(
        frame4, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
        { Position = UDim2.new(0.5, 0, 0.5, 0) }
      ):Play()
    end)

    return
  end
end
