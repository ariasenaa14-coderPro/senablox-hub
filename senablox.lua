--// ===============================
--//      SENABLOX HUB
--// Fly | Infinite Jump | Invisible FE
--// Executor: DELTA
--// ===============================

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local plr = Players.LocalPlayer
local char = plr.Character or plr.CharacterAdded:Wait()
local hum = char:WaitForChild("Humanoid")
local root = char:WaitForChild("HumanoidRootPart")

-- STATE
local Fly = false
local InfJump = false
local Invisible = false

local FlySpeed = 60
local BV, BG
local FlyConn

--// FLY FUNCTION
local function StartFly()
    BG = Instance.new("BodyGyro")
    BG.P = 9e4
    BG.MaxTorque = Vector3.new(9e9,9e9,9e9)
    BG.CFrame = root.CFrame
    BG.Parent = root

    BV = Instance.new("BodyVelocity")
    BV.MaxForce = Vector3.new(9e9,9e9,9e9)
    BV.Velocity = Vector3.zero
    BV.Parent = root

    FlyConn = RunService.RenderStepped:Connect(function()
        if not Fly then return end
        local cam = workspace.CurrentCamera
        BG.CFrame = cam.CFrame

        local dir = Vector3.zero
        if UIS:IsKeyDown(Enum.KeyCode.W) then dir += cam.CFrame.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.S) then dir -= cam.CFrame.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.A) then dir -= cam.CFrame.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.D) then dir += cam.CFrame.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.Space) then dir += cam.CFrame.UpVector end
        if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= cam.CFrame.UpVector end

        BV.Velocity = dir * FlySpeed
    end)
end

local function StopFly()
    if FlyConn then FlyConn:Disconnect() end
    if BV then BV:Destroy() end
    if BG then BG:Destroy() end
end

--// INVISIBLE FE
local function SetInvisible(state)
    for _,v in pairs(char:GetDescendants()) do
        if v:IsA("BasePart") and v.Name ~= "HumanoidRootPart" then
            v.Transparency = state and 1 or 0
            v.CanCollide = false
        elseif v:IsA("Decal") then
            v.Transparency = state and 1 or 0
        end
    end
end

--// INFINITE JUMP
UIS.JumpRequest:Connect(function()
    if InfJump then
        hum:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

--// KEYBINDS
UIS.InputBegan:Connect(function(input, gp)
    if gp then return end

    if input.KeyCode == Enum.KeyCode.F then
        Fly = not Fly
        if Fly then
            StartFly()
        else
            StopFly()
        end
    end

    if input.KeyCode == Enum.KeyCode.J then
        InfJump = not InfJump
    end

    if input.KeyCode == Enum.KeyCode.V then
        Invisible = not Invisible
        SetInvisible(Invisible)
    end
end)

--// RESPAWN FIX
plr.CharacterAdded:Connect(function(c)
    char = c
    hum = char:WaitForChild("Humanoid")
    root = char:WaitForChild("HumanoidRootPart")
    if Invisible then
        task.wait(1)
        SetInvisible(true)
    end
end)

--// LOADED MESSAGE
warn("=================================")
warn("🔥 SENABLOX HUB LOADED 🔥")
warn("F = Fly")
warn("J = Infinite Jump")
warn("V = Invisible FE")
warn("=================================")
