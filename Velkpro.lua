local P,S,U,T,C=game:GetService("Players"),game:GetService("RunService"),game:GetService("UserInputService"),game:GetService("TweenService"),workspace.CurrentCamera
local L=P.LocalPlayer
local cfg={esp=false,aim=false,part="Head",fov=150,smooth=0.3,autoTeam=false}
local espObj,ali,wui={},{},{}
local R,PT,PC,TX,TD=Color3.fromRGB(255,105,180),Color3.fromRGB(15,15,15),Color3.fromRGB(25,25,25),Color3.fromRGB(240,240,240),Color3.fromRGB(150,150,150)

local function mk(cls,props,parent)
    local o=Instance.new(cls)
    for k,v in pairs(props) do o[k]=v end
    if parent then o.Parent=parent end
    return o
end
local function corner(o,r) return mk("UICorner",{CornerRadius=r},o) end
local function stroke(o,c,t) return mk("UIStroke",{Color=c,Thickness=t},o) end

local sg=mk("ScreenGui",{Name="VELK_PRO",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=999},L:WaitForChild("PlayerGui"))

-- Botão V
local bv=mk("TextButton",{Size=UDim2.new(0,52,0,52),Position=UDim2.new(0,20,0,100),BackgroundColor3=PT,Text="V",TextColor3=R,TextSize=30,Font=Enum.Font.GothamBlack,BorderSizePixel=0,AutoButtonColor=false,Active=true},sg)
corner(bv,UDim.new(1,0)); stroke(bv,R,2)

-- Painel
local pn=mk("Frame",{Size=UDim2.new(0,280,0,380),Position=UDim2.new(0.5,-140,0.5,-190),BackgroundColor3=PT,BorderSizePixel=0,Visible=false,ClipsDescendants=true},sg)
corner(pn,UDim.new(0,14)); stroke(pn,R,2)

-- Header
local hd=mk("Frame",{Size=UDim2.new(1,0,0,56),BackgroundColor3=PC,BorderSizePixel=0},pn)
corner(hd,UDim.new(0,14))
mk("TextLabel",{Size=UDim2.new(1,-70,1,0),Position=UDim2.new(0,16,0,0),BackgroundTransparency=1,Text="VELK PRO",TextColor3=R,TextSize=22,Font=Enum.Font.GothamBlack,TextXAlignment=Enum.TextXAlignment.Left},hd)
mk("Frame",{Size=UDim2.new(0,60,0,2),Position=UDim2.new(0,16,1,-6),BackgroundColor3=R,BorderSizePixel=0},hd)
local bx=mk("TextButton",{Size=UDim2.new(0,32,0,32),Position=UDim2.new(1,-42,0,12),BackgroundColor3=PT,Text="✕",TextColor3=R,TextSize=18,Font=Enum.Font.GothamBold,BorderSizePixel=0,AutoButtonColor=false},hd)
corner(bx,UDim.new(1,0))

-- Container
local ct=mk("Frame",{Size=UDim2.new(1,-24,1,-70),Position=UDim2.new(0,12,0,62),BackgroundTransparency=1},pn)
mk("UIListLayout",{Padding=UDim.new(0,8),SortOrder=Enum.SortOrder.LayoutOrder},ct)

-- Helper toggle
local function tog(ord,txt,cb)
    local f=mk("Frame",{Size=UDim2.new(1,0,0,44),BackgroundColor3=PC,BorderSizePixel=0,LayoutOrder=ord},ct)
    corner(f,UDim.new(0,8))
    local lb=mk("TextLabel",{Size=UDim2.new(1,-70,1,0),Position=UDim2.new(0,12,0,0),BackgroundTransparency=1,Text=txt,TextColor3=TX,TextSize=14,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Left},f)
    local bo=mk("Frame",{Size=UDim2.new(0,16,0,16),Position=UDim2.new(1,-32,0.5,-8),BackgroundColor3=TD,BorderSizePixel=0},f)
    corner(bo,UDim.new(1,0))
    local b=mk("TextButton",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text="",AutoButtonColor=false},f)
    b.Activated:Connect(function() cb(lb,bo) end)
    return f,lb,bo
end
local function vis(at,lb,bo,on,off)
    lb.Text=at and on or off
    lb.TextColor3=at and R or TX
    T:Create(bo,TweenInfo.new(0.2),{BackgroundColor3=at and R or TD}):Play()
end

local _,lA,bA=tog(1,"AIMBOT",function(l,b) cfg.aim=not cfg.aim; vis(cfg.aim,l,b,"AIMBOT: ATIVO","AIMBOT") end)
vis(false,lA,bA,"AIMBOT: ATIVO","AIMBOT")
local _,lE,bE=tog(2,"ESP",function(l,b) cfg.esp=not cfg.esp; vis(cfg.esp,l,b,"ESP: ATIVO","ESP") end)
vis(false,lE,bE,"ESP: ATIVO","ESP")

-- Seletor parte
local Pt={"Head","Torso","Foot"}
local Nm={"CABEÇA","TRONCO","PÉ"}
local ix=1
local fp=mk("Frame",{Size=UDim2.new(1,0,0,44),BackgroundColor3=PC,BorderSizePixel=0,LayoutOrder=3},ct)
corner(fp,UDim.new(0,8))
local lp=mk("TextLabel",{Size=UDim2.new(1,-40,1,0),Position=UDim2.new(0,12,0,0),BackgroundTransparency=1,Text="MIRA: "..Nm[ix],TextColor3=TX,TextSize=14,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Left},fp)
mk("TextLabel",{Size=UDim2.new(0,20,1,0),Position=UDim2.new(1,-32,0,0),BackgroundTransparency=1,Text="›",TextColor3=R,TextSize=22,Font=Enum.Font.GothamBold},fp)
local bp=mk("TextButton",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text=""},fp)
bp.Activated:Connect(function()
    ix=ix+1; if ix>#Pt then ix=1 end
    cfg.part=Pt[ix]; lp.Text="MIRA: "..Nm[ix]; lp.TextColor3=R
    task.delay(0.25,function() lp.TextColor3=TX end)
end)

-- Slider FOV
local ff=mk("Frame",{Size=UDim2.new(1,0,0,64),BackgroundColor3=PC,BorderSizePixel=0,LayoutOrder=4},ct)
corner(ff,UDim.new(0,8))
local lf=mk("TextLabel",{Size=UDim2.new(1,-20,0,22),Position=UDim2.new(0,12,0,6),BackgroundTransparency=1,Text="FOV: "..cfg.fov,TextColor3=TX,TextSize=13,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Left},ff)
local tr=mk("Frame",{Size=UDim2.new(1,-24,0,6),Position=UDim2.new(0,12,0,40),BackgroundColor3=Color3.fromRGB(50,50,50),BorderSizePixel=0},ff)
corner(tr,UDim.new(1,0))
local pr=mk("Frame",{Size=UDim2.new(0,0,1,0),BackgroundColor3=R,BorderSizePixel=0},tr)
corner(pr,UDim.new(1,0))
local bs=mk("Frame",{Size=UDim2.new(0,16,0,16),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0,0,0.5,0),BackgroundColor3=R,BorderSizePixel=0},tr)
corner(bs,UDim.new(1,0))
local MN,MX=50,400
local function upSld() local a=(cfg.fov-MN)/(MX-MN); pr.Size=UDim2.new(a,0,1,0); bs.Position=UDim2.new(a,0,0.5,0); lf.Text="FOV: "..cfg.fov end
upSld()
local drag=false
tr.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then drag=true end end)
U.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then drag=false end end)
U.InputChanged:Connect(function(i)
    if drag and (i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseMovement) then
        local a=math.clamp((i.Position.X-tr.AbsolutePosition.X)/tr.AbsoluteSize.X,0,1)
        cfg.fov=math.floor(MN+a*(MX-MN)); upSld()
    end
end)

-- Botão Aliados
local fa=mk("Frame",{Size=UDim2.new(1,0,0,44),BackgroundColor3=PC,BorderSizePixel=0,LayoutOrder=5},ct)
corner(fa,UDim.new(0,8))
mk("TextLabel",{Size=UDim2.new(1,-20,1,0),Position=UDim2.new(0,12,0,0),BackgroundTransparency=1,Text="ALIADOS  ›",TextColor3=TX,TextSize=14,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Left},fa)
local ba=mk("TextButton",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text=""},fa)

-- Sub-painel
local pa=mk("Frame",{Size=UDim2.new(1,-24,1,-70),Position=UDim2.new(0,12,0,62),BackgroundColor3=PT,BorderSizePixel=0,Visible=false,ZIndex=5},pn)
corner(pa,UDim.new(0,8))
local bv2=mk("TextButton",{Size=UDim2.new(0,80,0,30),BackgroundColor3=PC,Text="‹ VOLTAR",TextColor3=R,TextSize=12,Font=Enum.Font.GothamBold,BorderSizePixel=0,ZIndex=6},pa)
corner(bv2,UDim.new(0,6))
local bat=mk("TextButton",{Size=UDim2.new(1,0,0,36),Position=UDim2.new(0,0,0,34),BackgroundColor3=PC,Text="AUTO-TIME: OFF",TextColor3=TX,TextSize=12,Font=Enum.Font.GothamBold,BorderSizePixel=0,ZIndex=6},pa)
corner(bat,UDim.new(0,6))
local la=mk("ScrollingFrame",{Size=UDim2.new(1,0,1,-78),Position=UDim2.new(0,0,0,76),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=4,ScrollBarImageColor3=R,CanvasSize=UDim2.new(0,0,0,0),ZIndex=6},pa)
mk("UIListLayout",{Padding=UDim.new(0,4),SortOrder=Enum.SortOrder.LayoutOrder},la)

local function ehAli(p)
    if p==L then return true end
    if ali[p] then return true end
    if cfg.autoTeam and L.Team and p.Team==L.Team then return true end
    return false
end

function RendList()
    for _,w in pairs(wui) do if w.frame and w.frame.Parent then w.frame:Destroy() end end
    wui={}
    local o=0
    for _,p in pairs(P:GetPlayers()) do
        if p~=L then
            o=o+1
            local rw=mk("Frame",{Size=UDim2.new(1,-6,0,32),BackgroundColor3=PC,BorderSizePixel=0,LayoutOrder=o,ZIndex=7},la)
            corner(rw,UDim.new(0,6))
            local lb=mk("TextLabel",{Size=UDim2.new(1,-40,1,0),Position=UDim2.new(0,8,0,0),BackgroundTransparency=1,Text=p.Name,TextColor3=ali[p] and R or TX,TextSize=12,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,ZIndex=8},rw)
            local bt=mk("TextButton",{Size=UDim2.new(0,28,0,28),Position=UDim2.new(1,-32,0.5,-14),BackgroundColor3=PT,Text=ali[p] and "✔" or "✖",TextColor3=ali[p] and R or TD,TextSize=16,Font=Enum.Font.GothamBold,BorderSizePixel=0,ZIndex=8},rw)
            corner(bt,UDim.new(1,0))
            bt.Activated:Connect(function()
                ali[p]=not ali[p] or nil
                bt.Text=ali[p] and "✔" or "✖"
                bt.TextColor3=ali[p] and R or TD
                lb.TextColor3=ali[p] and R or TX
            end)
            wui[p]={frame=rw,btn=bt,label=lb}
        end
    end
    if o==0 then
        mk("TextLabel",{Size=UDim2.new(1,0,0,32),BackgroundTransparency=1,Text="Nenhum jogador na sessão.",TextColor3=TD,TextSize=12,Font=Enum.Font.Gotham},la)
    end
end

ba.Activated:Connect(function() ct.Visible=false; pa.Visible=true; RendList() end)
bv2.Activated:Connect(function() pa.Visible=false; ct.Visible=true end)
bat.Activated:Connect(function()
    cfg.autoTeam=not cfg.autoTeam
    bat.Text="AUTO-TIME: "..(cfg.autoTeam and "ON" or "OFF")
    bat.TextColor3=cfg.autoTeam and R or TX
    RendList()
end)

-- FOV Circle
local fovC=nil
pcall(function()
    fovC=Drawing.new("Circle")
    fovC.Visible=false; fovC.Thickness=2; fovC.Color=R; fovC.Filled=false; fovC.Transparency=0.7
end)
S.RenderStepped:Connect(function()
    if fovC then
        fovC.Position=C.ViewportSize/2; fovC.Radius=cfg.fov; fovC.Visible=cfg.aim
    end
end)

-- ESP
local function limparEsp()
    for _,o in pairs(espObj) do if o and o.Parent then o:Destroy() end end
    espObj={}
end
local function apEsp(p)
    if ehAli(p) then return end
    if not p.Character or not p.Character:FindFirstChild("HumanoidRootPart") then return end
    if espObj[p] and espObj[p].Parent then return end
    local h=mk("Highlight",{Adornee=p.Character,DepthMode=Enum.HighlightDepthMode.AlwaysOnTop,FillColor=R,OutlineColor=Color3.fromRGB(255,255,255),FillTransparency=0.55},p.Character)
    espObj[p]=h
end
task.spawn(function()
    while true do
        task.wait(1)
        if cfg.esp then
            for _,p in pairs(P:GetPlayers()) do
                if ehAli(p) then
                    if espObj[p] then if espObj[p].Parent then espObj[p]:Destroy() end; espObj[p]=nil end
                else apEsp(p) end
            end
        else limparEsp() end
    end
end)

-- Aimbot
local function obterParte(ch)
    if cfg.part=="Head" then return ch:FindFirstChild("Head") end
    if cfg.part=="Torso" then return ch:FindFirstChild("UpperTorso") or ch:FindFirstChild("Torso") or ch:FindFirstChild("HumanoidRootPart") end
    if cfg.part=="Foot" then return ch:FindFirstChild("LeftFoot") or ch:FindFirstChild("RightFoot") or ch:FindFirstChild("LeftLeg") or ch:FindFirstChild("RightLeg") or ch:FindFirstChild("HumanoidRootPart") end
    return ch:FindFirstChild("Head")
end
S.RenderStepped:Connect(function()
    if not cfg.aim then return end
    local ct2=C.ViewportSize/2; local alvo,men=nil,cfg.fov
    for _,p in pairs(P:GetPlayers()) do
        if not ehAli(p) and p.Character then
            local hum=p.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health>0 then
                local pt=obterParte(p.Character)
                if pt then
                    local ps,vs=C:WorldToViewportPoint(pt.Position)
                    if vs then
                        local d=(Vector2.new(ps.X,ps.Y)-ct2).Magnitude
                        if d<men then men=d; alvo=pt end
                    end
                end
            end
        end
    end
    if alvo then C.CFrame=C.CFrame:Lerp(CFrame.new(C.CFrame.Position,alvo.Position),cfg.smooth) end
end)

-- Arrastar botão V
local dg,dS,sP=false,nil,nil
bv.InputBegan:Connect(function(i)
    if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then
        dg=true; dS=i.Position; sP=bv.Position
    end
end)
U.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then dg=false end end)
U.InputChanged:Connect(function(i)
    if dg and (i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseMovement) then
        local d=i.Position-dS
        bv.Position=UDim2.new(sP.X.Scale,sP.X.Offset+d.X,sP.Y.Scale,sP.Y.Offset+d.Y)
    end
end)

-- Abrir/fechar
bv.Activated:Connect(function() pn.Visible=not pn.Visible end)
bx.Activated:Connect(function() pn.Visible=false end)

-- Atualizar lista
P.PlayerAdded:Connect(function() if pa.Visible then RendList() end end)
P.PlayerRemoving:Connect(function(p)
    ali[p]=nil
    if wui[p] and wui[p].frame then wui[p].frame:Destroy() end
    wui[p]=nil
    if espObj[p] then if espObj[p].Parent then espObj[p]:Destroy() end; espObj[p]=nil end
    if pa.Visible then RendList() end
end)
L.CharacterRemoving:Connect(limparEsp)

print("[VELK PRO] OK")
