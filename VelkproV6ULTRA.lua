local P,S,U,T,C=game:GetService("Players"),game:GetService("RunService"),game:GetService("UserInputService"),game:GetService("TweenService"),workspace.CurrentCamera
local L=P.LocalPlayer
local cf={esp=false,aim=false,wall=true,pred=true,nr=false,part="Head",fov=150,sm=0.3,at=false,fc=1}
local eo,al,wi,nt={},{},{},{}
local R,PT,PC,TX,TD=Color3.fromRGB(255,105,180),Color3.fromRGB(15,15,15),Color3.fromRGB(25,25,25),Color3.fromRGB(240,240,240),Color3.fromRGB(150,150,150)
local CO={Color3.fromRGB(255,105,180),Color3.fromRGB(0,255,255),Color3.fromRGB(0,255,100),Color3.fromRGB(255,50,50),Color3.fromRGB(255,255,255)}
local function mk(c,p,par)local o=Instance.new(c)for k,v in pairs(p)do o[k]=v end if par then o.Parent=par end return o end
local function cr(o,r)return mk("UICorner",{CornerRadius=r},o)end
local function st(o,c,t)return mk("UIStroke",{Color=c,Thickness=t},o)end
local sg=mk("ScreenGui",{Name="VELK_PRO",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=999},L:WaitForChild("PlayerGui"))
local bv=mk("TextButton",{Size=UDim2.new(0,56,0,56),Position=UDim2.new(0,20,0,100),BackgroundColor3=PT,Text="V",TextColor3=R,TextSize=32,Font=Enum.Font.GothamBlack,BorderSizePixel=0,AutoButtonColor=false,Active=true},sg)
cr(bv,UDim.new(1,0));st(bv,R,2)
local pn=mk("Frame",{Size=UDim2.new(0,300,0,440),Position=UDim2.new(0.5,-150,0.5,-220),BackgroundColor3=PT,BorderSizePixel=0,Visible=false,ClipsDescendants=true},sg)
cr(pn,UDim.new(0,14));st(pn,R,2)
local hd=mk("Frame",{Size=UDim2.new(1,0,0,56),BackgroundColor3=PC,BorderSizePixel=0},pn)
cr(hd,UDim.new(0,14))
mk("TextLabel",{Size=UDim2.new(1,-70,1,0),Position=UDim2.new(0,16,0,0),BackgroundTransparency=1,Text="VELK PRO",TextColor3=R,TextSize=22,Font=Enum.Font.GothamBlack,TextXAlignment=Enum.TextXAlignment.Left},hd)
mk("Frame",{Size=UDim2.new(0,60,0,2),Position=UDim2.new(0,16,1,-6),BackgroundColor3=R,BorderSizePixel=0},hd)
local bx=mk("TextButton",{Size=UDim2.new(0,40,0,40),Position=UDim2.new(1,-50,0,8),BackgroundColor3=PT,Text="✕",TextColor3=R,TextSize=20,Font=Enum.Font.GothamBold,BorderSizePixel=0,AutoButtonColor=false},hd)
cr(bx,UDim.new(1,0))
local ct=mk("ScrollingFrame",{Size=UDim2.new(1,-24,1,-70),Position=UDim2.new(0,12,0,62),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=6,ScrollBarImageColor3=R,CanvasSize=UDim2.new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.ScrollingDirection.Y},pn)
mk("UIListLayout",{Padding=UDim.new(0,8),SortOrder=Enum.SortOrder.LayoutOrder},ct)
local function tg(o,t,c)
    local f=mk("Frame",{Size=UDim2.new(1,0,0,48),BackgroundColor3=PC,BorderSizePixel=0,LayoutOrder=o},ct)
    cr(f,UDim.new(0,8))
    local l=mk("TextLabel",{Size=UDim2.new(1,-70,1,0),Position=UDim2.new(0,12,0,0),BackgroundTransparency=1,Text=t,TextColor3=TX,TextSize=15,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Left},f)
    local b=mk("Frame",{Size=UDim2.new(0,18,0,18),Position=UDim2.new(1,-34,0.5,-9),BackgroundColor3=TD,BorderSizePixel=0},f)
    cr(b,UDim.new(1,0))
    local bt=mk("TextButton",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text="",AutoButtonColor=false},f)
    bt.Activated:Connect(function()c(l,b)end)
    return f,l,b
end
local function vs(a,l,b,o,f)
    l.Text=a and o or f
    l.TextColor3=a and R or TX
    T:Create(b,TweenInfo.new(0.2),{BackgroundColor3=a and R or TD}):Play()
end
local _,lA,bA=tg(1,"AIMBOT",function(l,b)cf.aim=not cf.aim;vs(cf.aim,l,b,"AIMBOT: ATIVO","AIMBOT")end)
vs(false,lA,bA,"AIMBOT: ATIVO","AIMBOT")
local _,lE,bE=tg(2,"ESP",function(l,b)cf.esp=not cf.esp;vs(cf.esp,l,b,"ESP: ATIVO","ESP")end)
vs(false,lE,bE,"ESP: ATIVO","ESP")
local _,lW,bW=tg(3,"WALL CHECK",function(l,b)cf.wall=not cf.wall;vs(cf.wall,l,b,"WALL CHECK: ATIVO","WALL CHECK")end)
vs(true,lW,bW,"WALL CHECK: ATIVO","WALL CHECK")
local _,lP,bP=tg(4,"PREDICTION",function(l,b)cf.pred=not cf.pred;vs(cf.pred,l,b,"PREDICTION: ATIVO","PREDICTION")end)
vs(true,lP,bP,"PREDICTION: ATIVO","PREDICTION")
local _,lN,bN=tg(5,"NO RECOIL",function(l,b)cf.nr=not cf.nr;vs(cf.nr,l,b,"NO RECOIL: ATIVO","NO RECOIL")end)
vs(false,lN,bN,"NO RECOIL: ATIVO","NO RECOIL")
local Pt={"Head","Torso","Foot"}
local Nm={"CABEÇA","TRONCO","PÉ"}
local ix=1
local fp=mk("Frame",{Size=UDim2.new(1,0,0,48),BackgroundColor3=PC,BorderSizePixel=0,LayoutOrder=6},ct)
cr(fp,UDim.new(0,8))
local lp=mk("TextLabel",{Size=UDim2.new(1,-40,1,0),Position=UDim2.new(0,12,0,0),BackgroundTransparency=1,Text="MIRA: "..Nm[ix],TextColor3=TX,TextSize=15,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Left},fp)
mk("TextLabel",{Size=UDim2.new(0,20,1,0),Position=UDim2.new(1,-32,0,0),BackgroundTransparency=1,Text="›",TextColor3=R,TextSize=24,Font=Enum.Font.GothamBold},fp)
local bp=mk("TextButton",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text=""},fp)
bp.Activated:Connect(function()
    ix=ix+1;if ix>#Pt then ix=1 end
    cf.part=Pt[ix];lp.Text="MIRA: "..Nm[ix];lp.TextColor3=R
    task.delay(0.25,function()lp.TextColor3=TX end)
end)
local ff=mk("Frame",{Size=UDim2.new(1,0,0,68),BackgroundColor3=PC,BorderSizePixel=0,LayoutOrder=7},ct)
cr(ff,UDim.new(0,8))
local lf=mk("TextLabel",{Size=UDim2.new(1,-20,0,24),Position=UDim2.new(0,12,0,6),BackgroundTransparency=1,Text="FOV: "..cf.fov,TextColor3=TX,TextSize=14,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Left},ff)
local tr=mk("Frame",{Size=UDim2.new(1,-24,0,8),Position=UDim2.new(0,12,0,44),BackgroundColor3=Color3.fromRGB(50,50,50),BorderSizePixel=0},ff)
cr(tr,UDim.new(1,0))
local pr=mk("Frame",{Size=UDim2.new(0,0,1,0),BackgroundColor3=R,BorderSizePixel=0},tr)
cr(pr,UDim.new(1,0))
local bs=mk("Frame",{Size=UDim2.new(0,20,0,20),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0,0,0.5,0),BackgroundColor3=R,BorderSizePixel=0},tr)
cr(bs,UDim.new(1,0))
local MN,MX=50,400
local function uS()local a=(cf.fov-MN)/(MX-MN);pr.Size=UDim2.new(a,0,1,0);bs.Position=UDim2.new(a,0,0.5,0);lf.Text="FOV: "..cf.fov end
uS()
local dg=false
tr.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then dg=true end end)
U.InputEnded:Connect(function(i)if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then dg=false end end)
U.InputChanged:Connect(function(i)
    if dg and (i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseMovement)then
        local a=math.clamp((i.Position.X-tr.AbsolutePosition.X)/tr.AbsoluteSize.X,0,1)
        cf.fov=math.floor(MN+a*(MX-MN));uS()
    end
end)
local fs=mk("Frame",{Size=UDim2.new(1,0,0,68),BackgroundColor3=PC,BorderSizePixel=0,LayoutOrder=8},ct)
cr(fs,UDim.new(0,8))
local ls=mk("TextLabel",{Size=UDim2.new(1,-20,0,24),Position=UDim2.new(0,12,0,6),BackgroundTransparency=1,Text="SMOOTH: "..cf.sm,TextColor3=TX,TextSize=14,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Left},fs)
local ts=mk("Frame",{Size=UDim2.new(1,-24,0,8),Position=UDim2.new(0,12,0,44),BackgroundColor3=Color3.fromRGB(50,50,50),BorderSizePixel=0},fs)
cr(ts,UDim.new(1,0))
local ps=mk("Frame",{Size=UDim2.new(0,0,1,0),BackgroundColor3=R,BorderSizePixel=0},ts)
cr(ps,UDim.new(1,0))
local bss=mk("Frame",{Size=UDim2.new(0,20,0,20),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0,0,0.5,0),BackgroundColor3=R,BorderSizePixel=0},ts)
cr(bss,UDim.new(1,0))
local SMIN,SMAX=0.05,0.8
local function uS2()local a=(cf.sm-SMIN)/(SMAX-SMIN);ps.Size=UDim2.new(a,0,1,0);bss.Position=UDim2.new(a,0,0.5,0);ls.Text="SMOOTH: "..string.format("%.2f",cf.sm) end
uS2()
local dg2=false
ts.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then dg2=true end end)
U.InputEnded:Connect(function(i)if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then dg2=false end end)
U.InputChanged:Connect(function(i)
    if dg2 and (i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseMovement)then
        local a=math.clamp((i.Position.X-ts.AbsolutePosition.X)/ts.AbsoluteSize.X,0,1)
        cf.sm=SMIN+a*(SMAX-SMIN);uS2()
    end
end)
local fc=mk("Frame",{Size=UDim2.new(1,0,0,56),BackgroundColor3=PC,BorderSizePixel=0,LayoutOrder=9},ct)
cr(fc,UDim.new(0,8))
mk("TextLabel",{Size=UDim2.new(1,-100,1,0),Position=UDim2.new(0,12,0,0),BackgroundTransparency=1,Text="COR FOV:",TextColor3=TX,TextSize=14,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Left},fc)
for i=1,#CO do
    local cb=mk("TextButton",{Size=UDim2.new(0,32,0,32),Position=UDim2.new(1,-180+(i-1)*36,0.5,-16),BackgroundColor3=CO[i],Text="",BorderSizePixel=0,AutoButtonColor=false},fc)
    cr(cb,UDim.new(1,0))
    if i==cf.fc then st(cb,Color3.fromRGB(255,255,255),3) end
    cb.Activated:Connect(function()
        cf.fc=i
        for _,ch in pairs(fc:GetChildren())do if ch:IsA("TextButton")then for _,s in pairs(ch:GetChildren())do if s:IsA("UIStroke")then s:Destroy()end end end end
        st(cb,Color3.fromRGB(255,255,255),3)
        if fv then fv.Color=CO[i] end
    end)
end
local fa=mk("Frame",{Size=UDim2.new(1,0,0,48),BackgroundColor3=PC,BorderSizePixel=0,LayoutOrder=10},ct)
cr(fa,UDim.new(0,8))
mk("TextLabel",{Size=UDim2.new(1,-20,1,0),Position=UDim2.new(0,12,0,0),BackgroundTransparency=1,Text="ALIADOS  ›",TextColor3=TX,TextSize=15,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Left},fa)
local ba=mk("TextButton",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text=""},fa)
local fsv=mk("Frame",{Size=UDim2.new(1,0,0,48),BackgroundColor3=PC,BorderSizePixel=0,LayoutOrder=11},ct)
cr(fsv,UDim.new(0,8))
mk("TextLabel",{Size=UDim2.new(1,-20,1,0),Position=UDim2.new(0,12,0,0),BackgroundTransparency=1,Text="💾 SALVAR CONFIG",TextColor3=TX,TextSize=15,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Left},fsv)
local bsv=mk("TextButton",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text=""},fsv)
local pa=mk("Frame",{Size=UDim2.new(1,-24,1,-70),Position=UDim2.new(0,12,0,62),BackgroundColor3=PT,BorderSizePixel=0,Visible=false,ZIndex=5},pn)
cr(pa,UDim.new(0,8))
local bv2=mk("TextButton",{Size=UDim2.new(0,90,0,36),BackgroundColor3=PC,Text="‹ VOLTAR",TextColor3=R,TextSize=13,Font=Enum.Font.GothamBold,BorderSizePixel=0,ZIndex=6},pa)
cr(bv2,UDim.new(0,6))
local bat=mk("TextButton",{Size=UDim2.new(1,0,0,44),Position=UDim2.new(0,0,0,44),BackgroundColor3=PC,Text="TEAM CHECK: OFF",TextColor3=TX,TextSize=13,Font=Enum.Font.GothamBold,BorderSizePixel=0,ZIndex=6},pa)
cr(bat,UDim.new(0,6))
local la=mk("ScrollingFrame",{Size=UDim2.new(1,0,1,-98),Position=UDim2.new(0,0,0,98),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=6,ScrollBarImageColor3=R,CanvasSize=UDim2.new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=6},pa)
mk("UIListLayout",{Padding=UDim.new(0,4),SortOrder=Enum.SortOrder.LayoutOrder},la)
local function ehA(p)
    if p==L then return true end
    if al[p] then return true end
    if cf.at and L.Team and p.Team==L.Team then return true end
    return false
end
function RL()
    for _,w in pairs(wi)do if w.frame and w.frame.Parent then w.frame:Destroy()end end
    wi={}
    local o=0
    for _,p in pairs(P:GetPlayers())do
        if p~=L then
            o=o+1
            local rw=mk("Frame",{Size=UDim2.new(1,-6,0,40),BackgroundColor3=PC,BorderSizePixel=0,LayoutOrder=o,ZIndex=7},la)
            cr(rw,UDim.new(0,6))
            local lb=mk("TextLabel",{Size=UDim2.new(1,-50,1,0),Position=UDim2.new(0,8,0,0),BackgroundTransparency=1,Text=p.Name,TextColor3=al[p] and R or TX,TextSize=13,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,ZIndex=8},rw)
            local bt=mk("TextButton",{Size=UDim2.new(0,36,0,36),Position=UDim2.new(1,-42,0.5,-18),BackgroundColor3=PT,Text=al[p] and "✔" or "✖",TextColor3=al[p] and R or TD,TextSize=18,Font=Enum.Font.GothamBold,BorderSizePixel=0,ZIndex=8},rw)
            cr(bt,UDim.new(1,0))
            bt.Activated:Connect(function()
                al[p]=not al[p] or nil
                bt.Text=al[p] and "✔" or "✖"
                bt.TextColor3=al[p] and R or TD
                lb.TextColor3=al[p] and R or TX
            end)
            wi[p]={frame=rw,btn=bt,label=lb}
        end
    end
    if o==0 then
        mk("TextLabel",{Size=UDim2.new(1,0,0,40),BackgroundTransparency=1,Text="Nenhum jogador na sessão.",TextColor3=TD,TextSize=13,Font=Enum.Font.Gotham},la)
    end
end
ba.Activated:Connect(function()ct.Visible=false;pa.Visible=true;RL()end)
bv2.Activated:Connect(function()pa.Visible=false;ct.Visible=true end)
bat.Activated:Connect(function()
    cf.at=not cf.at
    bat.Text="TEAM CHECK: "..(cf.at and "ON" or "OFF")
    bat.TextColor3=cf.at and R or TX
    RL()
end)
bsv.Activated:Connect(function()
    local ok=pcall(function()
        local d=string.format('{"esp":%s,"aim":%s,"wall":%s,"pred":%s,"nr":%s,"part":"%s","fov":%d,"sm":%.2f,"at":%s,"fc":%d}',
            tostring(cf.esp),tostring(cf.aim),tostring(cf.wall),tostring(cf.pred),tostring(cf.nr),cf.part,cf.fov,cf.sm,tostring(cf.at),cf.fc)
        writefile("velkpro_config.json",d)
    end)
    local lbl=fsv:FindFirstChildOfClass("TextLabel")
    lbl.Text=ok and "💾 SALVO!" or "⚠️ ERRO"
    lbl.TextColor3=ok and R or Color3.fromRGB(255,80,80)
    task.delay(1.5,function()lbl.Text="💾 SALVAR CONFIG";lbl.TextColor3=TX end)
end)
pcall(function()
    if isfile and isfile("velkpro_config.json")then
        local d=game:GetService("HttpService"):JSONDecode(readfile("velkpro_config.json"))
        for k,v in pairs(d)do cf[k]=v end
        if cf.aim then vs(true,lA,bA,"AIMBOT: ATIVO","AIMBOT")end
        if cf.esp then vs(true,lE,bE,"ESP: ATIVO","ESP")end
        vs(cf.wall,lW,bW,"WALL CHECK: ATIVO","WALL CHECK")
        vs(cf.pred,lP,bP,"PREDICTION: ATIVO","PREDICTION")
        vs(cf.nr,lN,bN,"NO RECOIL: ATIVO","NO RECOIL")
    end
end)
local fv=nil
pcall(function()
    fv=Drawing.new("Circle")
    fv.Visible=false;fv.Thickness=2;fv.Color=CO[cf.fc];fv.Filled=false;fv.Transparency=0.7
end)
S.RenderStepped:Connect(function()
    if fv then
        fv.Position=C.ViewportSize/2;fv.Radius=cf.fov;fv.Visible=cf.aim;fv.Color=CO[cf.fc]
    end
end)
local function lE2()
    for _,o in pairs(eo)do if o and o.Parent then o:Destroy()end end
    for _,t in pairs(nt)do if t and t.gui and t.gui.Parent then t.gui:Destroy()end end
    eo={};nt={}
end
local function aE(p)
    if ehA(p)then return end
    if not p.Character or not p.Character:FindFirstChild("HumanoidRootPart")then return end
    if eo[p] and eo[p].Parent then return end
    local h=mk("Highlight",{Adornee=p.Character,DepthMode=Enum.HighlightDepthMode.AlwaysOnTop,FillColor=CO[cf.fc],OutlineColor=Color3.fromRGB(255,255,255),FillTransparency=0.55},p.Character)
    eo[p]=h
    local bg=mk("BillboardGui",{Size=UDim2.new(0,200,0,40),StudsOffset=Vector3.new(0,3,0),AlwaysOnTop=true,Adornee=p.Character:FindFirstChild("Head") or p.Character:FindFirstChild("HumanoidRootPart")},p.Character)
    local txt=mk("TextLabel",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text=p.Name.." [0m]",TextColor3=CO[cf.fc],TextSize=14,Font=Enum.Font.GothamBold,TextStrokeColor3=Color3.fromRGB(0,0,0),TextStrokeTransparency=0},bg)
    nt[p]={gui=bg,label=txt}
end
task.spawn(function()
    while true do
        task.wait(1)
        if cf.esp then
            for _,p in pairs(P:GetPlayers())do
                if ehA(p)then
                    if eo[p]then if eo[p].Parent then eo[p]:Destroy()end;eo[p]=nil end
                    if nt[p]then if nt[p].gui and nt[p].gui.Parent then nt[p].gui:Destroy()end;nt[p]=nil end
                else aE(p)end
            end
        else lE2()end
    end
end)
S.RenderStepped:Connect(function()
    if not cf.esp then return end
    local mp=L.Character and L.Character:FindFirstChild("HumanoidRootPart") and L.Character.HumanoidRootPart.Position
    if not mp then return end
    for p,t in pairs(nt)do
        if p.Character and p.Character:FindFirstChild("HumanoidRootPart") and t.label then
            local d=math.floor((p.Character.HumanoidRootPart.Position-mp).Magnitude)
            t.label.Text=p.Name.." ["..d.."m]"
        end
    end
end)
local RP=RaycastParams.new()
RP.FilterType=Enum.RaycastFilterType.Exclude
RP.IgnoreWater=true
local function tp(pt)
    local ig={L.Character}
    if pt.Parent then table.insert(ig,pt.Parent)end
    RP.FilterDescendantsInstances=ig
    local res=workspace:Raycast(C.CFrame.Position,pt.Position-C.CFrame.Position,RP)
    if not res then return false end
    if res.Instance:IsDescendantOf(pt.Parent)then return false end
    return true
end
local function op(ch)
    if cf.part=="Head" then return ch:FindFirstChild("Head")end
    if cf.part=="Torso" then return ch:FindFirstChild("UpperTorso") or ch:FindFirstChild("Torso") or ch:FindFirstChild("HumanoidRootPart")end
    if cf.part=="Foot" then return ch:FindFirstChild("LeftFoot") or ch:FindFirstChild("RightFoot") or ch:FindFirstChild("LeftLeg") or ch:FindFirstChild("RightLeg") or ch:FindFirstChild("HumanoidRootPart")end
    return ch:FindFirstChild("Head")
end
S.RenderStepped:Connect(function()
    if not cf.aim then return end
    local ct2=C.ViewportSize/2;local alv,men=nil,cf.fov
    for _,p in pairs(P:GetPlayers())do
        if not ehA(p) and p.Character then
            local hum=p.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health>0 then
                local pt=op(p.Character)
                if pt then
                    local ps,vv=C:WorldToViewportPoint(pt.Position)
                    if vv then
                        local d=(Vector2.new(ps.X,ps.Y)-ct2).Magnitude
                        if d<men and (not cf.wall or not tp(pt))then men=d;alv=pt end
                    end
                end
            end
        end
    end
    if alv then
        local pf=alv.Position
        if cf.pred and alv.Parent then
            local hrp=alv.Parent:FindFirstChild("HumanoidRootPart")
            if hrp then
                local v=hrp.AssemblyLinearVelocity
                local d=(hrp.Position-C.CFrame.Position).Magnitude
                pf=pf+v*(d/1000)*0.5
            end
        end
        C.CFrame=C.CFrame:Lerp(CFrame.new(C.CFrame.Position,pf),cf.sm)
    end
end)
local rc
local function aNR()
    if rc then rc:Disconnect();rc=nil end
    if not cf.nr then return end
    rc=S.RenderStepped:Connect(function()
        if L.Character then C.CFrame=C.CFrame*CFrame.Angles(0,0,0)end
    end)
end
local vO=vs
vs=function(a,l,b,o,f)
    vO(a,l,b,o,f)
    if o:find("NO RECOIL")then aNR()end
end
local dg3,dS,sP=false,nil,nil
bv.InputBegan:Connect(function(i)
    if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then
        dg3=true;dS=i.Position;sP=bv.Position
    end
end)
U.InputEnded:Connect(function(i)if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then dg3=false end end)
U.InputChanged:Connect(function(i)
    if dg3 and (i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseMovement)then
        local d=i.Position-dS
        bv.Position=UDim2.new(sP.X.Scale,sP.X.Offset+d.X,sP.Y.Scale,sP.Y.Offset+d.Y)
    end
end)
bv.Activated:Connect(function()pn.Visible=not pn.Visible end)
bx.Activated:Connect(function()pn.Visible=false end)
P.PlayerAdded:Connect(function()if pa.Visible then RL()end end)
P.PlayerRemoving:Connect(function(p)
    al[p]=nil
    if wi[p] and wi[p].frame then wi[p].frame:Destroy()end
    wi[p]=nil
    if eo[p]then if eo[p].Parent then eo[p]:Destroy()end;eo[p]=nil end
    if nt[p]then if nt[p].gui and nt[p].gui.Parent then nt[p].gui:Destroy()end;nt[p]=nil end
    if pa.Visible then RL()end
end)
L.CharacterRemoving:Connect(lE2)
print("[VELK PRO v6 ULTRA] OK")
