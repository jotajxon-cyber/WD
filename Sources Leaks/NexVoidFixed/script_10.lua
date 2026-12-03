-- This file was generated https://discord.gg/FkvN8UrXzt
-- by dark_cat_dev

local assetService = game:GetService("AssetService")
local marketplaceService = game:GetService("MarketplaceService")

return function(p1)
  local library = p1.Library
  local page = p1.Page
  local workspace = p1.Workspace
  local players = p1.Players
  local localPlayer = p1.LocalPlayer
  local runService = p1.RunService
  local tweenService = p1.TweenService
  local theme = p1.Theme
  local sendNotification = p1.SendNotification
  local modalOverlay = p1.ModalOverlay
  local applyGradient = p1.ApplyGradient
  local new = Instance.new
  local new2 = CFrame.new
  local angles = CFrame.Angles
  local new3 = Vector3.new
  local rad = math.rad
  local v1 = ipairs
  local insert = table.insert

  if getgenv().SkinChangerLoops then
    for key, value in pairs(getgenv().SkinChangerLoops) do
      if value then
        value:Disconnect()
      end
    end
  end

  getgenv().SkinChangerLoops = {}

  local v2 = {
    Headless = false,
    Korblox = false,
    SkeletonLeg = false,
    ZombieLeg = false,
    RoyalScepter = false,
    MysteriousArrow = false,
    SkinUserId = nil,
    BundleId = nil,
  }

  local v3 = {}
  local v4 = {}
  local v5 = {}
  local v6 = {}
  local v7 = setmetatable({}, { __mode = "k" })
  local v8 = setmetatable({}, { __mode = "k" })

  local function f1(p2)
    if v5[p2] then
      return v5[p2]:Clone()
    else
      local v9, v10 = pcall(function()
        return game:GetObjects("rbxassetid://" .. tostring(p2))[1]
      end)

      if v9 and v10 then
        v5[p2] = v10
        return v10:Clone()
      end

      return nil
    end
  end

  local function f2(p3, p4)
    local handle = p4:FindFirstChild("Handle")

    if not handle then
      return
    else
      handle.Anchored = false
      handle.CanCollide = false
      handle.Massless = true

      p4.Parent = p3
      local v11 = nil
      local attachment = handle:FindFirstChildWhichIsA("Attachment")
      local v12 = nil

      if attachment then
        local head = p3:FindFirstChild("Head")
        local torso = p3:FindFirstChild("Torso")
        local rightArm = p3:FindFirstChild("Right Arm")

        if head and head:FindFirstChild(attachment.Name) then
          v11 = head
          v12 = head[attachment.Name]
        elseif torso and torso:FindFirstChild(attachment.Name) then
          v12 = torso[attachment.Name]
          v11 = torso
        elseif rightArm and rightArm:FindFirstChild(attachment.Name) then
          v11 = rightArm
          v12 = rightArm[attachment.Name]
        end
      end

      local weld = new("Weld")
      weld.Part1 = handle

      if v12 and v11 then
        weld.Part0 = v11
        weld.C0 = v12.CFrame
        weld.C1 = attachment.CFrame
      else
        local rightArm2 = p3:FindFirstChild("Right Arm")

        if rightArm2 then
          weld.Part0 = rightArm2
          weld.C0 = new2(0, -1, 0) * angles(rad(-90), 0, 0)
        end
      end

      if weld.Part0 then
        weld.Parent = handle
      end

      return
    end
  end

  local function f3(p5)
    local character = localPlayer.Character
    local f4

    if not character then
      return
    else
      local v13 = f1(p5)

      if not v13 then
        sendNotification("Failed to load item ID: " .. tostring(p5), 3)
        return
      end

      function f4(p6)
        if p6:IsA("Accessory") or p6:IsA("Hat") then
          f2(character, p6)
          sendNotification("Accessory Equipped!", 3)
        elseif p6:IsA("Tool") then
          p6.Parent = character
          sendNotification("Tool Equipped!", 3)
        elseif p6:IsA("Shirt") or p6:IsA("Pants") or p6:IsA("ShirtGraphic")
          or p6:IsA("BodyColors") or p6:IsA("CharacterMesh") then
          local findFirstChildOfClass = character:FindFirstChildOfClass(p6.ClassName)

          if findFirstChildOfClass then
            findFirstChildOfClass:Destroy()
          end

          p6.Parent = character
          sendNotification("Clothing Equipped!", 3)
        elseif p6:IsA("Model") then
          local v14 = false
          local getChildren = p6:GetChildren()

          for i = 1, #getChildren do
            local v15 = getChildren[i]

            if v15:IsA("Accessory") or v15:IsA("Hat") or v15:IsA("Tool") or v15:IsA("Shirt")
              or v15:IsA("Pants") then
              f4(v15)
              v14 = true
            end
          end

          if not v14 then
            p6.Parent = character
            local primaryPart = p6.PrimaryPart or p6:FindFirstChildWhichIsA("BasePart")

            if primaryPart then
              primaryPart.Anchored = false
              primaryPart.CanCollide = false

              local weld2 = new("Weld")
              weld2.Part0 = character:FindFirstChild("Head") or character.PrimaryPart
              weld2.Part1 = primaryPart
              weld2.C0 = new2(0, 0, 0)
              weld2.Parent = primaryPart
            end

            sendNotification("Model Attached!", 3)
          end
        else
          p6.Parent = character
        end
      end

      f4(v13)

      return
    end
  end

  local function f5(p7, p8, p9, p10)
    if getgenv().SkinChangerLoops[p7.Name] then
      getgenv().SkinChangerLoops[p7.Name]:Disconnect()
    end

    local v16 = {}
    local v17 = {}

    local function f6(p11)
      local getChildren2 = p11:GetChildren()

      for j = 1, #getChildren2 do
        local v18 = getChildren2[j]

        if v18:IsA("Decal") and v18.Name ~= "face" or v18:IsA("Texture") then
          v18:Destroy()
        end
      end
    end

    for key2, value2 in pairs(p9) do
      local findFirstChild = p8:FindFirstChild(key2)

      if findFirstChild and findFirstChild:IsA("BasePart") then
        f6(findFirstChild)

        insert(v17, (findFirstChild.ChildAdded:Connect(function(child)
          if child:IsA("Decal") and child.Name ~= "face" or child:IsA("Texture") then
            task.defer(function()
              if child.Parent then
                child:Destroy()
              end
            end)
          end
        end)))

        v16[#v16 + 1] = {
          Instance = findFirstChild,
          IsHead = key2 == "Head",
          Color = value2,
          Mesh = findFirstChild:FindFirstChildOfClass("SpecialMesh"),
        }
      end
    end

    local v19 = getgenv()
    local renderStepped = runService.RenderStepped

    v19.SkinChangerLoops[p7.Name] = renderStepped:Connect(function()
      if not p8 or not p8.Parent or not p7 or not p7.Parent then
        if getgenv().SkinChangerLoops[p7.Name] then
          getgenv().SkinChangerLoops[p7.Name]:Disconnect()
          getgenv().SkinChangerLoops[p7.Name] = nil
        end

        return
      end

      for k = 1, #v16 do
        local v20 = v16[k]
        local instance = v20.Instance

        if instance.Color ~= v20.Color then
          instance.Color = v20.Color
          instance.Material = Enum.Material.SmoothPlastic
        end

        local mesh = v20.Mesh

        if mesh and mesh.Parent then
          if v20.IsHead then
            if p10 and p10 ~= "" then
              if mesh.TextureId ~= p10 then
                mesh.TextureId = p10
              end
            elseif mesh.TextureId ~= "" then
              mesh.TextureId = ""
            end
          elseif mesh.TextureId ~= "" then
            mesh.TextureId = ""
          end

          if mesh.VertexColor ~= new3(1, 1, 1) then
            mesh.VertexColor = new3(1, 1, 1)
          end
        end
      end
    end)
  end

  local function f7(p12)
    if not p12 or v8[p12] then
      return
    else
      local v21 = {
        meshes = {},
        clothes = {},
        accessories = {},
        bodyColors = nil,
        faceTexture = nil,
        headMesh = nil,
      }

      local getChildren3 = p12:GetChildren()

      for m = 1, #getChildren3 do
        local v22 = getChildren3[m]

        if v22:IsA("CharacterMesh") then
          insert(v21.meshes, v22:Clone())
        elseif v22:IsA("Shirt") or v22:IsA("Pants") or v22:IsA("ShirtGraphic") then
          insert(v21.clothes, v22:Clone())
        elseif v22:IsA("Accessory") or v22:IsA("Hat") then
          insert(v21.accessories, v22:Clone())
        elseif v22:IsA("BodyColors") then
          v21.bodyColors = v22:Clone()
        end
      end

      local head2 = p12:FindFirstChild("Head")

      if head2 then
        local face = head2:FindFirstChild("face") or head2:FindFirstChildOfClass("Decal")

        if face then
          v21.faceTexture = face.Texture
        end

        local specialMesh = head2:FindFirstChildOfClass("SpecialMesh")

        if specialMesh then
          v21.headMesh = specialMesh:Clone()
        end
      end

      v8[p12] = v21
      return
    end
  end

  local function f8(p13)
    if not p13 then
      return
    else
      local v23 = v8[p13]

      if not v23 then
        return
      else
        local getChildren4 = p13:GetChildren()

        for n = 1, #getChildren4 do
          local v24 = getChildren4[n]

          if v24:IsA("CharacterMesh") or v24:IsA("Shirt") or v24:IsA("Pants")
            or v24:IsA("ShirtGraphic") or v24:IsA("Accessory") or v24:IsA("Hat")
            or v24:IsA("BodyColors") then
            v24:Destroy()
          end
        end

        for i6 = 1, #v23.meshes do
          local v25 = v23.meshes[i6]
          v25:Clone().Parent = p13
        end

        for i7 = 1, #v23.clothes do
          local v26 = v23.clothes[i7]
          v26:Clone().Parent = p13
        end

        for i8 = 1, #v23.accessories do
          local v27 = v23.accessories[i8]
          v27:Clone().Parent = p13
        end

        if v23.bodyColors then
          local bodyColors = v23.bodyColors
          bodyColors:Clone().Parent = p13
        end

        local head3 = p13:FindFirstChild("Head")

        if head3 then
          local face2 = head3:FindFirstChild("face") or head3:FindFirstChildOfClass("Decal")

          if not face2 then
            face2 = new("Decal", head3)
            face2.Name = "face"
          end

          face2.Texture = v23.faceTexture or "rbxasset://textures/face.png"
          local specialMesh2 = head3:FindFirstChildOfClass("SpecialMesh")

          if specialMesh2 then
            specialMesh2:Destroy()
          end

          if v23.headMesh then
            local headMesh = v23.headMesh
            headMesh:Clone().Parent = head3
          else
            new("SpecialMesh", head3).Scale = new3(1.25, 1.25, 1.25)
          end
        end

        return
      end
    end
  end

  local v28 = false
  local clone, clone2, clone3, clone4

  local function f9()
    if v28 then
      return
    end

    v28 = true

    pcall(function()
      local character2 = localPlayer.Character

      if not character2 then
        return
      else
        local total = 0

        while character2 and character2.Parent ~= workspace and total < 3 do
          task.wait(0.1)
          total = total + 0.1
        end

        if not character2 or character2.Parent ~= workspace then
          return
        else
          local head4 = character2:FindFirstChild("Head") or character2:WaitForChild("Head", 5)

          local torso2 = character2:FindFirstChild("Torso")
            or character2:WaitForChild("Torso", 5)

          if not head4 or not torso2 then
            return
          else
            if not localPlayer:HasAppearanceLoaded() then
              pcall(function() localPlayer.CharacterAppearanceLoaded:Wait() end)
            end

            task.wait(0.1)

            if getgenv().SkinChangerLoops[localPlayer.Name] then
              getgenv().SkinChangerLoops[localPlayer.Name]:Disconnect()
              getgenv().SkinChangerLoops[localPlayer.Name] = nil
            end

            f7(character2)

            if v2.SkinUserId then
              local v29, v30 = pcall(function()
                return players:GetHumanoidDescriptionFromUserId(v2.SkinUserId)
              end)

              if v29 and v30 then
                local v31 = {
                  Head = v30.HeadColor,
                  Torso = v30.TorsoColor,
                  ["Left Arm"] = v30.LeftArmColor,
                  ["Right Arm"] = v30.RightArmColor,
                  ["Left Leg"] = v30.LeftLegColor,
                  ["Right Leg"] = v30.RightLegColor,
                }

                local assetSource = players:CreateHumanoidModelFromDescription(
                  v30, Enum.HumanoidRigType.R6
                )

                assetSource.Name = "AssetSource"
                assetSource.Parent = workspace
                assetSource:PivotTo(new2(0, -500, 0))

                task.wait(0.5)

                if character2 and character2.Parent then
                  local textureId = ""
                  local specialMesh3 = assetSource.Head:FindFirstChildOfClass("SpecialMesh")

                  if specialMesh3 then
                    textureId = specialMesh3.TextureId
                  end

                  local getChildren5 = character2:GetChildren()

                  for i9 = 1, #getChildren5 do
                    local v32 = getChildren5[i9]

                    if v32:IsA("Accessory") or v32:IsA("Hat") or v32:IsA("Shirt")
                      or v32:IsA("Pants") or v32:IsA("ShirtGraphic") or v32:IsA("CharacterMesh")
                      or v32:IsA("BodyColors") then
                      v32:Destroy()
                    end
                  end

                  if head4:FindFirstChild("face") then
                    head4.face:Destroy()
                  end

                  local specialMesh4 = head4:FindFirstChildOfClass("SpecialMesh")

                  if not specialMesh4 then
                    specialMesh4 = new("SpecialMesh", head4)
                  end

                  if specialMesh3 then
                    specialMesh4.MeshType = specialMesh3.MeshType
                    specialMesh4.MeshId = specialMesh3.MeshId
                    specialMesh4.Scale = specialMesh3.Scale
                    specialMesh4.TextureId = textureId
                  else
                    specialMesh4.MeshType = Enum.MeshType.Head
                    specialMesh4.MeshId = ""
                    specialMesh4.Scale = new3(1.25, 1.25, 1.25)
                    specialMesh4.TextureId = ""
                  end

                  local v33 = {}
                  specialMesh4.VertexColor = new3(1, 1, 1)
                  local getChildren6 = assetSource:GetChildren()

                  for i10 = 1, #getChildren6 do
                    local v34 = getChildren6[i10]

                    if v34:IsA("CharacterMesh") or v34:IsA("Shirt") or v34:IsA("Pants")
                      or v34:IsA("ShirtGraphic") then
                      v34:Clone().Parent = character2
                    elseif v34:IsA("Accessory") then
                      insert(v33, v34)
                    end
                  end

                  local face3 = new("Decal")
                  face3.Name = "face"

                  local face4 = assetSource.Head:FindFirstChild("face")

                  if face4 then
                    face3.Texture = face4.Texture
                  elseif v30.Face and v30.Face > 0 then
                    face3.Texture = "rbxassetid://" .. v30.Face
                  else
                    face3.Texture = "rbxasset://textures/face.png"
                  end

                  face3.Parent = head4

                  local bodyColors2 = new("BodyColors")
                  bodyColors2.HeadColor3 = v30.HeadColor
                  bodyColors2.TorsoColor3 = v30.TorsoColor
                  bodyColors2.LeftArmColor3 = v30.LeftArmColor
                  bodyColors2.RightArmColor3 = v30.RightArmColor
                  bodyColors2.LeftLegColor3 = v30.LeftLegColor
                  bodyColors2.RightLegColor3 = v30.RightLegColor
                  bodyColors2.Parent = character2

                  f5(localPlayer, character2, v31, textureId)

                  for i11 = 1, #v33 do
                    f2(character2, v33[i11]:Clone())
                  end
                end

                assetSource:Destroy()
              end
            elseif v2.BundleId then
              local v35, v36 = pcall(function()
                return assetService:GetBundleDetailsAsync(v2.BundleId)
              end)

              if v35 and v36 and v36.Items then
                local v37 = nil
                local items = v36.Items

                for i12 = 1, #items do
                  local v38 = items[i12]

                  if v38.Type == "UserOutfit" then
                    local v39, v40 = pcall(function()
                      return players:GetHumanoidDescriptionFromOutfitId(v38.Id)
                    end)

                    if v39 and v40 then
                      v37 = v40
                      break
                    end
                  end
                end

                if v37 then
                  local v41 = {
                    Head = v37.HeadColor,
                    Torso = v37.TorsoColor,
                    ["Left Arm"] = v37.LeftArmColor,
                    ["Right Arm"] = v37.RightArmColor,
                    ["Left Leg"] = v37.LeftLegColor,
                    ["Right Leg"] = v37.RightLegColor,
                  }

                  local assetSource2 = players:CreateHumanoidModelFromDescription(
                    v37, Enum.HumanoidRigType.R6
                  )

                  assetSource2.Name = "AssetSource"
                  assetSource2.Parent = workspace
                  assetSource2:PivotTo(new2(0, -500, 0))

                  task.wait(0.5)

                  if character2 and character2.Parent then
                    local textureId2 = ""

                    if assetSource2.Head:FindFirstChildOfClass("SpecialMesh") then
                      textureId2 = assetSource2.Head:FindFirstChildOfClass("SpecialMesh").TextureId
                    end

                    local getChildren7 = character2:GetChildren()

                    for i13 = 1, #getChildren7 do
                      local v42 = getChildren7[i13]

                      if v42:IsA("Accessory") or v42:IsA("Hat") or v42:IsA("Shirt")
                        or v42:IsA("Pants") or v42:IsA("ShirtGraphic")
                        or v42:IsA("CharacterMesh") or v42:IsA("BodyColors") then
                        v42:Destroy()
                      end
                    end

                    if head4:FindFirstChild("face") then
                      head4.face:Destroy()
                    end

                    local specialMesh5 = assetSource2.Head:FindFirstChildOfClass("SpecialMesh")
                    local specialMesh6 = head4:FindFirstChildOfClass("SpecialMesh")

                    if specialMesh5 then
                      if not specialMesh6 then
                        specialMesh6 = new("SpecialMesh", head4)
                      end

                      specialMesh6.MeshType = Enum.MeshType.FileMesh
                      specialMesh6.MeshId = specialMesh5.MeshId
                      specialMesh6.Scale = specialMesh5.Scale
                      specialMesh6.TextureId = textureId2
                      specialMesh6.VertexColor = new3(1, 1, 1)
                    end

                    local v43 = {}
                    local getChildren8 = assetSource2:GetChildren()

                    for i14 = 1, #getChildren8 do
                      local v44 = getChildren8[i14]

                      if v44:IsA("CharacterMesh") or v44:IsA("Shirt") or v44:IsA("Pants")
                        or v44:IsA("ShirtGraphic") then
                        v44:Clone().Parent = character2
                      elseif v44.Name == "Head" and v44:FindFirstChild("face") then
                        local face5 = v44.face
                        face5:Clone().Parent = head4
                      elseif v44:IsA("Accessory") then
                        insert(v43, v44)
                      end
                    end

                    local bodyColors3 = new("BodyColors")
                    bodyColors3.HeadColor3 = v37.HeadColor
                    bodyColors3.TorsoColor3 = v37.TorsoColor
                    bodyColors3.LeftArmColor3 = v37.LeftArmColor
                    bodyColors3.RightArmColor3 = v37.RightArmColor
                    bodyColors3.LeftLegColor3 = v37.LeftLegColor
                    bodyColors3.RightLegColor3 = v37.RightLegColor
                    bodyColors3.Parent = character2

                    f5(localPlayer, character2, v41, textureId2)

                    for i15 = 1, #v43 do
                      f2(character2, v43[i15]:Clone())
                    end
                  end

                  assetSource2:Destroy()
                end
              end
            else
              f8(character2)
            end

            if v2.Headless then
              if head4 then
                if not v7[character2] then
                  v7[character2] = {
                    mesh = head4:FindFirstChildOfClass("SpecialMesh")
                      and head4:FindFirstChildOfClass("SpecialMesh"):Clone(),
                    face = (head4:FindFirstChild("face") or head4:FindFirstChildOfClass("Decal"))
                      and (head4:FindFirstChild("face") or head4:FindFirstChildOfClass("Decal")):Clone(),
                  }
                end

                local specialMesh7 = head4:FindFirstChildOfClass("SpecialMesh")

                if specialMesh7 then
                  specialMesh7:Destroy()
                end

                local face6 = head4:FindFirstChild("face")

                local decal = face6
                decal = face6 or head4:FindFirstChildOfClass("Decal")

                if decal then
                  decal:Destroy()
                end

                if clone then
                  local v45 = clone
                  v45:Clone().Parent = head4
                end
              end
            end

            local v46 = nil

            if v2.Korblox then
              v46 = clone2
            elseif v2.SkeletonLeg then
              v46 = clone3
            elseif v2.ZombieLeg then
              v46 = clone4
            end

            if v46 then
              local getChildren9 = character2:GetChildren()

              for i16 = 1, #getChildren9 do
                local v47 = getChildren9[i16]

                if v47:IsA("CharacterMesh") and v47.BodyPart == Enum.BodyPart.RightLeg then
                  v47:Destroy()
                end
              end

              v46:Clone().Parent = character2
            end

            if v2.RoyalScepter then
              local royalScepterAccessory = character2:FindFirstChild("RoyalScepterAccessory")

              if royalScepterAccessory then
                royalScepterAccessory:Destroy()
              end

              local royalScepterAccessory2 = f1(123021068422074)

              if royalScepterAccessory2 then
                royalScepterAccessory2.Name = "RoyalScepterAccessory"
                f2(character2, royalScepterAccessory2)
              end
            end

            if v2.MysteriousArrow then
              local mysteriousArrowAccessory = character2:FindFirstChild("MysteriousArrowAccessory")

              if mysteriousArrowAccessory then
                mysteriousArrowAccessory:Destroy()
              end

              local mysteriousArrowAccessory2 = f1(100766397788630)

              if mysteriousArrowAccessory2 then
                mysteriousArrowAccessory2.Name = "MysteriousArrowAccessory"
                f2(character2, mysteriousArrowAccessory2)
              end
            end

            return
          end
        end
      end
    end)

    v28 = false
  end

  local connect

  local function f10()
    if connect then
      connect:Disconnect()
    end

    connect = localPlayer.CharacterAdded:Connect(function() task.spawn(f9) end)
  end

  f10()

  local v48 = localPlayer
  local v49

  local function f11(p14, p15)
    if p14 == localPlayer then
      v2.SkinUserId = p15
      v2.BundleId = nil

      if v49 then
        local v50 = v3[v49]

        if v50 then
          v50.SetVisual(false)
        end

        v49 = nil
      end

      task.spawn(function()
        f9()
        sendNotification("Skin Applied Successfully!", 3)
      end)
    else
      task.spawn(function()
        local character3 = p14.Character

        if not character3 then
          return
        else
          local v51, v52 = pcall(function()
            return players:GetHumanoidDescriptionFromUserId(p15)
          end)

          if not v51 or not v52 then
            sendNotification("Failed to load skin for " .. p14.Name, 3)
            return
          else
            local v53 = {
              Head = v52.HeadColor,
              Torso = v52.TorsoColor,
              ["Left Arm"] = v52.LeftArmColor,
              ["Right Arm"] = v52.RightArmColor,
              ["Left Leg"] = v52.LeftLegColor,
              ["Right Leg"] = v52.RightLegColor,
            }

            local assetSource3 = players:CreateHumanoidModelFromDescription(
              v52, Enum.HumanoidRigType.R6
            )

            assetSource3.Name = "AssetSource"
            assetSource3.Parent = workspace
            assetSource3:PivotTo(new2(0, -500, 0))

            task.wait(0.5)

            if character3 and character3.Parent then
              local textureId3 = ""
              local specialMesh8 = assetSource3.Head:FindFirstChildOfClass("SpecialMesh")

              if specialMesh8 then
                textureId3 = specialMesh8.TextureId
              end

              local head5 = character3:FindFirstChild("Head")

              if head5 then
                f7(character3)
                local getChildren10 = character3:GetChildren()

                for i17 = 1, #getChildren10 do
                  local v54 = getChildren10[i17]

                  if v54:IsA("Accessory") or v54:IsA("Hat") or v54:IsA("Shirt")
                    or v54:IsA("Pants") or v54:IsA("ShirtGraphic") or v54:IsA("CharacterMesh")
                    or v54:IsA("BodyColors") then
                    v54:Destroy()
                  end
                end

                if head5:FindFirstChild("face") then
                  head5.face:Destroy()
                end

                local specialMesh9 = head5:FindFirstChildOfClass("SpecialMesh")

                if not specialMesh9 then
                  specialMesh9 = new("SpecialMesh", head5)
                end

                if specialMesh8 then
                  specialMesh9.MeshType = specialMesh8.MeshType
                  specialMesh9.MeshId = specialMesh8.MeshId
                  specialMesh9.Scale = specialMesh8.Scale
                  specialMesh9.TextureId = textureId3
                else
                  specialMesh9.MeshType = Enum.MeshType.Head
                  specialMesh9.MeshId = ""
                  specialMesh9.Scale = new3(1.25, 1.25, 1.25)
                  specialMesh9.TextureId = ""
                end

                specialMesh9.VertexColor = new3(1, 1, 1)
                local getChildren11 = assetSource3:GetChildren()
                local v55 = {}

                for i18 = 1, #getChildren11 do
                  local v56 = getChildren11[i18]

                  if v56:IsA("CharacterMesh") or v56:IsA("Shirt") or v56:IsA("Pants")
                    or v56:IsA("ShirtGraphic") then
                    v56:Clone().Parent = character3
                  elseif v56:IsA("Accessory") then
                    insert(v55, v56)
                  end
                end

                local face7 = new("Decal")
                face7.Name = "face"

                local face8 = assetSource3.Head:FindFirstChild("face")

                if face8 then
                  face7.Texture = face8.Texture
                elseif v52.Face and v52.Face > 0 then
                  face7.Texture = "rbxassetid://" .. v52.Face
                else
                  face7.Texture = "rbxasset://textures/face.png"
                end

                face7.Parent = head5

                local bodyColors4 = new("BodyColors")
                bodyColors4.HeadColor3 = v52.HeadColor
                bodyColors4.TorsoColor3 = v52.TorsoColor
                bodyColors4.LeftArmColor3 = v52.LeftArmColor
                bodyColors4.RightArmColor3 = v52.RightArmColor
                bodyColors4.LeftLegColor3 = v52.LeftLegColor
                bodyColors4.RightLegColor3 = v52.RightLegColor
                bodyColors4.Parent = character3

                f5(p14, character3, v53, textureId3)

                for i19 = 1, #v55 do
                  f2(character3, v55[i19]:Clone())
                end
              end
            end

            assetSource3:Destroy()
            sendNotification("Skin Applied to " .. p14.Name, 3)
            return
          end
        end
      end)
    end
  end

  local frame = new("Frame")
  frame.Size = UDim2.new(0, 260, 0, 130)
  frame.AnchorPoint = Vector2.new(0.5, 0.5)
  frame.Position = UDim2.new(0.5, 0, 0.5, 0)
  frame.BackgroundColor3 = Color3.new(0, 0, 0)
  frame.BackgroundTransparency = 0.15
  frame.BorderSizePixel = 0
  frame.ZIndex = 11
  frame.Visible = false
  frame.Parent = modalOverlay

  local uiStroke = new("UIStroke")
  uiStroke.Color = Color3.fromRGB(40, 40, 40)
  uiStroke.Parent = frame

  local frame2 = new("Frame")
  frame2.Size = UDim2.new(1, 0, 0, 2)
  frame2.BackgroundColor3 = theme.Accent
  frame2.BorderSizePixel = 0
  frame2.ZIndex = 12
  frame2.Parent = frame

  applyGradient(frame2, theme.Accent, theme.AccentDark, 0)

  local textLabel = new("TextLabel")
  textLabel.Parent = frame
  textLabel.Text = "FOUND"
  textLabel.Font = theme.Font
  textLabel.TextSize = 14
  textLabel.TextColor3 = theme.Accent
  textLabel.Size = UDim2.new(1, 0, 0, 35)
  textLabel.BackgroundTransparency = 1
  textLabel.ZIndex = 12

  local imageLabel = new("ImageLabel")
  imageLabel.Size = UDim2.new(0, 46, 0, 46)
  imageLabel.Position = UDim2.new(0, 20, 0, 35)
  imageLabel.BackgroundColor3 = theme.SwitchOff
  imageLabel.ZIndex = 12
  imageLabel.Parent = frame

  new("UICorner", imageLabel).CornerRadius = UDim.new(0, 6)

  local textLabel2 = new("TextLabel")
  textLabel2.Text = "Name"
  textLabel2.Size = UDim2.new(1, -80, 0, 46)
  textLabel2.Position = UDim2.new(0, 75, 0, 35)
  textLabel2.BackgroundTransparency = 1
  textLabel2.TextColor3 = theme.Text
  textLabel2.Font = Enum.Font.Gotham
  textLabel2.TextSize = 13
  textLabel2.TextXAlignment = Enum.TextXAlignment.Left
  textLabel2.ZIndex = 12
  textLabel2.Parent = frame

  local textButton = new("TextButton")
  textButton.Text = "Apply"
  textButton.Size = UDim2.new(0, 100, 0, 28)
  textButton.Position = UDim2.new(0, 20, 0, 90)
  textButton.BackgroundColor3 = theme.Accent
  textButton.TextColor3 = Color3.new(0, 0, 0)
  textButton.Font = theme.Font
  textButton.TextSize = 12
  textButton.ZIndex = 12
  textButton.Parent = frame

  new("UICorner", textButton).CornerRadius = UDim.new(0, 4)
  applyGradient(textButton, theme.Accent, theme.AccentDark, 90)

  local textButton2 = new("TextButton")
  textButton2.Text = "Cancel"
  textButton2.Size = UDim2.new(0, 100, 0, 28)
  textButton2.Position = UDim2.new(1, -120, 0, 90)
  textButton2.BackgroundColor3 = Color3.new(0, 0, 0)
  textButton2.BackgroundTransparency = 0.45
  textButton2.TextColor3 = theme.TextDark
  textButton2.Font = theme.Font
  textButton2.TextSize = 12
  textButton2.ZIndex = 12
  textButton2.Parent = frame

  new("UICorner", textButton2).CornerRadius = UDim.new(0, 4)
  new("UIStroke", textButton2).Color = Color3.fromRGB(40, 40, 40)

  local v57, v58

  textButton2.MouseButton1Click:Connect(function()
    modalOverlay.Visible = false
    frame.Visible = false
    v57 = nil
    v58 = nil
  end)

  textButton.MouseButton1Click:Connect(function()
    if v57 then
      if v58 == "Skin" then
        f11(v48, v57)
      elseif v58 == "Bundle" then
        if v49 then
          local v59 = v3[v49]

          if v59 then
            v59.SetVisual(false)
          end
        end

        v49 = v57

        v2.BundleId = v57
        v2.SkinUserId = nil

        task.spawn(f9)
      elseif v58 == "Accessory" then
        f3(v57)
      end

      modalOverlay.Visible = false
      frame.Visible = false
    end
  end)

  local function f12(parent, text, image, p16, p17)
    local v60 = p16 or false

    local textButton3 = new("TextButton")
    textButton3.BackgroundColor3 = Color3.new(0, 0, 0)
    textButton3.BackgroundTransparency = 0.45
    textButton3.Text = ""
    textButton3.Parent = parent

    new("UICorner", textButton3).CornerRadius = UDim.new(0, 6)

    local uiStroke2 = new("UIStroke")
    uiStroke2.Color = Color3.fromRGB(40, 40, 40)
    uiStroke2.Thickness = 1
    uiStroke2.Parent = textButton3

    local imageLabel2 = new("ImageLabel")
    imageLabel2.Size = UDim2.new(0, 28, 0, 28)
    imageLabel2.Position = UDim2.new(0, 7, 0.5, -14)
    imageLabel2.BackgroundColor3 = theme.SwitchOff
    imageLabel2.BackgroundTransparency = 0.5
    imageLabel2.Image = image
    imageLabel2.Parent = textButton3

    new("UICorner", imageLabel2).CornerRadius = UDim.new(0, 6)

    local textLabel3 = new("TextLabel")
    textLabel3.Size = UDim2.new(1, -40, 1, 0)
    textLabel3.Position = UDim2.new(0, 36, 0, 0)
    textLabel3.BackgroundTransparency = 1
    textLabel3.Text = text
    textLabel3.Font = theme.Font
    textLabel3.TextScaled = true

    local v61 = new("UITextSizeConstraint", textLabel3)
    v61.MinTextSize = 7
    v61.MaxTextSize = 11

    textLabel3.TextColor3 = theme.TextDark
    textLabel3.TextXAlignment = Enum.TextXAlignment.Left
    textLabel3.Parent = textButton3

    local frame3 = new("Frame")
    frame3.Size = UDim2.new(0, 6, 0, 6)
    frame3.Position = UDim2.new(1, -12, 0, 6)
    frame3.BackgroundColor3 = theme.Accent
    frame3.Visible = false
    frame3.Parent = textButton3

    new("UICorner", frame3).CornerRadius = UDim.new(1, 0)
    applyGradient(frame3, theme.Accent, theme.AccentDark, 90)

    local function f13(p18)
      if v60 then
        tweenService:Create(uiStroke2, TweenInfo.new(0.2), { Color = theme.Accent }):Play()
        tweenService:Create(textLabel3, TweenInfo.new(0.2), { TextColor3 = theme.Text }):Play()
        frame3.Visible = true
      else
        tweenService:Create(uiStroke2, TweenInfo.new(0.2), {
          Color = Color3.fromRGB(40, 40, 40),
        }):Play()

        tweenService:Create(textLabel3, TweenInfo.new(0.2), { TextColor3 = theme.TextDark }):Play()
        frame3.Visible = false
      end

      if p18 then
        pcall(p17, v60)
      end
    end

    textButton3.MouseEnter:Connect(function()
      if not v60 then
        tweenService:Create(uiStroke2, TweenInfo.new(0.2), {
          Color = Color3.fromRGB(80, 80, 80),
        }):Play()
      end
    end)

    textButton3.MouseLeave:Connect(function()
      if not v60 then
        tweenService:Create(uiStroke2, TweenInfo.new(0.2), {
          Color = Color3.fromRGB(40, 40, 40),
        }):Play()
      end
    end)

    textButton3.MouseButton1Click:Connect(function()
      v60 = not v60
      f13(true)
    end)

    f13(false)

    if v60 then
      task.spawn(function() pcall(p17, v60) end)
    end

    return {
      Set = function(p19)
        v60 = p19
        f13(true)
      end,
    }
  end

  local function f14(p20, p21)
    local v62 = false
    local id = p21.Id

    local indicator = new("Frame")
    indicator.Name = "Indicator"
    indicator.Size = UDim2.new(0, 6, 0, 6)
    indicator.Position = UDim2.new(1, -12, 0, 6)
    indicator.BackgroundColor3 = theme.Accent
    indicator.Visible = false
    indicator.Parent = p20

    new("UICorner", indicator).CornerRadius = UDim.new(1, 0)
    applyGradient(indicator, theme.Accent, theme.AccentDark, 90)

    local function f15(p22)
      v62 = p22
      local uiStroke3 = p20:FindFirstChildOfClass("UIStroke")
      local textLabel4 = p20:FindFirstChildWhichIsA("TextLabel")

      if uiStroke3 and textLabel4 then
        if p22 then
          tweenService:Create(uiStroke3, TweenInfo.new(0.2), { Color = theme.Accent }):Play()
          tweenService:Create(textLabel4, TweenInfo.new(0.2), { TextColor3 = theme.Text }):Play()
          indicator.Visible = true
        else
          tweenService:Create(uiStroke3, TweenInfo.new(0.2), {
            Color = Color3.fromRGB(40, 40, 40),
          }):Play()

          tweenService:Create(textLabel4, TweenInfo.new(0.2), { TextColor3 = theme.TextDark }):Play()
          indicator.Visible = false
        end
      end
    end

    local function f16(p23)
      if p23 then
        if v49 and v49 ~= id then
          local v63 = v3[v49]

          if v63 then
            v63.SetVisual(false)
          end
        end

        v49 = id

        v2.BundleId = id
        v2.SkinUserId = nil
      elseif v49 == id then
        v49 = nil
        v2.BundleId = nil
      end

      task.spawn(f9)
    end

    p20.MouseButton1Click:Connect(function()
      v62 = not v62
      f15(v62)
      f16(v62)
    end)

    p20.MouseEnter:Connect(function()
      if not v62 then
        local uiStroke4 = p20:FindFirstChildOfClass("UIStroke")

        if uiStroke4 then
          tweenService:Create(uiStroke4, TweenInfo.new(0.2), {
            Color = Color3.fromRGB(80, 80, 80),
          }):Play()
        end
      end
    end)

    p20.MouseLeave:Connect(function()
      if not v62 then
        local uiStroke5 = p20:FindFirstChildOfClass("UIStroke")

        if uiStroke5 then
          tweenService:Create(uiStroke5, TweenInfo.new(0.2), {
            Color = Color3.fromRGB(40, 40, 40),
          }):Play()
        end
      end
    end)

    v3[id] = {
      SetVisual = function(p24)
        v62 = p24
        f15(p24)
      end,
      Action = f16,
    }
  end

  local columnsContainer = new("Frame")
  columnsContainer.Name = "ColumnsContainer"
  columnsContainer.Size = UDim2.new(1, 0, 0, 0)
  columnsContainer.AutomaticSize = Enum.AutomaticSize.Y
  columnsContainer.BackgroundTransparency = 1
  columnsContainer.LayoutOrder = 1
  columnsContainer.Parent = page

  local uiListLayout = new("UIListLayout")
  uiListLayout.FillDirection = Enum.FillDirection.Horizontal
  uiListLayout.Padding = UDim.new(0, 12)
  uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
  uiListLayout.Parent = columnsContainer

  local leftCol = new("Frame")
  leftCol.Name = "LeftCol"
  leftCol.Size = UDim2.new(0.5, -6, 0, 0)
  leftCol.AutomaticSize = Enum.AutomaticSize.Y
  leftCol.BackgroundTransparency = 1
  leftCol.Parent = columnsContainer

  local uiListLayout2 = new("UIListLayout")
  uiListLayout2.Padding = UDim.new(0, 10)
  uiListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
  uiListLayout2.Parent = leftCol

  local rightCol = new("Frame")
  rightCol.Name = "RightCol"
  rightCol.Size = UDim2.new(0.5, -6, 0, 0)
  rightCol.AutomaticSize = Enum.AutomaticSize.Y
  rightCol.BackgroundTransparency = 1
  rightCol.Parent = columnsContainer

  local uiListLayout3 = new("UIListLayout")
  uiListLayout3.Padding = UDim.new(0, 10)
  uiListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
  uiListLayout3.Parent = rightCol

  local categoryBoxBundleChanger = new("Frame")
  categoryBoxBundleChanger.Name = "CategoryBox_BundleChanger"
  categoryBoxBundleChanger.Size = UDim2.new(1, 0, 0, 0)
  categoryBoxBundleChanger.AutomaticSize = Enum.AutomaticSize.Y
  categoryBoxBundleChanger.BackgroundColor3 = Color3.new(0, 0, 0)
  categoryBoxBundleChanger.BackgroundTransparency = 0.45
  categoryBoxBundleChanger.BorderSizePixel = 0
  categoryBoxBundleChanger.Parent = leftCol

  new("UICorner", categoryBoxBundleChanger).CornerRadius = UDim.new(0, 6)

  local uiStroke6 = new("UIStroke")
  uiStroke6.Color = Color3.fromRGB(40, 40, 40)
  uiStroke6.Thickness = 1
  uiStroke6.Parent = categoryBoxBundleChanger

  local uiListLayout4 = new("UIListLayout")
  uiListLayout4.SortOrder = Enum.SortOrder.LayoutOrder
  uiListLayout4.Padding = UDim.new(0, 8)
  uiListLayout4.Parent = categoryBoxBundleChanger

  local uiPadding = new("UIPadding")
  uiPadding.PaddingTop = UDim.new(0, 8)
  uiPadding.PaddingBottom = UDim.new(0, 8)
  uiPadding.PaddingLeft = UDim.new(0, 10)
  uiPadding.PaddingRight = UDim.new(0, 10)
  uiPadding.Parent = categoryBoxBundleChanger

  local headerContainer = new("Frame")
  headerContainer.Name = "HeaderContainer"
  headerContainer.Size = UDim2.new(1, 0, 0, 20)
  headerContainer.BackgroundTransparency = 1
  headerContainer.Parent = categoryBoxBundleChanger

  local textLabel5 = new("TextLabel")
  textLabel5.Size = UDim2.new(1, 0, 1, 0)
  textLabel5.BackgroundTransparency = 1
  textLabel5.Text = "Bundle Changer"
  textLabel5:SetAttribute("OriginalText", "Bundle Changer")
  textLabel5.Font = theme.Font
  textLabel5.TextSize = 12
  textLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
  textLabel5.TextXAlignment = Enum.TextXAlignment.Left
  textLabel5.Parent = headerContainer

  local frame4 = new("Frame")
  frame4.Size = UDim2.new(1, 0, 0, 35)
  frame4.BackgroundColor3 = Color3.new(0, 0, 0)
  frame4.BackgroundTransparency = 0.45
  frame4.Parent = categoryBoxBundleChanger

  new("UICorner", frame4).CornerRadius = UDim.new(0, 6)

  local v64 = new("UIStroke", frame4)
  v64.Color = Color3.fromRGB(40, 40, 40)
  v64.Thickness = 1

  local textBox = new("TextBox")
  textBox.Size = UDim2.new(1, -40, 1, 0)
  textBox.Position = UDim2.new(0, 10, 0, 0)
  textBox.BackgroundTransparency = 1
  textBox.Text = ""
  textBox.PlaceholderText = "Bundle ID (Ex: 201)..."
  textBox.TextColor3 = theme.Text
  textBox.PlaceholderColor3 = theme.TextDark
  textBox.Font = theme.Font
  textBox.TextSize = 13
  textBox.TextXAlignment = Enum.TextXAlignment.Left
  textBox.Parent = frame4

  local imageButton = new("ImageButton")
  imageButton.Size = UDim2.new(0, 20, 0, 20)
  imageButton.Position = UDim2.new(1, -28, 0.5, -10)
  imageButton.BackgroundTransparency = 1
  imageButton.Image = "rbxassetid://104986431790017"
  imageButton.ImageColor3 = theme.Accent
  imageButton.ScaleType = Enum.ScaleType.Fit
  imageButton.Parent = frame4

  local function f17()
    local v65 = tonumber(textBox.Text)

    if v65 then
      task.spawn(function()
        local name = "Catalog Bundle"
        local v66, v67 = pcall(function() return marketplaceService:GetProductInfo(v65) end)

        if v66 and v67 then
          name = v67.Name
        end

        v57 = v65
        v58 = "Bundle"
        textLabel.Text = "BUNDLE FOUND"
        textLabel2.Text = name
        textButton.Text = "Apply Bundle"
        imageLabel.Image = "rbxthumb://type=BundleThumbnail&id=" .. v65 .. "&w=150&h=150"
        modalOverlay.Visible = true
        frame.Visible = true
      end)
    else
      sendNotification("Insira um ID de Bundle válido.", 3)
    end
  end

  local frame5 = new("Frame")
  frame5.Size = UDim2.new(1, 0, 0, 0)
  frame5.BackgroundTransparency = 1
  frame5.AutomaticSize = Enum.AutomaticSize.Y
  frame5.Parent = categoryBoxBundleChanger

  local uiGridLayout = new("UIGridLayout")
  uiGridLayout.CellSize = UDim2.new(0.5, -4, 0, 42)
  uiGridLayout.CellPadding = UDim2.new(0, 8, 0, 8)
  uiGridLayout.SortOrder = Enum.SortOrder.LayoutOrder
  uiGridLayout.Parent = frame5

  for v68, v69 in v1({
    { Name = "Headless", Id = 201 }, { Name = "Korblox", Id = 192 },
    { Name = "Skeleton", Id = 295 }, { Name = "Ice General", Id = 194 },
    { Name = "Gnomo", Id = 652 }, { Name = "Dr. Fia Tyfoid", Id = 512 },
  }) do
    local textButton4 = new("TextButton")
    textButton4.BackgroundColor3 = Color3.new(0, 0, 0)
    textButton4.BackgroundTransparency = 0.45
    textButton4.Text = ""
    textButton4.Parent = frame5

    new("UICorner", textButton4).CornerRadius = UDim.new(0, 6)

    local uiStroke7 = new("UIStroke")
    uiStroke7.Color = Color3.fromRGB(40, 40, 40)
    uiStroke7.Thickness = 1
    uiStroke7.Parent = textButton4

    local imageLabel3 = new("ImageLabel")
    imageLabel3.Size = UDim2.new(0, 28, 0, 28)
    imageLabel3.Position = UDim2.new(0, 7, 0.5, -14)
    imageLabel3.BackgroundColor3 = theme.SwitchOff
    imageLabel3.BackgroundTransparency = 0.5
    imageLabel3.Image = "rbxthumb://type=BundleThumbnail&id=" .. v69.Id .. "&w=150&h=150"
    imageLabel3.Parent = textButton4

    new("UICorner", imageLabel3).CornerRadius = UDim.new(0, 6)

    local textLabel6 = new("TextLabel")
    textLabel6.Size = UDim2.new(1, -40, 1, 0)
    textLabel6.Position = UDim2.new(0, 36, 0, 0)
    textLabel6.BackgroundTransparency = 1
    textLabel6.Text = v69.Name
    textLabel6.Font = theme.Font
    textLabel6.TextScaled = true

    local v70 = new("UITextSizeConstraint", textLabel6)
    v70.MinTextSize = 7
    v70.MaxTextSize = 11

    textLabel6.TextColor3 = theme.TextDark
    textLabel6.TextXAlignment = Enum.TextXAlignment.Left
    textLabel6.Parent = textButton4

    f14(textButton4, v69)
  end

  textBox.FocusLost:Connect(function(p25)
    if p25 then
      f17()
    end
  end)

  imageButton.MouseButton1Click:Connect(function() f17() end)

  local categoryBoxAccessoriesChanger = new("Frame")
  categoryBoxAccessoriesChanger.Name = "CategoryBox_AccessoriesChanger"
  categoryBoxAccessoriesChanger.Size = UDim2.new(1, 0, 0, 0)
  categoryBoxAccessoriesChanger.AutomaticSize = Enum.AutomaticSize.Y
  categoryBoxAccessoriesChanger.BackgroundColor3 = Color3.new(0, 0, 0)
  categoryBoxAccessoriesChanger.BackgroundTransparency = 0.45
  categoryBoxAccessoriesChanger.BorderSizePixel = 0
  categoryBoxAccessoriesChanger.Parent = rightCol

  new("UICorner", categoryBoxAccessoriesChanger).CornerRadius = UDim.new(0, 6)

  local uiStroke8 = new("UIStroke")
  uiStroke8.Color = Color3.fromRGB(40, 40, 40)
  uiStroke8.Thickness = 1
  uiStroke8.Parent = categoryBoxAccessoriesChanger

  local uiListLayout5 = new("UIListLayout")
  uiListLayout5.SortOrder = Enum.SortOrder.LayoutOrder
  uiListLayout5.Padding = UDim.new(0, 8)
  uiListLayout5.Parent = categoryBoxAccessoriesChanger

  local uiPadding2 = new("UIPadding")
  uiPadding2.PaddingTop = UDim.new(0, 8)
  uiPadding2.PaddingBottom = UDim.new(0, 8)
  uiPadding2.PaddingLeft = UDim.new(0, 10)
  uiPadding2.PaddingRight = UDim.new(0, 10)
  uiPadding2.Parent = categoryBoxAccessoriesChanger

  local headerContainer2 = new("Frame")
  headerContainer2.Name = "HeaderContainer"
  headerContainer2.Size = UDim2.new(1, 0, 0, 20)
  headerContainer2.BackgroundTransparency = 1
  headerContainer2.Parent = categoryBoxAccessoriesChanger

  local textLabel7 = new("TextLabel")
  textLabel7.Size = UDim2.new(1, 0, 1, 0)
  textLabel7.BackgroundTransparency = 1
  textLabel7.Text = "Accessories Changer"
  textLabel7:SetAttribute("OriginalText", "Accessories Changer")
  textLabel7.Font = theme.Font
  textLabel7.TextSize = 12
  textLabel7.TextColor3 = Color3.fromRGB(255, 255, 255)
  textLabel7.TextXAlignment = Enum.TextXAlignment.Left
  textLabel7.Parent = headerContainer2

  local customAssetInputContainer = new("Frame")
  customAssetInputContainer.Name = "CustomAssetInputContainer"
  customAssetInputContainer.Size = UDim2.new(1, 0, 0, 35)
  customAssetInputContainer.BackgroundColor3 = Color3.new(0, 0, 0)
  customAssetInputContainer.BackgroundTransparency = 0.45
  customAssetInputContainer.Parent = categoryBoxAccessoriesChanger

  new("UICorner", customAssetInputContainer).CornerRadius = UDim.new(0, 6)

  local v71 = new("UIStroke", customAssetInputContainer)
  v71.Color = Color3.fromRGB(40, 40, 40)
  v71.Thickness = 1

  local textBox2 = new("TextBox")
  textBox2.Size = UDim2.new(1, -40, 1, 0)
  textBox2.Position = UDim2.new(0, 10, 0, 0)
  textBox2.BackgroundTransparency = 1
  textBox2.Text = ""
  textBox2.PlaceholderText = "Asset/Accessory ID..."
  textBox2.TextColor3 = theme.Text
  textBox2.PlaceholderColor3 = theme.TextDark
  textBox2.Font = theme.Font
  textBox2.TextSize = 13
  textBox2.TextXAlignment = Enum.TextXAlignment.Left
  textBox2.Parent = customAssetInputContainer

  local imageButton2 = new("ImageButton")
  imageButton2.Size = UDim2.new(0, 20, 0, 20)
  imageButton2.Position = UDim2.new(1, -28, 0.5, -10)
  imageButton2.BackgroundTransparency = 1
  imageButton2.Image = "rbxassetid://104986431790017"
  imageButton2.ImageColor3 = theme.Accent
  imageButton2.ScaleType = Enum.ScaleType.Fit
  imageButton2.Parent = customAssetInputContainer

  local function f18()
    local v72 = tonumber(textBox2.Text)

    if v72 then
      task.spawn(function()
        local name2 = "Catalog Item"
        local v73, v74 = pcall(function() return marketplaceService:GetProductInfo(v72) end)

        if v73 and v74 then
          name2 = v74.Name
        end

        v57 = v72
        v58 = "Accessory"
        textLabel.Text = "EQUIP ITEM"
        textLabel2.Text = name2
        textButton.Text = "Equip"
        imageLabel.Image = "rbxthumb://type=Asset&id=" .. v72 .. "&w=150&h=150"
        modalOverlay.Visible = true
        frame.Visible = true
      end)
    else
      sendNotification("Insira um ID de Ativo válido.", 3)
    end
  end

  textBox2.FocusLost:Connect(function(p26)
    if p26 then
      f18()
    end
  end)

  imageButton2.MouseButton1Click:Connect(f18)

  local togglesGridContainer = new("Frame")
  togglesGridContainer.Name = "TogglesGridContainer"
  togglesGridContainer.Size = UDim2.new(1, 0, 0, 0)
  togglesGridContainer.BackgroundTransparency = 1
  togglesGridContainer.AutomaticSize = Enum.AutomaticSize.Y
  togglesGridContainer.Parent = categoryBoxAccessoriesChanger

  local uiGridLayout2 = new("UIGridLayout")
  uiGridLayout2.CellSize = UDim2.new(0.5, -4, 0, 42)
  uiGridLayout2.CellPadding = UDim2.new(0, 8, 0, 8)
  uiGridLayout2.SortOrder = Enum.SortOrder.LayoutOrder
  uiGridLayout2.Parent = togglesGridContainer

  v4.Headless = f12(togglesGridContainer, "Headless", "rbxthumb://type=BundleThumbnail&id=201&w=150&h=150", false, function(p27)
    v2.Headless = p27

    task.spawn(function()
      if p27 and not clone then
        local v75, v76 = pcall(function() return assetService:GetBundleDetailsAsync(201) end)

        if v75 and v76 and v76.Items then
          local v77 = nil
          local items2 = v76.Items

          for i20 = 1, #items2 do
            local v78 = items2[i20]

            if v78.Type == "UserOutfit" then
              local v79, v80 = pcall(function()
                return players:GetHumanoidDescriptionFromOutfitId(v78.Id)
              end)

              if v79 and v80 then
                v77 = v80
                break
              end
            end
          end

          if v77 then
            local humanoidModelFromDescription = players:CreateHumanoidModelFromDescription(
              v77, Enum.HumanoidRigType.R6
            )

            if humanoidModelFromDescription then
              local head6 = humanoidModelFromDescription:FindFirstChild("Head")

              if head6 then
                local specialMesh10 = head6:FindFirstChildOfClass("SpecialMesh")

                if specialMesh10 then
                  clone = specialMesh10:Clone()
                end
              end
            end

            humanoidModelFromDescription:Destroy()
          end
        end
      end

      f9()
    end)
  end)

  v4.Korblox = f12(togglesGridContainer, "Korblox", "rbxassetid://93791173513996", false, function(p28)
    v2.Korblox = p28

    if p28 then
      v2.SkeletonLeg = false
      v2.ZombieLeg = false

      if v4.SkeletonLeg then
        v4.SkeletonLeg.Set(false)
      end

      if v4.ZombieLeg then
        v4.ZombieLeg.Set(false)
      end
    end

    task.spawn(function()
      if p28 and not clone2 then
        local v81, v82 = pcall(function() return assetService:GetBundleDetailsAsync(192) end)

        if v81 and v82 and v82.Items then
          local v83 = nil
          local items3 = v82.Items

          for i21 = 1, #items3 do
            local v84 = items3[i21]

            if v84.Type == "UserOutfit" then
              local v85, v86 = pcall(function()
                return players:GetHumanoidDescriptionFromOutfitId(v84.Id)
              end)

              if v85 and v86 then
                v83 = v86
                break
              end
            end
          end

          if v83 then
            local humanoidModelFromDescription2 = players:CreateHumanoidModelFromDescription(
              v83, Enum.HumanoidRigType.R6
            )

            local getChildren12 = humanoidModelFromDescription2:GetChildren()

            for i22 = 1, #getChildren12 do
              local v87 = getChildren12[i22]

              if v87:IsA("CharacterMesh") and v87.BodyPart == Enum.BodyPart.RightLeg then
                clone2 = v87:Clone()
                break
              end
            end

            humanoidModelFromDescription2:Destroy()
          end
        end
      end

      f9()
    end)
  end)

  v4.SkeletonLeg = f12(togglesGridContainer, "Skeleton Leg", "rbxassetid://118599491782541", false, function(p29)
    v2.SkeletonLeg = p29

    if p29 then
      v2.Korblox = false
      v2.ZombieLeg = false

      if v4.Korblox then
        v4.Korblox.Set(false)
      end

      if v4.ZombieLeg then
        v4.ZombieLeg.Set(false)
      end
    end

    task.spawn(function()
      if p29 and not clone3 then
        local v88, v89 = pcall(function() return assetService:GetBundleDetailsAsync(295) end)

        if v88 and v89 and v89.Items then
          local v90 = nil
          local items4 = v89.Items

          for i23 = 1, #items4 do
            local v91 = items4[i23]

            if v91.Type == "UserOutfit" then
              local v92, v93 = pcall(function()
                return players:GetHumanoidDescriptionFromOutfitId(v91.Id)
              end)

              if v92 and v93 then
                v90 = v93
                break
              end
            end
          end

          if v90 then
            local humanoidModelFromDescription3 = players:CreateHumanoidModelFromDescription(
              v90, Enum.HumanoidRigType.R6
            )

            local getChildren13 = humanoidModelFromDescription3:GetChildren()

            for i24 = 1, #getChildren13 do
              local v94 = getChildren13[i24]

              if v94:IsA("CharacterMesh") and v94.BodyPart == Enum.BodyPart.RightLeg then
                clone3 = v94:Clone()
                break
              end
            end

            humanoidModelFromDescription3:Destroy()
          end
        end
      end

      f9()
    end)
  end)

  v4.ZombieLeg = f12(togglesGridContainer, "Zombie Leg", "rbxassetid://137720329950856", false, function(p30)
    v2.ZombieLeg = p30

    if p30 then
      v2.Korblox = false
      v2.SkeletonLeg = false

      if v4.Korblox then
        v4.Korblox.Set(false)
      end

      if v4.SkeletonLeg then
        v4.SkeletonLeg.Set(false)
      end
    end

    task.spawn(function()
      if p30 and not clone4 then
        local v95, v96 = pcall(function() return assetService:GetBundleDetailsAsync(291) end)

        if v95 and v96 and v96.Items then
          local v97 = nil
          local items5 = v96.Items

          for i25 = 1, #items5 do
            local v98 = items5[i25]

            if v98.Type == "UserOutfit" then
              local v99, v100 = pcall(function()
                return players:GetHumanoidDescriptionFromOutfitId(v98.Id)
              end)

              if v99 and v100 then
                v97 = v100
                break
              end
            end
          end

          if v97 then
            local humanoidModelFromDescription4 = players:CreateHumanoidModelFromDescription(
              v97, Enum.HumanoidRigType.R6
            )

            local getChildren14 = humanoidModelFromDescription4:GetChildren()

            for i26 = 1, #getChildren14 do
              local v101 = getChildren14[i26]

              if v101:IsA("CharacterMesh") and v101.BodyPart == Enum.BodyPart.RightLeg then
                clone4 = v101:Clone()
                break
              end
            end

            humanoidModelFromDescription4:Destroy()
          end
        end
      end

      f9()
    end)
  end)

  v4.RoyalScepter = f12(togglesGridContainer, "Royal Scepter", "rbxthumb://type=Asset&id=123021068422074&w=150&h=150", false, function(royalScepter)
    v2.RoyalScepter = royalScepter
    task.spawn(f9)
  end)

  v4.MysteriousArrow = f12(togglesGridContainer, "Mysterious Arrow", "rbxthumb://type=Asset&id=100766397788633&w=150&h=150", false, function(mysteriousArrow)
    v2.MysteriousArrow = mysteriousArrow
    task.spawn(f9)
  end)

  local layoutSpacer = new("Frame")
  layoutSpacer.Name = "LayoutSpacer"
  layoutSpacer.Size = UDim2.new(1, 0, 0, 10)
  layoutSpacer.BackgroundTransparency = 1
  layoutSpacer.LayoutOrder = 2
  layoutSpacer.Parent = page

  page:GetChildren()
  library:CreateSection(page, "Skin Changer")
  local getChildren15 = page:GetChildren()
  local v102 = getChildren15[#getChildren15]

  if v102 and v102:IsA("Frame") then
    v102.LayoutOrder = 3
  end

  local playerSelectorContainer = new("TextButton")
  playerSelectorContainer.Name = "PlayerSelectorContainer"
  playerSelectorContainer.Size = UDim2.new(1, -2, 0, 35)
  playerSelectorContainer.Position = UDim2.new(0, 1, 0, 0)
  playerSelectorContainer.BackgroundColor3 = Color3.new(0, 0, 0)
  playerSelectorContainer.BackgroundTransparency = 0.45
  playerSelectorContainer.Text = ""
  playerSelectorContainer.LayoutOrder = 4
  playerSelectorContainer.ZIndex = 5
  playerSelectorContainer.Parent = page

  new("UICorner", playerSelectorContainer).CornerRadius = UDim.new(0, 6)
  new("UIStroke", playerSelectorContainer).Color = Color3.fromRGB(40, 40, 40)

  local textLabel8 = new("TextLabel")
  textLabel8.Size = UDim2.new(0, 100, 1, 0)
  textLabel8.Position = UDim2.new(0, 12, 0, 0)
  textLabel8.BackgroundTransparency = 1
  textLabel8.Text = "Target Player:"
  textLabel8.TextColor3 = theme.TextDark
  textLabel8.Font = theme.Font
  textLabel8.TextSize = 13
  textLabel8.TextXAlignment = Enum.TextXAlignment.Left
  textLabel8.ZIndex = 5
  textLabel8.Parent = playerSelectorContainer

  local textLabel9 = new("TextLabel")
  textLabel9.Size = UDim2.new(1, -140, 1, 0)
  textLabel9.Position = UDim2.new(0, 110, 0, 0)
  textLabel9.BackgroundTransparency = 1
  textLabel9.Text = "My Avatar"
  textLabel9.TextColor3 = theme.Accent
  textLabel9.Font = theme.Font
  textLabel9.TextSize = 13
  textLabel9.TextXAlignment = Enum.TextXAlignment.Left
  textLabel9.ZIndex = 5
  textLabel9.Parent = playerSelectorContainer

  local textLabel10 = new("TextLabel")
  textLabel10.Size = UDim2.new(0, 20, 1, 0)
  textLabel10.Position = UDim2.new(1, -25, 0, 0)
  textLabel10.BackgroundTransparency = 1
  textLabel10.Text = "▼"
  textLabel10.TextColor3 = theme.TextDark
  textLabel10.Font = Enum.Font.GothamBold
  textLabel10.TextSize = 10
  textLabel10.ZIndex = 5
  textLabel10.Parent = playerSelectorContainer

  local scrollingFrame = new("ScrollingFrame")
  scrollingFrame.Size = UDim2.new(1, 0, 0, 140)
  scrollingFrame.Position = UDim2.new(0, 0, 1, 4)
  scrollingFrame.BackgroundColor3 = Color3.new(0, 0, 0)
  scrollingFrame.BackgroundTransparency = 0.1
  scrollingFrame.BorderSizePixel = 0
  scrollingFrame.Visible = false
  scrollingFrame.ZIndex = 10
  scrollingFrame.ScrollBarThickness = 4
  scrollingFrame.Parent = playerSelectorContainer

  new("UICorner", scrollingFrame).CornerRadius = UDim.new(0, 6)
  new("UIStroke", scrollingFrame).Color = Color3.fromRGB(50, 50, 50)

  local uiListLayout6 = new("UIListLayout")
  uiListLayout6.SortOrder = Enum.SortOrder.LayoutOrder
  uiListLayout6.Parent = scrollingFrame

  local function f19()
    scrollingFrame.Visible = false
  end

  local function f20(p31, p32, p33)
    local textButton5 = new("TextButton")
    textButton5.Size = UDim2.new(1, -6, 0, 28)
    textButton5.Position = UDim2.new(0, 3, 0, 0)
    textButton5.BackgroundColor3 = p32 and Color3.new(0, 0, 0) or Color3.new(0, 0, 0)
    textButton5.BackgroundTransparency = p32 and 0.5 or 0.8
    textButton5.Text = "   " .. p31
    textButton5.TextColor3 = p32 and theme.Accent or theme.Text
    textButton5.Font = theme.Font
    textButton5.TextSize = 11
    textButton5.TextXAlignment = Enum.TextXAlignment.Left
    textButton5.ZIndex = 10
    textButton5.Parent = scrollingFrame

    new("UICorner", textButton5).CornerRadius = UDim.new(0, 4)

    local v103 = new("UIStroke", textButton5)
    v103.Color = p32 and theme.Accent or Color3.fromRGB(35, 35, 35)
    v103.Thickness = 1
    v103.Transparency = p32 and 0.5 or 0.8

    textButton5.MouseEnter:Connect(function()
      if not p32 then
        textButton5.BackgroundTransparency = 0.5
        tweenService:Create(v103, TweenInfo.new(0.15), { Transparency = 0.3 }):Play()
      end
    end)

    textButton5.MouseLeave:Connect(function()
      if not p32 then
        textButton5.BackgroundTransparency = 0.8
        tweenService:Create(v103, TweenInfo.new(0.15), { Transparency = 0.8 }):Play()
      end
    end)

    textButton5.MouseButton1Click:Connect(p33)
  end

  local function f21()
    for v104, v105 in v1(scrollingFrame:GetChildren()) do
      if v105:IsA("TextButton") then
        v105:Destroy()
      end
    end

    f20("My Avatar", v48 == localPlayer, function()
      v48 = localPlayer
      textLabel9.Text = "My Avatar"
      f19()
    end)

    local getPlayers = players:GetPlayers()

    for i27 = 1, #getPlayers do
      local v106 = getPlayers[i27]

      if v106 ~= localPlayer then
        f20(v106.DisplayName .. " (@" .. v106.Name .. ")", v48 == v106, function()
          v48 = v106
          textLabel9.Text = v106.DisplayName
          f19()
        end)
      end
    end

    scrollingFrame.CanvasSize = UDim2.new(0, 0, 0, uiListLayout6.AbsoluteContentSize.Y)
  end

  playerSelectorContainer.MouseButton1Click:Connect(function()
    scrollingFrame.Visible = not scrollingFrame.Visible

    if scrollingFrame.Visible then
      f21()
    end
  end)

  players.PlayerAdded:Connect(function()
    if scrollingFrame.Visible then
      f21()
    end
  end)

  players.PlayerRemoving:Connect(function(player)
    if v48 == player then
      v48 = localPlayer
      textLabel9.Text = "My Avatar"
    end

    if scrollingFrame.Visible then
      f21()
    end

    if getgenv().SkinChangerLoops[player.Name] then
      getgenv().SkinChangerLoops[player.Name]:Disconnect()
      getgenv().SkinChangerLoops[player.Name] = nil
    end
  end)

  local frame6 = new("Frame")
  frame6.Size = UDim2.new(1, -2, 0, 35)
  frame6.Position = UDim2.new(0, 1, 0, 0)
  frame6.BackgroundColor3 = Color3.new(0, 0, 0)
  frame6.BackgroundTransparency = 0.45
  frame6.LayoutOrder = 5
  frame6.Parent = page

  new("UICorner", frame6).CornerRadius = UDim.new(0, 6)
  new("UIStroke", frame6).Color = Color3.fromRGB(40, 40, 40)

  local textBox3 = new("TextBox")
  textBox3.Size = UDim2.new(1, -40, 1, 0)
  textBox3.Position = UDim2.new(0, 10, 0, 0)
  textBox3.BackgroundTransparency = 1
  textBox3.Text = ""
  textBox3.PlaceholderText = "Username..."
  textBox3.TextColor3 = theme.Text
  textBox3.PlaceholderColor3 = theme.TextDark
  textBox3.Font = theme.Font
  textBox3.TextSize = 13
  textBox3.TextXAlignment = Enum.TextXAlignment.Left
  textBox3.Parent = frame6

  local imageButton3 = new("ImageButton")
  imageButton3.Size = UDim2.new(0, 20, 0, 20)
  imageButton3.Position = UDim2.new(1, -28, 0.5, -10)
  imageButton3.BackgroundTransparency = 1
  imageButton3.Image = "rbxassetid://104986431790017"
  imageButton3.ImageColor3 = theme.Accent
  imageButton3.ScaleType = Enum.ScaleType.Fit
  imageButton3.Parent = frame6

  local resetBtnContainer = new("Frame")
  resetBtnContainer.Name = "ResetBtnContainer"
  resetBtnContainer.Size = UDim2.new(1, -2, 0, 32)
  resetBtnContainer.BackgroundTransparency = 1
  resetBtnContainer.LayoutOrder = 6
  resetBtnContainer.Parent = page

  local textButton6 = new("TextButton")
  textButton6.Size = UDim2.new(1, 0, 1, 0)
  textButton6.BackgroundColor3 = Color3.new(0, 0, 0)
  textButton6.BackgroundTransparency = 0.6
  textButton6.Text = "Reset Target Player Skin"
  textButton6.TextColor3 = theme.TextDark
  textButton6.Font = theme.Font
  textButton6.TextSize = 11
  textButton6.Parent = resetBtnContainer

  new("UICorner", textButton6).CornerRadius = UDim.new(0, 6)

  local v107 = new("UIStroke", textButton6)
  v107.Color = Color3.fromRGB(40, 40, 40)

  textButton6.MouseEnter:Connect(function()
    tweenService:Create(v107, TweenInfo.new(0.2), { Color = Color3.fromRGB(80, 80, 80) }):Play()
    tweenService:Create(textButton6, TweenInfo.new(0.2), { TextColor3 = theme.Text }):Play()
  end)

  textButton6.MouseLeave:Connect(function()
    tweenService:Create(v107, TweenInfo.new(0.2), { Color = Color3.fromRGB(40, 40, 40) }):Play()
    tweenService:Create(textButton6, TweenInfo.new(0.2), { TextColor3 = theme.TextDark }):Play()
  end)

  textButton6.MouseButton1Click:Connect(function()
    local character4 = v48.Character

    if character4 then
      if v48 == localPlayer then
        v2.SkinUserId = nil
        task.spawn(f9)
      else
        f8(character4)

        if getgenv().SkinChangerLoops[v48.Name] then
          getgenv().SkinChangerLoops[v48.Name]:Disconnect()
          getgenv().SkinChangerLoops[v48.Name] = nil
        end
      end

      sendNotification("Skin Reset for " .. v48.Name, 3)
    else
      sendNotification("Character not found!", 3)
    end
  end)

  local frame7 = new("Frame")
  frame7.Size = UDim2.new(1, 0, 0, 0)
  frame7.BackgroundTransparency = 1
  frame7.AutomaticSize = Enum.AutomaticSize.Y
  frame7.LayoutOrder = 7
  frame7.Parent = page

  local uiGridLayout3 = new("UIGridLayout")
  uiGridLayout3.CellSize = UDim2.new(0.25, -6, 0, 42)
  uiGridLayout3.CellPadding = UDim2.new(0, 8, 0, 8)
  uiGridLayout3.SortOrder = Enum.SortOrder.LayoutOrder
  uiGridLayout3.Parent = frame7

  local function f22(p34)
    local text2 = p34 or textBox3.Text

    if text2 and text2 ~= "" then
      textBox3.Text = text2
      local v108, v109 = pcall(function() return players:GetUserIdFromNameAsync(text2) end)

      if v108 and v109 then
        v57 = v109
        v58 = "Skin"
        textLabel.Text = "SKIN FOUND"
        textLabel2.Text = text2
        textButton.Text = "Apply Skin"

        imageLabel.Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(v109)
          .. "&w=150&h=150"

        modalOverlay.Visible = true
        frame.Visible = true
      else
        sendNotification("User not found!", 2)
      end
    end
  end

  textBox3.FocusLost:Connect(function(p35)
    if p35 then
      f22()
    end
  end)

  imageButton3.MouseButton1Click:Connect(function() f22() end)

  for v110, v111 in v1({
    "y4am1n380", "eduttk7", "Victoria234h", "1Pexssz", "Vaultzinx", "fleepkkj", "znerx3ys",
    "TryNotToRageew", "DenzelDxvices", "DraxynSoulx", "Gaie_VR", "totallyvelez", "steik00s",
    "Guime_blox", "sennapy", "Mwaiconn", "Dexterzxxp", "Jpzinux", "Udies11br", "akatexs",
    "phzin_it1", "hq_slyin", "Dv_223", "Dimeyuri", "JaoEverCry", "Baydiina", "Meshew",
    "SniperFq", "sukyaik", "nathanserafas12", "guhtorrez", "sthefany12091", "011coded",
    "Marionete533", "akatexs", "j_oqoo", "lauriinhakplayer", "tio_morcego", "l_qke",
    "pqsteljxde", "brokensfr", "TotallyFerr", "ZxvqZayan", "cw_223",
  }) do
    local v112 = v110
    local v113 = v111

    local textButton7 = new("TextButton")
    textButton7.BackgroundColor3 = Color3.new(0, 0, 0)
    textButton7.BackgroundTransparency = 0.45
    textButton7.Text = ""
    textButton7.Parent = frame7

    new("UICorner", textButton7).CornerRadius = UDim.new(0, 6)

    local uiStroke9 = new("UIStroke")
    uiStroke9.Color = Color3.fromRGB(40, 40, 40)
    uiStroke9.Thickness = 1
    uiStroke9.Parent = textButton7

    local imageLabel4 = new("ImageLabel")
    imageLabel4.Size = UDim2.new(0, 28, 0, 28)
    imageLabel4.Position = UDim2.new(0, 7, 0.5, -14)
    imageLabel4.BackgroundColor3 = theme.SwitchOff
    imageLabel4.BackgroundTransparency = 0.5
    imageLabel4.Parent = textButton7

    new("UICorner", imageLabel4).CornerRadius = UDim.new(0, 6)

    local textLabel11 = new("TextLabel")
    textLabel11.Size = UDim2.new(1, -40, 1, 0)
    textLabel11.Position = UDim2.new(0, 36, 0, 0)
    textLabel11.BackgroundTransparency = 1
    textLabel11.Text = v113
    textLabel11.Font = theme.Font
    textLabel11.TextScaled = true

    local v114 = new("UITextSizeConstraint", textLabel11)
    v114.MinTextSize = 7
    v114.MaxTextSize = 11

    textLabel11.TextColor3 = theme.Text
    textLabel11.TextXAlignment = Enum.TextXAlignment.Left
    textLabel11.Parent = textButton7

    textButton7.MouseEnter:Connect(function()
      tweenService:Create(uiStroke9, TweenInfo.new(0.2), { Color = theme.Accent }):Play()
    end)

    textButton7.MouseLeave:Connect(function()
      tweenService:Create(uiStroke9, TweenInfo.new(0.2), { Color = Color3.fromRGB(40, 40, 40) }):Play()
    end)

    task.spawn(function()
      task.wait(v112 * 0.03)
      local v115 = v6[v113]

      if not v115 then
        local v116, v117 = pcall(function() return players:GetUserIdFromNameAsync(v113) end)

        if v116 and v117 then
          v115 = v117
          v6[v113] = v115
        end
      end

      if v115 then
        imageLabel4.Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(v115)
          .. "&w=150&h=150"
      end
    end)

    textButton7.MouseButton1Click:Connect(function() f22(v113) end)
  end
end
