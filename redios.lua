--// BENZ HUB PRO

local ScreenGui = Instance.new("ScreenGui", game.CoreGui)

-- MAIN
local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 450, 0, 300)
Main.Position = UDim2.new(0.3, 0, 0.3, 0)
Main.BackgroundColor3 = Color3.fromRGB(20,20,20)
Main.Active = true
Main.Draggable = true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 10)
Instance.new("UIStroke", Main).Color = Color3.fromRGB(255,255,255)

-- TITLE
local Title = Instance.new("TextLabel", Main)
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Text = "Benv Hub Pro"
Title.TextColor3 = Color3.new(1,1,1)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 20

-- TAB MENU
local TabFrame = Instance.new("Frame", Main)
TabFrame.Size = UDim2.new(0, 120, 1, -40)
TabFrame.Position = UDim2.new(0, 0, 0, 40)
TabFrame.BackgroundColor3 = Color3.fromRGB(30,30,30)

-- CONTENT
local Content = Instance.new("Frame", Main)
Content.Size = UDim2.new(1, -120, 1, -40)
Content.Position = UDim2.new(0, 120, 0, 40)
Content.BackgroundTransparency = 1

-- TABS
local Tabs = {}

function createTab(name, posY)
    local btn = Instance.new("TextButton", TabFrame)
    btn.Size = UDim2.new(1, 0, 0, 40)
    btn.Position = UDim2.new(0, 0, 0, posY)
    btn.Text = name
    btn.BackgroundColor3 = Color3.fromRGB(40,40,40)
    btn.TextColor3 = Color3.new(1,1,1)

    local frame = Instance.new("Frame", Content)
    frame.Size = UDim2.new(1, 0, 1, 0)
    frame.Visible = false
    frame.BackgroundTransparency = 1

    Tabs[name] = frame

    btn.MouseButton1Click:Connect(function()
        for i,v in pairs(Tabs) do
            v.Visible = false
        end
        frame.Visible = true
    end)

    return frame
end

-- CREATE TABS
local MainTab = createTab("Main",0)
local FarmTab = createTab("Farm",40)
local MiscTab = createTab("Misc",80)

MainTab.Visible = true

-- BUTTON FUNCTION
function createToggle(parent, text, posY, callback)
    local btn = Instance.new("TextButton", parent)
    btn.Size = UDim2.new(0, 220, 0, 40)
    btn.Position = UDim2.new(0, 20, 0, posY)
    btn.BackgroundColor3 = Color3.fromRGB(50,50,50)
    btn.TextColor3 = Color3.new(1,1,1)
    btn.Text = text.." : OFF"
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

    local state = false

    btn.MouseButton1Click:Connect(function()
        state = not state
        if state then
            btn.Text = text.." : ON"
            btn.BackgroundColor3 = Color3.fromRGB(0,170,0)
        else
            btn.Text = text.." : OFF"
            btn.BackgroundColor3 = Color3.fromRGB(50,50,50)
        end
        callback(state)
    end)
end

-- MAIN TAB
createToggle(MainTab,"Auto Click",20,function(v)
    if v then
        task.spawn(function()
            while v do
                task.wait()
                print("Clicking...")
            end
        end)
    end
end)

-- FARM TAB
createToggle(FarmTab,"Auto Farm",20,function(v)
    if v then
        task.spawn(function()
            while v do
                task.wait()
                print("Farming...")
            end
        end)
    end
end)

local flyBV
createToggle(MiscTab,"Fly",20,function(v)
    local char = game.Players.LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")

    if v then
        flyBV = Instance.new("BodyVelocity")
        flyBV.MaxForce = Vector3.new(1e5,1e5,1e5)
        flyBV.Velocity = Vector3.new(0,50,0)
        flyBV.Parent = hrp
    else
        if flyBV then
            flyBV:Destroy()
            flyBV = nil
        end
    end
end)

local Close = Instance.new("TextButton", Main)
Close.Size = UDim2.new(0,30,0,30)
Close.Position = UDim2.new(1,-35,0,5)
Close.Text = "X"
Close.BackgroundColor3 = Color3.fromRGB(170,0,0)
Close.TextColor3 = Color3.new(1,1,1)

Close.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

local RS=game.ReplicatedStorage
local N=require(RS.Modules.Net)
local C=require(RS.Modules.CombatUtil)
local P=game.Players.LocalPlayer
local hit=N:RemoteEvent("RegisterHit",true)
local atk=RS.Modules.Net["RE/RegisterAttack"]
task.spawn(function()
while task.wait() do
local c=P.Character if not c then continue end
local r=c:FindFirstChild("HumanoidRootPart")
local t=c:FindFirstChildOfClass("Tool")
if not (r and t) then continue end
local id=tostring(P.UserId):sub(2,4)..tostring(coroutine.running()):sub(11,15)
local didy=false
for _,m in ipairs(workspace.Enemies:GetChildren()) do
local h,u=m:FindFirstChild("HumanoidRootPart"),m:FindFirstChild("Humanoid")
if h and u and u.Health>0 and (h.Position-r.Position).Magnitude<=60 then
if not didy then atk:FireServer() didy=true end
hit:FireServer(h,{{m,h}},nil,nil,id)
     end
end
for _,plr in ipairs(game.Players:GetPlayers()) do
if plr~=P and plr.Character then
local m=plr.Character
local h=m:FindFirstChild("HumanoidRootPart")
local u=m:FindFirstChild("Humanoid")
if h and u and u.Health>0 and (h.Position-r.Position).Magnitude<=60 then
if not didy then atk:FireServer() didy=true end
hit:FireServer(h,{{m,h}},nil,nil,id) 
                      end 
                 end
            end
       end
 end)