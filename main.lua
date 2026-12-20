local Players = game:GetService("Players")
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

local mouse = game:GetService("UserInputService").Mouse

-- Silent Aim
local function aimAt(part)
    local humanoidRootPart = part:FindFirstChild("HumanoidRootPart")
    if humanoidRootPart then
        local direction = humanoidRootPart.Position - player.Character.PrimaryPart.Position
        local Ray = Ray.new(player.Character.PrimaryPart.Position, direction * 50)
        local hit, _ = workspace:Raycast(Ray, true, 2)
        if hit then
            if hit.Name == "HumanoidRootPart" then
                return true
            end
        end
        return false
    end
    return false
end

local function checkAim() 
    if aimAt(game.Workspace.ZHD) then
        humanoid:ChangeState(Enum.KeyCode.JustPressed)
    end
end

mouse.Button1Down:Connect(checkAim)

-- ESP
local ESP = {}
local function createESP(name, distance)
    local part = game.Players:SpawnPart(name, Vector3.new(0, 0, 0), Color3.new(1, 0, 0))
    local obj = part:FindFirstChild(name)
    local camera = workspace.CurrentCamera
    local function updateESP()
        if obj and obj.Position - camera.Focus.Position < distance then
            part.Position = obj.Position
        else
            part:Destroy()
        end
    end
    obj:WaitForChild("RodPart").Anchored:Connect(updateESP)
end

createESP("Name", 50)
