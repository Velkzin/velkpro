local P,L,W,U,RS,TS=game:GetService("Players"),game:GetService("Lighting"),workspace,game:GetService("UserInputService"),game:GetService("RunService"),game:GetService("TweenService")
local T,C=W.Terrain,(gethui and gethui()) or game:GetService("CoreGui")
pcall(function()C.LowModeGui:Destroy()end)
local PINK,wk=Color3.fromRGB(255,105,180),{__mode="k"}
local S,SF,CH,AM=setmetatable({},wk),setmetatable({},wk),setmetatable({},wk),setmetatable({},wk)
local g,conns,uic,on={},{},{},false
local ON,OFF=PINK,Color3.fromRGB(70,70,78)
local SP,PF=Enum.Material.SmoothPlastic,Enum.RenderFidelity.Performance
local K={}
local T_P ={Material=SP,Reflectance=0,CastShadow=false}
local T_PM={Material=SP,Reflectance=0,CastShadow=false,TextureID="",RenderFidelity=PF}
local T_PA={Material=SP,Reflectance=0,CastShadow=false,Color=PINK}
local T_PMA={Material=SP,Reflectance=0,CastShadow=false,TextureID="",RenderFidelity=PF,Color=PINK}
local T_BC={HeadColor3=PINK,TorsoColor3=PINK,LeftArmColor3=PINK,RightArmColor3=PINK,LeftLegColor3=PINK,RightLegColor3=PINK}
local T_AT,T_CL={Density=0},{Enabled=false}
local T_SM,T_SH,T_PN,T_GR={TextureId=""},{ShirtTemplate=""},{PantsTemplate=""},{Graphic=""}
local GL={
	{L,{GlobalShadows=false,FogEnd=9e9,ShadowSoftness=0,EnvironmentDiffuseScale=0,EnvironmentSpecularScale=0}},
	{T,{WaterWaveSize=0,WaterWaveSpeed=0,WaterReflectance=0,WaterTransparency=1,Decoration=false}},
}
local function ptr(i)return i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 end

-- tipo por classe (calculado uma vez por classe, não por objeto)
local function kind(o)
	local k=K[o.ClassName]
	if k then return k end
	if o:IsA("ParticleEmitter")or o:IsA("Trail")or o:IsA("Beam")or o:IsA("Smoke")or o:IsA("Fire")or o:IsA("Sparkles")
		or o:IsA("PostEffect")or o:IsA("Light")or o:IsA("Highlight")or o:IsA("Decal")or o:IsA("SurfaceAppearance")then k="rm"
	elseif o:IsA("MeshPart")then k="mp"
	elseif o:IsA("BasePart")then k="p"
	elseif o:IsA("SpecialMesh")then k="sm"
	elseif o:IsA("BodyColors")then k="bc"
	elseif o:IsA("Shirt")then k="sh"
	elseif o:IsA("Pants")then k="pn"
	elseif o:IsA("ShirtGraphic")then k="gr"
	elseif o:IsA("Atmosphere")then k="at"
	elseif o:IsA("Clouds")then k="cl"
	else k="x"end
	K[o.ClassName]=k
	return k
end

-- avatar: consulta com memória (não percorre a árvore toda vez)
local function av(o)
	local p=o.Parent
	if not p or p==W then return false end
	local m=AM[p]
	if m==nil then
		m=CH[p]or av(p)
		AM[p]=m
	end
	return m
end

-- só escreve o que realmente muda e só guarda o que mudou
local function set(o,t)
	local s=S[o]
	for k,v in pairs(t)do
		local c=o[k]
		if c~=v then
			if not s then s={}S[o]=s end
			if s[k]==nil then s[k]=c end
			o[k]=v
		end
	end
end

local function opt1(o)
	if o==T then return end
	local k=kind(o)
	if k=="x"then return end
	if k=="rm"then
		if not SF[o]then SF[o]=o.Parent o.Parent=nil end
		return
	end
	if k=="p"then set(o,av(o)and T_PA or T_P)
	elseif k=="mp"then set(o,av(o)and T_PMA or T_PM)
	elseif k=="at"then set(o,T_AT)
	elseif k=="cl"then set(o,T_CL)
	elseif av(o)then
		if k=="sm"then set(o,T_SM)
		elseif k=="bc"then set(o,T_BC)
		elseif k=="sh"then set(o,T_SH)
		elseif k=="pn"then set(o,T_PN)
		elseif k=="gr"then set(o,T_GR)end
	end
end
local function opt(o)pcall(opt1,o)end

local function all()
	for _,o in ipairs(L:GetDescendants())do opt(o)end
	for _,o in ipairs(W:GetDescendants())do opt(o)end
end
local function char(c)
	CH[c]=true table.clear(AM)
	for _,o in ipairs(c:GetDescendants())do opt(o)end
	task.delay(1,function()if on and c.Parent then for _,o in ipairs(c:GetDescendants())do opt(o)end end end)
end
local function plr(p)
	if p.Character then char(p.Character)end
	table.insert(conns,p.CharacterAdded:Connect(function(c)if on then char(c)end end))
end

local function ligar()
	g={}
	for _,e in ipairs(GL)do
		for k,v in pairs(e[2])do
			pcall(function()g[#g+1]={e[1],k,e[1][k]}e[1][k]=v end)
		end
	end
	pcall(function()g.Q=settings().Rendering.QualityLevel settings().Rendering.QualityLevel=Enum.QualityLevel.Level01 end)
	for _,p in ipairs(P:GetPlayers())do if p.Character then CH[p.Character]=true end end
	table.insert(conns,W.DescendantAdded:Connect(opt))
	table.insert(conns,L.DescendantAdded:Connect(opt))
	table.insert(conns,P.PlayerAdded:Connect(plr))
	for _,p in ipairs(P:GetPlayers())do plr(p)end
	all()
end
local function desligar()
	for _,c in ipairs(conns)do c:Disconnect()end conns={}
	for o,t in pairs(S)do pcall(function()for k,v in pairs(t)do o[k]=v end end)end
	for o,p in pairs(SF)do pcall(function()o.Parent=p end)end
	table.clear(S)table.clear(SF)table.clear(CH)table.clear(AM)
	for _,e in ipairs(g)do pcall(function()e[1][e[2]]=e[3]end)end
	if g.Q then pcall(function()settings().Rendering.QualityLevel=g.Q end)end
	g={}
end

-- Interface
local gui=Instance.new("ScreenGui")
gui.Name,gui.ResetOnSpawn,gui.DisplayOrder="LowModeGui",false,999
if not pcall(function()gui.Parent=C end)or not gui.Parent then gui.Parent=P.LocalPlayer:WaitForChild("PlayerGui")end
gui.Destroying:Connect(function()
	if on then desligar()end
	for _,c in ipairs(uic)do c:Disconnect()end
end)

local b=Instance.new("TextButton")
b.Size,b.Position=UDim2.new(0,180,0,46),UDim2.new(0,10,0.35,0)
b.BackgroundColor3,b.BackgroundTransparency=Color3.fromRGB(24,24,28),0.05
b.Text,b.AutoButtonColor,b.Parent="",false,gui
Instance.new("UICorner",b).CornerRadius=UDim.new(0,12)
local bs=Instance.new("UIStroke",b)bs.Color,bs.Thickness=Color3.fromRGB(60,60,68),1
local lb=Instance.new("TextLabel")
lb.Size,lb.Position,lb.BackgroundTransparency=UDim2.new(0,100,1,0),UDim2.new(0,16,0,0),1
lb.Text,lb.Font,lb.TextSize="Low Mode",Enum.Font.GothamMedium,15
lb.TextColor3,lb.TextXAlignment=Color3.fromRGB(235,235,240),Enum.TextXAlignment.Left
lb.Parent=b
local tr=Instance.new("Frame")
tr.Size,tr.AnchorPoint,tr.Position,tr.BackgroundColor3=UDim2.new(0,42,0,24),Vector2.new(1,0.5),UDim2.new(1,-14,0.5,0),OFF
tr.Parent=b
Instance.new("UICorner",tr).CornerRadius=UDim.new(1,0)
local kn=Instance.new("Frame")
kn.Size,kn.Position,kn.BackgroundColor3=UDim2.new(0,18,0,18),UDim2.new(0,3,0.5,-9),Color3.new(1,1,1)
kn.Parent=tr
Instance.new("UICorner",kn).CornerRadius=UDim.new(1,0)
local ti=TweenInfo.new(0.2,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)

-- Contador de FPS (acompanha o botão ao arrastar)
local f=Instance.new("TextLabel")
f.Size,f.Position=UDim2.new(0,84,0,26),UDim2.new(0,0,1,8)
f.BackgroundColor3,f.BackgroundTransparency=Color3.fromRGB(24,24,28),0.05
f.Font,f.TextSize,f.TextColor3,f.Text=Enum.Font.GothamMedium,14,PINK,"-- FPS"
f.Parent=b
Instance.new("UICorner",f).CornerRadius=UDim.new(0,8)
local fst=Instance.new("UIStroke",f)fst.Color,fst.Thickness=Color3.fromRGB(60,60,68),1
local cR,cY,cG=Color3.fromRGB(255,80,80),Color3.fromRGB(255,190,60),Color3.fromRGB(110,230,140)
local fr,ft=0,0
table.insert(uic,RS.RenderStepped:Connect(function(dt)
	fr+=1 ft+=dt
	if ft>=0.5 then
		local v=math.floor(fr/ft+0.5)
		f.Text=v.." FPS"
		f.TextColor3=v<25 and cR or v<45 and cY or cG
		fr,ft=0,0
	end
end))

-- Notificação
local n=Instance.new("Frame")
n.Size,n.AnchorPoint,n.Position=UDim2.new(0,230,0,42),Vector2.new(0.5,0),UDim2.new(0.5,0,0,-60)
n.BackgroundColor3,n.BackgroundTransparency=Color3.fromRGB(20,20,24),0.05
n.Parent=gui
Instance.new("UICorner",n).CornerRadius=UDim.new(0,12)
local ns=Instance.new("UIStroke",n)ns.Color,ns.Thickness,ns.Transparency=PINK,1,0.4
local nl=Instance.new("TextLabel")
nl.Size,nl.BackgroundTransparency,nl.RichText=UDim2.new(1,0,1,0),1,true
nl.Font,nl.TextSize,nl.TextColor3=Enum.Font.GothamMedium,15,Color3.fromRGB(240,240,245)
nl.Text='<b>LOW MODE</b>  <font color="rgb(255,105,180)">BY VELK</font>'
nl.Parent=n
TS:Create(n,TweenInfo.new(0.45,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Position=UDim2.new(0.5,0,0,18)}):Play()
task.delay(3.5,function()
	local t=TS:Create(n,TweenInfo.new(0.4,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{Position=UDim2.new(0.5,0,0,-60)})
	t:Play()t.Completed:Wait()n:Destroy()
end)

-- Arrastar
local drag,i0,p0,moveu=false,nil,nil,false
b.InputBegan:Connect(function(i)if ptr(i)then drag,moveu,i0,p0=true,false,i.Position,b.Position end end)
table.insert(uic,U.InputChanged:Connect(function(i)
	if drag and(i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseMovement)then
		local d=i.Position-i0
		if d.Magnitude>8 then moveu=true end
		if moveu then b.Position=UDim2.new(p0.X.Scale,p0.X.Offset+d.X,p0.Y.Scale,p0.Y.Offset+d.Y)end
	end
end))
table.insert(uic,U.InputEnded:Connect(function(i)if ptr(i)then drag=false end end))

b.Activated:Connect(function()
	if moveu then return end
	on=not on
	if on then ligar()else desligar()end
	TS:Create(kn,ti,{Position=on and UDim2.new(1,-21,0.5,-9)or UDim2.new(0,3,0.5,-9)}):Play()
	TS:Create(tr,ti,{BackgroundColor3=on and ON or OFF}):Play()
	TS:Create(bs,ti,{Color=on and PINK or Color3.fromRGB(60,60,68)}):Play()
end)
