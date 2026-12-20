local Players = game:GetService("Players")
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

local mouse = game:GetService("UserInputService").Mouse

local gui = Instance.new("ScreenGui")
gui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

local button = Instance.new("TextButton")
button.Parent = gui
button.Size = UDim2.new(0, 100), UDim2.new(0, 20)
button.Position = UDim2.new(0.5, -50), UDim2.new(0.5, 0)
button.Text = "Toggle Aim"
button.FontSize = Enum.FontSize.Size14
button.TextColor3 = Color3.new(1, 1, 1)
button.TextSize = 14

local aimScript
local function toggleAim()
    if not aimScript then
        aimScript = game:GetService("Script"):CreateScript()
        aimScript.Parent = game.Workspace
        aimScript.Source = [===[
local p = game.Players.LocalPlayer; local c = p.Character; local h = c:WaitForChild("Humanoid")

local function a(part)
    local hrp = part:FindFirstChild("HumanoidRootPart"); return hrp and workspace:Raycast(hrp.Position - p.Character.Position, (hrp.Position - p.Character.Position) * 50, true, 2) and true or false
end

local function c()
    if a(game.Workspace.ZHD) then
        h:ChangeState(Enum.KeyCode.JustPressed)
    end
end

game:GetService("UserInputService").Mouse.Button1Down:Connect(c)
]==]
        aimScript.Disabled = false
    else
        aimScript.Disabled = true
    end
end

button.MouseButton1Click:Connect(toggleAim)
