-- This file was generated https://discord.gg/FkvN8UrXzt
-- by dark_cat_dev
local workspace = game:GetService("Workspace")
local players = game:GetService("Players")
local userInputService = game:GetService("UserInputService")
local tweenService = game:GetService("TweenService")
local teleportService = game:GetService("TeleportService")

return function(p1)
  local workspace2 = p1.Workspace or workspace
  local players2 = p1.Players or players
  local localPlayer = p1.LocalPlayer
  local library = p1.Library
  local page = p1.Page
  local screenGui = p1.ScreenGui
  local sendNotification = p1.SendNotification
  local userInputService2 = p1.UserInputService or userInputService
  local v1 = pairs
  local lower = string.lower
  local find = string.find
  local insert = table.insert
  local new = Vector3.new
  local new2 = CFrame.new
  local angles = CFrame.Angles
  local spawn = task.spawn
  local delay = task.delay
  local v2 = pcall

  local theme = p1.Theme or {
    Accent = Color3.fromRGB(240, 240, 240),
    ItemStroke = Color3.fromRGB(60, 60, 60),
    Font = Enum.Font.GothamBold,
  }

  local v3 = {
    Hammer = true,
    ["Gemstone Hammer"] = true,
    ["Iron Hammer"] = true,
    Mallet = true,
  }

  local v4 = {}
  local v5 = {}
  local v6 = {}

  local function f1(fn)
    local getChildren = workspace2:GetChildren()

    for i = 1, #getChildren do
      local v7 = getChildren[i]

      if v7 ~= workspace2.CurrentCamera and v7 ~= workspace2.Terrain
        and not players2:GetPlayerFromCharacter(v7) then
        if v7:IsA("Model") or v7:IsA("Folder") then
          local getDescendants = v7:GetDescendants()

          for j = 1, #getDescendants do
            fn(getDescendants[j])
          end
        else
          fn(v7)
        end
      end
    end
  end

  local function f2()
    local v8 = #v4 > 0

    if v8 then
      for k = 1, #v4 do
        local v9 = v4[k]

        if not v9 or not v9.Parent then
          v8 = false
          break
        end
      end
    end

    if not v8 then
      v4 = {}

      f1(function(p2)
        if p2.Name == "ComputerTable" then
          insert(v4, p2)
        end
      end)
    end

    return v4
  end

  local function f3()
    local v10 = #v5 > 0

    if v10 then
      for m = 1, #v5 do
        local v11 = v5[m]

        if not v11 or not v11.Parent then
          v10 = false
          break
        end
      end
    end

    if not v10 then
      v5 = {}

      f1(function(p3)
        if p3:IsA("Model") then
          local v12 = lower(p3.Name)

          if find(v12, "exit", 1, true) and find(v12, "door", 1, true) then
            insert(v5, p3)
          end
        end
      end)
    end

    return v5
  end

  local function f4()
    local v13 = #v6 > 0

    if v13 then
      for n = 1, #v6 do
        local v14 = v6[n]

        if not v14 or not v14.Parent then
          v13 = false
          break
        end
      end
    end

    if not v13 then
      v6 = {}

      f1(function(p4)
        if p4.Name == "FreezePod" then
          insert(v6, p4)
        end
      end)
    end

    return v6
  end

  local function f5()
    local getPlayers = players2:GetPlayers()

    for i6 = 1, #getPlayers do
      local v15 = getPlayers[i6]

      if v15 ~= localPlayer then
        local character = v15.Character

        if character then
          local v16 = false
          local team = v15.Team

          if team and team.Name == "Beast" then
            v16 = true
          else
            for v17 in v1(v3) do
              if character:FindFirstChild(v17) then
                v16 = true
                break
              end
            end

            if not v16 then
              local backpack = v15:FindFirstChild("Backpack")

              if backpack then
                for v18 in v1(v3) do
                  if backpack:FindFirstChild(v18) then
                    v16 = true
                    break
                  end
                end
              end
            end
          end

          if v16 then
            local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

            if humanoidRootPart then
              return humanoidRootPart
            end
          end
        end
      end
    end

    return nil
  end

  library:CreateSection(page, "Map Objects", "Left")
  local v19 = 0

  library:CreateButton(page, "TP Computer", function()
    local character2 = localPlayer.Character

    if not character2 or not character2:FindFirstChild("HumanoidRootPart") then
      return
    else
      local v20 = f2()

      if #v20 == 0 then
        sendNotification("Map not loaded!", 2)
        return
      else
        v19 = v19 + 1

        if v19 > #v20 then
          v19 = 1
        end

        local v21 = v20[v19]
        local getPivot = nil

        if v21:IsA("Model") then
          getPivot = v21:GetPivot()
        else
          local basePart = v21:FindFirstChildWhichIsA("BasePart")

          if basePart then
            getPivot = basePart.CFrame
          end
        end

        if getPivot then
          character2.HumanoidRootPart.CFrame = getPivot * new2(0, 3, -3)
        end

        return
      end
    end
  end)

  local v22 = 0

  library:CreateButton(page, "TP Exitdoor", function()
    local character3 = localPlayer.Character

    if not character3 or not character3:FindFirstChild("HumanoidRootPart") then
      return
    else
      local v23 = f3()

      if #v23 == 0 then
        sendNotification("ExitDoors not found!", 2)
        return
      else
        v22 = v22 + 1

        if v22 > #v23 then
          v22 = 1
        end

        local v24 = v23[v22]
        local primaryPart = v24.PrimaryPart

        local basePart2 = primaryPart
        basePart2 = primaryPart or v24:FindFirstChildWhichIsA("BasePart")

        if basePart2 then
          character3.HumanoidRootPart.CFrame = basePart2.CFrame + new(0, 3, 0)
        end

        return
      end
    end
  end)

  local v25 = 0

  library:CreateButton(page, "TP Freezepods", function()
    local character4 = localPlayer.Character

    if not character4 or not character4:FindFirstChild("HumanoidRootPart") then
      return
    else
      local v26 = f4()

      if #v26 == 0 then
        sendNotification("Map not loaded!", 2)
        return
      else
        v25 = v25 + 1

        if v25 > #v26 then
          v25 = 1
        end

        local v27 = v26[v25]
        local basePart3 = v27:FindFirstChild("BasePart")

        local part = basePart3
        part = basePart3 or v27:FindFirstChildWhichIsA("Part")

        if part then
          character4.HumanoidRootPart.CFrame = part.CFrame * new2(0, 1, -3)
        end

        return
      end
    end
  end)

  library:CreateButton(page, "TP Crystal Cove", function()
    local character5 = localPlayer.Character

    if character5 and character5:FindFirstChild("HumanoidRootPart") then
      character5.HumanoidRootPart.CFrame = new2(347.5, 51, -455.5)
    end
  end)

  library:CreateButton(page, "TP Beast Cave", function()
    local character6 = localPlayer.Character

    if character6 and character6:FindFirstChild("HumanoidRootPart") then
      character6.HumanoidRootPart.CFrame = new2(-216.5, 1.5, -223.5)
    end
  end)

  library:CreateSection(page, "Extras", "Right")

  local checkpointFrame = screenGui:FindFirstChild("CheckpointFrame")

  if checkpointFrame then
    checkpointFrame:Destroy()
  end

  checkpointFrame = Instance.new("Frame")
  checkpointFrame.Name = "CheckpointFrame"
  checkpointFrame.Size = UDim2.new(0, 40, 0, 90)
  checkpointFrame.Position = UDim2.new(0, 2, 0.5, -45)
  checkpointFrame.BackgroundTransparency = 1
  checkpointFrame.Visible = false
  checkpointFrame.ZIndex = 50
  checkpointFrame.Parent = screenGui

  local uiListLayout = Instance.new("UIListLayout")
  uiListLayout.Parent = checkpointFrame
  uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
  uiListLayout.Padding = UDim.new(0, 8)

  local imageButton = Instance.new("ImageButton")
  imageButton.Size = UDim2.new(1, 0, 0, 40)
  imageButton.BackgroundTransparency = 1
  imageButton.Image = "rbxassetid://6723742952"
  imageButton.Parent = checkpointFrame

  local imageButton2 = Instance.new("ImageButton")
  imageButton2.Size = UDim2.new(1, 0, 0, 40)
  imageButton2.BackgroundTransparency = 1
  imageButton2.Image = "rbxassetid://6723921202"
  imageButton2.Parent = checkpointFrame

  local cframe, fleeCheckpointMarker

  imageButton.MouseButton1Click:Connect(function()
    local character7 = localPlayer.Character

    if character7 and character7:FindFirstChild("HumanoidRootPart") then
      cframe = character7.HumanoidRootPart.CFrame

      if fleeCheckpointMarker then
        fleeCheckpointMarker:Destroy()
      end

      fleeCheckpointMarker = Instance.new("Part")
      fleeCheckpointMarker.Name = "FleeCheckpointMarker"
      fleeCheckpointMarker.Shape = Enum.PartType.Cylinder
      fleeCheckpointMarker.Size = new(0.2, 4, 4)
      fleeCheckpointMarker.CFrame = cframe * new2(0, -2.5, 0) * angles(0, 0, math.rad(90))
      fleeCheckpointMarker.Anchored = true
      fleeCheckpointMarker.CanCollide = false
      fleeCheckpointMarker.Material = Enum.Material.Neon
      fleeCheckpointMarker.Color = Color3.fromRGB(0, 255, 128)
      fleeCheckpointMarker.Transparency = 0.4
      fleeCheckpointMarker.Parent = workspace2

      local pointLight = Instance.new("PointLight")
      pointLight.Color = fleeCheckpointMarker.Color
      pointLight.Range = 8
      pointLight.Brightness = 2
      pointLight.Parent = fleeCheckpointMarker

      imageButton.ImageColor3 = Color3.fromRGB(150, 150, 150)
      delay(0.15, function() imageButton.ImageColor3 = Color3.fromRGB(255, 255, 255) end)
      sendNotification("Checkpoint Set!", 2)
    end
  end)

  imageButton2.MouseButton1Click:Connect(function()
    if cframe then
      local character8 = localPlayer.Character

      if character8 and character8:FindFirstChild("HumanoidRootPart") then
        character8.HumanoidRootPart.CFrame = cframe
        imageButton2.ImageColor3 = Color3.fromRGB(150, 150, 150)
        delay(0.15, function() imageButton2.ImageColor3 = Color3.fromRGB(255, 255, 255) end)
      end
    else
      sendNotification("No checkpoint set!", 2)
    end
  end)

  local connect

  library:CreateToggle(page, "Checkpoint (UI+R)", false, function(p5)
    checkpointFrame.Visible = p5

    if p5 then
      if not connect then
        connect = userInputService2.InputBegan:Connect(function(input, p6)
          if p6 then
            return
          end

          if input.KeyCode == Enum.KeyCode.R and cframe then
            local character9 = localPlayer.Character

            if character9 and character9:FindFirstChild("HumanoidRootPart") then
              character9.HumanoidRootPart.CFrame = cframe
            end
          end
        end)
      end
    else
      if connect then
        connect:Disconnect()
        connect = nil
      end

      if fleeCheckpointMarker then
        fleeCheckpointMarker:Destroy()
        fleeCheckpointMarker = nil
      end

      cframe = nil
    end
  end)

  library:CreateButton(page, "Reset Character", function()
    local character10 = localPlayer.Character

    if character10 then
      local humanoid = character10:FindFirstChildOfClass("Humanoid")

      if humanoid then
        humanoid.Health = 0
      end
    end
  end)

  library:CreateButton(page, "Server Rejoin", function()
    if #players2:GetPlayers() <= 1 then
      localPlayer:Kick("\nRejoining...")
      task.wait()
      teleportService:Teleport(game.PlaceId, localPlayer)
    else
      teleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, localPlayer)
    end
  end)

  library:CreateButton(page, "Random Servers", function()
    teleportService:Teleport(game.PlaceId, localPlayer)
  end)

  library:CreateButton(page, "Teleport to Beast", function()
    local v28 = f5()

    if v28 then
      local character11 = localPlayer.Character

      if character11 and character11:FindFirstChild("HumanoidRootPart") then
        character11.HumanoidRootPart.CFrame = v28.CFrame + new(0, 3, 0)
        sendNotification("Teleported to Beast!", 2)
      end
    else
      sendNotification("Beast not found or not spawned!", 2)
    end
  end)

  local leftCol = page:FindFirstChild("LeftCol")
  local rightCol = page:FindFirstChild("RightCol")

  if leftCol and rightCol then
    local uiListLayout2 = page:FindFirstChildOfClass("UIListLayout")

    if uiListLayout2 then
      uiListLayout2:Destroy()
    end

    local uiListLayout3 = Instance.new("UIListLayout")
    uiListLayout3.FillDirection = Enum.FillDirection.Vertical
    uiListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
    uiListLayout3.Padding = UDim.new(0, 10)
    uiListLayout3.Parent = page

    local topColumnsContainer = Instance.new("Frame")
    topColumnsContainer.Name = "TopColumnsContainer"
    topColumnsContainer.Size = UDim2.new(1, 0, 0, 0)
    topColumnsContainer.AutomaticSize = Enum.AutomaticSize.Y
    topColumnsContainer.BackgroundTransparency = 1
    topColumnsContainer.LayoutOrder = 1
    topColumnsContainer.Parent = page

    local uiListLayout4 = Instance.new("UIListLayout")
    uiListLayout4.FillDirection = Enum.FillDirection.Horizontal
    uiListLayout4.SortOrder = Enum.SortOrder.LayoutOrder
    uiListLayout4.Padding = UDim.new(0, 12)
    uiListLayout4.Parent = topColumnsContainer

    leftCol.Size = UDim2.new(0.5, -6, 0, 0)
    leftCol.AutomaticSize = Enum.AutomaticSize.Y
    leftCol.Parent = topColumnsContainer
    leftCol.LayoutOrder = 1

    rightCol.Size = UDim2.new(0.5, -6, 0, 0)
    rightCol.AutomaticSize = Enum.AutomaticSize.Y
    rightCol.Parent = topColumnsContainer
    rightCol.LayoutOrder = 2
  end

  local playersTeleportSection = Instance.new("Frame")
  playersTeleportSection.Name = "PlayersTeleportSection"
  playersTeleportSection.Size = UDim2.new(1, -2, 0, 0)
  playersTeleportSection.AutomaticSize = Enum.AutomaticSize.Y
  playersTeleportSection.BackgroundColor3 = Color3.new(0, 0, 0)
  playersTeleportSection.BackgroundTransparency = 0.45
  playersTeleportSection.BorderSizePixel = 0
  playersTeleportSection.LayoutOrder = 2
  playersTeleportSection.Parent = page

  Instance.new("UICorner", playersTeleportSection).CornerRadius = UDim.new(0, 6)

  local instance = Instance.new("UIStroke", playersTeleportSection)
  instance.Color = Color3.fromRGB(40, 40, 40)
  instance.Thickness = 1

  local instance2 = Instance.new("UIListLayout", playersTeleportSection)
  instance2.SortOrder = Enum.SortOrder.LayoutOrder
  instance2.Padding = UDim.new(0, 4)

  local instance3 = Instance.new("UIPadding", playersTeleportSection)
  instance3.PaddingTop = UDim.new(0, 8)
  instance3.PaddingBottom = UDim.new(0, 8)
  instance3.PaddingLeft = UDim.new(0, 10)
  instance3.PaddingRight = UDim.new(0, 10)

  local headerContainer = Instance.new("Frame")
  headerContainer.Name = "HeaderContainer"
  headerContainer.Size = UDim2.new(1, 0, 0, 20)
  headerContainer.BackgroundTransparency = 1
  headerContainer.LayoutOrder = 1
  headerContainer.Parent = playersTeleportSection

  local textLabel = Instance.new("TextLabel")
  textLabel.Size = UDim2.new(1, 0, 1, 0)
  textLabel.BackgroundTransparency = 1
  textLabel.Text = "Players Teleport"
  textLabel.Font = theme.Font
  textLabel.TextSize = 12
  textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
  textLabel.TextXAlignment = Enum.TextXAlignment.Left
  textLabel.Parent = headerContainer

  local refreshBtnStatic = Instance.new("TextButton")
  refreshBtnStatic.Name = "RefreshBtnStatic"
  refreshBtnStatic.Size = UDim2.new(1, 0, 0, 26)
  refreshBtnStatic.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  refreshBtnStatic.BackgroundTransparency = 0.55
  refreshBtnStatic.Text = "Refresh"
  refreshBtnStatic.TextColor3 = theme.Accent
  refreshBtnStatic.Font = theme.Font
  refreshBtnStatic.TextSize = 11
  refreshBtnStatic.LayoutOrder = 2
  refreshBtnStatic.Parent = playersTeleportSection

  Instance.new("UICorner", refreshBtnStatic).CornerRadius = UDim.new(0, 5)

  local instance4 = Instance.new("UIStroke", refreshBtnStatic)
  instance4.Color = Color3.fromRGB(60, 60, 60)
  instance4.Thickness = 1

  local function f6(parent, p7, layoutOrder)
    local playerRow = Instance.new("Frame")
    playerRow.Name = "PlayerRow"
    playerRow.Size = UDim2.new(1, 0, 0, 44)
    playerRow.BackgroundTransparency = 1
    playerRow.BorderSizePixel = 0
    playerRow.LayoutOrder = layoutOrder
    playerRow.Parent = parent

    local imageLabel = Instance.new("ImageLabel")
    imageLabel.Size = UDim2.new(0, 32, 0, 32)
    imageLabel.Position = UDim2.new(0, 4, 0.5, -16)
    imageLabel.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    imageLabel.BackgroundTransparency = 0.3
    imageLabel.Parent = playerRow

    Instance.new("UICorner", imageLabel).CornerRadius = UDim.new(0, 6)

    spawn(function()
      local v29, image, v30 = v2(function()
        return players2:GetUserThumbnailAsync(
          p7.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48
        )
      end)

      if v29 and v30 and imageLabel and imageLabel.Parent then
        imageLabel.Image = image
      end
    end)

    local textLabel2 = Instance.new("TextLabel")
    textLabel2.Text = p7.DisplayName
    textLabel2.Size = UDim2.new(1, -140, 0, 16)
    textLabel2.Position = UDim2.new(0, 44, 0, 4)
    textLabel2.BackgroundTransparency = 1
    textLabel2.Font = Enum.Font.GothamBold
    textLabel2.TextSize = 12
    textLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
    textLabel2.TextXAlignment = Enum.TextXAlignment.Left
    textLabel2.Parent = playerRow

    local textLabel3 = Instance.new("TextLabel")
    textLabel3.Text = "@" .. p7.Name
    textLabel3.Size = UDim2.new(1, -140, 0, 14)
    textLabel3.Position = UDim2.new(0, 44, 0, 20)
    textLabel3.BackgroundTransparency = 1
    textLabel3.Font = Enum.Font.Gotham
    textLabel3.TextSize = 10
    textLabel3.TextColor3 = Color3.fromRGB(150, 150, 150)
    textLabel3.TextXAlignment = Enum.TextXAlignment.Left
    textLabel3.Parent = playerRow

    local textButton = Instance.new("TextButton")
    textButton.Size = UDim2.new(0, 80, 0, 26)
    textButton.Position = UDim2.new(1, -84, 0.5, -13)
    textButton.BackgroundColor3 = Color3.fromRGB(245, 245, 245)
    textButton.Text = "Teleport"
    textButton.Font = Enum.Font.GothamBold
    textButton.TextSize = 11
    textButton.TextColor3 = Color3.fromRGB(15, 15, 15)
    textButton.Parent = playerRow

    Instance.new("UICorner", textButton).CornerRadius = UDim.new(0, 5)

    local uiStroke = Instance.new("UIStroke")
    uiStroke.Color = Color3.fromRGB(180, 180, 180)
    uiStroke.Thickness = 1
    uiStroke.Parent = textButton

    local uiGradient = Instance.new("UIGradient")

    uiGradient.Color = ColorSequence.new({
      ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
      ColorSequenceKeypoint.new(1, Color3.fromRGB(215, 215, 215)),
    })

    uiGradient.Rotation = 90
    uiGradient.Parent = textButton

    textButton.MouseEnter:Connect(function()
      tweenService:Create(textButton, TweenInfo.new(0.12), {
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
      }):Play()
    end)

    textButton.MouseLeave:Connect(function()
      tweenService:Create(textButton, TweenInfo.new(0.12), {
        BackgroundColor3 = Color3.fromRGB(245, 245, 245),
      }):Play()
    end)

    textButton.MouseButton1Click:Connect(function()
      local character12 = p7.Character
      local character13 = localPlayer.Character

      if character12 and character13 then
        local humanoidRootPart2 = character12:FindFirstChild("HumanoidRootPart")
        local humanoidRootPart3 = character13:FindFirstChild("HumanoidRootPart")

        if humanoidRootPart2 and humanoidRootPart3 then
          humanoidRootPart3.CFrame = humanoidRootPart2.CFrame + new(0, 2, 0)
        end
      end
    end)
  end

  local function f7()
    local getChildren2 = playersTeleportSection:GetChildren()

    for i7 = 1, #getChildren2 do
      local v31 = getChildren2[i7]

      if v31.Name == "PlayerRow" then
        v31:Destroy()
      end
    end

    local getPlayers2 = players2:GetPlayers()
    local v32 = 3

    for i8 = 1, #getPlayers2 do
      local v33 = getPlayers2[i8]

      if v33 ~= localPlayer then
        f6(playersTeleportSection, v33, v32)
        v32 = v32 + 1
      end
    end
  end

  refreshBtnStatic.MouseButton1Click:Connect(f7)
  f7()
end
