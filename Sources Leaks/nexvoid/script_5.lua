-- This file was generated https://discord.gg/FkvN8UrXzt
-- by dark_cat_dev

return function(p1)
  local v1 = p1
  local new = Instance.new
  local new2 = Color3.new
  local fromRGB = Color3.fromRGB
  local new3 = UDim2.new
  local new4 = UDim.new
  local wait = task.wait
  local spawn = task.spawn
  local defer = task.defer
  local clock = os.clock
  local insert = table.insert
  local clear = table.clear
  local v2 = pairs
  local v3 = ipairs
  local v4 = pcall
  local find = string.find
  local lower = string.lower
  local v5 = setmetatable
  local v6 = game
  local snow = Enum.Material.Snow
  local brick = Enum.Material.Brick
  local smoothPlastic = Enum.Material.SmoothPlastic
  local plastic = Enum.Material.Plastic
  local y = Enum.AutomaticSize.Y
  local normalId = Enum.NormalId
  local library = p1.Library
  local page = p1.Page
  local workspace = p1.Workspace
  local players = p1.Players
  local localPlayer = p1.LocalPlayer
  local runService = p1.RunService
  local tweenService = p1.TweenService
  local userInputService = p1.UserInputService
  local theme = p1.Theme
  local userConfigs = p1.UserConfigs
  local getParentTarget = p1.GetParentTarget
  local isMobile = p1.isMobile
  local contentConfig = p1.ContentConfig
  local updateCursorSizes = p1.UpdateCursorSizes
  local setPCCursorActive = p1.SetPCCursorActive
  local mobileCrosshair = p1.MobileCrosshair
  local pcSoftwareCursor = p1.PCSoftwareCursor
  local lighting = (v6:GetService("Lighting"))
  local materialService = (v6:GetService("MaterialService"))
  local starterGui = (v6:GetService("StarterGui"))
  local v7 = localPlayer
  local getMouse = (localPlayer:GetMouse())
  local getPlayerFromCharacter = players.GetPlayerFromCharacter

  local function f1(p2)
    local v8 = p2

    do
    end

    local v9 = (type(p2)) == "number" and p2 > 0
    local v10, v11

    if v9 then
      return "rbxassetid://" .. p2
    else
      local v12
      v12 = (type(p2)) == "string"

      local v13
      v13 = v12

      if v12 then
        do
        end

        do
        end

        v13 = p2 ~= "" and p2 ~= "0"
      end

      if v13 then
        if not (find(p2, "rbxassetid://")) then
          return "rbxassetid://" .. p2
        else
          return p2
        end
      else
        return nil
      end
    end
  end

  local function f2(p3, p4)
    local v14 = { p3 }
    local v15 = p4
    local v16 = 1
    local v17 = 1
    local v18 = clock
    local v19 = clock()

    while v16 <= v17 do
      local v20
      v20 = v14[v16]

      v14[v16] = nil
      v16 = v16 + 1

      if v20 then
        local getChildren
        getChildren = v20:GetChildren()

        for i = 1, #getChildren do
          local v21
          v21 = getChildren[i]

          v17 = v17 + 1
          v14[v17] = v21
          p4(v21)
        end
      end

      if (clock()) - v19 > 0.003 then
        wait()
        v19 = clock()
      end
    end

    return
  end

  local function f3(p5, p6, p7)
    local v22 = p5
    local v23 = p6
    local v24 = p7
    local v25 = #p5

    if v25 == 0 then
      if p7 then
        p7()
      end

      return
    else
      spawn(function()
        local v26 = clock
        local v27 = clock()
        local v28 = v25

        for j = 1, v25 do
          local v29
          v29 = p5[j]

          if v29 then
            p6(v29)
          end

          if (clock()) - v27 > 0.004 then
            wait()
            v27 = clock()
          end
        end

        if p7 then
          p7()
        end

        return
      end)

      return
    end
  end

  local function f4(p8)
    local v30 = p8

    local frame = (new("Frame"))
    frame.Size = new3(1, -2, 0, 1)
    frame.Position = new3(0, 1, 0, 0)
    frame.BackgroundColor3 = new2(0, 0, 0)
    frame.BackgroundTransparency = 0.45
    frame.Visible = true
    frame.Parent = p8

    ;(new("UICorner", frame)).CornerRadius = new4(0, 6)

    local v31 = new("UIStroke", frame)
    v31.Color = fromRGB(40, 40, 40)
    v31.Thickness = 1

    local frame2 = (new("Frame"))
    frame2.Size = new3(1, 0, 0, 1)
    frame2.BackgroundTransparency = 1
    frame2.Parent = frame

    local uiGridLayout = new("UIGridLayout")
    uiGridLayout.CellSize = new3(0, 36, 0, 36)
    uiGridLayout.CellPadding = new3(0, 8, 0, 8)
    uiGridLayout.SortOrder = Enum.SortOrder.LayoutOrder
    uiGridLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    uiGridLayout.Parent = frame2

    local uiPadding = new("UIPadding")
    uiPadding.PaddingTop = new4(0, 8)
    uiPadding.PaddingBottom = new4(0, 8)
    uiPadding.Parent = frame2

    defer(function()
      frame.AutomaticSize = y
      frame2.AutomaticSize = y

      frame.Visible = false
      frame.Visible = true

      return
    end)

    return frame2
  end

  local v32 = false

  local function f5()
    local texturesPageCrosshairPC = userConfigs.TexturesPage_Crosshair_PC
    local v33 = texturesPageCrosshairPC
    local v34, v35

    if texturesPageCrosshairPC then
      do
      end

      do
      end

      v33 = texturesPageCrosshairPC ~= "RESET" and not isMobile
    end

    v32 = v33
    return
  end

  do
  end

  local renderStepped = runService.RenderStepped

  local v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52,
    v53, v54, v55, v56, v57

  renderStepped:Connect(function()
    if v32 then
      if userInputService.MouseIconEnabled then
        userInputService.MouseIconEnabled = false
      end

      if getMouse.Icon ~= "rbxassetid://0" then
        getMouse.Icon = "rbxassetid://0"
      end
    else
      if getMouse.Icon == "rbxassetid://0" then
        getMouse.Icon = ""
        userInputService.MouseIconEnabled = true
      end
    end

    return
  end)

  local v58 = {}
  local v59 = {}
  local v60 = false
  local v61 = (v5({}, { __mode = "k" }))
  local v62 = (v5({}, { __mode = "k" }))
  local v63 = (v5({}, { __mode = "k" }))
  local v64 = false
  local v65 = false
  local v66 = false
  local v67 = false
  local v68 = { ComputerTable = true, ExitDoor = true }
  local v69 = { "Front", "Back", "Bottom", "Top", "Right", "Left" }

  local v70 = {
    normalId.Front, normalId.Back, normalId.Bottom, normalId.Top, normalId.Right, normalId.Left,
  }

  local v71 = {
    [Enum.Material.Wood] = "3258599312",
    [Enum.Material.WoodPlanks] = "8676581022",
    [Enum.Material.Brick] = "8558400252",
    [Enum.Material.Cobblestone] = "5003953441",
    [Enum.Material.Concrete] = "7341687607",
    [Enum.Material.DiamondPlate] = "6849247561",
    [Enum.Material.Fabric] = "118776397",
    [Enum.Material.Granite] = "4722586771",
    [Enum.Material.Grass] = "4722588177",
    [Enum.Material.Ice] = "3823766459",
    [Enum.Material.Marble] = "62967586",
    [Enum.Material.Metal] = "62967586",
    [Enum.Material.Sand] = "152572215",
  }

  local v72 = (v5({}, { __mode = "k" }))

  local function f6(p9)
    local parent = p9.Parent

    if not parent then
      return false
    else
      local v73
      v73 = v72[parent]

      if v73 ~= nil then
        return v73
      else
        if (getPlayerFromCharacter(players, parent)) then
          v72[parent] = true
          return true
        else
          local parent2
          parent2 = parent.Parent

          if parent2 then
            local v74
            v74 = v72[parent2]

            if v74 ~= nil then
              return v74
            else
              if (getPlayerFromCharacter(players, parent2)) then
                v72[parent2] = true
                return true
              else
                ::L2189199::
                v72[parent] = false
                return false
              end
            end
          else
            goto L2189199
          end
        end
      end
    end
  end

  local function f7(p10)
    local v75 = p10

    do
    end

    local v76 = not p10 or not p10.Parent
    local v77, v78, v79

    if v76 then
      return
    else
      local v80
      v80 = v61[p10]

      if not v80 then
        v80 = { Material = p10.Material, Color = p10.Color, CastShadow = p10.CastShadow }
        v61[p10] = v80
      end

      local material
      material = v80.Material

      local color
      color = v80.Color

      local castShadow
      castShadow = v80.CastShadow

      if v67 then
        castShadow = false
      end

      local v81
      v81 = false

      if v65 then
        do
        end

        do
        end

        if p10.Anchored and not v68[p10.Name] then
          material = snow
          color = fromRGB(255, 255, 255)
        end
      else
        if v64 then
          material = brick
          color = fromRGB(255, 255, 255)
        else
          if v66 then
            local v82
            v82 = v71[v80.Material]

            if v82 then
              material = smoothPlastic

              local v83
              v83 = v63[p10]

              v81 = true

              if not v83 then
                v83 = {}

                for k = 1, 6 do
                  local texture
                  texture = new("Texture")
                  texture.Name = "McTexture_" .. v69[k]
                  texture.ZIndex = 2147483647
                  texture.Face = v70[k]
                  texture.StudsPerTileU = 4
                  texture.StudsPerTileV = 4
                  texture.Parent = p10

                  v83[k] = texture
                end

                v63[p10] = v83
              end

              local v84
              v84 = "rbxassetid://" .. v82

              local color2
              color2 = v80.Color

              local transparency
              transparency = p10.Transparency

              for m = 1, 6 do
                local v85
                v85 = v83[m]

                do
                end

                if v85 and v85.Parent then
                  if v85.Texture ~= v84 then
                    v85.Texture = v84
                  end

                  if v85.Color3 ~= color2 then
                    v85.Color3 = color2
                  end

                  if v85.Transparency ~= transparency then
                    v85.Transparency = transparency
                  end
                end
              end
            end
          end
        end
      end

      if not v81 then
        local v86
        v86 = v63[p10]

        if v86 then
          for n = 1, 6 do
            local v87
            v87 = v86[n]

            if v87 then
              v87:Destroy()
            end
          end

          v63[p10] = nil
        end
      end

      if p10.Material ~= material then
        p10.Material = material
      end

      if p10.Color ~= color then
        p10.Color = color
      end

      if p10.CastShadow ~= castShadow then
        p10.CastShadow = castShadow
      end

      return
    end
  end

  local function f8(p11)
    local v88 = p11

    do
    end

    local v89 = not p11 or not p11.Parent

    if v89 then
      return
    else
      local v90
      v90 = v62[p11]

      if not v90 then
        v90 = { Shadows = p11.Shadows }
        v62[p11] = v90
      end

      local shadows
      shadows = v90.Shadows

      if v67 then
        shadows = false
      end

      if p11.Shadows ~= shadows then
        p11.Shadows = shadows
      end

      return
    end
  end

  local v91 = {}
  local v92 = 1
  local v93 = 0
  local v94, f9

  do
  end

  v94 = false

  function f9(p12)
    return
  end

  local function f10(p13)
    local v95 = p13
    v93 = v93 + 1
    v91[v93] = p13
    return
  end

  spawn(function()
    local v96 = clock
    local v97, v98, v99, v100, v101, v102

    while true do
      if v92 <= v93 then
        local v103
        v103 = clock()

        while v92 <= v93 do
          local v104
          v104 = v91[v92]

          v91[v92] = nil

          do
          end

          v92 = v92 + 1

          do
          end

          if v104 and v104.Parent then
            local className
            className = v104.ClassName

            local v105
            v105 = className == "Part"

            local v106
            v106 = v105

            if not v105 then
              local v107
              v107 = className == "MeshPart"

              local v108
              v108 = v107

              if not v107 then
                do
                end

                do
                end

                v108 = className == "WedgePart" or className == "CornerWedgePart"
              end

              v106 = v108
            end

            if v106 then
              if not (f6(v104)) then
                insert(v58, v104)
                f7(v104)
              end
            else
              local v109
              v109 = className == "PointLight"

              local v110
              v110 = v109

              if not v109 then
                do
                end

                do
                end

                v110 = className == "SpotLight" or className == "SurfaceLight"
              end

              if v110 then
                insert(v59, v104)
                f8(v104)
              end
            end

            if v94 then
              f9(v104)
            end
          end

          if (clock()) - v103 > 0.002 then
            break
          end
        end
      end

      wait()
    end
  end)

  local connect, connect2

  local function f11()
    local v111 = v94
    local v112 = v111
    local v113, v114, v115, v116, v117, v118

    if not v111 then
      local v119
      v119 = v64

      local v120
      v120 = v119

      if not v119 then
        local v121
        v121 = v65

        local v122
        v122 = v121

        if not v121 then
          local v123
          v123 = v66

          local v124
          v124 = v123

          if not v123 then
            do
            end

            do
            end

            v124 = v67 or removeParticlesEnabled
          end

          v122 = v124
        end

        v120 = v122
      end

      v112 = v120
    end

    if v112 then
      if not connect then
        do
        end

        connect = (workspace.DescendantAdded:Connect(f10))
      end

      if not connect2 then
        do
        end

        connect2 = (lighting.DescendantAdded:Connect(f10))
      end
    else
      if connect then
        do
        end

        connect:Disconnect()
        connect = nil
      end

      if connect2 then
        do
        end

        connect2:Disconnect()
        connect2 = nil
      end

      clear(v91)
      v92 = 1
      v93 = 0
    end

    return
  end

  local function f12(p14)
    local v125 = p14

    if v60 then
      if p14 then
        p14()
      end

      return
    else
      spawn(function()
        local function f13(p15)
          local v126 = p15
          local className2 = p15.ClassName
          local v127 = className2 == "Part"
          local v128 = v127
          local v129, v130, v131, v132

          if not v127 then
            local v133
            v133 = className2 == "MeshPart"

            local v134
            v134 = v133

            if not v133 then
              do
              end

              do
              end

              v134 = className2 == "WedgePart" or className2 == "CornerWedgePart"
            end

            v128 = v134
          end

          if v128 then
            if not (f6(p15)) then
              insert(v58, p15)
            end
          else
            local v135
            v135 = className2 == "PointLight"

            local v136
            v136 = v135

            if not v135 then
              do
              end

              do
              end

              v136 = className2 == "SpotLight" or className2 == "SurfaceLight"
            end

            if v136 then
              insert(v59, p15)
            end
          end

          return
        end

        f2(workspace, f13)
        f2(lighting, f13)

        v60 = true
        f11()

        if p14 then
          p14()
        end

        return
      end)

      return
    end
  end

  library:CreateSection(page, "Map Textures", "Left")

  library:CreateToggle(page, "White Bricks", false, function(p16)
    local v137 = p16
    v64 = p16
    f11()

    if p16 then
      f12(function()
        f3(v58, f7)
        return
      end)
    else
      f3(v58, f7)
    end

    return
  end)

  library:CreateToggle(page, "Snow Textures", false, function(p17)
    local v138 = p17
    v65 = p17
    f11()

    if p17 then
      f12(function()
        f3(v58, f7)
        return
      end)
    else
      f3(v58, f7)
    end

    return
  end)

  local v139 = false
  local v140 = v5({}, { __mode = "k" })

  local function f14(p18)
    local v141 = p18
    local model = p18:FindFirstAncestorOfClass("Model")
    local humanoid = model
    local v142, v143, v144

    if model then
      do
      end

      humanoid = (p18:FindFirstAncestorOfClass("Model")):FindFirstChildOfClass("Humanoid")
    end

    if humanoid then
      return false
    else
      local className3
      className3 = p18.ClassName

      local v145
      v145 = className3 == "Camera"

      local guiObject
      guiObject = v145

      if not v145 then
        do
        end

        do
        end

        guiObject = (p18:IsA("GuiObject")) or className3 == "Highlight"
      end

      if guiObject then
        return false
      else
        return true
      end
    end
  end

  local v146 = v140
  local v147 = f14

  local function f15(p19)
    local v148 = p19

    do
    end

    local v149 = not p19 or not p19.Parent
    local v150, v151

    if v149 then
      return
    else
      if not (f14(p19)) then
        return
      else
        local className4
        className4 = p19.ClassName

        do
        end

        do
        end

        if className4 == "Decal" or className4 == "Texture" then
          if not v140[p19] then
            v140[p19] = { Texture = p19.Texture }
          end

          p19.Texture = ""
        else
          if className4 == "MeshPart" then
            if not v140[p19] then
              v140[p19] = { TextureID = p19.TextureID, Material = p19.Material }
            end

            p19.TextureID = ""
            p19.Material = smoothPlastic
          else
            if className4 == "SpecialMesh" then
              if not v140[p19] then
                v140[p19] = { TextureId = p19.TextureId }
              end

              p19.TextureId = ""
            else
              if (p19:IsA("BasePart")) then
                if not v140[p19] then
                  v140[p19] = { Material = p19.Material }
                end

                p19.Material = smoothPlastic
              end
            end
          end
        end

        return
      end
    end
  end

  local function f16()
    local v152, v153, v154

    for v155, v156 in v2(v140) do
      do
      end

      if v155 and v155.Parent then
        local className5
        className5 = v155.ClassName

        do
        end

        do
        end

        if className5 == "Decal" or className5 == "Texture" then
          v155.Texture = v156.Texture
        else
          if className5 == "MeshPart" then
            v155.TextureID = v156.TextureID
            v155.Material = v156.Material
          else
            if className5 == "SpecialMesh" then
              v155.TextureId = v156.TextureId
            else
              if (v155:IsA("BasePart")) then
                v155.Material = v156.Material
              end
            end
          end
        end
      end
    end

    clear(v140)
    return
  end

  local connect3

  library:CreateToggle(page, "Remove Textures", false, function(p20)
    local v157 = p20
    local v158, v159
    v139 = p20
    f11()
    local v160

    if p20 then
      v160 = {}

      f2(workspace, function(p21)
        insert(v160, p21)
        return
      end)

      f3(v160, f15)

      do
      end

      connect3 = (workspace.DescendantAdded:Connect(function(descendant)
        local v161 = descendant

        defer(function()
          if v139 then
            f15(descendant)
          end

          return
        end)

        return
      end))
    else
      if connect3 then
        do
        end

        connect3:Disconnect()
        connect3 = nil
      end

      f16()
    end

    return
  end)

  library:CreateToggle(page, "Minecraft Texture", false, function(p22)
    local v162 = p22
    v66 = p22
    f11()

    if p22 then
      f12(function()
        f3(v58, f7)
        return
      end)
    else
      f3(v58, f7)
    end

    return
  end)

  library:CreateSection(page, "FPS Settings", "Right")

  local v163 = (v5({}, { __mode = "k" }))
  local v164 = {}

  if not _G.Settings then
    _G.Settings = {
      Players = { ["Ignore Me"] = true, ["Ignore Others"] = true, ["Ignore Tools"] = true },
      Meshes = { NoMesh = false, NoTexture = false, Destroy = false },
      Images = { Invisible = true, Destroy = false },
      Explosions = { Smaller = true, Invisible = false, Destroy = false },
      Particles = { Invisible = true, Destroy = false },
      TextLabels = { LowerQuality = false, Invisible = false, Destroy = false },
      MeshParts = {
        LowerQuality = true,
        Invisible = false,
        NoTexture = false,
        NoMesh = false,
        Destroy = false,
      },
      Other = {
        ["FPS Cap"] = true,
        ["No Camera Effects"] = true,
        ["No Clothes"] = true,
        ["Low Water Graphics"] = true,
        ["No Shadows"] = true,
        ["Low Rendering"] = true,
        ["Low Quality Parts"] = true,
        ["Low Quality Models"] = true,
        ["Reset Materials"] = true,
        ["Lower Quality MeshParts"] = true,
        ClearNilInstances = false,
      },
    }
  end

  if not _G.Ignore then
    _G.Ignore = {}
  end

  local v165 = {
    ParticleEmitter = true,
    Trail = true,
    Smoke = true,
    Fire = true,
    Sparkles = true,
  }

  local function f17(p23)
    local v166 = p23
    local v167 = players
    local getPlayers = players:GetPlayers()
    local v168 = #getPlayers

    for i6 = 1, v168 do
      local v169
      v169 = getPlayers[i6]

      local v170
      v170 = v169 ~= localPlayer

      local isDescendantOf
      isDescendantOf = v170

      if v170 then
        local character
        character = v169.Character

        local v171
        v171 = character

        do
        end

        isDescendantOf = character and p23:IsDescendantOf(v169.Character)
      end

      if isDescendantOf then
        return true
      end
    end

    return false
  end

  local function f18(p24)
    local v172 = p24

    do
    end

    for i7 = 1, #_G.Ignore do
      if (p24:IsDescendantOf(_G.Ignore[i7])) then
        return true
      end
    end

    return false
  end

  local function f19(p25, p26, p27)
    local v173 = p25
    local v174 = p27
    local v175 = p26
    local v176 = v163[p25]

    if not v176 then
      v176 = {}
      v163[p25] = v176
    end

    if v176[p26] == nil then
      v176[p26] = p25[p26]
    end

    p25[p26] = p27
    return
  end

  local function f20()
    local v177 = lighting
    local atmosphere = lighting:FindFirstChildOfClass("Atmosphere")

    if not atmosphere then
      atmosphere = new("Atmosphere")
      f19(atmosphere, "Created", true)
      atmosphere.Parent = lighting
    end

    f19(atmosphere, "Color", fromRGB(0, 0, 0))
    f19(atmosphere, "Glare", 0)
    f19(atmosphere, "Haze", 2.46)
    f19(atmosphere, "Decay", fromRGB(0, 0, 0))
    f19(atmosphere, "Density", 0.75)
    f19(atmosphere, "Offset", 0)

    return
  end

  function f9(p28)
    local v178 = p28

    local v179, v180, v181, v182, v183, v184, v185, v186, v187, v188, v189, v190, v191, v192,
      v193, v194, v195, v196, v197, v198, v199, v200, v201, v202, v203, v204, v205, v206, v207,
      v208, v209, v210, v211, v212, v213, v214, v215, v216, v217, v218, v219, v220, v221, v222,
      v223, v224, v225, v226, v227, v228, v229, v230, v231, v232, v233, v234, v235

    if not v94 then
      return
    else
      if (p28:IsDescendantOf(players)) then
        return
      else
        do
        end

        do
        end

        if _G.Settings.Players["Ignore Others"] and f17(p28) then
          return
        else
          local ignoreMe
          ignoreMe = _G.Settings.Players["Ignore Me"]

          local isDescendantOf2
          isDescendantOf2 = ignoreMe

          if ignoreMe then
            local character2
            character2 = localPlayer.Character

            local v236
            v236 = character2

            do
            end

            isDescendantOf2 = character2 and p28:IsDescendantOf(localPlayer.Character)
          end

          if isDescendantOf2 then
            return
          else
            local ignoreTools
            ignoreTools = _G.Settings.Players["Ignore Tools"]

            local backpackItem
            backpackItem = ignoreTools

            if ignoreTools then
              local backpackItem2
              backpackItem2 = p28:IsA("BackpackItem")

              local v237
              v237 = backpackItem2

              do
              end

              backpackItem = backpackItem2 or p28:FindFirstAncestorWhichIsA("BackpackItem")
            end

            if backpackItem then
              return
            else
              do
              end

              do
              end

              if (table.find(_G.Ignore, p28)) or f18(p28) then
                return
              else
                local className6
                className6 = p28.ClassName

                local v238
                v238 = className6 == "Part"

                local v239
                v239 = v238

                if not v238 then
                  local v240
                  v240 = className6 == "WedgePart"

                  local v241
                  v241 = v240

                  if not v240 then
                    do
                    end

                    do
                    end

                    v241 = className6 == "CornerWedgePart" or className6 == "TrussPart"
                  end

                  v239 = v241
                end

                if v239 then
                  local lowQualityParts
                  lowQualityParts = _G.Settings["Low Quality Parts"]

                  local lowQualityParts2
                  lowQualityParts2 = lowQualityParts

                  if not lowQualityParts then
                    do
                    end

                    do
                    end

                    lowQualityParts2 = _G.Settings.Other
                      and _G.Settings.Other["Low Quality Parts"]
                  end

                  if lowQualityParts2 then
                    f19(p28, "Material", plastic)
                    f19(p28, "Reflectance", 0)
                  end
                else
                  if className6 == "MeshPart" then
                    local lowQualityMeshParts
                    lowQualityMeshParts = _G.Settings["Low Quality MeshParts"]

                    local v242
                    v242 = lowQualityMeshParts

                    if not lowQualityMeshParts then
                      do
                      end

                      local lowQualityMeshParts2

                      lowQualityMeshParts2 = _G.Settings.Other
                        and _G.Settings.Other["Low Quality MeshParts"]

                      local lowerQuality
                      lowerQuality = lowQualityMeshParts2

                      if not lowQualityMeshParts2 then
                        do
                        end

                        do
                        end

                        lowerQuality = _G.Settings.MeshParts
                          and _G.Settings.MeshParts.LowerQuality
                      end

                      v242 = lowerQuality
                    end

                    if v242 then
                      f19(p28, "Reflectance", 0)
                      f19(p28, "Material", plastic)
                    end

                    local invisibleMeshParts
                    invisibleMeshParts = _G.Settings["Invisible MeshParts"]

                    local v243
                    v243 = invisibleMeshParts

                    if not invisibleMeshParts then
                      do
                      end

                      local invisibleMeshParts2

                      invisibleMeshParts2 = _G.Settings.Other
                        and _G.Settings.Other["Invisible MeshParts"]

                      local invisible
                      invisible = invisibleMeshParts2

                      if not invisibleMeshParts2 then
                        do
                        end

                        do
                        end

                        invisible = _G.Settings.MeshParts and _G.Settings.MeshParts.Invisible
                      end

                      v243 = invisible
                    end

                    if v243 then
                      f19(p28, "Transparency", 1)
                      f19(p28, "Reflectance", 0)
                      f19(p28, "Material", plastic)
                    end

                    do
                    end

                    do
                    end

                    if _G.Settings.MeshParts and _G.Settings.MeshParts.NoTexture then
                      f19(p28, "TextureID", "")
                    end

                    do
                    end

                    do
                    end

                    if _G.Settings.MeshParts and _G.Settings.MeshParts.NoMesh then
                      f19(p28, "MeshId", "")
                    end

                    local noMeshParts
                    noMeshParts = _G.Settings["No MeshParts"]

                    local v244
                    v244 = noMeshParts

                    if not noMeshParts then
                      do
                      end

                      local noMeshParts2
                      noMeshParts2 = _G.Settings.Other and _G.Settings.Other["No MeshParts"]

                      local destroy
                      destroy = noMeshParts2

                      if not noMeshParts2 then
                        do
                        end

                        do
                        end

                        destroy = _G.Settings.MeshParts and _G.Settings.MeshParts.Destroy
                      end

                      v244 = destroy
                    end

                    if v244 then
                      p28:Destroy()
                    end
                  else
                    if className6 == "SpecialMesh" then
                      if _G.Settings.Meshes.NoMesh then
                        f19(p28, "MeshId", "")
                      end

                      if _G.Settings.Meshes.NoTexture then
                        f19(p28, "TextureId", "")
                      end

                      do
                      end

                      do
                      end

                      if _G.Settings.Meshes.Destroy or _G.Settings["No Meshes"] then
                        p28:Destroy()
                      end
                    else
                      do
                      end

                      do
                      end

                      if className6 == "Decal" or className6 == "Texture" then
                        if _G.Settings.Images.Invisible then
                          f19(p28, "Transparency", 1)
                        end

                        if _G.Settings.Images.Destroy then
                          p28:Destroy()
                        end
                      else
                        if className6 == "ShirtGraphic" then
                          if _G.Settings.Images.Invisible then
                            f19(p28, "Graphic", "")
                          end

                          if _G.Settings.Images.Destroy then
                            p28:Destroy()
                          end
                        else
                          if v165[className6] then
                            local invisibleParticles
                            invisibleParticles = _G.Settings["Invisible Particles"]

                            local v245
                            v245 = invisibleParticles

                            if not invisibleParticles then
                              local noParticles
                              noParticles = _G.Settings["No Particles"]

                              local v246
                              v246 = noParticles

                              if not noParticles then
                                do
                                end

                                local invisibleParticles2

                                invisibleParticles2 = _G.Settings.Other
                                  and _G.Settings.Other["Invisible Particles"]

                                local invisible2
                                invisible2 = invisibleParticles2

                                if not invisibleParticles2 then
                                  do
                                  end

                                  do
                                  end

                                  invisible2 = _G.Settings.Particles
                                    and _G.Settings.Particles.Invisible
                                end

                                v246 = invisible2
                              end

                              v245 = v246
                            end

                            if v245 then
                              f19(p28, "Enabled", false)
                            end

                            do
                            end

                            local noParticles2

                            noParticles2 = _G.Settings.Other
                              and _G.Settings.Other["No Particles"]

                            local destroy2
                            destroy2 = noParticles2

                            if not noParticles2 then
                              do
                              end

                              do
                              end

                              destroy2 = _G.Settings.Particles and _G.Settings.Particles.Destroy
                            end

                            if destroy2 then
                              p28:Destroy()
                            end
                          else
                            local postEffect
                            postEffect = p28:IsA("PostEffect")

                            local v247
                            v247 = postEffect

                            if postEffect then
                              local noCameraEffects
                              noCameraEffects = _G.Settings["No Camera Effects"]

                              local noCameraEffects2
                              noCameraEffects2 = noCameraEffects

                              if not noCameraEffects then
                                do
                                end

                                do
                                end

                                noCameraEffects2 = _G.Settings.Other
                                  and _G.Settings.Other["No Camera Effects"]
                              end

                              v247 = noCameraEffects2
                            end

                            if v247 then
                              f19(p28, "Enabled", false)
                            else
                              if className6 == "Explosion" then
                                local smallerExplosions
                                smallerExplosions = _G.Settings["Smaller Explosions"]

                                local v248
                                v248 = smallerExplosions

                                if not smallerExplosions then
                                  do
                                  end

                                  local smallerExplosions2

                                  smallerExplosions2 = _G.Settings.Other
                                    and _G.Settings.Other["Smaller Explosions"]

                                  local smaller
                                  smaller = smallerExplosions2

                                  if not smallerExplosions2 then
                                    do
                                    end

                                    do
                                    end

                                    smaller = _G.Settings.Explosions
                                      and _G.Settings.Explosions.Smaller
                                  end

                                  v248 = smaller
                                end

                                if v248 then
                                  f19(p28, "BlastPressure", 1)
                                  f19(p28, "BlastRadius", 1)
                                end

                                local invisibleExplosions
                                invisibleExplosions = _G.Settings["Invisible Explosions"]

                                local v249
                                v249 = invisibleExplosions

                                if not invisibleExplosions then
                                  do
                                  end

                                  local invisibleExplosions2

                                  invisibleExplosions2 = _G.Settings.Other
                                    and _G.Settings.Other["Invisible Explosions"]

                                  local invisible3
                                  invisible3 = invisibleExplosions2

                                  if not invisibleExplosions2 then
                                    do
                                    end

                                    do
                                    end

                                    invisible3 = _G.Settings.Explosions
                                      and _G.Settings.Explosions.Invisible
                                  end

                                  v249 = invisible3
                                end

                                if v249 then
                                  f19(p28, "BlastPressure", 1)
                                  f19(p28, "BlastRadius", 1)
                                  f19(p28, "Visible", false)
                                end

                                local noExplosions
                                noExplosions = _G.Settings["No Explosions"]

                                local v250
                                v250 = noExplosions

                                if not noExplosions then
                                  do
                                  end

                                  local noExplosions2

                                  noExplosions2 = _G.Settings.Other
                                    and _G.Settings.Other["No Explosions"]

                                  local destroy3
                                  destroy3 = noExplosions2

                                  if not noExplosions2 then
                                    do
                                    end

                                    do
                                    end

                                    destroy3 = _G.Settings.Explosions
                                      and _G.Settings.Explosions.Destroy
                                  end

                                  v250 = destroy3
                                end

                                if v250 then
                                  p28:Destroy()
                                end
                              else
                                local v251
                                v251 = className6 == "Clothing"

                                local v252
                                v252 = v251

                                if not v251 then
                                  do
                                  end

                                  do
                                  end

                                  v252 = className6 == "SurfaceAppearance"
                                    or className6 == "BaseWrap"
                                end

                                if v252 then
                                  local noClothes
                                  noClothes = _G.Settings["No Clothes"]

                                  local noClothes2
                                  noClothes2 = noClothes

                                  if not noClothes then
                                    do
                                    end

                                    do
                                    end

                                    noClothes2 = _G.Settings.Other
                                      and _G.Settings.Other["No Clothes"]
                                  end

                                  if noClothes2 then
                                    p28:Destroy()
                                  end
                                else
                                  local v253
                                  v253 = className6 == "TextLabel"

                                  local v254
                                  v254 = v253

                                  do
                                  end

                                  if v253 and p28:IsDescendantOf(workspace) then
                                    local lowerQualityTextLabels
                                    lowerQualityTextLabels = _G.Settings["Lower Quality TextLabels"]

                                    local v255
                                    v255 = lowerQualityTextLabels

                                    if not lowerQualityTextLabels then
                                      do
                                      end

                                      local lowerQualityTextLabels2

                                      lowerQualityTextLabels2 = _G.Settings.Other
                                        and _G.Settings.Other["Lower Quality TextLabels"]

                                      local lowerQuality2
                                      lowerQuality2 = lowerQualityTextLabels2

                                      if not lowerQualityTextLabels2 then
                                        do
                                        end

                                        do
                                        end

                                        lowerQuality2 = _G.Settings.TextLabels
                                          and _G.Settings.TextLabels.LowerQuality
                                      end

                                      v255 = lowerQuality2
                                    end

                                    if v255 then
                                      f19(p28, "Font", Enum.Font.SourceSans)
                                      f19(p28, "TextScaled", false)
                                      f19(p28, "RichText", false)
                                      f19(p28, "TextSize", 14)
                                    end

                                    local invisibleTextLabels
                                    invisibleTextLabels = _G.Settings["Invisible TextLabels"]

                                    local v256
                                    v256 = invisibleTextLabels

                                    if not invisibleTextLabels then
                                      do
                                      end

                                      local invisibleTextLabels2

                                      invisibleTextLabels2 = _G.Settings.Other
                                        and _G.Settings.Other["Invisible TextLabels"]

                                      local invisible4
                                      invisible4 = invisibleTextLabels2

                                      if not invisibleTextLabels2 then
                                        do
                                        end

                                        do
                                        end

                                        invisible4 = _G.Settings.TextLabels
                                          and _G.Settings.TextLabels.Invisible
                                      end

                                      v256 = invisible4
                                    end

                                    if v256 then
                                      f19(p28, "Visible", false)
                                    end

                                    local noTextLabels
                                    noTextLabels = _G.Settings["No TextLabels"]

                                    local v257
                                    v257 = noTextLabels

                                    if not noTextLabels then
                                      do
                                      end

                                      local noTextLabels2

                                      noTextLabels2 = _G.Settings.Other
                                        and _G.Settings.Other["No TextLabels"]

                                      local destroy4
                                      destroy4 = noTextLabels2

                                      if not noTextLabels2 then
                                        do
                                        end

                                        do
                                        end

                                        destroy4 = _G.Settings.TextLabels
                                          and _G.Settings.TextLabels.Destroy
                                      end

                                      v257 = destroy4
                                    end

                                    if v257 then
                                      p28:Destroy()
                                    end
                                  else
                                    if className6 == "Model" then
                                      local lowQualityModels
                                      lowQualityModels = _G.Settings["Low Quality Models"]

                                      local lowQualityModels2
                                      lowQualityModels2 = lowQualityModels

                                      if not lowQualityModels then
                                        do
                                        end

                                        do
                                        end

                                        lowQualityModels2 = _G.Settings.Other
                                          and _G.Settings.Other["Low Quality Models"]
                                      end

                                      if lowQualityModels2 then
                                        f19(
                                          p28, "LevelOfDetail",
                                          Enum.ModelLevelOfDetail.StreamingMesh
                                        )
                                      end
                                    end
                                  end
                                end
                              end
                            end
                          end
                        end
                      end
                    end
                  end
                end

                return
              end
            end
          end
        end
      end
    end
  end

  local connect4

  library:CreateToggle(page, "FpsBooster", false, function(p29)
    local v258 = p29
    local v259, v260, v261
    v94 = p29
    f11()
    local v262

    if p29 then
      f20()

      local childAdded
      childAdded = lighting.ChildAdded

      local 

      do
      end

      local 

      do
      end

      connect4 = (childAdded:Connect(function(p30)
        if p30.ClassName == "Atmosphere" then
          wait(0.1)
          f20()
        end

        return
      end))

      spawn(v4, function()
        local lowWaterGraphics = _G.Settings["Low Water Graphics"]
        local lowWaterGraphics2 = lowWaterGraphics
        local v263, v264

        if not lowWaterGraphics then
          do
          end

          do
          end

          lowWaterGraphics2 = _G.Settings.Other and _G.Settings.Other["Low Water Graphics"]
        end

        local waitForChild

        if lowWaterGraphics2 then
          local v265
          v265 = workspace

          waitForChild = (workspace:WaitForChild("Terrain", 10))

          if waitForChild then
            v164.Terrain = {
              WaterWaveSize = waitForChild.WaterWaveSize,
              WaterWaveSpeed = waitForChild.WaterWaveSpeed,
              WaterReflectance = waitForChild.WaterReflectance,
              WaterTransparency = waitForChild.WaterTransparency,
            }

            waitForChild.WaterWaveSize = 0
            waitForChild.WaterWaveSpeed = 0
            waitForChild.WaterReflectance = 0
            waitForChild.WaterTransparency = 0

            if sethiddenproperty then
              v4(function()
                v164.TerrainDec = sethiddenproperty(waitForChild, "Decoration")
                sethiddenproperty(waitForChild, "Decoration", false)
                return
              end)
            end
          end
        end

        return
      end)

      spawn(v4, function()
        local noShadows = _G.Settings["No Shadows"]
        local noShadows2 = noShadows
        local v266, v267

        if not noShadows then
          do
          end

          do
          end

          noShadows2 = _G.Settings.Other and _G.Settings.Other["No Shadows"]
        end

        if noShadows2 then
          v164.Lighting = {
            GlobalShadows = lighting.GlobalShadows,
            FogEnd = lighting.FogEnd,
            ShadowSoftness = lighting.ShadowSoftness,
          }

          lighting.GlobalShadows = false
          lighting.FogEnd = 9000000000
          lighting.ShadowSoftness = 0

          if sethiddenproperty then
            v4(function()
              sethiddenproperty(lighting, "Technology", 2)
              return
            end)
          end
        end

        return
      end)

      spawn(v4, function()
        local lowRendering = _G.Settings["Low Rendering"]
        local lowRendering2 = lowRendering
        local v268, v269

        if not lowRendering then
          do
          end

          do
          end

          lowRendering2 = _G.Settings.Other and _G.Settings.Other["Low Rendering"]
        end

        if lowRendering2 then
          local rendering
          rendering = (settings()).Rendering

          v164.Rendering = {
            QualityLevel = rendering.QualityLevel,
            MeshPartDetailLevel = rendering.MeshPartDetailLevel,
          }

          rendering.QualityLevel = 1
          rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level04
        end

        return
      end)

      spawn(v4, function()
        local resetMaterials = _G.Settings["Reset Materials"]
        local resetMaterials2 = resetMaterials
        local v270, v271

        if not resetMaterials then
          do
          end

          do
          end

          resetMaterials2 = _G.Settings.Other and _G.Settings.Other["Reset Materials"]
        end

        if resetMaterials2 then
          v164.MaterialService = {
            Use2022Materials = materialService.Use2022Materials,
            Children = {},
          }

          local v272
          v272 = materialService

          local getChildren2
          getChildren2 = materialService:GetChildren()

          for i8 = 1, #getChildren2 do
            local v273
            v273 = getChildren2[i8]

            v164.MaterialService.Children[v273] = v273.Parent
            v273.Parent = nil
          end

          materialService.Use2022Materials = false
        end

        return
      end)

      spawn(v4, function()
        local fpsCap = _G.Settings["FPS Cap"]
        local fpsCap2 = fpsCap
        local v274, v275, v276, v277, v278

        if not fpsCap then
          do
          end

          do
          end

          fpsCap2 = _G.Settings.Other and _G.Settings.Other["FPS Cap"]
        end

        local v279 = fpsCap2

        do
        end

        if v279 and setfpscap then
          do
          end

          do
          end

          if (type(v279)) == "string" or (type(v279)) == "number" then
            setfpscap(tonumber(v279))
          else
            if v279 == true then
              setfpscap(999)
            end
          end
        end

        return
      end)

      spawn(v4, function()
        local other = _G.Settings.Other
        local v280 = other
        local v281, v282

        if other then
          do
          end

          do
          end

          v280 = _G.Settings.Other.ClearNilInstances and getnilinstances
        end

        if v280 then
          getnilinstances()
        end

        return
      end)

      v262 = {}

      f2(workspace, function(p31)
        insert(v262, p31)
        return
      end)

      f2(lighting, function(p32)
        insert(v262, p32)
        return
      end)

      f3(v262, f9)
    else
      if connect4 then
        do
        end

        connect4:Disconnect()
        connect4 = nil
      end

      if fpsBoosterConnW then
        do
        end

        fpsBoosterConnW:Disconnect()
        fpsBoosterConnW = nil
      end

      if fpsBoosterConnL then
        do
        end

        fpsBoosterConnL:Disconnect()
        fpsBoosterConnL = nil
      end

      local v283
      v283 = {}

      for v284, v285 in v2(v163) do
        insert(v283, { inst = v284, backup = v285 })
      end

      f3(v283, function(p33)
        local v286 = p33
        local inst = p33.inst
        local backup = p33.backup

        if inst then
          if backup.Created then
            local v287
            v287 = inst
            inst:Destroy()
          else
            if inst.Parent then
              for v288, v289 in v2(backup) do
                local v290 = v288
                local v291 = v289

                v4(function()
                  inst[v290] = v291
                  return
                end)
              end
            end
          end
        end

        return
      end)

      clear(v163)

      v4(function()
        if v164.Terrain then
          local v292
          v292 = workspace

          local terrain
          terrain = workspace:FindFirstChildOfClass("Terrain")

          if terrain then
            terrain.WaterWaveSize = v164.Terrain.WaterWaveSize
            terrain.WaterWaveSpeed = v164.Terrain.WaterWaveSpeed
            terrain.WaterReflectance = v164.Terrain.WaterReflectance
            terrain.WaterTransparency = v164.Terrain.WaterTransparency
          end
        end

        if v164.Lighting then
          lighting.GlobalShadows = v164.Lighting.GlobalShadows
          lighting.FogEnd = v164.Lighting.FogEnd
          lighting.ShadowSoftness = v164.Lighting.ShadowSoftness
        end

        if v164.Rendering then
          (settings()).Rendering.QualityLevel = v164.Rendering.QualityLevel
          ;(settings()).Rendering.MeshPartDetailLevel = v164.Rendering.MeshPartDetailLevel
        end

        if v164.MaterialService then
          materialService.Use2022Materials = v164.MaterialService.Use2022Materials

          for v293, v294 in v2(v164.MaterialService.Children) do
            if v293 then
              v293.Parent = v294
            end
          end
        end

        return
      end)

      clear(v164)
    end

    return
  end)

  local v295 = false
  local v296 = {}
  local v297 = v5({}, { __mode = "k" })
  local v298

  local function f21(p34)
    local v299 = p34

    do
    end

    local v300 = not p34 or not p34.Parent
    local v301, v302, f22

    if v300 then
      return
    else
      if v298[p34] then
        return
      else
        v302 = {
          Parts = {},
          Accessories = {},
          Clothes = {},
          Connections = {},
        }

        function f22(p35)
          local v303 = p35

          do
          end

          local v304 = not p35 or not p35.Parent
          local v305, v306, v307, v308, v309, v310, v311, v312, v313

          if v304 then
            return
          else
            local className7
            className7 = p35.ClassName

            local v314
            v314 = className7

            local v315
            v315 = p35

            do
            end

            do
            end

            do
            end

            if ((p35:IsA("BasePart")) or className7 == "MeshPart")
              and p35.Name ~= "HumanoidRootPart" then
              local v316
              v316 = p35

              if (p35:FindFirstAncestorOfClass("Accessory")) then
                do
                end

                do
                end

                if p35.Name == "Handle" and not v302.Accessories[p35] then
                  local v317

                  v317 = {
                    Color = p35.Color,
                    Material = p35.Material,
                    TextureID = nil,
                    MeshInstance = nil,
                  }

                  p35.Color = fromRGB(150, 150, 150)
                  p35.Material = smoothPlastic

                  if className7 == "MeshPart" then
                    v317.TextureID = p35.TextureID
                    p35.TextureID = ""
                  else
                    local v318
                    v318 = p35

                    local specialMesh
                    specialMesh = p35:FindFirstChildWhichIsA("SpecialMesh")

                    local mesh
                    mesh = specialMesh

                    if not specialMesh then
                      local v319
                      v319 = p35
                      mesh = p35:FindFirstChildWhichIsA("Mesh")
                    end

                    local v320
                    v320 = mesh

                    if v320 then
                      v317.TextureID = v320.TextureId
                      v317.MeshInstance = v320
                      v320.TextureId = ""
                    end
                  end

                  v302.Accessories[p35] = v317
                end
              else
                if not v302.Parts[p35] then
                  v302.Parts[p35] = { Color = p35.Color, Material = p35.Material }
                  p35.Color = fromRGB(150, 150, 150)
                  p35.Material = smoothPlastic
                end
              end
            else
              local v321
              v321 = p35

              local clothing
              clothing = p35:IsA("Clothing")

              local v322
              v322 = clothing

              if not clothing then
                do
                end

                do
                end

                v322 = className7 == "ShirtGraphic" or p35.Name == "Shirt Graphic"
              end

              if v322 then
                if not v302.Clothes[p35] then
                  v302.Clothes[p35] = p35.Parent

                  defer(function()
                    p35.Parent = nil
                    return
                  end)
                end
              else
                local v323
                v323 = className7 == "SpecialMesh"

                local fileMesh
                fileMesh = v323

                if not v323 then
                  local v324
                  v324 = p35
                  fileMesh = p35:IsA("FileMesh")
                end

                if fileMesh then
                  local parent3
                  parent3 = p35.Parent

                  local v325
                  v325 = parent3

                  if parent3 then
                    do
                    end

                    do
                    end

                    v325 = parent3.Name == "Handle" and v302.Accessories[parent3]
                  end

                  if v325 then
                    local v326
                    v326 = v302.Accessories[parent3]

                    if not v326.MeshInstance then
                      v326.TextureID = p35.TextureId
                      v326.MeshInstance = p35
                      p35.TextureId = ""
                    end
                  end
                end
              end
            end

            return
          end
        end

        local getDescendants
        getDescendants = p34:GetDescendants()

        for i9 = 1, #getDescendants do
          f22(getDescendants[i9])
        end

        local 

        do
        end

        do
        end

        local connect5

        connect5 = p34.DescendantAdded:Connect(function(descendant2)
          local v327 = descendant2
          wait()

          if v295 then
            f22(descendant2)
          end

          return
        end)

        insert(v302.Connections, connect5)
        v298[p34] = v302
        return
      end
    end
  end

  v298 = v297
  local v328 = f21

  local function f23(p36)
    local v329 = p36
    local v330 = v298[p36]
    local v331, v332, v333

    if not v330 then
      return
    else
      for i10 = 1, #v330.Connections do
        do
        end

        v330.Connections[i10]:Disconnect()
      end

      for v334, v335 in v2(v330.Parts) do
        do
        end

        if v334 and v334.Parent then
          v334.Color = v335.Color
          v334.Material = v335.Material
        end
      end

      for v336, v337 in v2(v330.Accessories) do
        do
        end

        if v336 and v336.Parent then
          v336.Color = v337.Color
          v336.Material = v337.Material

          if (v336:IsA("MeshPart")) then
            v336.TextureID = v337.TextureID
          else
            if v337.MeshInstance then
              v337.MeshInstance.TextureId = v337.TextureID
            end
          end
        end
      end

      for v338, v339 in v2(v330.Clothes) do
        if v338 then
          v338.Parent = p36
        end
      end

      v298[p36] = nil
      return
    end
  end

  local function f24(p37)
    local v340 = p37
    local v341, v342, v343, connect6

    if not p37 then
      return
    else
      local v344
      v344 = getPlayerFromCharacter(players, p37)

      if v344 then
        if not (v344:HasAppearanceLoaded()) then
          v343 = false
          connect6 = nil

          do
          end

          connect6 = (v344.CharacterAppearanceLoaded:Connect(function()
            local v345
            v343 = true

            if connect6 then
              do
              end

              connect6:Disconnect()
            end

            return
          end))

          local v346
          v346 = os.clock()

          while true do
            local v347
            v347 = not v343

            local v348
            v348 = v347

            do
            end

            if v347 and (os.clock()) - v346 < 5 then
              wait(0.1)
            else
              break
            end
          end

          if connect6 then
            do
            end

            connect6:Disconnect()
          end
        end
      end

      wait(0.1)

      if v295 then
        f21(p37)
      end

      return
    end
  end

  library:CreateToggle(page, "Gray Characters", false, function(p38)
    local v349 = p38
    local v350, v351
    v295 = p38

    if p38 then
      local v352
      v352 = players

      local getPlayers2
      getPlayers2 = players:GetPlayers()

      for i11 = 1, #getPlayers2 do
        local v353
        v353 = getPlayers2[i11]

        if v353.Character then
          spawn(f24, v353.Character)
        end

        do
        end

        insert(v296, (v353.CharacterAdded:Connect(function(character3)
          spawn(f24, character3)
          return
        end)))
      end

      do
      end

      insert(v296, (players.PlayerAdded:Connect(function(player)
        do
        end

        insert(v296, (player.CharacterAdded:Connect(function(character4)
          spawn(f24, character4)
          return
        end)))

        return
      end)))
    else
      clear(v296)

      for v354, v355 in v2(v298) do
        f23(v354)
      end

      clear(v298)
    end

    return
  end)

  local connect7

  library:CreateToggle(page, "Remove Shadows", false, function(p39)
    local v356 = p39
    local v357, v358
    v67 = p39
    f11()

    if p39 then
      lighting.GlobalShadows = false

      local v359
      v359 = lighting

      do
      end

      connect7 = ((lighting:GetPropertyChangedSignal("GlobalShadows")):Connect(function()
        do
        end

        do
        end

        if lighting.GlobalShadows and v67 then
          lighting.GlobalShadows = false
        end

        return
      end))
    else
      if connect7 then
        do
        end

        connect7:Disconnect()
        connect7 = nil
      end

      lighting.GlobalShadows = true
    end

    f3(v58, f7, function()
      f3(v59, f8)
      return
    end)

    return
  end)

  local v360 = false
  local v361 = (v5({}, { __mode = "k" }))

  local function f25(p40)
    local v362 = p40
    local v363

    if not v360 then
      return
    else
      local className8
      className8 = p40.ClassName

      local v364
      v364 = className8 == "ParticleEmitter"

      local v365
      v365 = v364

      if not v364 then
        local v366
        v366 = className8 == "Sparkles"

        local v367
        v367 = v366

        if not v366 then
          local v368
          v368 = className8 == "Fire"

          local v369
          v369 = v368

          if not v368 then
            local v370
            v370 = className8 == "Smoke"

            local v371
            v371 = v370

            if not v370 then
              local v372
              v372 = className8 == "Trail"

              local v373
              v373 = v372

              if not v372 then
                local v374
                v374 = className8 == "Beam"

                local postEffect2
                postEffect2 = v374

                if not v374 then
                  local v375
                  v375 = p40
                  postEffect2 = p40:IsA("PostEffect")
                end

                v373 = postEffect2
              end

              v371 = v373
            end

            v369 = v371
          end

          v367 = v369
        end

        v365 = v367
      end

      if v365 then
        if not v361[p40] then
          local v376
          v376 = p40

          local enabled
          enabled = p40:GetPropertyChangedSignal("Enabled")

          do
          end

          local connect8

          connect8 = enabled:Connect(function()
            do
            end

            do
            end

            if v360 and p40.Enabled == true then
              p40.Enabled = false
            end

            return
          end)

          v361[p40] = { Enabled = p40.Enabled, Conn = connect8 }
        end

        p40.Enabled = false
      else
        if className8 == "Explosion" then
          local v377
          v377 = p40
          p40:Destroy()
        end
      end

      return
    end
  end

  local connect9, connect10

  library:CreateToggle(page, "Remove Particles", false, function(p41)
    local v378 = p41
    local v379, v380, v381, v382
    v360 = p41
    f11()
    local v383

    if p41 then
      v383 = {}

      f2(workspace, function(p42)
        insert(v383, p42)
        return
      end)

      f2(lighting, function(p43)
        insert(v383, p43)
        return
      end)

      f3(v383, f25)

      do
      end

      connect9 = (workspace.DescendantAdded:Connect(function(descendant3)
        local v384 = descendant3

        if v360 then
          defer(f25, descendant3)
        end

        return
      end))

      do
      end

      connect10 = (lighting.DescendantAdded:Connect(function(descendant4)
        local v385 = descendant4

        if v360 then
          defer(f25, descendant4)
        end

        return
      end))
    else
      if connect9 then
        do
        end

        connect9:Disconnect()
        connect9 = nil
      end

      if connect10 then
        do
        end

        connect10:Disconnect()
        connect10 = nil
      end

      local v386
      v386 = v361

      local v387
      v387 = {}

      v361 = (v5({}, { __mode = "k" }))

      for v388, v389 in v2(v386) do
        insert(v387, { obj = v388, data = v389 })
      end

      f3(v387, function(p44)
        local v390 = p44
        local obj = p44.obj
        local data = p44.data
        local v391, v392

        if data.Conn then
          do
          end

          data.Conn:Disconnect()
        end

        do
        end

        if obj and obj.Parent then
          if data.Enabled ~= nil then
            obj.Enabled = data.Enabled
          end
        end

        return
      end)
    end

    return
  end)

  library:CreateSection(page, "Double Jump Effects (P1)", "Left")

  local v393 = getParentTarget(page)
  library:CreateSection(page, "Double Jump (P2)", "Left")
  local v394 = getParentTarget(page)

  library:CreateSection(page, "Crosshairs (P1)", "Right")
  library:CreateSlider(page, "Cursor Size", 10, 100, 24, updateCursorSizes)

  local v395 = (getParentTarget(page))
  library:CreateSection(page, "Crosshairs (P2)", "Right")
  local v396 = (getParentTarget(page))
  local v397 = {}
  local v398 = (v5({}, { __mode = "k" }))
  local v399 = v5({}, { __mode = "k" })
  local v400

  local function f26(p45)
    local v401 = p45
    local v402, v403, v404, v405, v406
    userConfigs.TexturesPage_DoubleJump = p45
    clear(v397)

    local function f27(p46)
      local v407 = p46
      local className9 = p46.ClassName
      local v408, v409, v410, v411, particleEmitter, connect11

      if p45 == "Default" then
        local v412
        v412 = p46

        p46:SetAttribute("CurrentTexture", nil)

        if className9 == "ParticleEmitter" then
          if v398[p46] then
            p46.Texture = v398[p46]
          end
        else
          if className9 == "Sparkles" then
            do
            end

            local findFirstChild
            findFirstChild = p46.Parent:FindFirstChild("CustomSparkleClone_" .. p46.Name)

            if findFirstChild then
              findFirstChild:Destroy()
            end

            if v400[p46] then
              p46.SparkleColor = v400[p46]
            else
              p46.SparkleColor = new2(1, 1, 1)
            end
          end
        end

        return
      else
        local v413
        v413 = p46

        if (p46:GetAttribute("CurrentTexture")) == p45 then
          return
        else
          local v414
          v414 = p46

          p46:SetAttribute("CurrentTexture", p45)

          if className9 == "ParticleEmitter" then
            local v415, v416
            v416, v415 = v4(function() return p46.Texture end)

            local v417
            v417 = v416

            if v416 then
              local v418
              v418 = v415

              do
              end

              v417 = v415 and find((lower(v415)), "sparkles_main")
            end

            if v417 then
              if not v398[p46] then
                v398[p46] = p46.Texture
              end

              p46.Texture = p45
            end
          else
            if className9 == "Sparkles" then
              if not v400[p46] then
                v400[p46] = p46.SparkleColor
              end

              p46.SparkleColor = new2(0, 0, 0)

              do
              end

              local findFirstChild2
              findFirstChild2 = p46.Parent:FindFirstChild("CustomSparkleClone_" .. p46.Name)

              if findFirstChild2 then
                findFirstChild2:Destroy()
              end

              particleEmitter = (new("ParticleEmitter"))
              particleEmitter.Name = "CustomSparkleClone_" .. p46.Name
              particleEmitter.Texture = p45
              particleEmitter.Rate = 20
              particleEmitter.Speed = NumberRange.new(2, 4)
              particleEmitter.Lifetime = NumberRange.new(1.5, 2)
              particleEmitter.Rotation = NumberRange.new(0, 360)
              particleEmitter.RotSpeed = NumberRange.new(-50, 50)
              particleEmitter.LightEmission = 0.8
              particleEmitter.ZOffset = 1
              particleEmitter.Brightness = 2

              particleEmitter.Size = NumberSequence.new({
                (NumberSequenceKeypoint.new(0, 0)), (NumberSequenceKeypoint.new(0.5, 1)),
                NumberSequenceKeypoint.new(1, 0),
              })

              particleEmitter.Parent = p46.Parent
              particleEmitter.Enabled = p46.Enabled

              local v419
              v419 = p46

              do
              end

              connect11 = ((p46:GetPropertyChangedSignal("Enabled")):Connect(function()
                if particleEmitter then
                  particleEmitter.Enabled = p46.Enabled
                end

                return
              end))

              local destroying
              destroying = p46.Destroying

              do
              end

              local connect12

              connect12 = destroying:Connect(function()
                if connect11 then
                  local v420
                  v420 = connect11
                  connect11:Disconnect()
                end

                if particleEmitter then
                  local v421
                  v421 = particleEmitter
                  particleEmitter:Destroy()
                end

                return
              end)

              insert(v397, connect11)
              insert(v397, connect12)
            end
          end

          return
        end
      end
    end

    local v422 = players
    local getPlayers3 = players:GetPlayers()

    for i12 = 1, #getPlayers3 do
      local character5
      character5 = getPlayers3[i12].Character

      if character5 then
        local getDescendants2
        getDescendants2 = character5:GetDescendants()

        for i13 = 1, #getDescendants2 do
          local v423
          v423 = getDescendants2[i13]

          local className10
          className10 = v423.ClassName

          do
          end

          do
          end

          if className10 == "ParticleEmitter" or className10 == "Sparkles" then
            f27(v423)
          end
        end
      end
    end

    spawn(function()
      local v424 = {}

      f2(workspace, function(p47)
        local v425 = p47
        local className11 = p47.ClassName

        do
        end

        do
        end

        if className11 == "ParticleEmitter" or className11 == "Sparkles" then
          insert(v424, p47)
        end

        return
      end)

      f3(v424, f27)
      return
    end)

    if p45 ~= "Default" then
      do
      end

      insert(v397, workspace.DescendantAdded:Connect(function(descendant5)
        local v426 = descendant5
        local className12 = descendant5.ClassName

        do
        end

        do
        end

        if className12 == "ParticleEmitter" or className12 == "Sparkles" then
          defer(function()
            f27(descendant5)
            return
          end)
        end

        return
      end))

      local v427
      v427 = players

      local getPlayers4
      getPlayers4 = players:GetPlayers()

      for i14 = 1, #getPlayers4 do
        do
        end

        insert(v397, getPlayers4[i14].CharacterAdded:Connect(function(character6)
          do
          end

          insert(v397, character6.DescendantAdded:Connect(function(descendant6)
            local v428 = descendant6
            local className13 = descendant6.ClassName

            do
            end

            do
            end

            if className13 == "ParticleEmitter" or className13 == "Sparkles" then
              defer(function()
                f27(descendant6)
                return
              end)
            end

            return
          end))

          return
        end))
      end

      do
      end

      insert(v397, players.PlayerAdded:Connect(function(player2)
        do
        end

        insert(v397, player2.CharacterAdded:Connect(function(character7)
          do
          end

          insert(v397, character7.DescendantAdded:Connect(function(descendant7)
            local v429 = descendant7
            local className14 = descendant7.ClassName

            do
            end

            do
            end

            if className14 == "ParticleEmitter" or className14 == "Sparkles" then
              defer(function()
                f27(descendant7)
                return
              end)
            end

            return
          end))

          return
        end))

        return
      end))
    end

    return
  end

  v400 = v399
  local v430 = f26

  local frame3 = new("Frame")
  frame3.Size = new3(1, -2, 0, contentConfig.ItemHeightNew)
  frame3.Position = new3(0, 1, 0, 0)
  frame3.BackgroundTransparency = 1
  frame3.Parent = v393

  local textBox = (new("TextBox"))
  textBox.Size = new3(1, -65, 1, 0)
  textBox.Position = new3(0, 5, 0, 0)
  textBox.BackgroundTransparency = 1
  textBox.Text = ""

  local texturesPageDoubleJump = userConfigs.TexturesPage_DoubleJump

  do
  end

  if texturesPageDoubleJump and texturesPageDoubleJump ~= "Default" then
    textBox.Text = texturesPageDoubleJump:gsub("rbxassetid://", "")
  end

  textBox.PlaceholderText = "Texture ID..."
  textBox.TextColor3 = theme.TextDark
  textBox.PlaceholderColor3 = theme.TextDark
  textBox.Font = theme.Font
  textBox.TextSize = 10
  textBox.TextXAlignment = Enum.TextXAlignment.Left
  textBox.ClearTextOnFocus = false
  textBox.Parent = frame3

  local textButton = new("TextButton")
  textButton.Size = new3(0, 55, 0, 20)
  textButton.Position = new3(1, -60, 0.5, -10)
  textButton.BackgroundColor3 = new2(0, 0, 0)
  textButton.BackgroundTransparency = 0.45
  textButton.Text = "Apply"
  textButton.Font = Enum.Font.GothamBold
  textButton.TextSize = 10
  textButton.TextColor3 = theme.TextDark
  textButton.Parent = frame3

  ;(new("UICorner", textButton)).CornerRadius = new4(0, 4)
  ;(new("UIStroke", textButton)).Color = fromRGB(40, 40, 40)

  do
  end

  textButton.MouseButton1Click:Connect(function()
    local text = textBox.Text
    local v431 = text and text ~= ""

    if v431 then
      local v432
      v432 = f1(text)

      if v432 then
        userConfigs.TexturesPage_DoubleJump = v432
        f26(v432)
      end
    end

    return
  end)

  local v433 = f4(v393)
  local v434 = f4(v394)

  local textButton2 = (new("TextButton"))
  textButton2.Text = "Default"
  textButton2.Font = Enum.Font.GothamBold
  textButton2.TextSize = 9
  textButton2.TextColor3 = theme.TextDark
  textButton2.BackgroundColor3 = new2(0, 0, 0)
  textButton2.BackgroundTransparency = 0.45
  textButton2.Parent = v433

  ;(new("UICorner", textButton2)).CornerRadius = new4(0, 4)

  local v435 = (new("UIStroke", textButton2))
  v435.Color = fromRGB(40, 40, 40)

  do
  end

  textButton2.MouseEnter:Connect(function()
    local v436 = tweenService
    local create = tweenService:Create(v435, (TweenInfo.new(0.2)), { Color = theme.Accent })
    local v437
    create:Play()
    local v438 = tweenService

    do
    end

    ;(tweenService:Create(textButton2, (TweenInfo.new(0.2)), { TextColor3 = theme.Accent })):Play()
    return
  end)

  do
  end

  textButton2.MouseLeave:Connect(function()
    local v439 = tweenService

    local create2 = tweenService:Create(v435, (TweenInfo.new(0.2)), {
      Color = (fromRGB(40, 40, 40)),
    })

    local v440
    create2:Play()
    local v441 = tweenService

    do
    end

    ;(tweenService:Create(textButton2, (TweenInfo.new(0.2)), { TextColor3 = theme.TextDark })):Play()
    return
  end)

  do
  end

  textButton2.MouseButton1Click:Connect(function()
    userConfigs.TexturesPage_DoubleJump = "Default"
    f26("Default")
    return
  end)

  for v442, v443 in v3({
    "81110491136307", "117864251880006", "120181545812734", "74056211768119", "116419901031627",
    "92247449256845", "113423466689563", "90279999098357", "94123299347751", "105065705443269",
    "122902019815288", "138617722401997", "75192344666220", "139646605021296",
    "133105930199997", "96482830256985", "107964624563909", "122185636007520",
    "130200330618832", "87265760472097", "125925535971201", "99196076742919", "80555494674270",
    "77364460442867", "84014330993791", "80081088131892", "70463296258416", "84683340454265",
    "110707827597886", "94615398600162", "136555497393349", "115660311620643", "87528090276578",
    "91090339346537", "104273334466284", "125877054664162", "99696281853254", "115091366896134",
    "118044368508403", "87279985695409", "88659120529974", "131354665961922", "126765746104314",
    "98327034347444", "110482556550211", "94239072077284",
  }) do
    local v444 = v443

    do
    end

    do
    end

    local parent4
    parent4 = v442 <= 19 and v433 or v434

    local imageButton
    imageButton = new("ImageButton")
    imageButton.BackgroundColor3 = new2(0, 0, 0)
    imageButton.BackgroundTransparency = 0.45
    imageButton.Image = "rbxassetid://" .. v444
    imageButton.ScaleType = Enum.ScaleType.Crop
    imageButton.Parent = parent4

    ;(new("UICorner", imageButton)).CornerRadius = new4(0, 4)

    local v445 = (new("UIStroke", imageButton))
    v445.Color = fromRGB(40, 40, 40)

    do
    end

    imageButton.MouseEnter:Connect(function()
      local v446 = tweenService

      do
      end

      ;(tweenService:Create(v445, (TweenInfo.new(0.2)), { Color = theme.Accent })):Play()
      return
    end)

    do
    end

    imageButton.MouseLeave:Connect(function()
      local v447 = tweenService

      do
      end

      ;(tweenService:Create(v445, (TweenInfo.new(0.2)), { Color = (fromRGB(40, 40, 40)) })):Play()
      return
    end)

    do
    end

    imageButton.MouseButton1Click:Connect(function()
      userConfigs.TexturesPage_DoubleJump = "rbxassetid://" .. v444
      f26("rbxassetid://" .. v444)
      return
    end)
  end

  local v448, f28, textBox2, textButton3, v449

  if isMobile then
    library:CreateSection(page, "Mobile Button Jump (P1)", "Left")

    local v450
    v450 = getParentTarget(page)

    library:CreateSection(page, "Mobile Button Jump (P2)", "Right")

    local v451
    v451 = getParentTarget(page)

    v448 = {}

    function f28(p48)
      local v452 = p48
      local v453
      userConfigs.TexturesPage_MobileJump = p48
      local f29

      if not isMobile then
        return
      else
        for v454, v455 in v3(v448) do
        end

        clear(v448)

        local v456
        v456 = localPlayer

        local playerGui
        playerGui = localPlayer:WaitForChild("PlayerGui")

        function f29(p49)
          local v457 = p49
          local touchControlFrame = p49:FindFirstChild("TouchControlFrame")
          local v458 = touchControlFrame
          local v459, v460

          do
          end

          local waitForChild2 = touchControlFrame or p49:WaitForChild("TouchControlFrame", 2)
          local customJumpIcon

          if not waitForChild2 then
            return
          else
            local jumpButton
            jumpButton = waitForChild2:FindFirstChild("JumpButton")

            local v461
            v461 = jumpButton

            do
            end

            local waitForChild3
            waitForChild3 = jumpButton or waitForChild2:WaitForChild("JumpButton", 2)

            if not waitForChild3 then
              return
            else
              if p48 == "Default" then
                waitForChild3.ImageTransparency = 0

                local customJumpIcon2
                customJumpIcon2 = waitForChild3:FindFirstChild("CustomJumpIcon")

                if customJumpIcon2 then
                  customJumpIcon2:Destroy()
                end

                return
              else
                waitForChild3.ImageTransparency = 1

                local customJumpIcon3
                customJumpIcon3 = waitForChild3:FindFirstChild("CustomJumpIcon")

                if customJumpIcon3 then
                  customJumpIcon3:Destroy()
                end

                customJumpIcon = (new("ImageLabel"))
                customJumpIcon.Name = "CustomJumpIcon"
                customJumpIcon.Size = new3(1, 0, 1, 0)
                customJumpIcon.Position = new3(0, 0, 0, 0)
                customJumpIcon.BackgroundTransparency = 1
                customJumpIcon.Image = p48
                customJumpIcon.ZIndex = waitForChild3.ZIndex + 50
                customJumpIcon.Parent = waitForChild3

                local 

                do
                end

                do
                end

                local connect13

                connect13 = waitForChild3.InputBegan:Connect(function(input)
                  local userInputType = input.UserInputType

                  do
                  end

                  do
                  end

                  if userInputType == Enum.UserInputType.Touch
                    or userInputType == Enum.UserInputType.MouseButton1 then
                    customJumpIcon.ImageColor3 = fromRGB(150, 150, 150)
                  end

                  return
                end)

                local 

                do
                end

                do
                end

                local connect14

                connect14 = waitForChild3.InputEnded:Connect(function(input2)
                  local userInputType2 = input2.UserInputType

                  do
                  end

                  do
                  end

                  if userInputType2 == Enum.UserInputType.Touch
                    or userInputType2 == Enum.UserInputType.MouseButton1 then
                    customJumpIcon.ImageColor3 = fromRGB(255, 255, 255)
                  end

                  return
                end)

                insert(v448, connect13)
                insert(v448, connect14)

                return
              end
            end
          end
        end

        if (playerGui:FindFirstChild("TouchGui")) then
          spawn(f29, playerGui.TouchGui)
        end

        if p48 ~= "Default" then
          do
          end

          insert(v448, playerGui.ChildAdded:Connect(function(child)
            local v462 = child

            if child.Name == "TouchGui" then
              spawn(f29, child)
            end

            return
          end))
        end

        return
      end
    end

    local frame4
    frame4 = new("Frame")
    frame4.Size = new3(1, -2, 0, contentConfig.ItemHeightNew)
    frame4.Position = new3(0, 1, 0, 0)
    frame4.BackgroundTransparency = 1
    frame4.Parent = v450

    textBox2 = (new("TextBox"))
    textBox2.Size = new3(1, -65, 1, 0)
    textBox2.Position = new3(0, 5, 0, 0)
    textBox2.BackgroundTransparency = 1
    textBox2.Text = ""

    local texturesPageMobileJump
    texturesPageMobileJump = userConfigs.TexturesPage_MobileJump

    do
    end

    if texturesPageMobileJump and texturesPageMobileJump ~= "Default" then
      textBox2.Text = texturesPageMobileJump:gsub("rbxassetid://", "")
    end

    textBox2.PlaceholderText = "Texture ID..."
    textBox2.TextColor3 = theme.TextDark
    textBox2.PlaceholderColor3 = theme.TextDark
    textBox2.Font = theme.Font
    textBox2.TextSize = 10
    textBox2.TextXAlignment = Enum.TextXAlignment.Left
    textBox2.ClearTextOnFocus = false
    textBox2.Parent = frame4

    local textButton4
    textButton4 = new("TextButton")
    textButton4.Size = new3(0, 55, 0, 20)
    textButton4.Position = new3(1, -60, 0.5, -10)
    textButton4.BackgroundColor3 = new2(0, 0, 0)
    textButton4.BackgroundTransparency = 0.45
    textButton4.Text = "Apply"
    textButton4.Font = Enum.Font.GothamBold
    textButton4.TextSize = 10
    textButton4.TextColor3 = theme.TextDark
    textButton4.Parent = frame4

    ;(new("UICorner", textButton4)).CornerRadius = new4(0, 4)
    ;(new("UIStroke", textButton4)).Color = fromRGB(40, 40, 40)

    do
    end

    textButton4.MouseButton1Click:Connect(function()
      local text2 = textBox2.Text
      local v463 = text2 and text2 ~= ""

      if v463 then
        local v464
        v464 = f1(text2)

        if v464 then
          userConfigs.TexturesPage_MobileJump = v464
          f28(v464)
        end
      end

      return
    end)

    local parent5
    parent5 = f4(v450)

    local parent6
    parent6 = f4(v451)

    textButton3 = (new("TextButton"))
    textButton3.Text = "Default"
    textButton3.Font = Enum.Font.GothamBold
    textButton3.TextSize = 9
    textButton3.TextColor3 = theme.TextDark
    textButton3.BackgroundColor3 = new2(0, 0, 0)
    textButton3.BackgroundTransparency = 0.45
    textButton3.Parent = parent5

    ;(new("UICorner", textButton3)).CornerRadius = new4(0, 4)

    v449 = (new("UIStroke", textButton3))
    v449.Color = fromRGB(40, 40, 40)

    do
    end

    textButton3.MouseEnter:Connect(function()
      local v465 = tweenService
      local create3 = tweenService:Create(v449, (TweenInfo.new(0.2)), { Color = theme.Accent })
      local v466
      create3:Play()
      local v467 = tweenService

      do
      end

      ;(tweenService:Create(textButton3, (TweenInfo.new(0.2)), { TextColor3 = theme.Accent })):Play()
      return
    end)

    do
    end

    textButton3.MouseLeave:Connect(function()
      local v468 = tweenService

      local create4 = tweenService:Create(v449, (TweenInfo.new(0.2)), {
        Color = (fromRGB(40, 40, 40)),
      })

      local v469
      create4:Play()
      local v470 = tweenService

      do
      end

      ;(tweenService:Create(textButton2, (TweenInfo.new(0.2)), { TextColor3 = theme.TextDark })):Play()
      return
    end)

    do
    end

    textButton3.MouseButton1Click:Connect(function()
      userConfigs.TexturesPage_MobileJump = "Default"
      f28("Default")
      return
    end)

    local v471

    v471 = {
      "126321670529682", "77430663366893", "115979689020396", "101678026501268",
      "100604012502918", "107988778180975", "106355869384286", "119823685069603",
      "127937285343472",
    }

    for i15 = 1, #v471 do
      local v472 = v471[i15]

      local imageButton2
      imageButton2 = new("ImageButton")
      imageButton2.BackgroundColor3 = new2(0, 0, 0)
      imageButton2.BackgroundTransparency = 0.45
      imageButton2.Image = "rbxassetid://" .. v472
      imageButton2.ScaleType = Enum.ScaleType.Crop
      imageButton2.Parent = parent5

      ;(new("UICorner", imageButton2)).CornerRadius = new4(0, 4)

      local v473 = (new("UIStroke", imageButton2))
      v473.Color = fromRGB(40, 40, 40)

      do
      end

      imageButton2.MouseEnter:Connect(function()
        local v474 = tweenService

        do
        end

        ;(tweenService:Create(v473, (TweenInfo.new(0.2)), { Color = theme.Accent })):Play()
        return
      end)

      do
      end

      imageButton2.MouseLeave:Connect(function()
        local v475 = tweenService

        do
        end

        ;(tweenService:Create(v473, (TweenInfo.new(0.2)), { Color = (fromRGB(40, 40, 40)) })):Play()
        return
      end)

      do
      end

      imageButton2.MouseButton1Click:Connect(function()
        userConfigs.TexturesPage_MobileJump = "rbxassetid://" .. v472
        f28("rbxassetid://" .. v472)
        return
      end)
    end

    local v476

    v476 = {
      "70463296258416", "80555494674270", "74056211768119", "115091366896134",
      "117864251880006", "130200330618832", "77364460442867", "115739146011724",
    }

    for i16 = 1, #v476 do
      local v477 = v476[i16]

      local imageButton3
      imageButton3 = new("ImageButton")
      imageButton3.BackgroundColor3 = new2(0, 0, 0)
      imageButton3.BackgroundTransparency = 0.45
      imageButton3.Image = "rbxassetid://" .. v477
      imageButton3.ScaleType = Enum.ScaleType.Crop
      imageButton3.Parent = parent6

      ;(new("UICorner", imageButton3)).CornerRadius = new4(0, 4)

      local v478 = (new("UIStroke", imageButton3))
      v478.Color = fromRGB(40, 40, 40)

      do
      end

      imageButton3.MouseEnter:Connect(function()
        local v479 = tweenService

        do
        end

        ;(tweenService:Create(v478, (TweenInfo.new(0.2)), { Color = theme.Accent })):Play()
        return
      end)

      do
      end

      imageButton3.MouseLeave:Connect(function()
        local v480 = tweenService

        do
        end

        ;(tweenService:Create(v478, (TweenInfo.new(0.2)), { Color = (fromRGB(40, 40, 40)) })):Play()
        return
      end)

      do
      end

      imageButton3.MouseButton1Click:Connect(function()
        userConfigs.TexturesPage_MobileJump = "rbxassetid://" .. v477
        f28("rbxassetid://" .. v477)
        return
      end)
    end
  end

  local v481 = {
    { Name = "Default", ID = "RESET" }, { Name = "Use Cursor", ID = "15368174199" },
    { Name = "Use Cursor", ID = "12701650945" },
    { Name = "Use Cursor", ID = "119350232226515" }, { Name = "Use Cursor", ID = "5060823578" },
    { Name = "Use Cursor", ID = "9896571799" }, { Name = "Use Cursor", ID = "139654963330788" },
    { Name = "Use Cursor", ID = "13441649168" }, { Name = "Use Cursor", ID = "88005681147215" },
    { Name = "Use Cursor", ID = "72902755839437" },
    { Name = "Use Cursor", ID = "128926155948846" },
    { Name = "Use Cursor", ID = "95348763251820" },
    { Name = "Use Cursor", ID = "138513473967293" },
    { Name = "Use Cursor", ID = "82043397777881" },
    { Name = "Use Cursor", ID = "84583215296063" },
    { Name = "Use Cursor", ID = "120058675182639" },
    { Name = "Use Cursor", ID = "130210380679877" },
    { Name = "Use Cursor", ID = "74264514489577" },
    { Name = "Use Cursor", ID = "115877213393063" },
    { Name = "Use Cursor", ID = "133579119074302" },
    { Name = "Use Cursor", ID = "137970082797101" },
    { Name = "Use Cursor", ID = "116865736993300" },
    { Name = "Use Cursor", ID = "70613337612134" },
    { Name = "Use Cursor", ID = "75670552980458" },
    { Name = "Use Cursor", ID = "100822311002882" },
    { Name = "Use Cursor", ID = "135331308026486" },
    { Name = "Use Cursor", ID = "91090339346537" },
    { Name = "Use Cursor", ID = "99626703938913" },
    { Name = "Use Cursor", ID = "112195317343485" },
    { Name = "Use Cursor", ID = "89746976355403" },
    { Name = "Use Cursor", ID = "132191954497107" },
    { Name = "Use Cursor", ID = "93050147531878" },
    { Name = "Use Cursor", ID = "88343941218179" },
    { Name = "Use Cursor", ID = "81277812126144" },
    { Name = "Use Cursor", ID = "131422226977434" },
    { Name = "Use Cursor", ID = "116499481211766" },
    { Name = "Use Cursor", ID = "139192004969086" },
    { Name = "Use Cursor", ID = "115820239502902" },
    { Name = "Use Cursor", ID = "120310742918528" },
    { Name = "Use Cursor", ID = "136950673657024" },
    { Name = "Use Cursor", ID = "70605770897445" },
    { Name = "Use Cursor", ID = "139757643584831" },
    { Name = "Use Cursor", ID = "110628249969845" },
    { Name = "Use Cursor", ID = "93399485814906" },
    { Name = "Use Cursor", ID = "113798148406809" },
    { Name = "Use Cursor", ID = "106639141298923" },
    { Name = "Use Cursor", ID = "72220923266288" },
  }

  local function f30(p50)
    local v482 = p50
    local frame5 = new("Frame")
    local v483, v484, v485, v486, v487, v488, v489, v490, v491, v492, v493, v494, v495, v496

    frame5.Size = new3(1, -2, 0, contentConfig.ItemHeightNew)
    frame5.Position = new3(0, 1, 0, 0)
    frame5.BackgroundTransparency = 1
    frame5.Parent = v395

    local textBox3 = (new("TextBox"))
    textBox3.Size = new3(1, -65, 1, 0)
    textBox3.Position = new3(0, 5, 0, 0)
    textBox3.BackgroundTransparency = 1

    local v497 = textBox3
    textBox3.Text = ""
    local v498 = p50

    do
    end

    do
    end

    do
    end

    local v499 = userConfigs["TexturesPage_Crosshair_" .. (p50 and "Mobile" or "PC")]

    do
    end

    if v499 and v499 ~= "RESET" then
      textBox3.Text = v499:gsub("rbxassetid://", "")
    end

    textBox3.PlaceholderText = "Texture ID..."
    textBox3.TextColor3 = theme.TextDark
    textBox3.PlaceholderColor3 = theme.TextDark
    textBox3.Font = theme.Font
    textBox3.TextSize = 10
    textBox3.TextXAlignment = Enum.TextXAlignment.Left
    textBox3.ClearTextOnFocus = false
    textBox3.Parent = frame5

    local textButton5 = new("TextButton")
    textButton5.Size = new3(0, 55, 0, 20)
    textButton5.Position = new3(1, -60, 0.5, -10)
    textButton5.BackgroundColor3 = new2(0, 0, 0)
    textButton5.BackgroundTransparency = 0.45
    textButton5.Text = "Apply"
    textButton5.Font = Enum.Font.GothamBold
    textButton5.TextSize = 10
    textButton5.TextColor3 = theme.TextDark
    textButton5.Parent = frame5

    ;(new("UICorner", textButton5)).CornerRadius = new4(0, 4)
    ;(new("UIStroke", textButton5)).Color = fromRGB(40, 40, 40)

    do
    end

    textButton5.MouseButton1Click:Connect(function()
      local text3 = textBox3.Text
      local v500, v501

      if text3 ~= "" then
        local v502
        v502 = f1

        local image
        image = f1(text3)

        local v503
        v503 = p50

        do
        end

        do
        end

        local v504
        v504 = "TexturesPage_Crosshair_" .. (p50 and "Mobile" or "PC")

        userConfigs[v504] = image

        if p50 then
          mobileCrosshair.Image = image
          mobileCrosshair.Visible = true
        else
          pcSoftwareCursor.Image = image
          setPCCursorActive(true)
          pcSoftwareCursor.Visible = true
          f5()
        end
      end

      return
    end)

    local v505 = f4(v395)
    local v506 = f4(v396)

    for i17 = 1, #v481 do
      do
      end

      local v507 = v481[i17]

      do
      end

      do
      end

      local v508
      v508 = i17 <= 18 and v505 or v506

      local v509
      v509 = v508

      if v507.ID == "RESET" then
        local textButton6 = (new("TextButton"))
        textButton6.Text = "Default"
        textButton6.Font = Enum.Font.GothamBold
        textButton6.TextSize = 9
        textButton6.TextColor3 = theme.TextDark
        textButton6.BackgroundColor3 = new2(0, 0, 0)
        textButton6.BackgroundTransparency = 0.45
        textButton6.Parent = v508

        ;(new("UICorner", textButton6)).CornerRadius = new4(0, 4)

        local v510 = (new("UIStroke", textButton6))
        v510.Color = fromRGB(40, 40, 40)

        do
        end

        textButton6.MouseEnter:Connect(function()
          local v511 = tweenService

          local create5 = tweenService:Create(v510, (TweenInfo.new(0.2)), {
            Color = theme.Accent,
          })

          local v512
          create5:Play()
          local v513 = tweenService

          do
          end

          ;(tweenService:Create(textButton6, (TweenInfo.new(0.2)), { TextColor3 = theme.Accent })):Play()
          return
        end)

        do
        end

        textButton6.MouseLeave:Connect(function()
          local v514 = tweenService

          local create6 = tweenService:Create(v510, (TweenInfo.new(0.2)), {
            Color = (fromRGB(40, 40, 40)),
          })

          local v515
          create6:Play()
          local v516 = tweenService

          do
          end

          ;(tweenService:Create(textButton6, (TweenInfo.new(0.2)), { TextColor3 = theme.TextDark })):Play()
          return
        end)

        do
        end

        textButton6.MouseButton1Click:Connect(function()
          local v517 = p50

          do
          end

          do
          end

          local v518 = "TexturesPage_Crosshair_" .. (p50 and "Mobile" or "PC")
          userConfigs[v518] = "RESET"

          if p50 then
            mobileCrosshair.Visible = false
          else
            setPCCursorActive(false)
            pcSoftwareCursor.Visible = false
            userInputService.MouseIconEnabled = true
            getMouse.Icon = ""
            f5()
          end

          return
        end)
      else
        local imageButton4
        imageButton4 = new("ImageButton")
        imageButton4.BackgroundColor3 = new2(0, 0, 0)
        imageButton4.BackgroundTransparency = 0.45
        imageButton4.Image = "rbxassetid://" .. v507.ID
        imageButton4.ScaleType = Enum.ScaleType.Crop
        imageButton4.Parent = v508

        ;(new("UICorner", imageButton4)).CornerRadius = new4(0, 4)

        local v519 = (new("UIStroke", imageButton4))
        v519.Color = fromRGB(40, 40, 40)

        do
        end

        imageButton4.MouseEnter:Connect(function()
          v519.Color = theme.Accent
          return
        end)

        do
        end

        imageButton4.MouseLeave:Connect(function()
          v519.Color = fromRGB(40, 40, 40)
          return
        end)

        do
        end

        imageButton4.MouseButton1Click:Connect(function()
          local v520 = "rbxassetid://" .. v507.ID
          local v521 = v520
          local v522 = p50

          do
          end

          do
          end

          local v523 = "TexturesPage_Crosshair_" .. (p50 and "Mobile" or "PC")
          userConfigs[v523] = v520

          if p50 then
            mobileCrosshair.Image = v520
            mobileCrosshair.Visible = true
          else
            pcSoftwareCursor.Image = v520
            setPCCursorActive(true)
            pcSoftwareCursor.Visible = true
            f5()
          end

          return
        end)
      end
    end

    return
  end

  local mouseEnabled = userInputService.MouseEnabled

  if mouseEnabled then
    f30(false)
  else
    f30(true)
  end

  if userConfigs.TexturesPage_DoubleJump then
    spawn(function()
      f26(userConfigs.TexturesPage_DoubleJump)
      return
    end)
  end

  local v524 = isMobile

  do
  end

  if isMobile and userConfigs.TexturesPage_MobileJump then
    spawn(function()
      EnableMobileButtonJump(userConfigs.TexturesPage_MobileJump)
      return
    end)
  end

  spawn(function()
    local v525, v526

    if mouseEnabled then
      local texturesPageCrosshairPC2
      texturesPageCrosshairPC2 = userConfigs.TexturesPage_Crosshair_PC

      do
      end

      if texturesPageCrosshairPC2 and texturesPageCrosshairPC2 ~= "RESET" then
        pcSoftwareCursor.Image = texturesPageCrosshairPC2
        setPCCursorActive(true)
        pcSoftwareCursor.Visible = true
        f5()
      end
    else
      local texturesPageCrosshairMobile
      texturesPageCrosshairMobile = userConfigs.TexturesPage_Crosshair_Mobile

      do
      end

      if texturesPageCrosshairMobile and texturesPageCrosshairMobile ~= "RESET" then
        mobileCrosshair.Image = texturesPageCrosshairMobile
        mobileCrosshair.Visible = true
      end
    end

    return
  end)

  return
end
