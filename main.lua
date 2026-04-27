-- [[ STELLAR NETWORK: MEDVED ADMIN BYPASS ]]
-- [[ Frequency 1487 - Infiltration Panel ]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Network = ReplicatedStorage:WaitForChild("Network")
local CoreGui = game:GetService("CoreGui")

local ScreenGui = Instance.new("ScreenGui", CoreGui)
ScreenGui.Name = "Stellar_Infiltrator_1487"

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 250, 0, 300)
MainFrame.Position = UDim2.new(0.1, 0, 0.3, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
MainFrame.Active = true
MainFrame.Draggable = true -- Можно двигать мышкой

local UIStroke = Instance.new("UIStroke", MainFrame)
UIStroke.Color = Color3.fromRGB(150, 100, 255)
UIStroke.Thickness = 2

local Title = Instance.new("TextLabel", MainFrame)
Title.Size = UDim2.new(1, 0, 0, 30)
Title.Text = "SYSTEM 1487: INFILTRATOR"
Title.TextColor3 = Color3.fromRGB(150, 100, 255)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.Code

local List = Instance.new("UIListLayout", MainFrame)
List.Padding = UDim.new(0, 5)
List.HorizontalAlignment = Enum.HorizontalAlignment.Center
List.SortOrder = Enum.SortOrder.LayoutOrder

local function addBtn(name, remoteName, arg)
    local btn = Instance.new("TextButton", MainFrame)
    btn.Size = UDim2.new(0.9, 0, 0, 35)
    btn.Text = name
    btn.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.Font = Enum.Font.Code
    
    btn.MouseButton1Click:Connect(function()
        local remote = Network:FindFirstChild(remoteName)
        if remote then
            remote:FireServer(arg)
            print("[1487]: Executed " .. name)
        else
            warn("[1487]: Remote " .. remoteName .. " not found!")
        end
    end)
end


addBtn("GODMODE (Server-Side)", "EnableGodMode", true)
addBtn("FLING ALL", "FlingAll", nil)
addBtn("SHUTDOWN SERVER", "ShutdownServer", nil)
addBtn("EXPLODE SELF", "ExplodePlayer", game.Players.LocalPlayer)
addBtn("ADD 1000 CASH", "CashUpdate", 1000)
addBtn("GIVE BEARSHROOM", "GiveItems", "Bearshroom") -- [INDEX 26]

print("[SYSTEM 1487]: ADMIN BYPASS LOADED. READY TO DECONSTRUCT.")
