-- This file was generated https://discord.gg/FkvN8UrXzt
-- by dark_cat_dev

local userInputService = game:GetService("UserInputService")

return function(p1)
  local library = p1.Library
  local page = p1.Page
  local lighting = p1.Lighting
  local sendNotification = p1.SendNotification
  local color = Color3.new(1, 1, 1)
  local color2 = Color3.new(0, 0, 0)
  local color3 = Color3.fromRGB(128, 128, 128)
  local touchEnabled = userInputService.TouchEnabled and not userInputService.MouseEnabled
  local v1 = false
  local v2 = "morning"

  local v3 = {
    yfbghj = lighting.Ambient,
    tgvbyd = lighting.ClockTime,
    ghuybhuyhj = lighting.GeographicLatitude,
    khnbfth = lighting.Brightness,
    hgyghkg = lighting.ColorShift_Bottom,
    yfbhjku = lighting.ColorShift_Top,
    ygyyfgvhbjytrt = lighting.EnvironmentDiffuseScale,
    sdfcddc = lighting.EnvironmentSpecularScale,
    hgnujuu7thgr = lighting.GlobalShadows,
    hyhnngtf = lighting.OutdoorAmbient,
    hdfr7thgr = lighting.ExposureCompensation,
    fhnchvhfjsd = 0,
    ugtbbjhygt = 0,
    tfbghuugbnjhg = 0,
    fvrtccvghghj = Color3.fromRGB(255, 255, 255),
    jnfdhbnfcvh = 0.4,
    fvtyghj = 24,
    ygbhnj = 0.95,
    njnfg = 0,
    jdfkd = 0.1,
    fvgsdfg = 50,
    sdkvkflv = 10,
    hbjhd = 0.75,
    gyhgtg = 0,
    ygbhggv = 0,
    jghbjhgyfd = Color3.fromRGB(255, 255, 255),
    shdbsnjfc = 0,
    skdjfkdm = 0,
    sjdjncdjf = Color3.fromRGB(199, 199, 199),
    efjdjfk = Color3.fromRGB(106, 112, 125),
    sejfd = 0,
    jddfjsd = 0,
  }

  local v4 = {
    ClockTime = lighting.ClockTime,
    Ambient = lighting.Ambient,
    Brightness = lighting.Brightness,
    ColorShift_Bottom = lighting.ColorShift_Bottom,
    ColorShift_Top = lighting.ColorShift_Top,
    EnvDiffuse = lighting.EnvironmentDiffuseScale,
    EnvSpecular = lighting.EnvironmentSpecularScale,
    Shadows = lighting.GlobalShadows,
    Outdoor = lighting.OutdoorAmbient,
    Exposure = lighting.ExposureCompensation,
    Lat = lighting.GeographicLatitude,
  }

  local v5 = {
    dof = false,
    cor = true,
    sray = false,
    bl = true,
    blr = false,
  }

  local v6 = {
    morning = {
      yfbghj = Color3.fromRGB(138, 138, 138),
      tgvbyd = 6.5,
      ghuybhuyhj = 41.7,
      khnbfth = 2,
      hgyghkg = Color3.fromRGB(0, 0, 0),
      yfbhjku = Color3.fromRGB(0, 0, 0),
      ygyyfgvhbjytrt = 0.25,
      sdfcddc = 0.25,
      hgnujuu7thgr = true,
      hyhnngtf = Color3.fromRGB(138, 138, 138),
      hdfr7thgr = 0.2,
      fhnchvhfjsd = 0.02,
      ugtbbjhygt = 0.1,
      tfbghuugbnjhg = -0.2,
      fvrtccvghghj = Color3.fromRGB(255, 255, 255),
      jnfdhbnfcvh = 0.8,
      fvtyghj = 24,
      ygbhnj = 0.8,
      njnfg = 0,
      jdfkd = 0.1,
      fvgsdfg = 50,
      sdkvkflv = 15,
      hbjhd = 0.75,
      gyhgtg = 0.4,
      ygbhggv = 0.3,
      jghbjhgyfd = Color3.fromRGB(255, 248, 231),
      shdbsnjfc = 0.31,
      skdjfkdm = 0.25,
      sjdjncdjf = Color3.fromRGB(199, 199, 199),
      efjdjfk = Color3.fromRGB(106, 112, 125),
      sejfd = 0.1,
      jddfjsd = 0,
    },
    midday = {
      yfbghj = Color3.fromRGB(138, 138, 138),
      tgvbyd = 14,
      ghuybhuyhj = 41.7,
      khnbfth = 2,
      hgyghkg = Color3.fromRGB(0, 0, 0),
      yfbhjku = Color3.fromRGB(0, 0, 0),
      ygyyfgvhbjytrt = 0.25,
      sdfcddc = 0.25,
      hgnujuu7thgr = true,
      hyhnngtf = Color3.fromRGB(138, 138, 138),
      hdfr7thgr = 0,
      fhnchvhfjsd = 0,
      ugtbbjhygt = 0.1,
      tfbghuugbnjhg = 0,
      fvrtccvghghj = Color3.fromRGB(255, 255, 255),
      jnfdhbnfcvh = 1,
      fvtyghj = 24,
      ygbhnj = 0.95,
      njnfg = 0,
      jdfkd = 0.1,
      fvgsdfg = 50,
      sdkvkflv = 10,
      hbjhd = 0.75,
      gyhgtg = 0.5,
      ygbhggv = 0.4,
      jghbjhgyfd = Color3.fromRGB(255, 255, 255),
      shdbsnjfc = 0.364,
      skdjfkdm = 0.25,
      sjdjncdjf = Color3.fromRGB(199, 199, 199),
      efjdjfk = Color3.fromRGB(106, 112, 125),
      sejfd = 0,
      jddfjsd = 0,
    },
    afternoon = {
      yfbghj = Color3.fromRGB(138, 138, 138),
      tgvbyd = 15.5,
      ghuybhuyhj = 41.7,
      khnbfth = 2,
      hgyghkg = Color3.fromRGB(0, 0, 0),
      yfbhjku = Color3.fromRGB(0, 0, 0),
      ygyyfgvhbjytrt = 0.25,
      sdfcddc = 0.25,
      hgnujuu7thgr = true,
      hyhnngtf = Color3.fromRGB(138, 138, 138),
      hdfr7thgr = 0.1,
      fhnchvhfjsd = 0.01,
      ugtbbjhygt = 0.15,
      tfbghuugbnjhg = -0.1,
      fvrtccvghghj = Color3.fromRGB(255, 252, 245),
      jnfdhbnfcvh = 0.9,
      fvtyghj = 24,
      ygbhnj = 0.85,
      njnfg = 0,
      jdfkd = 0.15,
      fvgsdfg = 50,
      sdkvkflv = 12,
      hbjhd = 0.75,
      gyhgtg = 0.45,
      ygbhggv = 0.35,
      jghbjhgyfd = Color3.fromRGB(255, 248, 231),
      shdbsnjfc = 0.32,
      skdjfkdm = 0.25,
      sjdjncdjf = Color3.fromRGB(199, 199, 199),
      efjdjfk = Color3.fromRGB(106, 112, 125),
      sejfd = 0.05,
      jddfjsd = 0,
    },
    evening = {
      yfbghj = Color3.fromRGB(150, 112, 90),
      tgvbyd = 17.5,
      ghuybhuyhj = 41.7,
      khnbfth = 2,
      hgyghkg = Color3.fromRGB(0, 0, 0),
      yfbhjku = Color3.fromRGB(255, 176, 131),
      ygyyfgvhbjytrt = 0.25,
      sdfcddc = 0.25,
      hgnujuu7thgr = true,
      hyhnngtf = Color3.fromRGB(150, 112, 90),
      hdfr7thgr = 0.25,
      fhnchvhfjsd = 0.05,
      ugtbbjhygt = 0.2,
      tfbghuugbnjhg = -0.3,
      fvrtccvghghj = Color3.fromRGB(255, 231, 207),
      jnfdhbnfcvh = 1.2,
      fvtyghj = 32,
      ygbhnj = 0.7,
      njnfg = 0,
      jdfkd = 0.2,
      fvgsdfg = 50,
      sdkvkflv = 15,
      hbjhd = 0.8,
      gyhgtg = 0.6,
      ygbhggv = 0.4,
      jghbjhgyfd = Color3.fromRGB(255, 207, 165),
      shdbsnjfc = 0.42,
      skdjfkdm = 0.3,
      sjdjncdjf = Color3.fromRGB(225, 180, 150),
      efjdjfk = Color3.fromRGB(255, 176, 131),
      sejfd = 0.3,
      jddfjsd = 0.1,
    },
    night = {
      yfbghj = Color3.fromRGB(85, 85, 127),
      tgvbyd = 0,
      ghuybhuyhj = 41.7,
      khnbfth = 1,
      hgyghkg = Color3.fromRGB(0, 0, 0),
      yfbhjku = Color3.fromRGB(0, 0, 0),
      ygyyfgvhbjytrt = 0.15,
      sdfcddc = 0.15,
      hgnujuu7thgr = true,
      hyhnngtf = Color3.fromRGB(85, 85, 127),
      hdfr7thgr = -0.2,
      fhnchvhfjsd = -0.1,
      ugtbbjhygt = 0.05,
      tfbghuugbnjhg = -0.5,
      fvrtccvghghj = Color3.fromRGB(200, 210, 255),
      jnfdhbnfcvh = 0.4,
      fvtyghj = 24,
      ygbhnj = 1,
      njnfg = 0,
      jdfkd = 0.1,
      fvgsdfg = 50,
      sdkvkflv = 10,
      hbjhd = 0.75,
      gyhgtg = 0.3,
      ygbhggv = 0.2,
      jghbjhgyfd = Color3.fromRGB(170, 180, 210),
      shdbsnjfc = 0.25,
      skdjfkdm = 0.2,
      sjdjncdjf = Color3.fromRGB(140, 150, 180),
      efjdjfk = Color3.fromRGB(85, 85, 127),
      sejfd = 0,
      jddfjsd = 0.2,
    },
    midnight = {
      yfbghj = Color3.fromRGB(60, 60, 90),
      tgvbyd = 0,
      ghuybhuyhj = 41.7,
      khnbfth = 0.5,
      hgyghkg = Color3.fromRGB(0, 0, 0),
      yfbhjku = Color3.fromRGB(0, 0, 0),
      ygyyfgvhbjytrt = 0.1,
      sdfcddc = 0.1,
      hgnujuu7thgr = true,
      hyhnngtf = Color3.fromRGB(60, 60, 90),
      hdfr7thgr = -0.3,
      fhnchvhfjsd = -0.15,
      ugtbbjhygt = 0,
      tfbghuugbnjhg = -0.6,
      fvrtccvghghj = Color3.fromRGB(180, 190, 230),
      jnfdhbnfcvh = 0.3,
      fvtyghj = 24,
      ygbhnj = 1,
      njnfg = 0,
      jdfkd = 0.05,
      fvgsdfg = 50,
      sdkvkflv = 8,
      hbjhd = 0.7,
      gyhgtg = 0.2,
      ygbhggv = 0.15,
      jghbjhgyfd = Color3.fromRGB(150, 160, 190),
      shdbsnjfc = 0.2,
      skdjfkdm = 0.15,
      sjdjncdjf = Color3.fromRGB(120, 130, 160),
      efjdjfk = Color3.fromRGB(60, 60, 90),
      sejfd = 0,
      jddfjsd = 0.3,
    },
  }

  local colorCorrectionEffect, bloomEffect, blurEffect, depthOfFieldEffect, clouds, atmosphere

  local function f1()
    if not colorCorrectionEffect or not colorCorrectionEffect.Parent then
      colorCorrectionEffect = lighting:FindFirstChildOfClass("ColorCorrectionEffect")
        or Instance.new("ColorCorrectionEffect", lighting)
    end

    if not bloomEffect or not bloomEffect.Parent then
      bloomEffect = lighting:FindFirstChildOfClass("BloomEffect")
        or Instance.new("BloomEffect", lighting)
    end

    if not blurEffect or not blurEffect.Parent then
      blurEffect = lighting:FindFirstChildOfClass("BlurEffect")
        or Instance.new("BlurEffect", lighting)
    end

    if not depthOfFieldEffect or not depthOfFieldEffect.Parent then
      depthOfFieldEffect = lighting:FindFirstChildOfClass("DepthOfFieldEffect")
        or Instance.new("DepthOfFieldEffect", lighting)
    end

    if not clouds or not clouds.Parent then
      clouds = lighting:FindFirstChildOfClass("Clouds") or Instance.new("Clouds", lighting)
    end

    if not atmosphere or not atmosphere.Parent then
      atmosphere = lighting:FindFirstChildOfClass("Atmosphere")
        or Instance.new("Atmosphere", lighting)
    end
  end

  local function f2()
    if not v1 then
      return
    else
      f1()
      local yfbghj = v3.yfbghj

      if lighting.Ambient ~= yfbghj then
        lighting.Ambient = yfbghj
      end

      local tgvbyd = v3.tgvbyd

      if lighting.ClockTime ~= tgvbyd then
        lighting.ClockTime = tgvbyd
      end

      local ghuybhuyhj = v3.ghuybhuyhj

      if lighting.GeographicLatitude ~= ghuybhuyhj then
        lighting.GeographicLatitude = ghuybhuyhj
      end

      local khnbfth = v3.khnbfth

      if lighting.Brightness ~= khnbfth then
        lighting.Brightness = khnbfth
      end

      local hgyghkg = v3.hgyghkg

      if lighting.ColorShift_Bottom ~= hgyghkg then
        lighting.ColorShift_Bottom = hgyghkg
      end

      local yfbhjku = v3.yfbhjku

      if lighting.ColorShift_Top ~= yfbhjku then
        lighting.ColorShift_Top = yfbhjku
      end

      local ygyyfgvhbjytrt = v3.ygyyfgvhbjytrt

      if lighting.EnvironmentDiffuseScale ~= ygyyfgvhbjytrt then
        lighting.EnvironmentDiffuseScale = ygyyfgvhbjytrt
      end

      local sdfcddc = v3.sdfcddc

      if lighting.EnvironmentSpecularScale ~= sdfcddc then
        lighting.EnvironmentSpecularScale = sdfcddc
      end

      local hgnujuu7thgr = v3.hgnujuu7thgr

      if lighting.GlobalShadows ~= hgnujuu7thgr then
        lighting.GlobalShadows = hgnujuu7thgr
      end

      local hyhnngtf = v3.hyhnngtf

      if lighting.OutdoorAmbient ~= hyhnngtf then
        lighting.OutdoorAmbient = hyhnngtf
      end

      local hdfr7thgr = v3.hdfr7thgr

      if lighting.ExposureCompensation ~= hdfr7thgr then
        lighting.ExposureCompensation = hdfr7thgr
      end

      if lighting.FogEnd ~= 999999 then
        lighting.FogEnd = 999999
      end

      local fhnchvhfjsd = v3.fhnchvhfjsd

      if colorCorrectionEffect.Brightness ~= fhnchvhfjsd then
        colorCorrectionEffect.Brightness = fhnchvhfjsd
      end

      local ugtbbjhygt = v3.ugtbbjhygt

      if colorCorrectionEffect.Contrast ~= ugtbbjhygt then
        colorCorrectionEffect.Contrast = ugtbbjhygt
      end

      local tfbghuugbnjhg = v3.tfbghuugbnjhg

      if colorCorrectionEffect.Saturation ~= tfbghuugbnjhg then
        colorCorrectionEffect.Saturation = tfbghuugbnjhg
      end

      local fvrtccvghghj = v3.fvrtccvghghj

      if colorCorrectionEffect.TintColor ~= fvrtccvghghj then
        colorCorrectionEffect.TintColor = fvrtccvghghj
      end

      local cor = v5.cor

      if colorCorrectionEffect.Enabled ~= cor then
        colorCorrectionEffect.Enabled = cor
      end

      local jnfdhbnfcvh = v3.jnfdhbnfcvh

      if bloomEffect.Intensity ~= jnfdhbnfcvh then
        bloomEffect.Intensity = jnfdhbnfcvh
      end

      local fvtyghj = v3.fvtyghj

      if bloomEffect.Size ~= fvtyghj then
        bloomEffect.Size = fvtyghj
      end

      local ygbhnj = v3.ygbhnj

      if bloomEffect.Threshold ~= ygbhnj then
        bloomEffect.Threshold = ygbhnj
      end

      local bl = v5.bl

      if bloomEffect.Enabled ~= bl then
        bloomEffect.Enabled = bl
      end

      local njnfg = v3.njnfg

      if blurEffect.Size ~= njnfg then
        blurEffect.Size = njnfg
      end

      local blr = v5.blr

      if blurEffect.Enabled ~= blr then
        blurEffect.Enabled = blr
      end

      local jdfkd = v3.jdfkd

      if depthOfFieldEffect.FarIntensity ~= jdfkd then
        depthOfFieldEffect.FarIntensity = jdfkd
      end

      local fvgsdfg = v3.fvgsdfg

      if depthOfFieldEffect.FocusDistance ~= fvgsdfg then
        depthOfFieldEffect.FocusDistance = fvgsdfg
      end

      local sdkvkflv = v3.sdkvkflv

      if depthOfFieldEffect.InFocusRadius ~= sdkvkflv then
        depthOfFieldEffect.InFocusRadius = sdkvkflv
      end

      local hbjhd = v3.hbjhd

      if depthOfFieldEffect.NearIntensity ~= hbjhd then
        depthOfFieldEffect.NearIntensity = hbjhd
      end

      local dof = v5.dof

      if depthOfFieldEffect.Enabled ~= dof then
        depthOfFieldEffect.Enabled = dof
      end

      local gyhgtg = v3.gyhgtg

      if clouds.Cover ~= gyhgtg then
        clouds.Cover = gyhgtg
      end

      local ygbhggv = v3.ygbhggv

      if clouds.Density ~= ygbhggv then
        clouds.Density = ygbhggv
      end

      local jghbjhgyfd = v3.jghbjhgyfd

      if clouds.Color ~= jghbjhgyfd then
        clouds.Color = jghbjhgyfd
      end

      local shdbsnjfc = v3.shdbsnjfc

      if atmosphere.Density ~= shdbsnjfc then
        atmosphere.Density = shdbsnjfc
      end

      local skdjfkdm = v3.skdjfkdm

      if atmosphere.Offset ~= skdjfkdm then
        atmosphere.Offset = skdjfkdm
      end

      local sjdjncdjf = v3.sjdjncdjf

      if atmosphere.Color ~= sjdjncdjf then
        atmosphere.Color = sjdjncdjf
      end

      local efjdjfk = v3.efjdjfk

      if atmosphere.Decay ~= efjdjfk then
        atmosphere.Decay = efjdjfk
      end

      local sejfd = v3.sejfd

      if atmosphere.Glare ~= sejfd then
        atmosphere.Glare = sejfd
      end

      local jddfjsd = v3.jddfjsd

      if atmosphere.Haze ~= jddfjsd then
        atmosphere.Haze = jddfjsd
      end

      return
    end
  end

  local function f3(p2)
    local v7 = v6[p2]

    if v7 then
      for key, value in pairs(v7) do
        v3[key] = value
      end
    end
  end

  library:CreateSection(page, "Shaders", "Right")

  library:CreateToggle(page, "Enable Shaders", false, function(p3)
    v1 = p3

    if p3 then
      f3(v2)

      task.spawn(function()
        while v1 do
          f2()
          task.wait(0.1)
        end
      end)
    else
      if lighting.ClockTime ~= v4.ClockTime then
        lighting.ClockTime = v4.ClockTime
      end

      if lighting.Ambient ~= v4.Ambient then
        lighting.Ambient = v4.Ambient
      end

      if lighting.Brightness ~= v4.Brightness then
        lighting.Brightness = v4.Brightness
      end

      if lighting.ColorShift_Bottom ~= v4.ColorShift_Bottom then
        lighting.ColorShift_Bottom = v4.ColorShift_Bottom
      end

      if lighting.ColorShift_Top ~= v4.ColorShift_Top then
        lighting.ColorShift_Top = v4.ColorShift_Top
      end

      if lighting.EnvironmentDiffuseScale ~= v4.EnvDiffuse then
        lighting.EnvironmentDiffuseScale = v4.EnvDiffuse
      end

      if lighting.EnvironmentSpecularScale ~= v4.EnvSpecular then
        lighting.EnvironmentSpecularScale = v4.EnvSpecular
      end

      if lighting.GlobalShadows ~= v4.Shadows then
        lighting.GlobalShadows = v4.Shadows
      end

      if lighting.OutdoorAmbient ~= v4.Outdoor then
        lighting.OutdoorAmbient = v4.Outdoor
      end

      if lighting.ExposureCompensation ~= v4.Exposure then
        lighting.ExposureCompensation = v4.Exposure
      end

      if lighting.GeographicLatitude ~= v4.Lat then
        lighting.GeographicLatitude = v4.Lat
      end

      f1()

      if colorCorrectionEffect.Enabled ~= false then
        colorCorrectionEffect.Enabled = false
      end

      if bloomEffect.Enabled ~= false then
        bloomEffect.Enabled = false
      end

      if blurEffect.Enabled ~= false then
        blurEffect.Enabled = false
      end

      if depthOfFieldEffect.Enabled ~= false then
        depthOfFieldEffect.Enabled = false
      end
    end
  end)

  library:CreateDropdown(page, "Select Shader", { "morning", "midday", "afternoon", "evening", "night", "midnight" }, "morning", function(p4)
    v2 = p4

    if v1 then
      f3(p4)
    end
  end)

  library:CreateButton(page, "Reset Shaders to Default", function()
    v3.yfbghj = v4.Ambient
    v3.tgvbyd = v4.ClockTime
    v3.ghuybhuyhj = v4.Lat
    v3.khnbfth = v4.Brightness
    v3.hgyghkg = v4.ColorShift_Bottom
    v3.yfbhjku = v4.ColorShift_Top
    v3.ygyyfgvhbjytrt = v4.EnvDiffuse
    v3.sdfcddc = v4.EnvSpecular
    v3.hgnujuu7thgr = v4.Shadows
    v3.hyhnngtf = v4.Outdoor
    v3.hdfr7thgr = v4.Exposure

    sendNotification("Shaders reset to original values", 2)
  end)

  library:CreateSection(page, "Color Calibrator", "Right")

  local v8 = {
    enabled = false,
    fullbright = false,
    contrast = 0,
    brightness = 0,
    saturation = 0,
    hue = 0,
    opacity = 1,
  }

  local ambient = lighting.Ambient
  local outdoorAmbient = lighting.OutdoorAmbient
  local colorShiftBottom = lighting.ColorShift_Bottom
  local colorShiftTop = lighting.ColorShift_Top
  local globalShadows = lighting.GlobalShadows
  local fogEnd = lighting.FogEnd
  local brightness = lighting.Brightness

  local function f4(p5, fn)
    lighting:GetPropertyChangedSignal(p5):Connect(function()
      if not v8.fullbright then
        fn(lighting[p5])
      end
    end)
  end

  f4("Ambient", function(p6) ambient = p6 end)
  f4("OutdoorAmbient", function(p7) outdoorAmbient = p7 end)
  f4("ColorShift_Bottom", function(p8) colorShiftBottom = p8 end)
  f4("ColorShift_Top", function(p9) colorShiftTop = p9 end)
  f4("GlobalShadows", function(p10) globalShadows = p10 end)
  f4("FogEnd", function(p11) fogEnd = p11 end)
  f4("Brightness", function(p12) brightness = p12 end)

  local v9

  local function f5()
    if v9 and v9.Parent == lighting then
      return v9
    end

    local nexVoidColorCalibrator = lighting:FindFirstChild("NexVoid_ColorCalibrator")

    if not nexVoidColorCalibrator then
      pcall(function()
        nexVoidColorCalibrator = Instance.new("ColorCorrectionEffect")
        nexVoidColorCalibrator.Name = "NexVoid_ColorCalibrator"
        nexVoidColorCalibrator.Parent = lighting
      end)
    end

    v9 = nexVoidColorCalibrator
    return nexVoidColorCalibrator
  end

  local function f6()
    local v10 = f5()

    if not v10 then
      return
    else
      local enabled = v8.enabled

      if v10.Enabled ~= enabled then
        v10.Enabled = enabled
      end

      if not enabled then
        return
      else
        local v11 = math.clamp(v8.opacity, 0, 1)
        local v12 = v8.brightness * v11
        local v13 = v8.contrast * v11
        local v14 = v8.saturation * v11

        if v10.Brightness ~= v12 then
          v10.Brightness = v12
        end

        if v10.Contrast ~= v13 then
          v10.Contrast = v13
        end

        if v10.Saturation ~= v14 then
          v10.Saturation = v14
        end

        local v15 = math.abs(v8.hue)
        local v16 = math.clamp(v15 * 0.0027777777777778, 0, 1)
        local color4 = Color3.fromHSV((v8.hue % 360 + 360) % 360 / 360, v16, 1)

        local color5 = Color3.new(
          1 + (color4.R - 1) * v11, 1 + (color4.G - 1) * v11, 1 + (color4.B - 1) * v11
        )

        if v10.TintColor ~= color5 then
          v10.TintColor = color5
        end

        return
      end
    end
  end

  library:CreateToggle(page, "Enable Calibrator", false, function(enabled2)
    v8.enabled = enabled2
    f6()
  end)

  local slider = library:CreateSlider(page, "Contrast", -100, 100, 0, function(p13)
    v8.contrast = p13 / 100
    f6()
  end)

  local slider2 = library:CreateSlider(page, "Brightness", -100, 100, 0, function(p14)
    v8.brightness = p14 / 100
    f6()
  end)

  local slider3 = library:CreateSlider(page, "Saturation", -100, 300, 0, function(p15)
    v8.saturation = p15 / 100
    f6()
  end)

  local slider4 = library:CreateSlider(page, "Hue Filter", -180, 180, 0, function(hue)
    v8.hue = hue
    f6()
  end)

  local slider5 = library:CreateSlider(page, "Filter Opacity", 0, 100, 100, function(p16)
    v8.opacity = p16 / 100
    f6()
  end)

  library:CreateButton(page, "Reset Calibrator", function()
    if slider and slider.Set then
      slider.Set(0)
    end

    if slider2 and slider2.Set then
      slider2.Set(0)
    end

    if slider3 and slider3.Set then
      slider3.Set(0)
    end

    if slider4 and slider4.Set then
      slider4.Set(0)
    end

    if slider5 and slider5.Set then
      slider5.Set(100)
    end

    sendNotification("Color Calibrator Reset!", 2)
  end)

  library:CreateSection(page, "Fog Settings", "Left")

  local v17 = false
  local v18 = setmetatable({}, { __mode = "k" })
  local v19 = setmetatable({}, { __mode = "k" })

  local function f7(p17)
    if not v17 then
      return
    end

    if not v18[p17] then
      v18[p17] = {
        Color = p17.Color,
        Glare = p17.Glare,
        Haze = p17.Haze,
        Decay = p17.Decay,
        Density = p17.Density,
        Offset = p17.Offset,
      }
    end

    if p17.Color ~= color2 then
      p17.Color = color2
    end

    if p17.Glare ~= 0 then
      p17.Glare = 0
    end

    if p17.Haze ~= 10 then
      p17.Haze = 10
    end

    if p17.Decay ~= color2 then
      p17.Decay = color2
    end

    if p17.Density ~= 0 then
      p17.Density = 0
    end

    if p17.Offset ~= 0 then
      p17.Offset = 0
    end

    if not p17:FindFirstChild("NoFogLock") then
      local noFogLock = Instance.new("Folder")
      noFogLock.Name = "NoFogLock"
      noFogLock.Parent = p17

      p17:GetPropertyChangedSignal("Density"):Connect(function()
        if v17 and p17.Density ~= 0 then
          p17.Density = 0
        end
      end)
    end
  end

  local function f8(p18)
    if not v17 then
      return
    end

    if not v19[p18] then
      v19[p18] = { MoonAngularSize = p18.MoonAngularSize, StarCount = p18.StarCount }
    end

    if p18.MoonAngularSize ~= 10 then
      p18.MoonAngularSize = 10
    end

    if p18.StarCount ~= 0 then
      p18.StarCount = 0
    end
  end

  local connect

  library:CreateToggle(page, "No fog", false, function(p19)
    v17 = p19

    if p19 then
      local atmosphere2 = lighting:FindFirstChildOfClass("Atmosphere")

      if atmosphere2 then
        f7(atmosphere2)
      end

      local sky = lighting:FindFirstChildOfClass("Sky")

      if sky then
        f8(sky)
      end

      connect = lighting.ChildAdded:Connect(function(child)
        task.defer(function()
          if child:IsA("Atmosphere") then
            f7(child)
          elseif child:IsA("Sky") then
            f8(child)
          end
        end)
      end)
    else
      if connect then
        connect:Disconnect()
        connect = nil
      end

      for key2, value2 in pairs(v18) do
        if key2 and key2.Parent then
          key2.Color = value2.Color
          key2.Glare = value2.Glare
          key2.Haze = value2.Haze
          key2.Decay = value2.Decay
          key2.Density = value2.Density
          key2.Offset = value2.Offset
        end
      end

      for key3, value3 in pairs(v19) do
        if key3 and key3.Parent then
          key3.MoonAngularSize = value3.MoonAngularSize
          key3.StarCount = value3.StarCount
        end
      end

      table.clear(v18)
      table.clear(v19)
    end
  end)

  local v20 = false
  local v21 = { enabled = false, color = color3, power = 50 }
  local v22

  library:CreateToggle(page, "Black Fog", false, function(p20)
    v20 = p20

    if p20 then
      local atmosphere3 = lighting:FindFirstChildOfClass("Atmosphere")

      if atmosphere3 then
        v22 = {
          Color = atmosphere3.Color,
          Glare = atmosphere3.Glare,
          Haze = atmosphere3.Haze,
          Decay = atmosphere3.Decay,
          Density = atmosphere3.Density,
          Offset = atmosphere3.Offset,
        }
      else
        v22 = "None"
      end

      task.spawn(function()
        while v20 do
          if not v21.enabled then
            local atmosphere4 = lighting:FindFirstChildOfClass("Atmosphere")

            if not atmosphere4 then
              atmosphere4 = Instance.new("Atmosphere")
              atmosphere4.Parent = lighting
            end

            if atmosphere4.Color ~= color2 then
              atmosphere4.Color = color2
            end

            if atmosphere4.Glare ~= 0 then
              atmosphere4.Glare = 0
            end

            if atmosphere4.Haze ~= 2.46 then
              atmosphere4.Haze = 2.46
            end

            if atmosphere4.Decay ~= color2 then
              atmosphere4.Decay = color2
            end

            if atmosphere4.Density ~= 0.75 then
              atmosphere4.Density = 0.75
            end

            if atmosphere4.Offset ~= 0 then
              atmosphere4.Offset = 0
            end
          end

          task.wait(2)
        end
      end)
    else
      local atmosphere5 = lighting:FindFirstChildOfClass("Atmosphere")

      if v22 == "None" then
        if atmosphere5 then
          atmosphere5:Destroy()
        end
      elseif v22 and type(v22) == "table" then
        if atmosphere5 then
          atmosphere5.Color = v22.Color
          atmosphere5.Glare = v22.Glare
          atmosphere5.Haze = v22.Haze
          atmosphere5.Decay = v22.Decay
          atmosphere5.Density = v22.Density
          atmosphere5.Offset = v22.Offset
        end
      end
    end
  end)

  local exposureCompensation = lighting.ExposureCompensation
  local v23 = 0
  local connect2

  library:CreateSlider(page, "Flashlight Intensity", 0, 500, 0, function(p21)
    v23 = p21 / 100

    if connect2 then
      connect2:Disconnect()
      connect2 = nil
    end

    if p21 > 0 then
      if lighting.ExposureCompensation ~= v23 then
        pcall(function() lighting.ExposureCompensation = v23 end)
      end

      connect2 = lighting:GetPropertyChangedSignal("ExposureCompensation"):Connect(function()
        if lighting.ExposureCompensation ~= v23 then
          pcall(function() lighting.ExposureCompensation = v23 end)
        end
      end)
    else
      pcall(function() lighting.ExposureCompensation = exposureCompensation end)
    end
  end)

  local v24 = {}

  local v25 = {
    "Ambient", "OutdoorAmbient", "ColorShift_Bottom", "ColorShift_Top", "GlobalShadows",
    "FogEnd", "Brightness",
  }

  local function f9()
    if lighting.Ambient ~= color then
      lighting.Ambient = color
    end

    if lighting.OutdoorAmbient ~= color then
      lighting.OutdoorAmbient = color
    end

    if lighting.ColorShift_Bottom ~= color then
      lighting.ColorShift_Bottom = color
    end

    if lighting.ColorShift_Top ~= color then
      lighting.ColorShift_Top = color
    end

    if lighting.GlobalShadows ~= false then
      lighting.GlobalShadows = false
    end

    if lighting.FogEnd ~= 100000 then
      lighting.FogEnd = 100000
    end

    if lighting.Brightness ~= 3 then
      lighting.Brightness = 3
    end
  end

  library:CreateToggle(page, "Enable FullBright", false, function(p22)
    v8.fullbright = p22

    if p22 then
      f9()

      for index, value4 in ipairs(v25) do
        local getPropertyChangedSignal = lighting:GetPropertyChangedSignal(value4)
        table.insert(v24, getPropertyChangedSignal:Connect(f9))
      end
    else
      lighting.Ambient = ambient
      lighting.OutdoorAmbient = outdoorAmbient
      lighting.ColorShift_Bottom = colorShiftBottom
      lighting.ColorShift_Top = colorShiftTop
      lighting.GlobalShadows = globalShadows
      lighting.FogEnd = fogEnd
      lighting.Brightness = brightness
    end
  end)

  library:CreateSection(page, "Another Fog", "Left")

  local v26 = false
  local v27

  library:CreateToggle(page, "Enable Custom Fog", false, function(p23)
    v21.enabled = p23
    v26 = p23

    if p23 then
      local atmosphere6 = lighting:FindFirstChildOfClass("Atmosphere")

      if atmosphere6 then
        v27 = {
          Color = atmosphere6.Color,
          Glare = atmosphere6.Glare,
          Haze = atmosphere6.Haze,
          Decay = atmosphere6.Decay,
          Density = atmosphere6.Density,
          Offset = atmosphere6.Offset,
          FogColor = lighting.FogColor,
          FogEnd = lighting.FogEnd,
        }
      else
        v27 = { FogColor = lighting.FogColor, FogEnd = lighting.FogEnd, None = true }
      end

      task.spawn(function()
        while v26 do
          pcall(function()
            local atmosphere7 = lighting:FindFirstChildOfClass("Atmosphere")

            if not atmosphere7 then
              atmosphere7 = Instance.new("Atmosphere")
              atmosphere7.Parent = lighting
            end

            local v28 = v21.power / 100
            local color6 = v21.color

            if atmosphere7.Color ~= color6 then
              atmosphere7.Color = color6
            end

            if atmosphere7.Decay ~= color6 then
              atmosphere7.Decay = color6
            end

            if atmosphere7.Glare ~= 0 then
              atmosphere7.Glare = 0
            end

            if atmosphere7.Haze ~= 2.46 then
              atmosphere7.Haze = 2.46
            end

            if atmosphere7.Density ~= v28 then
              atmosphere7.Density = v28
            end

            if atmosphere7.Offset ~= 0 then
              atmosphere7.Offset = 0
            end

            if lighting.FogColor ~= color6 then
              lighting.FogColor = color6
            end

            local v29 = math.max(100, 100000 - v21.power * 999)

            if lighting.FogEnd ~= v29 then
              lighting.FogEnd = v29
            end
          end)

          task.wait(2)
        end
      end)
    elseif v27 then
      pcall(function()
        local atmosphere8 = lighting:FindFirstChildOfClass("Atmosphere")

        if v27.None then
          if atmosphere8 then
            atmosphere8:Destroy()
          end
        elseif atmosphere8 then
          atmosphere8.Color = v27.Color
          atmosphere8.Glare = v27.Glare
          atmosphere8.Haze = v27.Haze
          atmosphere8.Decay = v27.Decay
          atmosphere8.Density = v27.Density
          atmosphere8.Offset = v27.Offset
        end

        lighting.FogColor = v27.FogColor
        lighting.FogEnd = v27.FogEnd
      end)
    end
  end)

  library:CreateColorPicker(page, "Fog Color", color3, function(color7) v21.color = color7 end)
  library:CreateSlider(page, "Fog Power", 0, 100, 50, function(power) v21.power = power end)

  task.defer(function()
    for i = 1, 20 do
      local v30 = false

      for index2, value5 in ipairs(page:GetDescendants()) do
        if value5:IsA("TextLabel") and value5.Text == "Fog Color" then
          local parent = value5.Parent

          if parent and parent:IsA("TextButton") then
            local parent2 = parent.Parent

            if parent2 and parent2:IsA("Frame") then
              parent2.Size = UDim2.new(1, 0, 0, 140)

              if touchEnabled then
                for index3, value6 in ipairs(parent2:GetChildren()) do
                  if value6:IsA("Frame") and value6 ~= parent then
                    local v31 = {}

                    for index4, value7 in ipairs(value6:GetChildren()) do
                      if value7:IsA("ImageButton") then
                        table.insert(v31, value7)
                      end
                    end

                    if #v31 >= 2 then
                      local v32 = v31[1]
                      local v33 = v31[2]

                      if v32.Position.X.Offset > v33.Position.X.Offset then
                        local v34 = v32
                        v32 = v33
                        v33 = v34
                      end

                      v32.Size = UDim2.new(0, 110, 0, 90)
                      v32.Position = UDim2.new(0, 5, 0, 10)

                      v33.Size = UDim2.new(0, 15, 0, 90)
                      v33.Position = UDim2.new(0, 122, 0, 10)
                    end
                  end
                end
              end

              if firesignal then
                pcall(firesignal, parent.MouseButton1Click)
              end

              v30 = true
              break
            end
          end
        end
      end

      if v30 then
        break
      end

      task.wait(0.1)
    end
  end)
end
