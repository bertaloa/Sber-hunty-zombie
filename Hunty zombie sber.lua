local a=game:GetService("Players")
local b=game:GetService("Workspace")
local c=game:GetService("RunService")
local d=game:GetService("CoreGui")
local e=game:GetService("Teams")
local f=Instance

local g=false
local h=false
local i=false
local j=false
local k=80

local l=f.new("ScreenGui",d)
l.Name="SBER_MENU"

local m=f.new("TextButton")
m.Size=UDim2.new(0,120,0,40)
m.Position=UDim2.new(0,20,0,200)
m.Text="SBER MENU"
m.BackgroundColor3=Color3.fromRGB(0,162,255)
m.TextColor3=Color3.fromRGB(255,255,255)
m.TextScaled=true
m.Active=true
m.Draggable=true
m.Parent=l

local n=f.new("Frame")
n.Size=UDim2.new(0,350,0,300)
n.Position=UDim2.new(0.5,-175,0.5,-150)
n.BackgroundColor3=Color3.fromRGB(20,20,40)
n.Visible=false
n.Active=true
n.Draggable=true
n.Parent=l

local o=f.new("TextLabel")
o.Size=UDim2.new(1,0,0,40)
o.Position=UDim2.new(0,0,0,0)
o.BackgroundTransparency=1
o.Font=Enum.Font.SourceSansBold
o.TextScaled=true
o.Text="SBER HUB"
o.TextColor3=Color3.fromRGB(0,200,255)
o.Parent=n

local function p(q,r,s,t)
    local u=f.new("TextButton")
    u.Size=UDim2.new(0,260,0,30)
    u.Position=UDim2.new(0,20,0,q)
    u.BackgroundColor3=Color3.fromRGB(0,100,200)
    u.TextColor3=Color3.new(1,1,1)
    u.Text=r.." [OFF]"
    u.Parent=n
    u.MouseButton1Click:Connect(function()
        local v=not s()
        t(v)
        u.Text=r.." ["..(v and"ON" or"OFF").."]"
    end)
end

c.RenderStepped:Connect(function()
    local w=a.LocalPlayer.Character
    if w and w:FindFirstChildOfClass("Humanoid") and g then
        w.Humanoid.WalkSpeed=k
    end
end)

local function x(y)
    if y then
        c.Stepped:Connect(function()
            local z=a.LocalPlayer.Character
            if z then
                for _,A in pairs(z:GetDescendants()) do
                    if A:IsA("BasePart") then
                        A.CanCollide=false
                    end
                end
            end
        end)
    end
end

c.RenderStepped:Connect(function()
    if i then
        for _,B in pairs(b:GetDescendants()) do
            if B:IsA("Model") and B:FindFirstChild("HumanoidRootPart") then
                local C=a:GetPlayerFromCharacter(B)
                if not C then
                    local D=B:FindFirstChild("SBER_HIGHLIGHT")
                    if not D then
                        D=f.new("Highlight")
                        D.Adornee=B
                        D.FillColor=Color3.fromRGB(0,255,0)
                        D.FillTransparency=0.5
                        D.OutlineTransparency=1
                        D.Name="SBER_HIGHLIGHT"
                        D.Parent=B
                    end
                end
            end
        end
    else
        for _,B in pairs(b:GetDescendants()) do
            local D=B:FindFirstChild("SBER_HIGHLIGHT")
            if D then D:Destroy() end
        end
    end
end)

local function aa(bb)
    _G.SBER_ATTACK=bb
    task.spawn(function()
        while _G.SBER_ATTACK do
            task.wait()
            local cc=a.LocalPlayer.Character
            local dd=cc and cc:FindFirstChild("HumanoidRootPart")
            local ee=cc and cc:FindFirstChildOfClass("Humanoid")
            local ff=a.LocalPlayer.Team
            if dd and ee and ee.Health>0 then
                for _,GG in pairs(b:GetDescendants()) do
                    if GG:IsA("Model") and GG:FindFirstChild("HumanoidRootPart") then
                        local HH=a:GetPlayerFromCharacter(GG)
                        if not HH or HH.Team~=ff then
                            dd.CFrame=GG.HumanoidRootPart.CFrame+Vector3.new(0,5,0)
                        end
                    end
                end
            end
        end
    end)
end

p(50,"WalkSpeed",function() return g end,function(v) g=v end)
p(90,"Noclip",function() return h end,function(v) h=v end,x)
p(130,"ESP Mobs",function() return i end,function(v) i=v end)
p(170,"Attack Mob",function() return j end,function(v) j=v end,aa)

m.MouseButton1Click:Connect(function() n.Visible=not n.Visible end)
