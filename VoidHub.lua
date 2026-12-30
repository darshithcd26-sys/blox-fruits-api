
if not(function()
local a=game:GetService"TweenService"
local b=game:GetService"Players"
local c=b.LocalPlayer or b.PlayerAdded:Wait()
local d=c:WaitForChild"PlayerGui"

local e="voidhubofficiallimited"
local f="https://ads.pandauth"..".com/getkey/"..e
local g='https://secure.pandauth.com/pv4/lib'




local h={
bg=Color3.fromRGB(6,7,10),
surface=Color3.fromRGB(14,16,22),
surface2=Color3.fromRGB(19,22,30),
border=Color3.fromRGB(28,32,41),
border2=Color3.fromRGB(38,43,54),
text=Color3.fromRGB(236,239,244),
text2=Color3.fromRGB(184,192,204),
muted=Color3.fromRGB(107,115,130),
muted2=Color3.fromRGB(61,68,81),
accent=Color3.fromRGB(163,255,18),
accentDk=Color3.fromRGB(30,42,12),
accentLn=Color3.fromRGB(70,110,20),
violet=Color3.fromRGB(124,92,255),
yellow=Color3.fromRGB(253,224,71),
danger=Color3.fromRGB(255,77,109),
success=Color3.fromRGB(34,197,94),
ink=Color3.fromRGB(6,7,10),
}




local function eo(i)return TweenInfo.new(i,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)end
local function si(i)return TweenInfo.new(i,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut)end


local function tw(i,j,k)
local l=a:Create(i,j,k)
l:Play()
return l
end




local i
local j,k=pcall(function()
return loadstring(game:HttpGet(g))()
end)

if j and type(k)=="table"and type(k.configure)=="function"then
i=k
i.configure{serviceId=e}
else
warn("[Void Hub] Panda Auth PUSL-V4 library failed to initialize: "..tostring(k))
return false
end

local function FetchKeyUrl()
local l,m=pcall(function()return i.getKeyUrl()end)
if l and type(m)=="string"and m~=""then return m end
return f
end

local function ValidateKey(l)
local m,n=pcall(function()return i.validate(tostring(l))end)
if m and type(n)=="table"and n.success==true then

local o=(type(getgenv)=="function"and getgenv())or _G
o.VoidHubKeyInfo={res=n,at=os.time(),key=tostring(l)}
return true,n.isPremium
end
return false,false
end

local l="VoidHub_Key.txt"
local m=false

if type(isfile)=="function"and type(readfile)=="function"and isfile(l)then
local n=readfile(l):match"^%s*(.-)%s*$"
if n~=""then
if ValidateKey(n)then m=true end
end
end




if not m then
local n="VoidHubKeyGui"
pcall(function()
local o=(type(gethui)=="function"and gethui()or d):FindFirstChild(n)
if o then o:Destroy()end
end)
if d:FindFirstChild(n)then
d[n]:Destroy()
end

local o=Instance.new"ScreenGui"
o.Name=n
o.ResetOnSpawn=false
o.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
o.IgnoreGuiInset=true
o.DisplayOrder=999
local p
pcall(function()p=type(gethui)=="function"and gethui()or nil end)
o.Parent=p or d


local q=Instance.new"Frame"
q.Size=UDim2.fromScale(1,1)
q.BackgroundColor3=h.bg
q.BackgroundTransparency=1
q.BorderSizePixel=0
q.Parent=o


local r=Instance.new"Frame"
r.AnchorPoint=Vector2.new(0.5,0.5)
r.Position=UDim2.fromScale(0.5,0.5)
r.Size=UDim2.new(1,-40,0,340)
r.BackgroundColor3=h.surface
r.BackgroundTransparency=1
r.BorderSizePixel=0
r.Parent=o

local s="rbxassetid://81574000840373"
local t=Instance.new("UISizeConstraint",r)
t.MaxSize=Vector2.new(470,340)

Instance.new("UICorner",r).CornerRadius=UDim.new(0,14)

local u=Instance.new("UIStroke",r)
u.Color=h.border2
u.Thickness=1
u.Transparency=1

local v=Instance.new"UIScale"
v.Scale=0.85
v.Parent=r

local w=Instance.new"UIGradient"
w.Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,h.surface),
ColorSequenceKeypoint.new(1,h.surface2),
}
w.Rotation=90
w.Parent=r


local x=Instance.new"Frame"
x.AnchorPoint=Vector2.new(0.5,0)
x.Position=UDim2.new(0.5,0,0,0)
x.Size=UDim2.new(0,0,0,3)
x.BackgroundColor3=h.accent
x.BorderSizePixel=0
x.Parent=r
Instance.new("UICorner",x).CornerRadius=UDim.new(0,2)


local y=Instance.new"Frame"
y.Position=UDim2.new(0,22,0,22)
y.Size=UDim2.new(0,122,0,26)
y.BackgroundColor3=h.accentDk
y.BackgroundTransparency=1
y.BorderSizePixel=0
y.Parent=r
Instance.new("UICorner",y).CornerRadius=UDim.new(1,0)

local z=Instance.new("UIStroke",y)
z.Color=h.accentLn
z.Thickness=1
z.Transparency=1

local A=Instance.new"Frame"
A.Size=UDim2.fromOffset(6,6)
A.Position=UDim2.new(0,13,0.5,-3)
A.BackgroundColor3=h.accent
A.BorderSizePixel=0
A.BackgroundTransparency=1
A.Parent=y
Instance.new("UICorner",A).CornerRadius=UDim.new(1,0)

local B=Instance.new"TextLabel"
B.BackgroundTransparency=1
B.Position=UDim2.new(0,26,0,0)
B.Size=UDim2.new(1,-32,1,0)
B.Font=Enum.Font.GothamBold
B.TextSize=10
B.TextColor3=h.accent
B.TextXAlignment=Enum.TextXAlignment.Left
B.Text="UNDETECTED"
B.TextTransparency=1
B.Parent=y


local C={}
local function makeBadge(D,E,F)
local G=Instance.new"Frame"
G.Position=UDim2.new(0,D,0,22)
G.Size=UDim2.new(0,E,0,26)
G.BackgroundColor3=h.accentDk
G.BackgroundTransparency=1
G.BorderSizePixel=0
G.Parent=r
Instance.new("UICorner",G).CornerRadius=UDim.new(1,0)

local H=Instance.new("UIStroke",G)
H.Color=h.accentLn
H.Thickness=1
H.Transparency=1

local I=Instance.new"Frame"
I.Size=UDim2.fromOffset(6,6)
I.Position=UDim2.new(0,13,0.5,-3)
I.BackgroundColor3=h.accent
I.BorderSizePixel=0
I.BackgroundTransparency=1
I.Parent=G
Instance.new("UICorner",I).CornerRadius=UDim.new(1,0)

local J=Instance.new"TextLabel"
J.BackgroundTransparency=1
J.Position=UDim2.new(0,26,0,0)
J.Size=UDim2.new(1,-32,1,0)
J.Font=Enum.Font.GothamBold
J.TextSize=10
J.TextColor3=h.accent
J.TextXAlignment=Enum.TextXAlignment.Left
J.Text=F
J.TextTransparency=1
J.Parent=G

C[#C+1]={frame=G,stroke=H,dot=I,label=J}
end
makeBadge(150,124,"BEYOND LIMITS")
makeBadge(280,150,"FOR THOSE WHO DARE")


local D=Instance.new"TextButton"
D.AnchorPoint=Vector2.new(1,0)
D.Position=UDim2.new(1,-18,0,20)
D.Size=UDim2.fromOffset(30,30)
D.BackgroundColor3=h.surface2
D.BackgroundTransparency=1
D.BorderSizePixel=0
D.Text=""
D.AutoButtonColor=false
D.Parent=r
Instance.new("UICorner",D).CornerRadius=UDim.new(0,8)

local E=Instance.new("UIStroke",D)
E.Color=h.border
E.Thickness=1
E.Transparency=1

local F=Instance.new"TextLabel"
F.BackgroundTransparency=1
F.Size=UDim2.fromScale(1,1)
F.Font=Enum.Font.GothamBold
F.TextSize=15
F.TextColor3=h.muted
F.Text="\195\151"
F.TextTransparency=1
F.Parent=D

local G=Instance.new"UIScale"
G.Parent=D


local H=Instance.new"TextLabel"
H.BackgroundTransparency=1
H.Position=UDim2.new(0,22,0,64)
H.Size=UDim2.new(1,-44,0,28)
H.Font=Enum.Font.GothamBold
H.TextSize=18
H.TextColor3=h.text
H.TextXAlignment=Enum.TextXAlignment.Left
H.Text="Void Hub Key System"
H.TextTransparency=1
H.Parent=r


local I=Instance.new"ImageLabel"
I.AnchorPoint=Vector2.new(1,0)
I.Position=UDim2.new(1,-22,0,58)
I.Size=UDim2.fromOffset(54,54)
I.BackgroundTransparency=1
I.Image=""
I.ImageTransparency=1
I.ScaleType=Enum.ScaleType.Fit
I.Parent=r
Instance.new("UICorner",I).CornerRadius=UDim.new(0,10)
task.spawn(function()
local J=s:match"%d+"
for K,L in ipairs{s,"rbxthumb://type=Asset&id="..J.."&w=150&h=150"}do
I.Image=L
local M=os.clock()
while I.Parent and not I.IsLoaded and os.clock()-M<4 do task.wait(0.1)end
if I.Parent and I.IsLoaded then return end
end
if I.Parent then I.Visible=false end
end)


local J=Instance.new"TextLabel"
J.BackgroundTransparency=1
J.Position=UDim2.new(0,22,0,94)
J.Size=UDim2.new(1,-44,0,20)
J.Font=Enum.Font.Gotham
J.TextSize=12
J.TextColor3=h.muted
J.TextXAlignment=Enum.TextXAlignment.Left
J.Text="Enter your key to unlock Blox Fruits."
J.TextTransparency=1
J.Parent=r


local K=Instance.new"TextBox"
K.Position=UDim2.new(0,22,0,128)
K.Size=UDim2.new(1,-44,0,42)
K.BackgroundColor3=h.bg
K.BackgroundTransparency=1
K.BorderSizePixel=0
K.TextColor3=h.text
K.PlaceholderText="Paste your key here..."
K.PlaceholderColor3=h.muted2
K.Text=""
K.ClearTextOnFocus=false
K.Font=Enum.Font.Code
K.TextSize=13
K.TextXAlignment=Enum.TextXAlignment.Left
K.Parent=r
Instance.new("UICorner",K).CornerRadius=UDim.new(0,9)

local L=Instance.new("UIPadding",K)
L.PaddingLeft=UDim.new(0,14)
L.PaddingRight=UDim.new(0,14)

local M=Instance.new("UIStroke",K)
M.Color=h.border
M.Thickness=1
M.Transparency=1


local N=Instance.new"TextButton"
N.Position=UDim2.new(0,22,0,186)
N.Size=UDim2.new(0.5,-27,0,42)
N.BackgroundColor3=h.accent
N.BackgroundTransparency=1
N.BorderSizePixel=0
N.Text=""
N.AutoButtonColor=false
N.Parent=r
Instance.new("UICorner",N).CornerRadius=UDim.new(0,9)

local O=Instance.new"TextLabel"
O.BackgroundTransparency=1
O.Size=UDim2.fromScale(1,1)
O.Font=Enum.Font.GothamBold
O.TextSize=13
O.TextColor3=h.ink
O.Text="Verify Key"
O.TextTransparency=1
O.Parent=N

local P=Instance.new"UIScale"
P.Parent=N


local Q=Instance.new"TextButton"
Q.Position=UDim2.new(0.5,5,0,186)
Q.Size=UDim2.new(0.5,-27,0,42)
Q.BackgroundColor3=h.surface2
Q.BackgroundTransparency=1
Q.BorderSizePixel=0
Q.Text=""
Q.AutoButtonColor=false
Q.Parent=r
Instance.new("UICorner",Q).CornerRadius=UDim.new(0,9)

local R=Instance.new("UIStroke",Q)
R.Color=h.border2
R.Thickness=1
R.Transparency=1

local S=Instance.new"TextLabel"
S.BackgroundTransparency=1
S.Size=UDim2.fromScale(1,1)
S.Font=Enum.Font.GothamBold
S.TextSize=13
S.TextColor3=h.text
S.Text="Get Key"
S.TextTransparency=1
S.Parent=Q

local T=Instance.new"UIScale"
T.Parent=Q


local U=Instance.new"TextLabel"
U.BackgroundTransparency=1
U.Position=UDim2.new(0,22,0,240)
U.Size=UDim2.new(1,-44,0,30)
U.Font=Enum.Font.GothamMedium
U.TextSize=11
U.TextColor3=h.violet
U.TextXAlignment=Enum.TextXAlignment.Left
U.TextWrapped=true
U.Text=""
U.TextTransparency=1
U.Parent=r



local V="https://discord.gg/EhMmF5Yafe"
local W=""
local X=Color3.fromRGB(88,101,242)
local Y=Instance.new"TextButton"
Y.Position=UDim2.new(0,22,0,272)
Y.Size=UDim2.new(1,-44,0,34)
Y.BackgroundColor3=X
Y.BorderSizePixel=0
Y.Text=""
Y.AutoButtonColor=false
Y.Visible=false
Y.Parent=r
Instance.new("UICorner",Y).CornerRadius=UDim.new(0,9)
local Z=Instance.new("UIStroke",Y)
Z.Color=Color3.fromRGB(190,198,255)
Z.Thickness=2
Z.Transparency=0.2
local _=Instance.new("UIGradient",Y)
_.Color=ColorSequence.new(Color3.fromRGB(110,122,255),Color3.fromRGB(70,82,220))
_.Rotation=90
local aa=Instance.new"Frame"
aa.BackgroundTransparency=1
aa.Size=UDim2.fromOffset(26,20)
aa.Position=UDim2.new(0,12,0.5,-10)
aa.Parent=Y
if W~=""then
local ab=Instance.new"ImageLabel"
ab.BackgroundTransparency=1
ab.Size=UDim2.fromScale(1,1)
ab.Image=W
ab.ScaleType=Enum.ScaleType.Fit
ab.Parent=aa
else
local ab=Instance.new"Frame"
ab.BackgroundColor3=Color3.new(1,1,1)
ab.BorderSizePixel=0
ab.Size=UDim2.fromScale(1,1)
ab.Parent=aa
Instance.new("UICorner",ab).CornerRadius=UDim.new(0.45,0)
for ac,ad in ipairs{0.2,0.62}do
local ae=Instance.new"Frame"
ae.BackgroundColor3=X
ae.BorderSizePixel=0
ae.Size=UDim2.fromScale(0.18,0.3)
ae.Position=UDim2.fromScale(ad,0.36)
ae.Parent=ab
Instance.new("UICorner",ae).CornerRadius=UDim.new(1,0)
end
end
local ab=Instance.new"TextLabel"
ab.BackgroundTransparency=1
ab.Position=UDim2.fromOffset(48,0)
ab.Size=UDim2.new(1,-60,1,0)
ab.Font=Enum.Font.GothamBold
ab.TextSize=13
ab.TextColor3=Color3.new(1,1,1)
ab.TextXAlignment=Enum.TextXAlignment.Left
ab.Text="JOIN DISCORD FOR FREE KEYS  -  discord.gg/EhMmF5Yafe"
ab.TextSize=12
ab.Parent=Y
Y.MouseButton1Click:Connect(function()
local ac=type(setclipboard)=="function"and pcall(setclipboard,V)
ab.Text=ac and"Invite copied! Paste it in your browser"or V
task.delay(2.5,function()
if ab.Parent then ab.Text="JOIN DISCORD FOR FREE KEYS  -  discord.gg/EhMmF5Yafe"end
end)
end)
local ac=Instance.new"UIScale"
ac.Parent=Y
task.spawn(function()
while o.Parent do
if Y.Visible then
tw(ac,si(0.8),{Scale=1.04})
tw(Y,si(0.8),{BackgroundColor3=Color3.fromRGB(120,132,255)})
local ad=tw(Z,si(0.8),{Transparency=0.75,Thickness=3})
ad.Completed:Wait()
if not o.Parent then break end
tw(ac,si(0.8),{Scale=1})
tw(Y,si(0.8),{BackgroundColor3=X})
local ae=tw(Z,si(0.8),{Transparency=0.1,Thickness=1.5})
ae.Completed:Wait()
else
task.wait(0.2)
end
end
end)


local ad=Instance.new"TextLabel"
ad.BackgroundTransparency=1
ad.AnchorPoint=Vector2.new(0.5,0)
ad.Position=UDim2.new(0.5,0,1,-22)
ad.Size=UDim2.new(1,-44,0,14)
ad.Font=Enum.Font.GothamMedium
ad.TextSize=10
ad.TextColor3=h.muted2
ad.TextXAlignment=Enum.TextXAlignment.Center
ad.Text="---secured by knox security---"
ad.TextTransparency=1
ad.Parent=r




local function playIntro()

tw(q,eo(0.5),{BackgroundTransparency=0.4})
task.wait(0.08)


tw(r,eo(0.7),{BackgroundTransparency=0})
tw(v,eo(0.9),{Scale=1})
tw(u,eo(0.5),{Transparency=0})
task.wait(0.18)


tw(x,eo(0.9),{Size=UDim2.new(1,0,0,3)})
task.wait(0.08)


tw(y,eo(0.5),{BackgroundTransparency=0})
tw(z,eo(0.5),{Transparency=0})
tw(A,eo(0.5),{BackgroundTransparency=0})
tw(B,eo(0.5),{TextTransparency=0})
for ae,af in ipairs(C)do
tw(af.frame,eo(0.5),{BackgroundTransparency=0})
tw(af.stroke,eo(0.5),{Transparency=0})
tw(af.dot,eo(0.5),{BackgroundTransparency=0})
tw(af.label,eo(0.5),{TextTransparency=0})
end
tw(D,eo(0.5),{BackgroundTransparency=0})
tw(E,eo(0.5),{Transparency=0})
tw(F,eo(0.5),{TextTransparency=0})
task.wait(0.1)


H.Position=UDim2.new(0,22,0,74)
tw(H,eo(0.6),{TextTransparency=0,Position=UDim2.new(0,22,0,64)})
tw(I,eo(0.6),{ImageTransparency=0})
task.wait(0.08)


J.Position=UDim2.new(0,22,0,104)
tw(J,eo(0.6),{TextTransparency=0,Position=UDim2.new(0,22,0,94)})
task.wait(0.08)


K.Position=UDim2.new(0,22,0,138)
tw(K,eo(0.6),{BackgroundTransparency=0,Position=UDim2.new(0,22,0,128)})
tw(M,eo(0.5),{Transparency=0})
task.wait(0.08)


N.Position=UDim2.new(0,22,0,196)
tw(N,eo(0.6),{BackgroundTransparency=0,Position=UDim2.new(0,22,0,186)})
tw(O,eo(0.5),{TextTransparency=0})


Q.Position=UDim2.new(0.5,5,0,196)
tw(Q,eo(0.6),{BackgroundTransparency=0,Position=UDim2.new(0.5,5,0,186)})
tw(R,eo(0.5),{Transparency=0})
tw(S,eo(0.5),{TextTransparency=0})
task.wait(0.1)


tw(U,eo(0.5),{TextTransparency=0})
task.wait(0.08)

Y.Visible=true


tw(ad,eo(0.6),{TextTransparency=0})
end


task.spawn(function()
while o.Parent do
local ae=tw(A,si(0.9),{BackgroundTransparency=0.5})
for af,ag in ipairs(C)do tw(ag.dot,si(0.9),{BackgroundTransparency=0.5})end
ae.Completed:Wait()
if not o.Parent then break end
local af=tw(A,si(0.9),{BackgroundTransparency=0})
for ag,ah in ipairs(C)do tw(ah.dot,si(0.9),{BackgroundTransparency=0})end
af.Completed:Wait()
end
end)





D.MouseEnter:Connect(function()
tw(G,eo(0.25),{Scale=1.1})
tw(F,eo(0.25),{TextColor3=h.text})
end)
D.MouseLeave:Connect(function()
tw(G,eo(0.25),{Scale=1})
tw(F,eo(0.25),{TextColor3=h.muted})
end)


K.Focused:Connect(function()
tw(M,eo(0.35),{Color=h.accent,Thickness=1.5})
end)
K.FocusLost:Connect(function()
tw(M,eo(0.35),{Color=h.border,Thickness=1})
end)


N.MouseEnter:Connect(function()
tw(P,eo(0.25),{Scale=1.03})
end)
N.MouseLeave:Connect(function()
tw(P,eo(0.25),{Scale=1})
end)


Q.MouseEnter:Connect(function()
tw(T,eo(0.25),{Scale=1.03})
tw(R,eo(0.25),{Color=h.accent})
tw(S,eo(0.25),{TextColor3=h.text})
end)
Q.MouseLeave:Connect(function()
tw(T,eo(0.25),{Scale=1})
tw(R,eo(0.25),{Color=h.border2})
tw(S,eo(0.25),{TextColor3=h.text})
end)




local ae=false
local af=false

local function setHint(ag,ah)
U.Text=ag
U.TextColor3=ah
U.TextTransparency=1
tw(U,eo(0.35),{TextTransparency=0})
end

local function shakeInput()
local ag=K.Position
for ah=1,3 do
tw(K,eo(0.05),{Position=ag-UDim2.new(0,5,0,0)})
task.wait(0.05)
tw(K,eo(0.05),{Position=ag+UDim2.new(0,5,0,0)})
task.wait(0.05)
end
tw(K,eo(0.05),{Position=ag})
end

local function submit()
if af then return end
local ag=K.Text:match"^%s*(.-)%s*$"
if ag==""then
setHint("Please enter a key first.",h.danger)
shakeInput()
return
end

af=true
setHint("Verifying key with Panda Auth...",h.yellow)

local ah,ai=ValidateKey(ag)
if ah then
if type(writefile)=="function"then
pcall(writefile,l,ag)
end
setHint(ai and"Premium key verified! Loading Void Hub..."or"Key verified! Loading Void Hub...",h.success)


tw(u,eo(0.15),{Color=h.success,Thickness=2})
tw(v,eo(0.2),{Scale=1.03})
task.wait(0.2)
tw(v,eo(0.35),{Scale=1})
task.wait(0.35)

m=true
else
setHint("Invalid or expired key. Try 'Get Key'.",h.danger)
shakeInput()
end
af=false
end

N.MouseButton1Click:Connect(submit)
K.FocusLost:Connect(function(ag)
if ag then submit()end
end)

Q.MouseButton1Click:Connect(function()
if af then return end
local ag=FetchKeyUrl()
local ah=false
if type(setclipboard)=="function"then
ah=pcall(setclipboard,ag)
end

if ah then
setHint("Get Key link copied to clipboard!",h.violet)
else
setHint("Open link: "..tostring(ag),h.yellow)
end
end)

D.MouseButton1Click:Connect(function()
ae=true
end)


task.spawn(playIntro)


while not m and not ae and o.Parent do
task.wait(0.1)
end

if o and o.Parent then
o:Destroy()
end
if not m then
return false
end
end

print"[Void Hub] ---secured by knox security---"
return true
end)()then return end





















if not game:IsLoaded()then
game.Loaded:Wait()
end

local a=cloneref or function(a)return a end
local function svc(aa)return a(game:GetService(aa))end

local aa=svc"Players"
local ab=svc"RunService"
local ac=svc"UserInputService"
local ad=svc"TweenService"
local ae=svc"HttpService"
local af=svc"Lighting"
local ag=svc"VirtualUser"
local ah=svc"Workspace"
local ai=svc"ReplicatedStorage"
local b=svc"MarketplaceService"
local c=svc"TeleportService"
local d=svc"Stats"

local e=aa.LocalPlayer
local f=(getgenv and getgenv())or _G


for g,h in ipairs{"__VOIDHUB","__BFHUB"}do
local i=f[h]
if type(i)=="table"and type(i.Unload)=="function"then
pcall(i.Unload)
end
end

local g={Running=true,Unlocked=true,IconImage="rbxassetid://81574000840373",Name="Void Hub",Version="1.1.5"}
function g.applyIcon(h,i,j)

local k=j or g.IconImage
local l=tostring(k):match"%d+"
task.spawn(function()
local m={k,"rbxthumb://type=Asset&id="..tostring(l).."&w=150&h=150"}
for n,o in ipairs(m)do
h.Image=o
local p=os.clock()
while h.Parent and not h.IsLoaded and os.clock()-p<4 do task.wait(0.1)end
if h.Parent and h.IsLoaded then return end
end
if h.Parent then
h.Image=""
if i then pcall(i)end
end
end)
end
f.__VOIDHUB=g




local h={}
local function track(i)
table.insert(h,i)
return i
end

local function cleanup()
for i=#h,1,-1 do
local j=h[i]
local k=typeof(j)
if k=="RBXScriptConnection"then
pcall(function()j:Disconnect()end)
elseif k=="Instance"then
pcall(function()j:Destroy()end)
elseif type(j)=="function"then
pcall(j)
end
end
h={}
end




local function create(i,j,k)
local l=Instance.new(i)
for m,n in pairs(j)do l[m]=n end
if k then l.Parent=k end
return l
end

local function randName()
return ae:GenerateGUID(false):gsub("-",""):sub(1,12)
end

local function safe(i,...)
local j,k=pcall(i,...)
if not j then warn("[VoidHub] "..tostring(k))end
return j
end

local function trim(i)
return(tostring(i):match"^%s*(.-)%s*$")
end

local function fmtNum(i)
i=tonumber(i)or 0
local j=tostring(math.floor(i))
local k=j:reverse():gsub("(%d%d%d)","%1,"):reverse()
return(k:gsub("^,",""))
end

local function sleep(i)
local j=os.clock()
while g.Running and os.clock()-j<i do
ab.Heartbeat:Wait()
end
end

local function getChar()return e.Character end
local function getHum()
local i=getChar()
return i and i:FindFirstChildOfClass"Humanoid"
end
local function getRoot()
local i=getChar()
return i and i:FindFirstChild"HumanoidRootPart"
end

local function getContainer()
local i,j=pcall(function()return gethui and gethui()end)
if i and j then return j end
local k,l=pcall(function()return svc"CoreGui"end)
if k and l then
local m=Instance.new"Folder"
local n=pcall(function()m.Parent=l end)
m:Destroy()
if n then return l end
end
return e:WaitForChild"PlayerGui"
end
local i=getContainer()

local function httpGet(j)
local k,l=pcall(function()return game:HttpGet(j)end)
if k and type(l)=="string"then return l end
local m=(f.syn and f.syn.request)or http_request or request or(http and http.request)
if m then
local n,o=pcall(m,{Url=j,Method="GET"})
if n and type(o)=="table"and type(o.Body)=="string"then return o.Body end
end
return nil
end




local j={
ChestFolder="ChestModels",
EnemyFolder="Enemies",
NpcFolder="NPCs",
SpawnsPath="_WorldOrigin/EnemySpawns",
FruitNamePatterns={"fruit"},
QuestUpdatePath={"Remotes","QuestUpdate"},
ChestEventPath={"Remotes","Chest"},


ChestEventCounts=true,


ChestEventValue=true,
QuestRemotePath={"Remotes","CommF_"},
QuestAcceptIndices={1,2,3},

QuestAccept=nil,

SeaNames={[2753915549]="First Sea",[4442272183]="Second Sea",[7449423635]="Third Sea"},
SaveFolder="VoidHub",
SaveFile="VoidHub/settings.json",
}

j.MobDatabase={
{Level=1,Name="Bandit",MobLocation="1199,17,1610",QuestGiverLocation="1056,16,1550",Quest="BanditQuest1",QuestOrder=1},
{Level=1,Name="Trainee",MobLocation="-2768,25,2215",QuestGiverLocation="-2714,25,2106",Quest="MarineQuest",QuestOrder=1},
{Level=10,Name="Monkey",MobLocation="-1709,23,-77",QuestGiverLocation="-1602,51,159",Quest="JungleQuest",QuestOrder=1},
{Level=15,Name="Gorilla",MobLocation="-1187,11,-650",QuestGiverLocation="-1602,51,159",Quest="JungleQuest",QuestOrder=2},
{Level=30,Name="Pirate",MobLocation="-1213,5,3897",QuestGiverLocation="-1153,57,3820",Quest="BuggyQuest1",QuestOrder=1},
{Level=40,Name="Brute",MobLocation="-1261,15,4274",QuestGiverLocation="-1153,57,3820",Quest="BuggyQuest1",QuestOrder=2},
{Level=60,Name="Desert Bandit",MobLocation="914,6,4487",QuestGiverLocation="888,15,4394",Quest="DesertQuest",QuestOrder=1},
{Level=75,Name="Desert Officer",MobLocation="1595,2,4354",QuestGiverLocation="888,15,4394",Quest="DesertQuest",QuestOrder=2},
{Level=90,Name="Snow Bandit",MobLocation="1344,105,-1320",QuestGiverLocation="1382,87,-1302",Quest="SnowQuest",QuestOrder=1},
{Level=100,Name="Snowman",MobLocation="1148,107,-1429",QuestGiverLocation="1382,87,-1302",Quest="SnowQuest",QuestOrder=2},
{Level=120,Name="Chief Petty Officer",MobLocation="-4937,21,4005",QuestGiverLocation="-5033,35,4329",Quest="MarineQuest2",QuestOrder=1},
{Level=150,Name="Sky Bandit",MobLocation="-4980,278,-2862",QuestGiverLocation="-4846,763,-2618",Quest="SkyQuest",QuestOrder=1},
{Level=175,Name="Dark Master",MobLocation="-5256,389,-2272",QuestGiverLocation="-4846,763,-2618",Quest="SkyQuest",QuestOrder=2},
{Level=190,Name="Prisoner",MobLocation="5291,2,433",QuestGiverLocation="5306,2,474",Quest="PrisonerQuest",QuestOrder=1},
{Level=210,Name="Dangerous Prisoner",MobLocation="5291,2,433",QuestGiverLocation="5306,2,474",Quest="PrisonerQuest",QuestOrder=2},
{Level=250,Name="Toga Warrior",MobLocation="-1656,7,-2862",QuestGiverLocation="-1580,7,-2979",Quest="ColosseumQuest",QuestOrder=1},
{Level=275,Name="Gladiator",MobLocation="-1287,8,-3076",QuestGiverLocation="-1580,7,-2979",Quest="ColosseumQuest",QuestOrder=2},
{Level=300,Name="Military Soldier",MobLocation="-5470,9,8432",QuestGiverLocation="-5320,9,8516",Quest="MagmaQuest",QuestOrder=1},
{Level=325,Name="Military Spy",MobLocation="-5925,77,8786",QuestGiverLocation="-5320,9,8516",Quest="MagmaQuest",QuestOrder=2},
{Level=450,Name="God's Guard",MobLocation="-4720,845,-1880",QuestGiverLocation="-7865,5546,-380",Quest="SkyExp1Quest",QuestOrder=1},
{Level=475,Name="Shanda",MobLocation="-7679,5566,-499",QuestGiverLocation="-7865,5546,-380",Quest="SkyExp1Quest",QuestOrder=2},
{Level=525,Name="Royal Squad",MobLocation="-7775,5622,-1357",QuestGiverLocation="-7890,5643,-1405",Quest="SkyExp2Quest",QuestOrder=1},
{Level=550,Name="Royal Soldier",MobLocation="-7753,5637,-1734",QuestGiverLocation="-7890,5643,-1405",Quest="SkyExp2Quest",QuestOrder=2},
{Level=625,Name="Galley Pirate",MobLocation="5561,57,4044",QuestGiverLocation="5258,39,4051",Quest="FountainQuest",QuestOrder=1},
{Level=650,Name="Galley Captain",MobLocation="5736,86,4846",QuestGiverLocation="5258,39,4051",Quest="FountainQuest",QuestOrder=2},
{Level=700,Name="Raider",MobLocation="-563,39,2241",QuestGiverLocation="-422,73,1841",Quest="Area1Quest",QuestOrder=1},
{Level=725,Name="Mercenary",MobLocation="-1022,73,1705",QuestGiverLocation="-422,73,1841",Quest="Area1Quest",QuestOrder=2},
{Level=775,Name="Swan Pirate",MobLocation="1027,73,1424",QuestGiverLocation="631,73,922",Quest="Area2Quest",QuestOrder=1},
{Level=800,Name="Factory Staff",MobLocation="-37,73,54",QuestGiverLocation="631,73,922",Quest="Area2Quest",QuestOrder=2},
{Level=875,Name="Marine Lieutenant",MobLocation="-2932,71,-2604",QuestGiverLocation="-2446,73,-3221",Quest="MarineQuest3",QuestOrder=1},
{Level=900,Name="Marine Captain",MobLocation="-1923,73,-3275",QuestGiverLocation="-2446,73,-3221",Quest="MarineQuest3",QuestOrder=2},
{Level=950,Name="Zombie",MobLocation="-5431,80,-807",QuestGiverLocation="-5489,49,-797",Quest="ZombieQuest",QuestOrder=1},
{Level=975,Name="Vampire",MobLocation="-5974,20,-1138",QuestGiverLocation="-5489,49,-797",Quest="ZombieQuest",QuestOrder=2},
{Level=1000,Name="Snow Trooper",MobLocation="643,401,-5454",QuestGiverLocation="602,401,-5367",Quest="SnowMountainQuest",QuestOrder=1},
{Level=1050,Name="Winter Warrior",MobLocation="1226,429,-5216",QuestGiverLocation="602,401,-5367",Quest="SnowMountainQuest",QuestOrder=2},
{Level=1100,Name="Lab Subordinate",MobLocation="-5898,82,-4555",QuestGiverLocation="-6227,82,-4852",Quest="IceSideQuest",QuestOrder=1},
{Level=1125,Name="Horned Warrior",MobLocation="-6182,29,-5914",QuestGiverLocation="-6227,82,-4852",Quest="IceSideQuest",QuestOrder=2},
{Level=1175,Name="Magma Ninja",MobLocation="-5783,29,-5395",QuestGiverLocation="-5403,29,-5376",Quest="FireSideQuest",QuestOrder=1},
{Level=1200,Name="Lava Pirate",MobLocation="-5116,29,-5056",QuestGiverLocation="-5403,29,-5376",Quest="FireSideQuest",QuestOrder=2},
{Level=1350,Name="Arctic Warrior",MobLocation="5849,28,-6271",QuestGiverLocation="5670,28,-6484",Quest="FrostQuest",QuestOrder=1},
{Level=1375,Name="Snow Lurker",MobLocation="5666,28,-6655",QuestGiverLocation="5670,28,-6484",Quest="FrostQuest",QuestOrder=2},
{Level=1425,Name="Sea Soldier",MobLocation="-3460,26,-9935",QuestGiverLocation="-3053,240,-10147",Quest="ForgottenQuest",QuestOrder=1},
{Level=1450,Name="Water Fighter",MobLocation="-3342,239,-10351",QuestGiverLocation="-3053,240,-10147",Quest="ForgottenQuest",QuestOrder=2},
{Level=1500,Name="Pirate Millionaire",MobLocation="-158,57,5758",QuestGiverLocation="-451,109,5949",Quest="PiratePortQuest",QuestOrder=1},
{Level=1525,Name="Pistol Billionaire",MobLocation="-903,85,5891",QuestGiverLocation="-451,109,5949",Quest="PiratePortQuest",QuestOrder=2},
{Level=1575,Name="Dragon Crew Warrior",MobLocation="7027,56,-657",QuestGiverLocation="6737,127,-711",Quest="DragonCrewQuest",QuestOrder=1},
{Level=1600,Name="Dragon Crew Archer",MobLocation="6819,483,513",QuestGiverLocation="6737,127,-711",Quest="DragonCrewQuest",QuestOrder=2},
{Level=1625,Name="Hydra Enforcer",MobLocation="4561,1002,323",QuestGiverLocation="5212,1004,756",Quest="VenomCrewQuest",QuestOrder=1},
{Level=1650,Name="Venomous Assailant",MobLocation="4858,1090,1098",QuestGiverLocation="5212,1004,756",Quest="VenomCrewQuest",QuestOrder=2},
{Level=1700,Name="Marine Commodore",MobLocation="2498,82,-7357",QuestGiverLocation="2481,100,-6785",Quest="MarineTreeIsland",QuestOrder=1},
{Level=1725,Name="Marine Rear Admiral",MobLocation="3974,124,-6932",QuestGiverLocation="2481,100,-6785",Quest="MarineTreeIsland",QuestOrder=2},
{Level=1775,Name="Fishman Raider",MobLocation="-10617,332,-8371",QuestGiverLocation="-10583,333,-8768",Quest="DeepForestIsland3",QuestOrder=1},
{Level=1800,Name="Fishman Captain",MobLocation="-11135,332,-9241",QuestGiverLocation="-10583,333,-8768",Quest="DeepForestIsland3",QuestOrder=2},
{Level=1825,Name="Forest Pirate",MobLocation="-13106,332,-7706",QuestGiverLocation="-13230,333,-7632",Quest="DeepForestIsland",QuestOrder=1},
{Level=1850,Name="Mythological Pirate",MobLocation="-13106,332,-7706",QuestGiverLocation="-13230,333,-7632",Quest="DeepForestIsland",QuestOrder=2},
{Level=1900,Name="Jungle Pirate",MobLocation="-12306,331,-10353",QuestGiverLocation="-12682,391,-9901",Quest="DeepForestIsland2",QuestOrder=1},
{Level=1925,Name="Musketeer Pirate",MobLocation="-12306,331,-10353",QuestGiverLocation="-12682,391,-9901",Quest="DeepForestIsland2",QuestOrder=2},
{Level=1975,Name="Reborn Skeleton",MobLocation="-8754,142,5836",QuestGiverLocation="-9486,143,5567",Quest="HauntedQuest1",QuestOrder=1},
{Level=2000,Name="Living Zombie",MobLocation="-9937,149,6018",QuestGiverLocation="-9486,143,5567",Quest="HauntedQuest1",QuestOrder=2},
{Level=2025,Name="Demonic Soul",MobLocation="-9588,172,6187",QuestGiverLocation="-9510,172,6075",Quest="HauntedQuest2",QuestOrder=1},
{Level=2050,Name="Posessed Mummy",MobLocation="-9724,16,6080",QuestGiverLocation="-9510,172,6075",Quest="HauntedQuest2",QuestOrder=2},
{Level=2075,Name="Peanut Scout",MobLocation="-2006,38,-10050",QuestGiverLocation="-2102,38,-10187",Quest="NutsIslandQuest",QuestOrder=1},
{Level=2100,Name="Peanut President",MobLocation="-2395,87,-10456",QuestGiverLocation="-2102,38,-10187",Quest="NutsIslandQuest",QuestOrder=2},
{Level=2125,Name="Ice Cream Chef",MobLocation="-502,65,-10874",QuestGiverLocation="-824,66,-10961",Quest="IceCreamIslandQuest",QuestOrder=1},
{Level=2150,Name="Ice Cream Commander",MobLocation="-529,65,-11349",QuestGiverLocation="-824,66,-10961",Quest="IceCreamIslandQuest",QuestOrder=2},
{Level=2200,Name="Cookie Crafter",MobLocation="-2346,52,-12133",QuestGiverLocation="-2015,38,-12031",Quest="CakeQuest1",QuestOrder=1},
{Level=2225,Name="Cake Guard",MobLocation="-1495,38,-12351",QuestGiverLocation="-2015,38,-12031",Quest="CakeQuest1",QuestOrder=2},
{Level=2250,Name="Baking Staff",MobLocation="-2346,52,-12133",QuestGiverLocation="-2015,38,-12031",Quest="CakeQuest2",QuestOrder=1},
{Level=2275,Name="Head Baker",MobLocation="-1495,38,-12351",QuestGiverLocation="-2015,38,-12031",Quest="CakeQuest2",QuestOrder=2},
{Level=2300,Name="Cocoa Warrior",MobLocation="176,25,-12194",QuestGiverLocation="242,25,-12209",Quest="ChocQuest1",QuestOrder=1},
{Level=2325,Name="Chocolate Bar Battler",MobLocation="593,24,-12392",QuestGiverLocation="242,25,-12209",Quest="ChocQuest1",QuestOrder=2},
{Level=2350,Name="Sweet Thief",MobLocation="176,25,-12194",QuestGiverLocation="242,25,-12209",Quest="ChocQuest2",QuestOrder=1},
{Level=2375,Name="Candy Rebel",MobLocation="48,26,-13029",QuestGiverLocation="141,25,-12778",Quest="ChocQuest2",QuestOrder=2},
{Level=2400,Name="Candy Pirate",MobLocation="-1379,38,-14803",QuestGiverLocation="-1165,60,-14488",Quest="CandyQuest1",QuestOrder=1},
{Level=2425,Name="Snow Demon",MobLocation="-814,15,-14323",QuestGiverLocation="-1165,60,-14488",Quest="CandyQuest1",QuestOrder=2},
{Level=2450,Name="Isle Outlaw",MobLocation="-16122,12,-257",QuestGiverLocation="-16546,56,-168",Quest="TikiQuest1",QuestOrder=1},
{Level=2475,Name="Island Boy",MobLocation="-16992,13,-186",QuestGiverLocation="-16546,56,-168",Quest="TikiQuest1",QuestOrder=2},
{Level=2500,Name="Sun-kissed Warrior",MobLocation="-16414,57,1054",QuestGiverLocation="-16536,56,1047",Quest="TikiQuest2",QuestOrder=1},
{Level=2525,Name="Isle Champion",MobLocation="-16736,23,1111",QuestGiverLocation="-16536,56,1047",Quest="TikiQuest2",QuestOrder=2},
{Level=2550,Name="Serpent Hunter",MobLocation="-16536,107,1347",QuestGiverLocation="-16670,105,1572",Quest="TikiQuest3",QuestOrder=1},
{Level=2575,Name="Skull Slayer",MobLocation="-16829,193,1753",QuestGiverLocation="-16670,105,1572",Quest="TikiQuest3",QuestOrder=2},
}


j.Islands={
{name="Pirate Starter",pos=Vector3.new(1071,16,1426)},
{name="Jungle",pos=Vector3.new(-1618,37,149)},
{name="Pirate Village",pos=Vector3.new(-1146,5,3827)},
{name="Desert",pos=Vector3.new(1094,6,4192)},
{name="Frozen Village",pos=Vector3.new(1198,27,-1219)},
{name="Middle Town",pos=Vector3.new(-655,8,1587)},
{name="Colosseum",pos=Vector3.new(-1502,7,-3015)},
{name="Prison",pos=Vector3.new(4855,6,736)},
{name="Magma Village",pos=Vector3.new(-5297,9,8466)},
{name="Underwater City",pos=Vector3.new(61124,18,1569)},
{name="Fountain City",pos=Vector3.new(5255,45,405)},
{name="Sky Island",pos=Vector3.new(-4607,873,-1667)},
{name="Dock Area (S2)",pos=Vector3.new(83,25,2909)},
{name="Kingdom of Rose",pos=Vector3.new(-172,20,1589)},
{name="Green Zone",pos=Vector3.new(-22E2,73,-2818)},
{name="Graveyard",pos=Vector3.new(-5662,48,-710)},
{name="Hot and Cold",pos=Vector3.new(-5905,18,-2045)},
{name="Cursed Ship",pos=Vector3.new(923,125,32853)},
{name="Ice Castle",pos=Vector3.new(5505,40,-6170)},
{name="Forgotten Island",pos=Vector3.new(-3050,240,-10190)},
{name="Port Town (S3)",pos=Vector3.new(-287,7,5390)},
{name="Hydra Island",pos=Vector3.new(5229,604,344)},
{name="Great Tree",pos=Vector3.new(2965,2283,-7223)},
{name="Castle on the Sea",pos=Vector3.new(-55E2,314,-2860)},
{name="Haunted Castle",pos=Vector3.new(-9505,142,5585)},
{name="Sea of Treats",pos=Vector3.new(-11E2,20,-99E2)},
{name="Tiki Outpost",pos=Vector3.new(-16220,9,440)},
}
j.RaidMasters={
{sea="Sea 1",name="Raid Master \194\183 Sea 1",pos=Vector3.new(-6438,250,-4502)},
{sea="Sea 2",name="Raid Master \194\183 Sea 2",pos=Vector3.new(-5059,315,-2940)},
{sea="Sea 3",name="Raid Master \194\183 Sea 3",pos=Vector3.new(-5059,315,-2940)},
}
j.BossKeywords={
"boss","Boss","Diamond","Jeremy","Orbitus","Smoke Admiral","Tide Keeper",
"Awakened","Don Swan","Cursed Captain","Darkbeard","Cake Queen","Dough King",
"rip_indra","Soul Reaper","Cake Prince","Longma","Island Empress","Captain Elephant",
}
j.FruitIds={
["Kitsune Fruit"]="Kitsune-Kitsune",["Dragon Fruit"]="Dragon-Dragon",
["Leopard Fruit"]="Leopard-Leopard",["Dough Fruit"]="Dough-Dough",
["Yeti Fruit"]="Yeti-Yeti",["Gas Fruit"]="Gas-Gas",
["Spirit Fruit"]="Spirit-Spirit",["Control Fruit"]="Control-Control",
["Venom Fruit"]="Venom-Venom",["Shadow Fruit"]="Shadow-Shadow",
["Blizzard Fruit"]="Blizzard-Blizzard",["Portal Fruit"]="Portal-Portal",
["Buddha Fruit"]="Buddha-Buddha",["Phoenix Fruit"]="Phoenix-Phoenix",
["Magma Fruit"]="Magma-Magma",["Light Fruit"]="Light-Light",
["Ice Fruit"]="Ice-Ice",
}
j.BossMinHealth=50000

j.SeaLevelY=1
j.BusoMarker="HasBuso"
j.StoreRetries=3
j.ScanInterval=0.45
j.StoreFruitCall=nil


j.NetPath={"Modules","Net"}



j.AttackArg=1
j.AttackArg2=4

j.SeaLevelRanges={["First Sea"]={1,699},["Second Sea"]={700,1499},["Third Sea"]={1500,2600}}

local k={
Speed=false,Jump=false,InfJump=false,Noclip=false,Fly=false,FlyControlled=false,
PlayerESP=false,FruitESP=false,ChestESP=false,EnemyESP=false,Fullbright=false,
AntiAFK=true,AutoClick=false,Notifications=true,InstantTP=false,
LevelFarm=false,AutoQuest=true,CancelWrongQuest=true,ChestFarm=false,Teleporting=false,
NearestFarm=false,FruitSniper=false,FruitAutoStore=true,FruitAutoHop=false,BringFruit=false,
AutoBuso=false,AutoKen=false,WalkOnWater=false,WhiteScreen=false,NoFog=false,PerfMode=false,
MobDB=true,NativeClick=false,ForgeHit=true,HandsFallback=false,GameEquip=true,MultiHit=true,SeaFarm=false,SeaLoop=true,NetAttack=true,AutoFish=false,CodesReset=false,AutoStats=false,DungeonFarm=false,DungeonCards=false,DungeonAutoEnter=false,ChatSpam=false,CandyFarm=false,CandyBoxes=true,CandyKill=true,CandyAnyEnemy=false,CandyStyle=true,CandyMulti=false,CandyScan=false,DungeonCombat=true,KrampusAuto=false,PvpFarm=false,PvpSkipTeam=true,MatFarm=false,RaidCombat=true,RaidAvoidLava=true,
RaidFarm=false,KatFarm=false,
}

local l={
Speed=50,Jump=80,FlySpeed=80,ESPDistance=5000,ClickDelay=0.05,NativeDistance=3,SeaStart="",SeaEnd="",SeaNames="sea beast,seabeast",SeaSpeed=150,SeaHeight=8,SeaRange=2000,RelayDelay=0.005,RelayHits=6,RelayRate=120,CounterStep=0,
LevelSpeed=150,
ChestSpeed=160,
TeleportSpeed=150,
ChestWait=1.5,
HoverHeight=8,
AttackDelay=0.02,
QuestTimeout=4,
StatWMelee=34,StatWFruit=33,StatWDefense=33,StatWSword=0,StatWGun=0,StatMinPoints=1,
DungeonDifficulty="Normal",DungeonCardPriority="lifesteal, hyper, +500, cooldown",DungeonHeight=12,DungeonRange=600,DungeonMinEnergy=10,
ChatMessages="hello | join my server | gg",ChatPrefix="",ChatSuffix="",ChatOrder="In order",ChatTag="Number",ChatChannel="All",
ChatDelay=4,ChatJitter=1,ChatBurst=1,ChatMax=0,
RaidRange=20000,RaidAvoidRadius=18,ChestRange=20000,BringEnemyRange=400,BringDown=6,
MatChoice="Magma Ore",MatCustom="",MatRange=20000,
KatMode="Cake Land enemies",KatCustom="",KatRange=30000,
HitToken="485e86d2",CandyRange=30000,CandyDistance=3.5,CandyBoxDelay=0,CandyHeight=8,CandyEnemyNames="",
CombatStyle="",PvpMode="Nearest",PvpPick="",PvpIgnore="",PvpStand="Above",PvpHeight=6,PvpDistance=4,PvpRange=600,
FishCastDelay=2,FishReelDelay=0.6,FishTimeout=45,
FarmRange=1500,StandMode="Above",StandDistance=5,NearestName="",FruitSpeed=160,FruitRange=20000,
HopAfter=8,BringRange=450,KenInterval=15,PlayerLevel=0,FarmMethod="Learned quest (old)",IslandChoice="",RaidSea="Sea 1",BossChoice="",
CodeInput="",ShopCategory="Swords",ShopItem="",ShopCustom="",PlayerPick="",EnemyName="",Weapon="",NpcChoice="",SpawnChoice="",PlayerName="",
RaidHoverHeight=8,MultiRange=30,MultiExtra=2,
RaidDodge=8,
RaidDodgeSpeed=2.2,
}


j.HitArgs=function(m)return m,{},nil,l.HitToken end
local m={
PlayerESP=true,FruitESP=true,ChestESP=true,EnemyESP=true,Fullbright=true,
AntiAFK=true,Notifications=true,InstantTP=true,FruitAutoStore=true,NetAttack=true,DungeonCombat=true,PvpSkipTeam=true,RaidCombat=true,RaidAvoidLava=true,
}

local n={Speed=16,Jump=50}


local o={HitToken=true,PvpPick=true,ShopItem=true,ShopCustom=true,PlayerPick=true,CodeInput=true,NearestName=true,IslandChoice=true,BossChoice=true,EnemyName=true,NpcChoice=true,SpawnChoice=true,PlayerName=true}




local p={

Bg=Color3.fromRGB(12,10,20),
Panel=Color3.fromRGB(16,12,28),
Card=Color3.fromRGB(24,18,42),
CardHover=Color3.fromRGB(36,26,60),
Stroke=Color3.fromRGB(60,42,110),
Text=Color3.fromRGB(245,242,255),
Sub=Color3.fromRGB(140,130,170),
Accent=Color3.fromRGB(168,85,255),
Accent2=Color3.fromRGB(90,130,255),
Good=Color3.fromRGB(74,222,128),
Bad=Color3.fromRGB(248,113,113),
Warn=Color3.fromRGB(251,191,36),
}

local q={
{"Violet",Color3.fromRGB(138,92,255)},
{"Cyan",Color3.fromRGB(56,189,248)},
{"Crimson",Color3.fromRGB(239,68,96)},
{"Emerald",Color3.fromRGB(52,211,153)},
{"Amber",Color3.fromRGB(245,166,35)},
}

local r=Enum.KeyCode.RightShift

local function loadSettings()
if not(isfile and readfile)then return end
local s,t=pcall(function()
if isfile(j.SaveFile)then
return ae:JSONDecode(readfile(j.SaveFile))
end
end)
if not s or type(t)~="table"then return end

local u=(tonumber(t.Version)or 1)<2
local v={LevelSpeed=true,ChestSpeed=true,TeleportSpeed=true,FruitSpeed=true}
if type(t.Values)=="table"then
for w,x in pairs(t.Values)do
if l[w]~=nil and not o[w]and not(u and v[w])and type(x)==type(l[w])then l[w]=x end
end
end
if type(t.Flags)=="table"then
for w,x in pairs(t.Flags)do
if m[w]and type(x)=="boolean"then k[w]=x end
end
end
if type(t.Accent)=="table"and#t.Accent==3 then
local w,x,y=tonumber(t.Accent[1]),tonumber(t.Accent[2]),tonumber(t.Accent[3])
if w and x and y then p.Accent=Color3.new(math.clamp(w,0,1),math.clamp(x,0,1),math.clamp(y,0,1))end
end
if type(t.ToggleKey)=="string"then
local w,x=pcall(function()return Enum.KeyCode[t.ToggleKey]end)
if w and x then r=x end
end
end

local function saveSettings()
if not writefile then return false end
pcall(function()
if makefolder and isfolder and not isfolder(j.SaveFolder)then makefolder(j.SaveFolder)end
end)
local s={Version=2,Values={},Flags={},ToggleKey=r.Name}
for t,u in pairs(l)do
if not o[t]and(type(u)=="number"or type(u)=="string")then s.Values[t]=u end
end
for t in pairs(m)do s.Flags[t]=k[t]end
s.Accent={p.Accent.R,p.Accent.G,p.Accent.B}
local t=pcall(function()writefile(j.SaveFile,ae:JSONEncode(s))end)
return t
end

local s=false
local function scheduleSave()
if s then return end
s=true
task.delay(1.5,function()
s=false
if g.Running then saveSettings()end
end)
end

loadSettings()




local t={}
g.accentHooks={}

local function onAccent(u)
table.insert(g.accentHooks,u)
pcall(u)
end

local function setAccent(u)
p.Accent=u
for v,w in ipairs(g.accentHooks)do pcall(w)end
end

local function corner(u,v)
return create("UICorner",{CornerRadius=UDim.new(0,v or 6)},u)
end

local function stroke(u,v,w)
return create("UIStroke",{Color=v or p.Stroke,Thickness=w or 1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},u)
end

local function tween(u,v,w)
ad:Create(u,TweenInfo.new(w or 0.15,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),v):Play()
end

local u=create("ScreenGui",{
Name=randName(),ResetOnSpawn=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,
DisplayOrder=999,IgnoreGuiInset=true,
})
pcall(function()if f.syn and f.syn.protect_gui then f.syn.protect_gui(u)end end)
u.Parent=i
track(u)

local v,w,x,y=600,340,44,26

local z=create("Frame",{
Name="Window",Size=UDim2.fromOffset(v,w),AnchorPoint=Vector2.new(0.5,0),
Position=UDim2.new(0.5,0,0.5,-w/2),BackgroundColor3=p.Panel,BorderSizePixel=0,
},u)
corner(z,14)
g.winStroke=stroke(z,p.Stroke,1)
local A=create("UIScale",{},z)

local function fitScale()
local B=ah.CurrentCamera
local C=B and B.ViewportSize or Vector2.new(1280,720)
A.Scale=math.clamp(math.min(C.X/(v+30),C.Y/(w+30)),0.5,1)
end
fitScale()
if ah.CurrentCamera then
track(ah.CurrentCamera:GetPropertyChangedSignal"ViewportSize":Connect(fitScale))
end


local B=create("Frame",{
Size=UDim2.new(1,0,0,x),BackgroundTransparency=1,Active=true,
},z)

do
local C=create("ImageLabel",{
Size=UDim2.fromOffset(28,28),Position=UDim2.fromOffset(10,(x-28)/2),BackgroundTransparency=1,
Image="",ScaleType=Enum.ScaleType.Fit,BorderSizePixel=0,
},B)
corner(C,6)
g.applyIcon(C)
end
local C=create("TextLabel",{
Size=UDim2.fromOffset(260,20),Position=UDim2.fromOffset(46,5),BackgroundTransparency=1,
RichText=true,Text="",TextColor3=p.Text,Font=Enum.Font.GothamBlack,TextSize=13,
TextXAlignment=Enum.TextXAlignment.Left,
},B)
onAccent(function()
local D=p.Accent local E=
p.Accent2 or p.Accent
C.Text=string.format('Void Hub Project <font color="rgb(%d,%d,%d)">NEXT</font>',D.R*255,D.G*255,D.B*255)
g.winStroke.Color=p.Accent
end)
create("TextLabel",{
Size=UDim2.fromOffset(320,12),Position=UDim2.fromOffset(48,26),BackgroundTransparency=1,
Text="Blox Fruits  \194\183  v"..g.Version.."  \194\183  "..os.date"%A",TextColor3=p.Sub,Font=Enum.Font.Gotham,TextSize=10,
TextXAlignment=Enum.TextXAlignment.Left,
},B)

local function titleButton(D,E,F,G)
G=G or 24
local H=create("TextButton",{
Size=UDim2.fromOffset(G,22),Position=UDim2.new(1,-E,0,(x-22)/2),
BackgroundColor3=p.Card,Text=D,TextColor3=p.Text,Font=Enum.Font.GothamBold,
TextSize=11,AutoButtonColor=false,BorderSizePixel=0,
},B)
corner(H,6)
stroke(H,p.Stroke,1)
H.MouseEnter:Connect(function()tween(H,{BackgroundColor3=F},0.1)end)
H.MouseLeave:Connect(function()tween(H,{BackgroundColor3=p.Card},0.1)end)
return H
end
local D=titleButton("X",32,p.Bad)
local E=titleButton("-",58,p.CardHover)
g.creditsBtn=titleButton("Credits",128,p.CardHover,58)
g.settingsBtn=titleButton("Settings",194,p.CardHover,58)


do
local F,G,H
B.InputBegan:Connect(function(I)
if I.UserInputType==Enum.UserInputType.MouseButton1 or I.UserInputType==Enum.UserInputType.Touch then
F,G,H=true,I.Position,z.Position
I.Changed:Connect(function()
if I.UserInputState==Enum.UserInputState.End then F=false end
end)
end
end)
track(ac.InputChanged:Connect(function(I)
if F and(I.UserInputType==Enum.UserInputType.MouseMovement
or I.UserInputType==Enum.UserInputType.Touch)then
local J=I.Position-G
z.Position=UDim2.new(H.X.Scale,H.X.Offset+J.X,H.Y.Scale,H.Y.Offset+J.Y)
end
end))
end


local F=create("Frame",{
Size=UDim2.new(1,0,1,-x),Position=UDim2.fromOffset(0,x),BackgroundTransparency=1,
},z)

g.tabRow=create("Frame",{Size=UDim2.new(1,-16,0,y),Position=UDim2.fromOffset(8,0),BackgroundTransparency=1},F)
g.searchBox=create("TextBox",{
Size=UDim2.fromOffset(90,20),Position=UDim2.fromOffset(0,4),BackgroundColor3=p.Card,BorderSizePixel=0,
Text="",PlaceholderText="Search tabs...",PlaceholderColor3=p.Sub,TextColor3=p.Text,
Font=Enum.Font.Gotham,TextSize=11,ClearTextOnFocus=false,TextXAlignment=Enum.TextXAlignment.Left,
},g.tabRow)
corner(g.searchBox,7)
create("UIPadding",{PaddingLeft=UDim.new(0,8)},g.searchBox)
local G=create("ScrollingFrame",{
Size=UDim2.new(1,-112,1,0),Position=UDim2.fromOffset(112,0),BackgroundTransparency=1,BorderSizePixel=0,
ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.X,CanvasSize=UDim2.new(),
AutomaticCanvasSize=Enum.AutomaticSize.X,ElasticBehavior=Enum.ElasticBehavior.Never,
},g.tabRow)
create("UIListLayout",{Padding=UDim.new(0,2),SortOrder=Enum.SortOrder.LayoutOrder,FillDirection=Enum.FillDirection.Horizontal},G)

G.InputChanged:Connect(function(H)
if H.UserInputType==Enum.UserInputType.MouseWheel then
G.CanvasPosition=Vector2.new(math.max(0,G.CanvasPosition.X-H.Position.Z*60),0)
end
end)

local H=create("TextLabel",{Size=UDim2.fromOffset(1,1),BackgroundTransparency=1,Text="",Visible=false},F)

local I=create("Frame",{
Size=UDim2.new(1,-16,1,-y-8),Position=UDim2.fromOffset(8,y),BackgroundColor3=p.Bg,
BorderSizePixel=0,ClipsDescendants=true,
},F)
corner(I,10)
stroke(I,p.Stroke,1)


local J=create("Frame",{
AnchorPoint=Vector2.new(1,1),Position=UDim2.new(1,-16,1,-16),Size=UDim2.fromOffset(290,320),
BackgroundTransparency=1,
},u)
create("UIListLayout",{
VerticalAlignment=Enum.VerticalAlignment.Bottom,HorizontalAlignment=Enum.HorizontalAlignment.Right,
Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder,
},J)

local K=0
local function notify(L,M,N)
if not k.Notifications or not g.Running then return end
K=K+(1)
local O=N=="bad"and p.Bad or N=="good"and p.Good or N=="warn"and p.Warn or p.Accent
local P=create("CanvasGroup",{
Size=UDim2.fromOffset(280,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=p.Card,
BorderSizePixel=0,GroupTransparency=1,LayoutOrder=K,
},J)
corner(P,8)
stroke(P,p.Stroke,1)
create("Frame",{Size=UDim2.new(0,3,1,0),BackgroundColor3=O,BorderSizePixel=0},P)
local Q=create("Frame",{
Size=UDim2.new(1,-22,0,0),Position=UDim2.fromOffset(14,0),AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=1,
},P)
create("UIListLayout",{Padding=UDim.new(0,2),SortOrder=Enum.SortOrder.LayoutOrder},Q)
create("UIPadding",{PaddingTop=UDim.new(0,8),PaddingBottom=UDim.new(0,8)},Q)
create("TextLabel",{
Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Text=L,
TextColor3=p.Text,Font=Enum.Font.GothamBold,TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,
TextWrapped=true,LayoutOrder=1,
},Q)
if M and M~=""then
create("TextLabel",{
Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Text=M,
TextColor3=p.Sub,Font=Enum.Font.Gotham,TextSize=12,TextXAlignment=Enum.TextXAlignment.Left,
TextWrapped=true,LayoutOrder=2,
},Q)
end
tween(P,{GroupTransparency=0},0.2)
task.delay(4.5,function()
if P.Parent then
tween(P,{GroupTransparency=1},0.25)
task.delay(0.3,function()if P.Parent then P:Destroy()end end)
end
end)
end


local L={}
L.__index=L

local M={}
local N

local function selectTab(O)
if N then
N.page.Visible=false
N.bar.Visible=false
N.label.TextColor3=p.Sub
end
N=O
O.page.Visible=true
O.bar.Visible=true
O.label.TextColor3=p.Text
pcall(function()
local P=O.btn.AbsolutePosition.X-G.AbsolutePosition.X+G.CanvasPosition.X
G.CanvasPosition=Vector2.new(math.max(0,P-40),0)
end)
end

local function addTab(O,P)
local Q=create("TextButton",{
Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,Text=O,
TextColor3=p.Sub,Font=Enum.Font.GothamMedium,TextSize=11,AutoButtonColor=false,
BorderSizePixel=0,LayoutOrder=#M+1,
},G)
create("UIPadding",{PaddingLeft=UDim.new(0,7),PaddingRight=UDim.new(0,7)},Q)
local R=create("Frame",{
Size=UDim2.new(1,0,0,2),Position=UDim2.new(0,0,1,-2),BackgroundColor3=p.Accent,
BorderSizePixel=0,Visible=false,
},Q)
corner(R,1)
onAccent(function()R.BackgroundColor3=p.Accent end)
local S=Q

local T=create("ScrollingFrame",{
Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,
CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,Visible=false,
ScrollingDirection=Enum.ScrollingDirection.Y,
},I)
onAccent(function()T.ScrollBarImageColor3=p.Accent end)
create("UIPadding",{
PaddingTop=UDim.new(0,6),PaddingBottom=UDim.new(0,6),PaddingLeft=UDim.new(0,8),PaddingRight=UDim.new(0,8),
},T)
create("UIListLayout",{Padding=UDim.new(0,4),SortOrder=Enum.SortOrder.LayoutOrder},T)

local U=setmetatable({name=O,btn=Q,bar=R,label=S,page=T,order=0},L)
table.insert(M,U)
Q.MouseButton1Click:Connect(function()selectTab(U)end)
Q.MouseEnter:Connect(function()if N~=U then Q.TextColor3=p.Text end end)
Q.MouseLeave:Connect(function()if N~=U then Q.TextColor3=p.Sub end end)


U.order=U.order+(1)
local V=create("Frame",{Size=UDim2.new(1,0,0,34),BackgroundTransparency=1,LayoutOrder=U.order},T)
create("TextLabel",{
Size=UDim2.new(1,0,0,22),BackgroundTransparency=1,Text=O,TextColor3=p.Text,
Font=Enum.Font.GothamBold,TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,
},V)
create("TextLabel",{
Size=UDim2.new(1,0,0,14),Position=UDim2.fromOffset(0,22),BackgroundTransparency=1,Text=P or"",
TextColor3=p.Sub,Font=Enum.Font.Gotham,TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,
},V)
return U
end

function L.Card(O,P)
O.order=O.order+(1)
local Q=create("Frame",{
Size=UDim2.new(1,0,0,P),BackgroundColor3=p.Card,BorderSizePixel=0,LayoutOrder=O.order,
},O.page)
corner(Q,10)
local R=stroke(Q,p.Stroke,1)
R.Transparency=0.35
return Q
end

function L.Section(O,P)
O.order=O.order+(1)
local Q=create("Frame",{
Size=UDim2.new(1,0,0,22),BackgroundTransparency=1,LayoutOrder=O.order,
},O.page)
local R=create("Frame",{
Size=UDim2.new(0,4,1,-4),Position=UDim2.fromOffset(0,2),BackgroundColor3=p.Accent,BorderSizePixel=0,
},Q)
corner(R,2)

local S=create("Frame",{
Size=UDim2.new(0,4,0.55,0),Position=UDim2.new(0,0,0.45,0),BackgroundColor3=p.Accent2 or p.Accent,
BackgroundTransparency=0.25,BorderSizePixel=0,
},R)
corner(S,2)
create("TextLabel",{
Size=UDim2.new(1,-14,1,0),Position=UDim2.fromOffset(12,0),BackgroundTransparency=1,
Text=P,TextColor3=p.Text,Font=Enum.Font.GothamBold,TextSize=12,
TextXAlignment=Enum.TextXAlignment.Left,
},Q)
onAccent(function()
R.BackgroundColor3=p.Accent
S.BackgroundColor3=p.Accent2 or p.Accent
end)
end

function L.Note(O,P)
O.order=O.order+(1)
local Q=create("TextLabel",{
Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Text=P,
TextColor3=p.Sub,Font=Enum.Font.Gotham,TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,
TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=true,LayoutOrder=O.order,
},O.page)
return function(R)Q.Text=R end
end

function L.Toggle(O,P)
local Q=O:Card(P.desc and 42 or 32)
local R=create("TextButton",{
Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text="",AutoButtonColor=false,
},Q)
create("TextLabel",{
Size=UDim2.new(1,-64,0,16),Position=UDim2.fromOffset(10,P.desc and 5 or 8),BackgroundTransparency=1,
Text=P.text,TextColor3=p.Text,Font=Enum.Font.GothamMedium,TextSize=12,
TextXAlignment=Enum.TextXAlignment.Left,
},Q)
if P.desc then
create("TextLabel",{
Size=UDim2.new(1,-64,0,12),Position=UDim2.fromOffset(10,22),BackgroundTransparency=1,Text=P.desc,
TextColor3=p.Sub,Font=Enum.Font.Gotham,TextSize=10,TextXAlignment=Enum.TextXAlignment.Left,
TextTruncate=Enum.TextTruncate.AtEnd,
},Q)
end
local S=create("Frame",{
Size=UDim2.fromOffset(36,18),Position=UDim2.new(1,-46,0.5,-9),BackgroundColor3=p.Stroke,BorderSizePixel=0,
},Q)
corner(S,9)
local T=create("Frame",{
Size=UDim2.fromOffset(14,14),Position=UDim2.fromOffset(2,2),BackgroundColor3=p.Text,BorderSizePixel=0,
},S)
corner(T,7)

local function render(U)
local V=k[P.flag]
local W=V and UDim2.fromOffset(20,2)or UDim2.fromOffset(2,2)
local X=V and p.Accent or p.Stroke
if U then
tween(T,{Position=W},0.12)
tween(S,{BackgroundColor3=X},0.12)
else
T.Position=W
S.BackgroundColor3=X
end
end

local U=t[P.flag]
if not U then
U={renders={},handlers={}}
function U.Set(V,W)
k[P.flag]=V and true or false
for X,Y in ipairs(U.renders)do Y(true)end
if not W then
for X,Y in ipairs(U.handlers)do safe(Y,k[P.flag])end
end
scheduleSave()
end
t[P.flag]=U
end
table.insert(U.renders,render)
if P.onChange then table.insert(U.handlers,P.onChange)end
local V=U
R.MouseButton1Click:Connect(function()V.Set(not k[P.flag])end)
R.MouseEnter:Connect(function()tween(Q,{BackgroundColor3=p.CardHover},0.1)end)
R.MouseLeave:Connect(function()tween(Q,{BackgroundColor3=p.Card},0.1)end)
onAccent(function()render(false)end)
return V
end

function L.Slider(O,P)
local Q=O:Card(44)
create("TextLabel",{
Size=UDim2.new(0.6,0,0,16),Position=UDim2.fromOffset(10,5),BackgroundTransparency=1,Text=P.text,
TextColor3=p.Text,Font=Enum.Font.GothamMedium,TextSize=12,TextXAlignment=Enum.TextXAlignment.Left,
},Q)
local R=create("TextLabel",{
Size=UDim2.new(0.4,-12,0,16),Position=UDim2.new(0.6,0,0,5),BackgroundTransparency=1,Text="",
TextColor3=p.Accent,Font=Enum.Font.GothamMedium,TextSize=11,TextXAlignment=Enum.TextXAlignment.Right,
},Q)
local S=create("Frame",{
Size=UDim2.new(1,-20,0,5),Position=UDim2.new(0,10,0,28),BackgroundColor3=p.Stroke,BorderSizePixel=0,
},Q)
corner(S,3)
local T=create("Frame",{Size=UDim2.fromScale(0,1),BackgroundColor3=p.Accent,BorderSizePixel=0},S)
corner(T,3)
local U=create("Frame",{
Size=UDim2.fromOffset(12,12),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0,0,0.5,0),
BackgroundColor3=p.Text,BorderSizePixel=0,
},S)
corner(U,6)
local V=create("TextButton",{
Size=UDim2.new(1,0,0,24),Position=UDim2.new(0,0,0.5,-12),BackgroundTransparency=1,Text="",
},S)

local W=P.step or 1
local function fmt(X)
if W>=1 then return tostring(math.floor(X+0.5))end
return string.format("%."..(W<0.1 and 2 or 1).."f",X)
end
local function render()
local X=(l[P.key]-P.min)/(P.max-P.min)
X=math.clamp(X,0,1)
T.Size=UDim2.fromScale(X,1)
U.Position=UDim2.new(X,0,0.5,0)
R.Text=fmt(l[P.key])..(P.suffix or"")
end
local function setFromX(X)
local Y=math.clamp((X-S.AbsolutePosition.X)/math.max(S.AbsoluteSize.X,1),0,1)
local Z=P.min+Y*(P.max-P.min)
Z=math.floor(Z/W+0.5)*W
Z=math.clamp(tonumber(string.format("%.4f",Z))or P.min,P.min,P.max)
l[P.key]=Z
render()
if P.onChange then safe(P.onChange,Z)end
scheduleSave()
end
local X=false
V.InputBegan:Connect(function(Y)
if Y.UserInputType==Enum.UserInputType.MouseButton1 or Y.UserInputType==Enum.UserInputType.Touch then
X=true
O.page.ScrollingEnabled=false
setFromX(Y.Position.X)
end
end)
track(ac.InputChanged:Connect(function(Y)
if X and(Y.UserInputType==Enum.UserInputType.MouseMovement
or Y.UserInputType==Enum.UserInputType.Touch)then
setFromX(Y.Position.X)
end
end))
track(ac.InputEnded:Connect(function(Y)
if X and(Y.UserInputType==Enum.UserInputType.MouseButton1
or Y.UserInputType==Enum.UserInputType.Touch)then
X=false
O.page.ScrollingEnabled=true
end
end))
onAccent(function()T.BackgroundColor3=p.Accent end)
render()
end

function L.Input(O,P)
local Q=O:Card(32)
create("TextLabel",{
Size=UDim2.new(0.45,0,1,0),Position=UDim2.fromOffset(10,0),BackgroundTransparency=1,Text=P.text,
TextColor3=p.Text,Font=Enum.Font.GothamMedium,TextSize=12,TextXAlignment=Enum.TextXAlignment.Left,
},Q)
local R=create("TextBox",{
Size=UDim2.new(0.55,-18,0,22),Position=UDim2.new(0.45,6,0.5,-11),BackgroundColor3=p.Bg,
Text=tostring(l[P.key]or""),PlaceholderText=P.placeholder or"",TextColor3=p.Text,
PlaceholderColor3=p.Sub,Font=Enum.Font.Gotham,TextSize=11,ClearTextOnFocus=false,
BorderSizePixel=0,TextXAlignment=Enum.TextXAlignment.Left,
},Q)
corner(R,6)
create("UIPadding",{PaddingLeft=UDim.new(0,8),PaddingRight=UDim.new(0,8)},R)
R.FocusLost:Connect(function()
l[P.key]=trim(R.Text)
R.Text=l[P.key]
if P.onChange then safe(P.onChange,l[P.key])end
scheduleSave()
end)
return R
end

function L.Button(O,P)
local Q=O:Card(30)
local R=P.danger and p.Bad or p.Card
Q.BackgroundColor3=R
local S=create("TextButton",{
Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text=P.text,TextColor3=p.Text,
Font=Enum.Font.GothamMedium,TextSize=12,AutoButtonColor=false,
},Q)
S.MouseEnter:Connect(function()
tween(Q,{BackgroundColor3=P.danger and Color3.fromRGB(255,110,110)or p.CardHover},0.1)
end)
S.MouseLeave:Connect(function()tween(Q,{BackgroundColor3=R},0.1)end)
S.MouseButton1Click:Connect(function()safe(P.callback)end)
return S
end

function L.Info(O,P)
local Q=O:Card(24)
create("TextLabel",{
Size=UDim2.new(0.38,0,1,0),Position=UDim2.fromOffset(12,0),BackgroundTransparency=1,Text=P,
TextColor3=p.Sub,Font=Enum.Font.Gotham,TextSize=12,TextXAlignment=Enum.TextXAlignment.Left,
},Q)
local R=create("TextLabel",{
Size=UDim2.new(0.62,-22,1,0),Position=UDim2.new(0.38,0,0,0),BackgroundTransparency=1,Text="-",
TextColor3=p.Text,Font=Enum.Font.GothamMedium,TextSize=12,TextXAlignment=Enum.TextXAlignment.Right,
TextTruncate=Enum.TextTruncate.AtEnd,
},Q)
return function(S,T)
R.Text=tostring(S)
R.TextColor3=T or p.Text
end
end

function L.Block(O)
local P=O:Card(0)
P.AutomaticSize=Enum.AutomaticSize.Y
create("UIPadding",{
PaddingTop=UDim.new(0,8),PaddingBottom=UDim.new(0,8),PaddingLeft=UDim.new(0,12),PaddingRight=UDim.new(0,12),
},P)
local Q=create("TextLabel",{
Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Text="-",
TextColor3=p.Text,Font=Enum.Font.Code,TextSize=12,TextXAlignment=Enum.TextXAlignment.Left,
TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=true,
},P)
return function(R)Q.Text=R end
end

function L.Dropdown(O,P)
local Q=38
local R=O:Card(Q)
R.ClipsDescendants=true
local S=create("TextButton",{
Size=UDim2.new(1,0,0,Q),BackgroundTransparency=1,Text="",AutoButtonColor=false,
},R)
create("TextLabel",{
Size=UDim2.new(0.42,0,0,Q),Position=UDim2.fromOffset(12,0),BackgroundTransparency=1,Text=P.text,
TextColor3=p.Accent,Font=Enum.Font.GothamMedium,TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,
},R)
local T=create("TextLabel",{
Size=UDim2.new(0.58,-34,0,Q),Position=UDim2.new(0.42,0,0,0),BackgroundTransparency=1,Text="",
TextColor3=p.Accent,Font=Enum.Font.GothamMedium,TextSize=12,TextXAlignment=Enum.TextXAlignment.Right,
TextTruncate=Enum.TextTruncate.AtEnd,
},R)
create("TextLabel",{
Size=UDim2.fromOffset(20,Q),Position=UDim2.new(1,-26,0,0),BackgroundTransparency=1,Text="v",
TextColor3=p.Sub,Font=Enum.Font.GothamBold,TextSize=12,
},R)
local U=create("ScrollingFrame",{
Size=UDim2.new(1,-16,0,0),Position=UDim2.fromOffset(8,Q),BackgroundTransparency=1,BorderSizePixel=0,
ScrollBarThickness=3,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,
},R)
create("UIListLayout",{Padding=UDim.new(0,2),SortOrder=Enum.SortOrder.LayoutOrder},U)

local function showValue()
local V=l[P.key]
T.Text=(V~=nil and V~="")and tostring(V)or"None"
end
local V=false
local function setOpen(W)
V=W
local X,Y=0,0
if W then
for Z,_ in ipairs(U:GetChildren())do
if not _:IsA"UIListLayout"then _:Destroy()end
end
local Z=P.options()or{}
X=#Z
if X==0 then
create("TextLabel",{
Size=UDim2.new(1,0,0,24),BackgroundTransparency=1,Text="(nothing found)",
TextColor3=p.Sub,Font=Enum.Font.Gotham,TextSize=12,
},U)
X=1
else
for _,aj in ipairs(Z)do
local ak=create("TextButton",{
Size=UDim2.new(1,-4,0,24),BackgroundColor3=p.Bg,Text=aj,TextColor3=p.Text,
Font=Enum.Font.Gotham,TextSize=12,AutoButtonColor=false,BorderSizePixel=0,LayoutOrder=_,
},U)
corner(ak,5)
ak.MouseEnter:Connect(function()tween(ak,{BackgroundColor3=p.CardHover},0.08)end)
ak.MouseLeave:Connect(function()tween(ak,{BackgroundColor3=p.Bg},0.08)end)
ak.MouseButton1Click:Connect(function()
l[P.key]=aj
showValue()
scheduleSave()
if P.onSelect then safe(P.onSelect,aj)end

V=false
U.Size=UDim2.new(1,-16,0,0)
tween(R,{Size=UDim2.new(1,0,0,Q)},0.15)
end)
end
end
Y=math.min(X*26,156)
end
U.Size=UDim2.new(1,-16,0,Y)
tween(R,{Size=UDim2.new(1,0,0,Q+(W and Y+8 or 0))},0.15)
end
S.MouseButton1Click:Connect(function()setOpen(not V)end)
showValue()
return{Refresh=showValue}
end

function L.Keybind(aj,ak)
local O=aj:Card(38)
create("TextLabel",{
Size=UDim2.new(0.6,0,1,0),Position=UDim2.fromOffset(12,0),BackgroundTransparency=1,Text=ak.text,
TextColor3=p.Text,Font=Enum.Font.GothamMedium,TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,
},O)
local P=create("TextButton",{
Size=UDim2.new(0.4,-20,0,24),Position=UDim2.new(0.6,8,0.5,-12),BackgroundColor3=p.Bg,
Text=r.Name,TextColor3=p.Text,Font=Enum.Font.GothamMedium,TextSize=12,
AutoButtonColor=false,BorderSizePixel=0,
},O)
corner(P,6)
local Q=false
P.MouseButton1Click:Connect(function()
if Q then return end
Q=true
P.Text="press a key..."
local R
R=ac.InputBegan:Connect(function(S)
if S.UserInputType==Enum.UserInputType.Keyboard then
if S.KeyCode~=Enum.KeyCode.Escape then
r=S.KeyCode
scheduleSave()
end
P.Text=r.Name
H.Text="Menu key: "..r.Name
Q=false
R:Disconnect()
end
end)
end)
end

function L.Accents(aj)
local ak=aj:Card(58)
create("TextLabel",{
Size=UDim2.new(1,-24,0,18),Position=UDim2.fromOffset(12,7),BackgroundTransparency=1,Text="Accent color",
TextColor3=p.Text,Font=Enum.Font.GothamMedium,TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,
},ak)
for O,P in ipairs(q)do
local Q=create("TextButton",{
Size=UDim2.fromOffset(26,20),Position=UDim2.fromOffset(12+(O-1)*34,30),BackgroundColor3=P[2],
Text="",AutoButtonColor=false,BorderSizePixel=0,
},ak)
corner(Q,6)
Q.MouseButton1Click:Connect(function()
setAccent(P[2])
scheduleSave()
end)
end
end


local function confirm(aj,ak,O,P)
if g.confirmOpen and g.confirmOpen.Parent then return end
if g.isMin and g.isMin()then g.setMin(false)end
local Q=create("Frame",{
Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(0,0,0),BackgroundTransparency=0.45,
Active=true,ZIndex=50,BorderSizePixel=0,
},z)
g.confirmOpen=Q
corner(Q,12)
local R=create("Frame",{
Size=UDim2.fromOffset(300,130),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),
BackgroundColor3=p.Card,BorderSizePixel=0,ZIndex=51,
},Q)
corner(R,10)
stroke(R,p.Stroke,1)
create("TextLabel",{
Size=UDim2.new(1,-24,0,24),Position=UDim2.fromOffset(12,12),BackgroundTransparency=1,Text=aj,
TextColor3=p.Text,Font=Enum.Font.GothamBold,TextSize=15,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=52,
},R)
create("TextLabel",{
Size=UDim2.new(1,-24,0,40),Position=UDim2.fromOffset(12,38),BackgroundTransparency=1,Text=ak,
TextColor3=p.Sub,Font=Enum.Font.Gotham,TextSize=12,TextXAlignment=Enum.TextXAlignment.Left,
TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=true,ZIndex=52,
},R)
local function mk(S,T,U,V)
local W=create("TextButton",{
Size=UDim2.fromOffset(130,30),Position=UDim2.new(0,T,1,-42),BackgroundColor3=U,Text=S,
TextColor3=p.Text,Font=Enum.Font.GothamMedium,TextSize=13,AutoButtonColor=true,
BorderSizePixel=0,ZIndex=52,
},R)
corner(W,7)
W.MouseButton1Click:Connect(V)
end
mk(O,12,p.Bad,function()Q:Destroy()safe(P)end)
mk("Cancel",158,p.CardHover,function()Q:Destroy()end)
end


local aj=false
local function setMinimized(ak)
aj=ak
if ak then F.Visible=false end
tween(z,{Size=UDim2.fromOffset(v,ak and x or w)},0.18)
if not ak then
task.delay(0.12,function()if not aj then F.Visible=true end end)
end
end
E.MouseButton1Click:Connect(function()setMinimized(not aj)end)
g.setMin=setMinimized
g.isMin=function()return aj end
D.MouseButton1Click:Connect(function()
confirm("Exit Void Hub?","This turns everything off, restores your character and removes the menu.","Exit",function()
g.Unload()
end)
end)

local ak=create("TextButton",{
Size=UDim2.fromOffset(54,54),Position=UDim2.new(0,12,0.5,-27),BackgroundColor3=p.Panel,Text="",
TextColor3=p.Accent,Font=Enum.Font.GothamBlack,TextSize=26,AutoButtonColor=false,BorderSizePixel=0,
},u)
corner(ak,27)
do
local O=create("ImageLabel",{
Size=UDim2.new(1,-4,1,-4),Position=UDim2.fromOffset(2,2),BackgroundTransparency=1,
Image="",ScaleType=Enum.ScaleType.Crop,BorderSizePixel=0,
},ak)
corner(O,25)
g.applyIcon(O,function()ak.Text="V"end)
end
g.launcherStroke=stroke(ak,p.Accent,2)
onAccent(function()
ak.TextColor3=p.Accent
g.launcherStroke.Color=p.Accent
end)



do(function()
if type(writefile)~="function"or type(getcustomasset)~="function"then return end
local O={
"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"
}
local P=table.concat(O)
local Q="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local R={}
for S=1,#Q do R[Q:byte(S)]=S-1 end
local S,T={},0
local U,V=0,0
for W=1,#P do
local X=R[P:byte(W)]
if X then
U=U*64+X
V=V+(6)
if V>=8 then
V=V-(8)
local Y=math.floor(U/(2^V))
U=U%(2^V)
T=T+(1)
S[T]=string.char(Y)
end
end
end
local W=table.concat(S)
local X="VoidHub_watermark.png"
local Y,Z=pcall(function()
writefile(X,W)
return getcustomasset(X)
end)
if not Y or not Z then return end
create("ImageLabel",{
Name="Watermark",AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),
Size=UDim2.fromOffset(300,141),BackgroundTransparency=1,Image=Z,ScaleType=Enum.ScaleType.Fit,
ImageTransparency=0.8,BorderSizePixel=0,ZIndex=50,Active=false,
},I)

create("ImageLabel",{
Name="TitleWatermark",AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,20,0.5,0),
Size=UDim2.fromOffset(78,37),BackgroundTransparency=1,Image=Z,ScaleType=Enum.ScaleType.Fit,
ImageTransparency=0.8,BorderSizePixel=0,ZIndex=1,Active=false,
},B)
end)()end


do
local O,P,Q,R=false,false
ak.InputBegan:Connect(function(S)
if S.UserInputType==Enum.UserInputType.MouseButton1 or S.UserInputType==Enum.UserInputType.Touch then
O,P=true,false
Q=Vector2.new(S.Position.X,S.Position.Y)
R=ak.AbsolutePosition
end
end)
track(ac.InputChanged:Connect(function(S)
if not O then return end
if S.UserInputType~=Enum.UserInputType.MouseMovement and S.UserInputType~=Enum.UserInputType.Touch then return end
local T=Vector2.new(S.Position.X,S.Position.Y)-Q
if T.Magnitude>6 then P=true end
if P then
local U=u.AbsoluteSize
local V=math.clamp(R.X+T.X,0,math.max(0,U.X-ak.AbsoluteSize.X))
local W=math.clamp(R.Y+T.Y,0,math.max(0,U.Y-ak.AbsoluteSize.Y))
ak.Position=UDim2.fromOffset(V,W)
end
end))
track(ac.InputEnded:Connect(function(S)
if not O then return end
if S.UserInputType==Enum.UserInputType.MouseButton1 or S.UserInputType==Enum.UserInputType.Touch then
O=false
if not P and g.Unlocked then z.Visible=not z.Visible end
end
end))
end

track(ac.InputBegan:Connect(function(O,P)
if P then return end
if O.KeyCode==r and g.Unlocked then z.Visible=not z.Visible end
end))
H.Text="Menu key: "..r.Name




local O={}
local function restoreNoclip()
for P in pairs(O)do
if P and P.Parent then P.CanCollide=true end
O[P]=nil
end
end
local function noclipWanted()
return k.Noclip or k.LevelFarm or k.ChestFarm or k.Teleporting or k.NearestFarm or k.FruitSniper or k.DungeonFarm or k.RaidFarm or k.PvpFarm or k.MatFarm or k.CandyFarm or k.KatFarm
end

track(ab.Stepped:Connect(function()
if not noclipWanted()then
if next(O)~=nil then restoreNoclip()end
return
end
local P=getChar()
if not P then return end

local Q=g.ncCache
if not Q then Q={list={},at=0}g.ncCache=Q end
local R=os.clock()
if Q.char~=P or R-Q.at>0.5 then
Q.char,Q.at=P,R
local S={}
for T,U in ipairs(P:GetDescendants())do
if U:IsA"BasePart"then S[#S+1]=U end
end
Q.list=S
end
for S,T in ipairs(Q.list)do
if T.CanCollide then
O[T]=true
T.CanCollide=false
end
end
end))

local P={}
local function stopFly()
if P.bv then pcall(function()P.bv:Destroy()end)end
P.bv=nil
local Q=getRoot()
local R=Q and Q:FindFirstChild"FlyVelocity"
if R then R:Destroy()end
end



local function updateFly()
if not k.Fly then
if P.bv then stopFly()end
return
end
local Q,R=getRoot(),ah.CurrentCamera
if not Q or not R then return end
if not P.bv or P.bv.Parent~=Q then
stopFly()
P.bv=create("BodyVelocity",{
Name="FlyVelocity",Velocity=Vector3.zero,MaxForce=Vector3.new(math.huge,math.huge,math.huge),
},Q)
end
if k.FlyControlled then
local S=Vector3.zero
if not ac:GetFocusedTextBox()then
local T=R.CFrame
if ac:IsKeyDown(Enum.KeyCode.W)then S=S+(T.LookVector)end
if ac:IsKeyDown(Enum.KeyCode.S)then S=S-(T.LookVector)end
if ac:IsKeyDown(Enum.KeyCode.D)then S=S+(T.RightVector)end
if ac:IsKeyDown(Enum.KeyCode.A)then S=S-(T.RightVector)end
if ac:IsKeyDown(Enum.KeyCode.Space)then S=S+(Vector3.yAxis)end
if ac:IsKeyDown(Enum.KeyCode.LeftControl)then S=S-(Vector3.yAxis)end
end
P.bv.Velocity=S.Magnitude>0 and S.Unit*l.FlySpeed or Vector3.zero
else
P.bv.Velocity=R.CFrame.LookVector*l.FlySpeed
end
end

track(ac.InputBegan:Connect(function(Q,R)
if R or Q.KeyCode~=Enum.KeyCode.F or ac:GetFocusedTextBox()then return end
if t.Fly then t.Fly.Set(not k.Fly)end
end))

local Q
local function applyFullbright()
if not Q then
Q={
Brightness=af.Brightness,ClockTime=af.ClockTime,FogEnd=af.FogEnd,
GlobalShadows=af.GlobalShadows,Ambient=af.Ambient,OutdoorAmbient=af.OutdoorAmbient,
}
end
af.Brightness=2
af.ClockTime=14
af.FogEnd=1000000
af.GlobalShadows=false
af.Ambient=Color3.fromRGB(178,178,178)
af.OutdoorAmbient=Color3.fromRGB(178,178,178)
end
local function restoreLighting()
if Q then
for R,S in pairs(Q)do pcall(function()af[R]=S end)end
Q=nil
end
end

g.fpsAvg=60
track(ab.RenderStepped:Connect(function(R)
if R>0 then g.fpsAvg=g.fpsAvg*0.92+(1/R)*0.08 end
end))

local function applyMovement()
if not(k.Speed or k.Jump)then return end
local R=getHum()
if R then
if k.Speed and R.WalkSpeed~=l.Speed then R.WalkSpeed=l.Speed end
if k.Jump then
if not R.UseJumpPower then R.UseJumpPower=true end
if R.JumpPower~=l.Jump then R.JumpPower=l.Jump end
end
end
end

track(ab.Stepped:Connect(function()pcall(applyMovement)end))
track(ab.RenderStepped:Connect(function()pcall(applyMovement)end))
track(ab.Heartbeat:Connect(function(R)
pcall(applyMovement)

if k.Speed and not k.Fly and not k.Teleporting then pcall(function()
local S,T=getHum(),getRoot()
if not S or not T or S.Health<=0 then return end
local U=l.Speed-S.WalkSpeed
local V=S.MoveDirection
if U>1 and V.Magnitude>0.1 then
T.CFrame=T.CFrame+V.Unit*U*math.min(R,0.1)
end
end)end
if k.Fullbright or Q then
pcall(function()
if k.Fullbright then applyFullbright()elseif Q then restoreLighting()end
end)
end
local S,T=pcall(updateFly)
if not S then warn("[VoidHub] fly: "..tostring(T))end
end))

track(ac.JumpRequest:Connect(function()
if not k.InfJump then return end
local R=getHum()
if R then R:ChangeState(Enum.HumanoidStateType.Jumping)end
end))

track(e.Idled:Connect(function()
if not k.AntiAFK then return end
pcall(function()
ag:CaptureController()
ag:ClickButton2(Vector2.new())
end)
end))

task.spawn(function()
while g.Running do
if k.AutoClick and not ac:GetFocusedTextBox()then
local R=getChar()
local S=R and R:FindFirstChildOfClass"Tool"
if S then pcall(S.Activate,S)end
end
task.wait(math.max(l.ClickDelay,0.03))
end
end)




local R=track(create("Folder",{Name=randName()},i))
local S={Objects={}}

local function destroyEntry(T)
local U=S.Objects[T]
if not U then return end
if U.bb then U.bb:Destroy()end
if U.hl then U.hl:Destroy()end
S.Objects[T]=nil
end

local function ensureEsp(T,U,V,W,X)
local Y=S.Objects[T]
if Y then return Y end
local Z=create("BillboardGui",{
Adornee=U,AlwaysOnTop=true,Size=UDim2.fromOffset(170,38),StudsOffset=Vector3.new(0,3,0),
ResetOnSpawn=false,
},R)
local _=create("TextLabel",{
Size=UDim2.fromScale(1,1),BackgroundTransparency=1,TextColor3=W,TextStrokeTransparency=0.4,
Font=Enum.Font.GothamBold,TextSize=13,Text="",
},Z)
local al
al=nil
Y={kind=V,bb=Z,lbl=_,hl=al,adornee=U,inst=T,name=T.Name}
S.Objects[T]=Y
return Y
end

local function matchesAny(al,T)
local U=al:lower()
for V,W in ipairs(T)do
local X,Y=pcall(string.find,U,W)
if X and Y then return true end
end
return false
end

local function primaryPart(al)
if al:IsA"BasePart"then return al end
if al:IsA"Model"then
return al.PrimaryPart or al:FindFirstChild"HumanoidRootPart"or al:FindFirstChildWhichIsA("BasePart",true)
end
if al:IsA"Tool"then
return al:FindFirstChild"Handle"or al:FindFirstChildWhichIsA("BasePart",true)
end
return nil
end

local function distTo(al,T)
if not al or not T then return 0 end
return math.floor((al.Position-T.Position).Magnitude)
end

g.ESP_COLORS={
player=Color3.fromRGB(255,70,70),fruit=Color3.fromRGB(255,170,0),enemy=Color3.fromRGB(255,120,60),
}
local function chestColor(al)
local T=al:lower()
if T:find("diamond",1,true)then return Color3.fromRGB(90,220,255)end
if T:find("gold",1,true)then return Color3.fromRGB(255,215,0)end
return Color3.fromRGB(205,205,215)
end

local function updateEsp(al)
local T=getRoot()

for U,V in pairs(S.Objects)do
local W=(V.kind=="player"and k.PlayerESP)or(V.kind=="fruit"and k.FruitESP)
or(V.kind=="chest"and k.ChestESP)or(V.kind=="enemy"and k.EnemyESP)
if not W or not U.Parent or not V.adornee.Parent then destroyEntry(U)end
end

if k.PlayerESP then
for U,V in ipairs(aa:GetPlayers())do
if V~=e then
local W=V.Character
local X=W and W:FindFirstChild"HumanoidRootPart"
local Y=W and W:FindFirstChildOfClass"Humanoid"
if X and Y then
local Z=ensureEsp(W,X,"player",g.ESP_COLORS.player,true)
Z.lbl.Text=string.format("%s\n%d HP | %dm",V.DisplayName,math.floor(Y.Health),distTo(T,X))
end
end
end
end

if al and k.FruitESP then
for U,V in ipairs(ah:GetChildren())do
if(V:IsA"BasePart"or V:IsA"Model"or V:IsA"Tool")
and not S.Objects[V]
and not aa:GetPlayerFromCharacter(V)
and not(V:IsA"Model"and V:FindFirstChildOfClass"Humanoid")
and matchesAny(V.Name,j.FruitNamePatterns)then
local W=primaryPart(V)
if W then ensureEsp(V,W,"fruit",g.ESP_COLORS.fruit,true)end
end
end
end

if al and k.ChestESP then
local U=ah:FindFirstChild(j.ChestFolder)
if U then
for V,W in ipairs(U:GetChildren())do
if not S.Objects[W]then
local X=primaryPart(W)
if X then ensureEsp(W,X,"chest",chestColor(W.Name),true)end
end
end
end
end

if al and k.EnemyESP then
local U=ah:FindFirstChild(j.EnemyFolder)
if U then
for V,W in ipairs(U:GetChildren())do
if not S.Objects[W]and W:IsA"Model"then
local X=primaryPart(W)
if X then ensureEsp(W,X,"enemy",g.ESP_COLORS.enemy,false)end
end
end
end
end

for U,V in pairs(S.Objects)do
local W=distTo(T,V.adornee)
local X=W<=l.ESPDistance
V.bb.Enabled=X
if V.hl then V.hl.Enabled=X end
if V.kind=="fruit"or V.kind=="chest"then
V.lbl.Text=string.format("%s\n%dm",V.name,W)
elseif V.kind=="enemy"then
local Y=V.inst:FindFirstChildOfClass"Humanoid"
local Z=Y and(math.floor(Y.Health).." HP | ")or""
V.lbl.Text=string.format("%s\n%s%dm",V.name,Z,W)
end
end
end

task.spawn(function()
local al=0
while g.Running do
local T=k.PlayerESP or k.FruitESP or k.ChestESP or k.EnemyESP
if T or next(S.Objects)~=nil then
local U,V=pcall(updateEsp,al%4==0)
if not U then warn("[VoidHub] ESP error: "..tostring(V))end
end
al=al+(1)
task.wait(0.8)
end
end)





local function travel(al,T,U)
local V=getRoot()
if not V then return false end
local W=al.Position
local X=(V.Position-W).Magnitude
if X<4 or k.InstantTP then
V.CFrame=al
V.AssemblyLinearVelocity=Vector3.zero
return true
end
local Y=math.max(U or l.LevelSpeed,20)
local Z=false
local _=os.clock()
local am=math.clamp(X/Y,0.05,180)+2
while g.Running and T()and os.clock()-_<am do
V=getRoot()
if not V then break end
local an=V.Position
local ao=W-an
local ap=ao.Magnitude
if ap<4 then
V.CFrame=al
V.AssemblyLinearVelocity=Vector3.zero
Z=true
break
end
local aq=math.min(Y*math.min(ab.Heartbeat:Wait(),0.1),ap)
local ar=an+ao.Unit*aq
V.CFrame=CFrame.new(ar)*(al-al.Position)
local as=V.AssemblyLinearVelocity
if as.Magnitude>1 then
V.AssemblyLinearVelocity=Vector3.zero
end
end
return Z
end


function g.faceFlat(al,am,an)
local ao=Vector3.new(am.X,al.Y,am.Z)
if(ao-al).Magnitude<0.5 then
local ap=an and Vector3.new(an.X,0,an.Z)or Vector3.zero
if ap.Magnitude<0.01 then return CFrame.new(al)end
return CFrame.lookAt(al,al+ap)
end
return CFrame.lookAt(al,ao)
end


function g.settle(al,am,an)
local ao=os.clock()
while g.Running and an()and os.clock()-ao<am do
local ap=getRoot()
if not ap then return end
ap.CFrame=CFrame.new(al.Position)*(ap.CFrame-ap.CFrame.Position)
ap.AssemblyLinearVelocity=Vector3.zero
ab.Heartbeat:Wait()
end
end


g.Meter={Speed=0,Last=nil}
track(ab.Heartbeat:Connect(function(al)
local am=getRoot()
local an=g.Meter
if not am or al<=0 then an.Last=nil return end
local ao=am.Position
if an.Last then
local ap=(ao-an.Last).Magnitude/al
if ap<3000 then an.Speed=an.Speed*0.85+ap*0.15 end
end
an.Last=ao
end))

local function findPath(al)
local am=ah
for an in al:gmatch"[^/]+"do
am=am and am:FindFirstChild(an)
end
return am
end

local function findRemote(al)
local am=ai
for an,ao in ipairs(al)do
am=am and am:FindFirstChild(ao)
end
return am
end




local al={
Status="Idle",ChestStatus="Idle",Quest=nil,QuestSeq=0,QuestStamp=0,QuestUID=nil,
Memory=nil,Kills=0,LastKillAt=0,NotifiedDone=false,AcceptFails=0,NextAccept=0,
Target="-",ChestsCollected=0,ChestSkip=setmetatable({},{__mode="k"}),
ChestSeen=setmetatable({},{__mode="k"}),LastAcceptNote="not used yet",
}





local function nearestChest()
local am=ah:FindFirstChild(j.ChestFolder)
local an=getRoot()
if not am or not an then return nil,nil end
local ao,ap,aq
local ar=os.clock()
local as=l.ChestRange or 20000
for T,U in ipairs(am:GetChildren())do
if(al.ChestSkip[U]or 0)<ar then
local V=primaryPart(U)
if V then
local W=(V.Position-an.Position).Magnitude
if W<=as and(not aq or W<aq)then
ao,ap,aq=U,V,W
end
end
end
end
return ao,ap
end


function g.chestWaypoints()
local am,an={},{}
for ao,ap in ipairs(j.MobDatabase or{})do
local aq=ap.MobLocation or ap.QuestGiverLocation
if type(aq)=="string"then
local ar,as,T=aq:match"([^,]+),([^,]+),([^,]+)"
ar,as,T=tonumber(ar),tonumber(as),tonumber(T)
if ar and as and T then
local U=string.format("%d_%d_%d",math.floor(ar/400),math.floor(T/400),math.floor(as/200))
if not am[U]then
am[U]=true
an[#an+1]=Vector3.new(ar,as+40,T)
end
end
end
end
return an
end
g.cwp,g.cwpIdx=nil,1

local function chestStep()
local am,an=nearestChest()
if not am or not an then

if not g.cwp or#g.cwp==0 then
g.cwp=g.chestWaypoints()
g.cwpIdx=1
end
if#g.cwp==0 then
al.ChestStatus="No chests and no map waypoints"
sleep(0.5)
return
end
if g.cwpIdx>#g.cwp then g.cwpIdx=1 end
local ao=g.cwp[g.cwpIdx]
g.cwpIdx=g.cwpIdx+(1)
al.ChestStatus=string.format("Scanning map %d/%d",g.cwpIdx-1,#g.cwp)
travel(CFrame.new(ao),function()return k.ChestFarm end,l.ChestSpeed)
sleep(0.35)
return
end

al.ChestStatus="Going to "..am.Name
if not travel(an.CFrame,function()return k.ChestFarm end,l.ChestSpeed)then return end

local ao=os.clock()
local ap=getRoot()
if ap and type(firetouchinterest)=="function"then
pcall(firetouchinterest,ap,an,0)
pcall(firetouchinterest,ap,an,1)
end

local aq,ar=false,""
while g.Running and k.ChestFarm do
if not am.Parent then aq,ar=true,"removed"break end
if j.ChestEventCounts and(al.ChestSeen[am]or 0)>=ao then
aq,ar=true,"server event"break
end
if os.clock()-ao>l.ChestWait then break end
ap=getRoot()
if not ap then break end
if an.Parent then
ap.CFrame=an.CFrame
if type(firetouchinterest)=="function"then
pcall(firetouchinterest,ap,an,0)
pcall(firetouchinterest,ap,an,1)
end
end
ap.AssemblyLinearVelocity=Vector3.zero
ab.Heartbeat:Wait()
end

if aq then
al.ChestsCollected=al.ChestsCollected+(1)
al.ChestStatus="Collected "..am.Name.." ("..ar..")"
al.ChestSkip[am]=os.clock()+15
else
al.ChestStatus="Skipped "..am.Name.." (no change)"
al.ChestSkip[am]=os.clock()+25
end
end

task.spawn(function()
while g.Running do
if k.ChestFarm then
local am,an=pcall(chestStep)
if not am then
warn("[VoidHub] chest farm error: "..tostring(an))
sleep(1)
end
else
al.ChestStatus="Idle"
end
ab.Heartbeat:Wait()
end
end)

do
local am=findRemote(j.ChestEventPath)
if am and am.ClassName=="RemoteEvent"then
track(am.OnClientEvent:Connect(function(an,ao)
if typeof(an)=="Instance"and ao==j.ChestEventValue then al.ChestSeen[an]=os.clock()end
end))
end
end




local function parseVec(am)
local an,ao,ap=tostring(am):match"^%s*(-?[%d%.]+)%s*,%s*(-?[%d%.]+)%s*,%s*(-?[%d%.]+)%s*$"
if an then return Vector3.new(tonumber(an),tonumber(ao),tonumber(ap))end
return nil
end


local function dbEntryForLevel(am,an)
local ao=an and j.SeaLevelRanges[an]
local ap
for aq,ar in ipairs(j.MobDatabase)do
local as=(not ao)or(ar.Level>=ao[1]and ar.Level<=ao[2])
if as and ar.Level<=am and(not ap or ar.Level>ap.Level)then ap=ar end
end
return ap
end

local function dbIndexFor(am,an)
for ao,ap in ipairs(j.MobDatabase)do
if ap.Quest==am and ap.Name==an then return ap.QuestOrder end
end
return nil
end

local function playerLevel()

for am,an in ipairs{"Data","leaderstats"}do
local ao=e:FindFirstChild(an)
local ap=ao and ao:FindFirstChild"Level"
if ap and ap:IsA"ValueBase"and tonumber(ap.Value)then return tonumber(ap.Value),"Level value"end
end
if l.PlayerLevel>0 then return l.PlayerLevel,"manual"end
return nil,"level not found"
end

local function syncMemoryFromDB()
local am=playerLevel()
if not am then return false end
local an=dbEntryForLevel(am,j.SeaNames[game.PlaceId])
if not an then return false end
local ao=al.Memory
if ao and ao.internal==an.Quest and ao.name==an.Name then return true end
al.Memory={
internal=an.Quest,name=an.Name,tasks={},giverPos=parseVec(an.QuestGiverLocation),
index=an.QuestOrder,mobPos=parseVec(an.MobLocation),fromDB=true,
}
al.AcceptFails=0
return true
end

local function allZero(am)
if type(am)~="table"then return true end
for an,ao in pairs(am)do
if(tonumber(ao)or 0)>0 then return false end
end
return true
end

local function copyTasks(am)
local an={}
if type(am)=="table"then
for ao,ap in pairs(am)do an[ao]=ap end
end
return an
end

local function totalNeed(am)
local an=0
for ao,ap in pairs(am.Info.Task)do
if type(ap)=="number"then an=an+(ap)end
end
return an
end

local function progressComplete(am)
if type(am.Progress)~="table"then return false end
for an,ao in pairs(am.Info.Task)do
if type(ao)=="number"and(tonumber(am.Progress[an])or 0)<ao then return false end
end
return true
end

local function questDone(am)
if not am then return false end
if progressComplete(am)then return true end


local an=totalNeed(am)
if an>0 and(al.Updates or 0)<=1 and al.Kills>=an and os.clock()-al.LastKillAt>3 and al.QuestStamp<al.LastKillAt then
return true
end
return false
end

local function onQuestUpdate(am)
if type(am)~="table"or type(am.Info)~="table"or type(am.Info.Task)~="table"then return end
al.Quest=am
al.QuestStamp=os.clock()
al.QuestSeq=al.QuestSeq+(1)
al.Updates=(al.Updates or 0)+1
al.NotifiedDone=false
if am.UID~=al.QuestUID then
al.QuestUID=am.UID
al.Kills=0
end


local an=type(am.TimeStarted)=="number"and math.abs(os.time()-am.TimeStarted)<=10 and allZero(am.Progress)
if an then
al.Kills=0
al.Updates=1
local ao=al.Memory and al.Memory.internal==am.InternalQuestName and al.Memory.name==am.Info.Name
if ao then
if not al.AcceptingNow then
local ap=getRoot()
if ap then al.Memory.giverPos=ap.Position end
end
else
local ap=getRoot()
al.Memory={
internal=am.InternalQuestName,name=am.Info.Name,tasks=copyTasks(am.Info.Task),
giverPos=ap and ap.Position or nil,index=dbIndexFor(am.InternalQuestName,am.Info.Name),
}
notify("Quest learned",tostring(am.Info.Name).." ("..tostring(am.InternalQuestName)..")","good")
end
end
end

do
local am=findRemote(j.QuestUpdatePath)
if am and am.ClassName=="RemoteEvent"then
track(am.OnClientEvent:Connect(function(an)
if an==nil then

al.Quest=nil
al.QuestUID=nil
al.Kills=0
return
end
safe(onQuestUpdate,an)
end))
else
task.defer(function()notify("Level farm","Remotes.QuestUpdate not found; use the Enemy name box","warn")end)
end
end

local function currentTarget(am)
if not am then return nil end
local an
for ao,ap in pairs(am.Info.Task)do
an=an or ao
local aq=type(am.Progress)=="table"and(tonumber(am.Progress[ao])or 0)or 0
if type(ap)=="number"and aq<ap then return ao end
end
return an
end



















local function findSpawn(am)
local an=findPath(j.SpawnsPath)
local ao=getRoot()
if not an or not ao then return nil end
local ap=am.." ["
local aq,ar
for as,T in ipairs(an:GetChildren())do
if T:IsA"BasePart"and T.Name:sub(1,#ap)==ap then
local U=(T.Position-ao.Position).Magnitude
if not ar or U<ar then aq,ar=T,U end
end
end
return aq
end

local function toolNames()
local am,an={},{}
local function scan(ao)
if not ao then return end
for ap,aq in ipairs(ao:GetChildren())do
if aq:IsA"Tool"and not am[aq.Name]then
am[aq.Name]=true
table.insert(an,aq.Name)
end
end
end
scan(e:FindFirstChildOfClass"Backpack")
scan(getChar())
table.sort(an)
return an
end






g.hl={remote=nil,token=nil,counter=nil,seen=nil,key=0,ok=false,okAt=0,keyAt=0,last=0,
tried=0,watch=nil,hp=0,warned=false,hits=0}
g.HL_TARGET="RE/RegisterHit"
function g.hlXor(am,an)
local ao,ap=0,1
for aq=1,8 do
if(am%2)~=(an%2)then ao=ao+ap end
am,an,ap=math.floor(am/2),math.floor(an/2),ap*2
end
return ao
end
function g.hlEncode(am)
local an={}
for ao=1,#g.HL_TARGET do an[ao]=string.char(g.hlXor(g.HL_TARGET:byte(ao),am))end
return table.concat(an)
end

function g.hlLearn(am,...)
if not g.Running then return end
if typeof(am)~="Instance"or(am.ClassName~="RemoteEvent"and am.ClassName~="UnreliableRemoteEvent")then return end
local an=am.Name
if not an:match"^%d+$"then return end local
ao, ap, aq, ar, as, T=...
if type(ao)~="string"or#ao~=#g.HL_TARGET or type(ap)~="number"or typeof(aq)~="Instance"then return end

if T~=nil and(type(T)~="string"or type(ar)~="table")then return end
local U=g.hlXor(ao:byte(1),g.HL_TARGET:byte(1))
if g.hlEncode(U)~=ao then return end
local V=g.hl
if V.counter and V.counter~=ap and V.lastLearn then
V.counterNote=string.format("counter %+d in %.1fs",ap-V.counter,os.clock()-V.lastLearn)
end
local W=V.remote~=am or(T~=nil and V.token~=T)
V.remote,V.counter,V.seen=am,ap,U
if T~=nil then V.token=T end
V.key,V.ok,V.okAt,V.keyAt=U,true,os.clock(),os.clock()
V.lastLearn=os.clock()
V.boxSince,V.boxTried=os.clock(),0
if W then
V.tried=0
V.learnedNote="learned "..(am.Parent and am.Parent.Name or"nil").."."..an
task.defer(function()
pcall(function()
if g.hlRow then g.hlRow(g.hlStatus())end
notify("Hit relay","Learned the game's hit call ("..V.learnedNote..")","good")
end)
end)
end
end
function g.hlInstall()
if g.hlInstalled then return end
local am=f
am.__VOIDHUB_HL=g.hlLearn
local an={}

if am.__VOIDHUB_HL_HOOKED then
an[#an+1]="namecall hook on"
elseif type(hookmetamethod)=="function"and type(getnamecallmethod)=="function"then
local ao
local ap=pcall(function()
ao=hookmetamethod(game,"__namecall",newcclosure(function(ap,...)
local aq=getnamecallmethod()
if aq=="FireServer"then
local ar=am.__VOIDHUB_HL
if ar and not(type(checkcaller)=="function"and checkcaller())then pcall(ar,ap,...)end
if type(setnamecallmethod)=="function"then setnamecallmethod(aq)end
end
return ao(ap,...)
end))
end)
if ap and ao then am.__VOIDHUB_HL_HOOKED=true an[#an+1]="namecall hook on"else an[#an+1]="namecall hook failed"end
else
an[#an+1]="namecall hook unavailable"
end

if am.__VOIDHUB_HL_HOOKED2 then
an[#an+1]="function hook on"
elseif type(hookfunction)=="function"then
local ao=0
for ap,aq in ipairs{"RemoteEvent","UnreliableRemoteEvent"}do
local ar=pcall(function()
local ar=Instance.new(aq)
local as=ar.FireServer
ar:Destroy()
local T
local function wrapper(U,...)
local V=am.__VOIDHUB_HL
if V and typeof(U)=="Instance"and not(type(checkcaller)=="function"and checkcaller())then pcall(V,U,...)end
return T(U,...)
end
local U=wrapper
if type(newcclosure)=="function"then U=newcclosure(wrapper)end
T=hookfunction(as,U)
end)
if ar then ao=ao+1 end
end
if ao>0 then am.__VOIDHUB_HL_HOOKED2=true an[#an+1]="function hook on"else an[#an+1]="function hook failed"end
else
an[#an+1]="function hook unavailable"
end
g.hlInstalled=am.__VOIDHUB_HL_HOOKED or am.__VOIDHUB_HL_HOOKED2 or false
g.hlHookNote=(g.hlInstalled and""or"NO HOOK: ")..table.concat(an,", ")
end


function g.remoteAlive(am)
if typeof(am)~="Instance"then return false end
if am.Parent~=nil then return true end
local an=g.aliveCache
local ao=os.clock()
if an and an.r==am and ao-an.t<1 then return an.v end
local ap=(pcall(function()am.Parent=nil end))
g.aliveCache={r=am,t=ao,v=ap}
return ap
end


function g.hlWhy()
local am=g.hl
if g.relayTrusted()then return"hits land"end
if not g.hlInstalled then return"STALLED: no hook installed"end
if not am.remote then return"LEARNING: one swing every few seconds until the game fires its own hit (or hit once by hand)"end
if not g.remoteAlive(am.remote)then return"STALLED: the game removed its hit remote, relearning"end
if am.farDist and am.farDist>14 then return string.format("STALLED: %d studs from the target (too far for the server to accept hits)",math.floor(am.farDist))end
if not am.token then return"LEARNING: need one ENEMY hit from the game (swinging at the enemy now, or hit once by hand)"end
return"not confirmed: probing key / counter, swinging as backup"
end
function g.hlStatus()
local am=g.hl
if not am.remote then return(g.hlHookNote or"hook not installed").."; waiting to learn the game's hit call (hit once by hand or let it click)"end
return string.format("%s remote %s, token %s, key %s%s%s (%s)",am.learnedNote or"learned",am.remote.Name,am.token or"not seen yet (punch an enemy once for enemy hits)",tostring(am.key),am.counterNote and(", "..am.counterNote)or"",g.lastErr and(", last error: "..g.lastErr)or"",g.hlWhy())
end


function g.hlBootstrap(am)
local an=os.clock()
if an-(g.hlBootAt or 0)<(g.hl.remote and 2.5 or 0.8)then return end
g.hlBootAt=an
g.hlBootNote="learning the hit call: one swing every few seconds until the game fires its own hit"
pcall(function()
local ao=getChar()
local ap=ao and ao:FindFirstChildOfClass"Tool"
if ap then ap:Activate()end
end)
if am and g.nativeClick then pcall(g.nativeClick,am,"aim")end
end




g.rate=g.rate or{cur=nil,tokens=0,at=os.clock()}
function g.hlTake(am)
local an=g.rate
local ao=os.clock()
local ap=l.RelayRate
an.cur=math.min(ap,(an.cur or ap)+(ao-an.at)*8)
an.tokens=math.min(an.cur*0.15,an.tokens+(ao-an.at)*an.cur)
an.at=ao
local aq=math.min(am,math.floor(an.tokens))
an.tokens=an.tokens-aq
return aq
end
if not g.rateHooked then
g.rateHooked=true
pcall(function()
game:GetService"LogService".MessageOut:Connect(function(am)
if type(am)=="string"and am:find("queue exhausted",1,true)then
local an=g.rate
an.cur=math.max(15,(an.cur or l.RelayRate)*0.5)
an.tokens=0
g.queueHits=(g.queueHits or 0)+1
end
end)
end)
end
function g.hlForge(am)
local an=g.hl
if not an.remote or not g.remoteAlive(an.remote)then
if not an.warned then
an.warned=true
notify("Hit relay","Learning the game's hit call: one swing every few seconds, or hit once by hand","warn")
end
g.hlBootstrap(am)
return false
end
local ao=os.clock()

an.lastBy=an.lastBy or setmetatable({},{__mode="k"})
if ao-(an.lastBy[am]or 0)<l.RelayDelay then return true end
an.lastBy[am]=ao
local ap=am.Parent
local aq=ap and ap:FindFirstChildOfClass"Humanoid"
local ar=getRoot()
if ar then an.farDist=(ar.Position-am.Position).Magnitude end
if not aq then return g.hlForgeParts({am},1)end
if not an.token then
if not an.tokenWarned then
an.tokenWarned=true
notify("Hit relay","Learning the enemy hit token: one swing at the enemy every few seconds, or hit once by hand","warn")
end
g.hlBootstrap(am)
return false
end
if aq then
if an.watch==aq then
if aq.Health<an.hp-0.01 then
an.ok,an.okAt,an.dmgAt=true,ao,ao
an.seen=an.key
end
an.hp=aq.Health
else

an.watch,an.hp,an.tgtSince,an.dmgAt=aq,aq.Health,ao,nil
end
end

if an.ok and aq and aq.Health>0 and ao-math.max(an.tgtSince or ao,an.dmgAt or 0,an.lastLearn or 0)>1.5 then an.ok,an.keyAt=false,ao end

if g.relayStalled(ao)then g.hlBootstrap(am)end
if not an.ok and ao-an.keyAt>0.3 then

local as=an.seen or 0
an.tried=an.tried+1
local T=math.floor((an.tried+1)/2)
local U=(an.tried%2==1)and(as+T)or(as-T)
an.key,an.keyAt=U%16,ao
end
an.partCache=an.partCache or setmetatable({},{__mode="k"})
local as=ap and an.partCache[ap]
if not as or ao-as.at>1 then
local T={}
if ap then
for U,V in ipairs(ap:GetChildren())do
if V:IsA"BasePart"then T[#T+1]=V end
end
end
if#T==0 then T[1]=am end
as={at=ao,list=T}
if ap then an.partCache[ap]=as end
end
local T=as.list
local U=an.strKey==an.key and an.str or g.hlEncode(an.key)
an.str,an.strKey=U,an.key
an.empty=an.empty or{}
local V,W,X=an.remote,an.counter,an.token
local Y=l.CounterStep
local Z=g.hlTake(l.RelayHits)
for _=1,Z do
pcall(V.FireServer,V,U,W,T[math.random(1,#T)],an.empty,nil,X)
if Y>0 then W=W+Y end
end
if Y>0 then an.counter=W end
an.hits=an.hits+Z
return true
end

function g.hlSend(am,an)
local ao=g.hl
if not(ao.ok and ao.remote and ao.token and ao.str and g.remoteAlive(ao.remote))then return end
local ap=os.clock()
local aq=g.multiCache
if not aq or ap-aq.at>0.4 then
aq={at=ap,list={}}
local ar=workspace:FindFirstChild"Enemies"
if ar then
for as,T in ipairs(ar:GetChildren())do
local U=T:FindFirstChild"HumanoidRootPart"
local V=T:FindFirstChildOfClass"Humanoid"
if U and V and V.Health>0 then aq.list[#aq.list+1]={hrp=U,hum=V}end
end
end
g.multiCache=aq
end
local ar=0
local as=math.max(1,math.floor(l.RelayHits/2))
as=math.min(as,g.hlTake(as*l.MultiExtra)/math.max(1,l.MultiExtra))
as=math.floor(as)
for T,U in ipairs(aq.list)do
if ar>=l.MultiExtra then break end
if U.hrp~=am and U.hrp.Parent and U.hum.Health>0 and(U.hrp.Position-an).Magnitude<=l.MultiRange then
for V=1,as do
pcall(ao.remote.FireServer,ao.remote,ao.str,ao.counter,U.hrp,ao.empty or{},nil,ao.token)
end
ar=ar+1
end
end
end

function g.hlForgeParts(am,an)
local ao=g.hl
if not ao.remote or not g.remoteAlive(ao.remote)then g.hlBootstrap(am[1])return false end
local ap=os.clock()

local aq=am[1]
if k.SeaFarm then

elseif ao.boxPart~=aq then
if ao.boxPart and not ao.boxPart.Parent then ao.boxWonAt=ap end
ao.boxPart,ao.boxSince=aq,ap
elseif aq and aq.Parent and ap-ao.boxSince>1.2 and ap-(ao.boxWonAt or-99)>2.5 and ap-(ao.lastLearn or 0)>2 then
local ar=ao.seen or 0
ao.boxTried=(ao.boxTried or 0)+1
local as=math.floor((ao.boxTried+1)/2)
ao.key=((ao.boxTried%2==1)and(ar+as)or(ar-as))%16
ao.boxSince=ap
end

if not k.SeaFarm and ap-ao.boxSince>2.5 and ap-(ao.boxWonAt or-99)>2.5 and ap-(ao.lastLearn or 0)>2.5 then g.hlBootstrap(aq)end
local ar=g.hlEncode(ao.key)
local as,T=ao.remote,l.CounterStep

local U=g.hlTake(math.max(#am,l.RelayHits))
for V=1,U do
pcall(as.FireServer,as,ar,ao.counter,am[(V-1)%#am+1])
if T>0 then ao.counter=ao.counter+T end
ao.hits=ao.hits+1
end
return true
end


function g.relayTrusted()
local am=g.hl
if not(k.ForgeHit and am.remote and g.remoteAlive(am.remote))then return false end
local an=os.clock()
if(am.ok and am.okAt and an-am.okAt<4)or(am.boxWonAt and an-am.boxWonAt<8)then
am.trustedAt=an
return true
end
return false
end


function g.handsAllowed()
if k.SeaFarm or g.relayTrusted()then return false end
local am=g.hl
if am.trustedAt and os.clock()-am.trustedAt<2 then return false end

return k.HandsFallback==true
end


function g.relayStalled(am)
local an=g.hl
if not an.watch then return false end
local ao=math.max(an.tgtSince or am,an.dmgAt or 0,an.lastLearn or 0)
return am-ao>2.5
end
g.hlInstall()


function g.ensureBFNet()
if g.netAtk and g.netHit then return true end
local am=pcall(function()
local am=require(ai:WaitForChild"Modules":WaitForChild"Net")
g.netAtk=am:RemoteEvent"RegisterAttack"
g.netHit=am:RemoteEvent"RegisterHit"
end)
if not am or not g.netAtk then
local an=findRemote(j.NetPath)
if an then
g.netAtk=an:FindFirstChild"RE/RegisterAttack"or g.netAtk
g.netHit=an:FindFirstChild"RE/RegisterHit"or g.netHit
end
end
return g.netAtk~=nil and g.netHit~=nil
end


function g.buildHitTargets(am,an)
local ao={}
if am and am.Parent then
local ap=am.Parent
if ap:IsA"Model"then
ao[#ao+1]={ap,am}
else
ao[#ao+1]={am,am}
end
end
if an then
for ap,aq in ipairs(an)do
if aq and aq.Parent then
local ar=aq:FindFirstChild"HumanoidRootPart"or aq:FindFirstChildWhichIsA"BasePart"
if ar then ao[#ao+1]={aq,ar}end
end
end
end
return ao
end



local function netAttack(am)
if not am or not am.Parent then return end
if not g.ensureBFNet()then return end
local an=am.Parent
local ao=am
if an and an:IsA"Model"then
ao=an:FindFirstChild"RightHand"
or an:FindFirstChild"LeftLowerArm"
or an:FindFirstChild"Head"
or am
end
local ap=g.buildHitTargets(ao)

if k.MultiHit and an and an:IsA"Model"then
local aq=ah:FindFirstChild"Enemies"
local ar=getRoot()
if aq and ar then
for as,T in ipairs(aq:GetChildren())do
if T~=an and T.Name==an.Name then
local U=T:FindFirstChild"HumanoidRootPart"
local V=T:FindFirstChildOfClass"Humanoid"
if U and V and V.Health>0 and(U.Position-ar.Position).Magnitude<=65 then
ap[#ap+1]={T,U}
end
end
end
end
end
local aq=math.clamp(tonumber(l.RelayHits)or 3,1,8)
pcall(function()
g.netAtk:FireServer(0)
for ar=1,aq do
g.netHit:FireServer(ao,ap)
end
end)

if k.ForgeHit and g.hl and g.hl.remote then
pcall(function()g.hlForge(am)end)
end
end
g.netAttack=netAttack


j.CombatStyleNames={"Combat","Black Leg","Electro","Fishman Karate","Dragon Claw","Superhuman","Death Step","Sharkman Karate","Electric Claw","Dragon Talon","Godhuman","Sanguine Art"}


function g.combatStyleName()
if l.CombatStyle~=""then return l.CombatStyle end
local function scan(am)
if not am then return nil end
for an,ao in ipairs(am:GetChildren())do
if ao:IsA"Tool"then
for ap,aq in ipairs(j.CombatStyleNames)do
if ao.Name:lower()==aq:lower()then return ao.Name end
end
end
end
end
return scan(getChar())or scan(e:FindFirstChildOfClass"Backpack")
end


function g.activeWeapon()
if(k.DungeonFarm and k.DungeonCombat)or(k.RaidFarm and k.RaidCombat)or k.SeaFarm then
local am=g.combatStyleName()
if am then return am end
end
return l.Weapon
end




function g.clickPoint(am)
local an={Vector2.new(am.X/2,am.Y/2),Vector2.new(am.X*0.88,am.Y*0.5),Vector2.new(am.X*0.12,am.Y*0.5),Vector2.new(am.X*0.5,am.Y*0.1),Vector2.new(am.X*0.5,am.Y*0.92),Vector2.new(am.X*0.9,am.Y*0.9)}
local function inside(ao,ap)
if not ao or not ao.Parent or not ao.Visible then return false end
local aq,ar=ao.AbsolutePosition,ao.AbsoluteSize
return ap.X>=aq.X-6 and ap.X<=aq.X+ar.X+6 and ap.Y>=aq.Y-6 and ap.Y<=aq.Y+ar.Y+6
end
for ao,ap in ipairs(an)do
local aq=false
pcall(function()
if inside(z,ap)or inside(ak,ap)then aq=true end
for ar,as in ipairs(u:GetChildren())do
if as:IsA"GuiObject"and as~=z and as~=ak and inside(as,ap)then aq=true break end
end
end)
if not aq then return ap.X,ap.Y end
end
return nil,nil
end

function g.nativeClick(am,an)
local ao=os.clock()
if ao-(g.lastNativeClick or 0)<math.max(l.ClickDelay,0.03)then return end
g.lastNativeClick=ao
local ap=ah.CurrentCamera
if not ap then return end

if not an then pcall(function()
local aq=getRoot()

if aq and am and(aq.Position-am.Position).Magnitude>l.NativeDistance+9 then
local ar=Vector3.new(aq.Position.X-am.Position.X,0,aq.Position.Z-am.Position.Z)
local as=ar.Magnitude>0.1 and ar.Unit or Vector3.new(0,0,1)
local T=am.Position+as*l.NativeDistance+Vector3.new(0,1,0)
aq.CFrame=CFrame.lookAt(T,Vector3.new(am.Position.X,T.Y,am.Position.Z))
aq.AssemblyLinearVelocity=Vector3.zero
end
end)end
if an~=true then pcall(function()
if am then
local aq=am.Position-ap.CFrame.Position

if aq.Magnitude>0.1 and ap.CFrame.LookVector:Dot(aq.Unit)<0.9 then ap.CFrame=CFrame.lookAt(ap.CFrame.Position,am.Position)end
end
end)end
local aq=ap.ViewportSize
local ar,as=g.clickPoint(aq)
if not ar then return end
local T=pcall(function()
local T=g.vim
if not T then T=game:GetService"VirtualInputManager"g.vim=T end
T:SendMouseButtonEvent(ar,as,0,true,game,0)
T:SendMouseButtonEvent(ar,as,0,false,game,0)
end)
if not T and type(mouse1click)=="function"then pcall(mouse1click)end
end




function g.gameEquip(am,an)
if not(am and an)then return end
if not k.GameEquip then pcall(am.EquipTool,am,an)return end
local ao=getChar()
pcall(function()
local ap=ao and ao:FindFirstChildOfClass"Tool"
if ap and ap~=an then am:UnequipTools()end
local aq=e:FindFirstChildOfClass"Backpack"
local ar,as=0
for T,U in ipairs(aq and aq:GetChildren()or{})do
if U:IsA"Tool"then
ar=ar+1
if U==an then as=ar break end
end
end
local T={"One","Two","Three","Four","Five","Six","Seven","Eight","Nine"}
local U=as and T[as]and Enum.KeyCode[T[as] ]
if U then
local V=g.vim
if not V then V=game:GetService"VirtualInputManager"g.vim=V end
V:SendKeyEvent(true,U,false,game)
V:SendKeyEvent(false,U,false,game)
g.equipNote="pressed hotbar "..tostring(as).." for "..an.Name
end
end)
task.delay(0.7,function()
local ap=getChar()
if ap and an.Parent~=ap and an.Parent then
pcall(am.EquipTool,am,an)
g.equipNote="hotbar key did not equip "..an.Name..", used EquipTool"
end
end)
end

local function attack(am)
local an=getChar()
if not an then return end

local ao=an:FindFirstChildOfClass"Tool"
local ap=os.clock()
local aq=ap-(g.equipAt or 0)>0.4 or not ao
if aq then g.equipAt=ap end
local ar=aq and g.activeWeapon()or(ao and ao.Name)or""
if ar~=""and(not ao or ao.Name~=ar)and ap-(g.equipTry or 0)>1.5 then
g.equipTry=ap
ao=nil
local as=getHum()
local T=e:FindFirstChildOfClass"Backpack"
if T and as then
local U=(ar~=""and T:FindFirstChild(ar))or T:FindFirstChildOfClass"Tool"
if U and U:IsA"Tool"then
g.gameEquip(as,U)
ao=U
end
end
elseif not ao and ap-(g.equipTry or 0)>1.5 then
g.equipTry=ap
local as=getHum()
local T=e:FindFirstChildOfClass"Backpack"
local U=T and T:FindFirstChildOfClass"Tool"
if U and as then
g.gameEquip(as,U)
ao=U
end
end


if k.NativeClick and am then
pcall(g.nativeClick,am)
elseif k.NetAttack and am then
local as,T=pcall(netAttack,am)
if not as then g.lastErr="attack: "..tostring(T)end
if k.MultiHit then pcall(g.hlSend,am,am.Position)end

if k.ForgeHit and g.handsAllowed()then pcall(g.nativeClick,am)end
end

if ao and g.handsAllowed()then
pcall(ao.Activate,ao)
end
end


local function callAccept(am,an)
if j.QuestAccept then
return j.QuestAccept(am,an)
end
local ao=findRemote(j.QuestRemotePath)
if not ao then error("quest remote not found: "..table.concat(j.QuestRemotePath,"."))end
if ao.ClassName=="RemoteFunction"then
return ao:InvokeServer("StartQuest",am.internal,an)
end
ao:FireServer("StartQuest",am.internal,an)
end

local function acceptQuest()
local am=al.Memory
if not am then return false end
if am.giverPos then
if not travel(CFrame.new(am.giverPos),function()return k.LevelFarm end,l.LevelSpeed)then return false end
end
local an=am.index and{am.index}or j.QuestAcceptIndices
for ao,ap in ipairs(an)do
if not(g.Running and k.LevelFarm)then return false end
local aq=al.QuestSeq
al.AcceptingNow=true
task.spawn(function()
local ar,as=pcall(callAccept,am,ap)
if not ar then al.LastAcceptNote="call error: "..tostring(as):sub(1,80)end
end)
local ar=os.clock()
while g.Running and k.LevelFarm and os.clock()-ar<l.QuestTimeout and al.QuestSeq==aq do
ab.Heartbeat:Wait()
end
al.AcceptingNow=false
if al.QuestSeq~=aq then
local as=al.Quest
if as and as.InternalQuestName==am.internal and as.Info.Name==am.name then
am.index=ap
al.Kills=0
al.LastAcceptNote="accepted with index "..tostring(ap)
return true
end
al.LastAcceptNote="server answered with a different quest at index "..tostring(ap)
else
al.LastAcceptNote="no QuestUpdate within "..tostring(l.QuestTimeout).."s at index "..tostring(ap)
end
end
return false
end



function g.abandonQuest(am)
if j.QuestAbandon then
pcall(j.QuestAbandon)
else
local an=findRemote(j.QuestRemotePath)
if not an then return false end
task.spawn(function()
if an.ClassName=="RemoteFunction"then pcall(an.InvokeServer,an,"AbandonQuest")
else pcall(an.FireServer,an,"AbandonQuest")end
end)
end
if am then
sleep(0.6)
return true
end
local an=os.clock()
while g.Running and k.LevelFarm and os.clock()-an<l.QuestTimeout do
if al.Quest==nil then return true end
ab.Heartbeat:Wait()
end
return al.Quest==nil
end

local function levelStep()
local am=l.EnemyName~=""
local an=al.Quest
local ao=(not am)and an~=nil and questDone(an)
if l.FarmMethod=="Mob database"and not am and(an==nil or ao)then syncMemoryFromDB()end

if not am and(an==nil or ao)and not al.NoQuest then
if not k.AutoQuest then
al.Status=an and"Quest complete. Accept it again (Auto quest is off)"or"No quest. Accept one or type an enemy name"
sleep(0.4)
return
end
if not al.Memory then
local ap=playerLevel()
if not ap then
al.Status="Level not readable: set your level in this tab, or accept a quest by hand once"
elseif not dbEntryForLevel(ap,j.SeaNames[game.PlaceId])then
al.Status="No database row for level "..tostring(ap).." in this sea; accept a quest by hand once"
else
al.Status="Accept your quest once by hand; Void Hub learns it"
end
sleep(0.4)
return
end
if os.clock()<al.NextAccept then
al.Status="Retrying quest soon"
sleep(0.3)
return
end
al.Status="Taking quest: "..tostring(al.Memory.name)
if acceptQuest()then
al.AcceptFails=0
al.AbandonTries=0
elseif k.CancelWrongQuest and al.Quest==nil and(al.AbandonTries or 0)<2 and g.Running and k.LevelFarm then


al.AbandonTries=(al.AbandonTries or 0)+1
al.Status="Quest refused: cancelling the quest you already hold, then retrying"
g.abandonQuest(true)
al.AcceptFails=0
al.NextAccept=0
else
al.AcceptFails=al.AcceptFails+(1)
al.NextAccept=os.clock()+3
if al.AcceptFails>=2 then
al.NoQuest=true
notify("Quest not accepted","The server never confirmed the quest, so Level Farm keeps killing the database enemies without a quest. Capture the real accept call and set Config.QuestAccept.","bad")
end
end
return
end

local ap=am and l.EnemyName or((an and not ao)and currentTarget(an))or(al.NoQuest and al.Memory and(al.Memory.fromDB and al.Memory.name or next(al.Memory.tasks or{})or al.Memory.name))or nil
if not ap then
al.Status="No target"
sleep(0.4)
return
end
al.Target=ap

local aq=getRoot()
local ar
if aq then
local as={}
local T=(g.enemyCandidates and g.enemyCandidates(ap))or{}

local U=al.Memory and al.Memory.fromDB and al.Memory.name==ap and al.Memory.mobPos
if U then
local V={}
for W,X in ipairs(T)do
if math.sqrt((X.pos.X-U.X)^2+(X.pos.Z-U.Z)^2)<=400 then V[#V+1]=X end
end
T=V
end
for V,W in ipairs(T)do
if W.model.Name==ap then table.insert(as,W)end
end
if g.pickNearest then
ar=g.pickNearest(as,aq.Position,1000000000)or g.pickNearest(T,aq.Position,1000000000)
end
end
local as=ar and ar.model
if not as then
local T=findSpawn(ap)
local U=al.Memory and al.Memory.mobPos
if U and aq and al.Memory.name==ap and math.sqrt((aq.Position.X-U.X)^2+(aq.Position.Z-U.Z)^2)<60 then

al.Status="Waiting for "..ap.." to respawn"
sleep(0.1)
return
end
if not T and al.Memory and al.Memory.mobPos and al.Memory.name==ap then
al.Status="Flying to mob area (database)"
travel(CFrame.new(al.Memory.mobPos+Vector3.new(0,l.HoverHeight+4,0)),function()return k.LevelFarm end,l.LevelSpeed)
sleep(0.4)
return
end
if not T then
al.Status="No '"..ap.."' enemy or spawn found"
sleep(0.5)
return
end
al.Status="Flying to "..T.Name
travel(T.CFrame*CFrame.new(0,l.HoverHeight+4,0),function()return k.LevelFarm end,l.LevelSpeed)
sleep(0.4)
return
end

al.Status="Farming "..ap local
T=os.clock()
local U
while g.Running and k.LevelFarm do
local V=as:FindFirstChildOfClass"Humanoid"
local W=as:FindFirstChild"HumanoidRootPart"
local X=getRoot()
U=V or U
if not(as.Parent and V and W and V.Health>0 and X)then break end

local Y=W.Position+Vector3.new(0,l.HoverHeight,0)
local Z=g.faceFlat(Y,W.Position,W.CFrame.LookVector)
local _=(X.Position-Z.Position).Magnitude

if _>150 then
travel(Z,function()return k.LevelFarm end,l.LevelSpeed)
else
X.CFrame=Z
X.AssemblyLinearVelocity=Vector3.zero

attack(W)
end

if os.clock()-T>6 and g.hitsSince and g.hitsSince(T)==0 then
al.Status="Farming "..ap.." (no hit confirmations from Remotes.Combo)"
end

ab.Heartbeat:Wait()
if os.clock()-T>60 then break end
end
if U and U.Health<=0 then
al.Kills=al.Kills+(1)
al.LastKillAt=os.clock()
end
end

task.spawn(function()
while g.Running do
if k.LevelFarm then
local am,an=pcall(levelStep)
if not am then
g.lastErr="level farm: "..tostring(an)
sleep(0.03)
end
else
al.Status="Idle"
end
ab.Heartbeat:Wait()
end
end)




local function pivotPos(am)
local an,ao=pcall(function()
if am:IsA"Model"then return am:GetPivot().Position end
if am:IsA"BasePart"then return am.Position end
end)
return an and ao or nil
end

local function teleportTo(am,an)
if k.Teleporting then
notify("Teleport","Already travelling. Press Cancel first.","warn")
return
end
task.spawn(function()
k.Teleporting=true
local ao=travel(am,function()return k.Teleporting end,l.TeleportSpeed)
if ao then g.settle(am,0.6,function()return k.Teleporting end)end
k.Teleporting=false
notify(ao and"Arrived"or"Teleport cancelled",an,ao and"good"or"warn")
end)
end

local function npcNames()
local am=ah:FindFirstChild(j.NpcFolder)
local an={}
if am then
for ao,ap in ipairs(am:GetChildren())do table.insert(an,ap.Name)end
end
table.sort(an)
return an
end

local function spawnEnemyNames()
local am=findPath(j.SpawnsPath)
local an,ao={},{}
if am then
for ap,aq in ipairs(am:GetChildren())do
local ar=aq.Name:match"^(.-) %["
if ar and not an[ar]then
an[ar]=true
table.insert(ao,ar)
end
end
end
table.sort(ao)
return ao
end

local function teleportToPlayer(am)
am=(am or""):lower()
if am==""then notify("Teleport","Type part of a player name first","warn")return end
for an,ao in ipairs(aa:GetPlayers())do
if ao~=e and(ao.Name:lower():find(am,1,true)or ao.DisplayName:lower():find(am,1,true))then
local ap=ao.Character and ao.Character:FindFirstChild"HumanoidRootPart"
if ap then
teleportTo(ap.CFrame*CFrame.new(0,0,4),ao.Name)
return
end
end
end
notify("Teleport","No matching player with a character","warn")
end

local function serverHop()
local am=("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100"):format(game.PlaceId)
local an=httpGet(am)
if not an then notify("Server hop","HTTP request failed (unsupported or blocked)","bad")return end
local ao,ap=pcall(ae.JSONDecode,ae,an)
if not ao or type(ap)~="table"or type(ap.data)~="table"then
notify("Server hop","Unexpected response (rate limited?)","bad")
return
end
local aq={}
for ar,as in ipairs(ap.data)do
if as.id~=game.JobId and as.playing and as.maxPlayers and as.playing<as.maxPlayers-1 then
table.insert(aq,as.id)
end
end
if#aq==0 then notify("Server hop","No suitable server found","warn")return end
c:TeleportToPlaceInstance(game.PlaceId,aq[math.random(#aq)],e)
end

local function rejoin()
if#aa:GetPlayers()<=1 then
e:Kick"\nRejoining..."
task.wait()
c:Teleport(game.PlaceId,e)
else
c:TeleportToPlaceInstance(game.PlaceId,game.JobId,e)
end
end

local function copyText(am,an)
if type(setclipboard)=="function"and pcall(setclipboard,am)then
notify("Copied",an,"good")
else
print(am)
notify("No clipboard support","Printed to the console instead","warn")
end
end





local am={"LevelFarm","NearestFarm","ChestFarm","FruitSniper","RaidFarm","DungeonFarm","PvpFarm","MatFarm","CandyFarm","KatFarm","SeaFarm"}


local function exclusive(an)
return function(ao)
if not ao then return end
for ap,aq in ipairs(am)do
if aq~=an and k[aq]and t[aq]then t[aq].Set(false)end
end
end
end


local function pickNearest(an,ao,ap)
local aq,ar
for as,T in ipairs(an)do
local U=(T.pos-ao).Magnitude
if U<=ap and(not ar or U<ar)then aq,ar=T,U end
end
return aq,ar
end


local function fruitId(an)
local ao=j.FruitIds[an]
if ao then return ao end
local ap=trim((an:gsub(" Fruit$","")))
return ap.."-"..ap
end


local function isBossName(an,ao)
if(tonumber(ao)or 0)>=j.BossMinHealth then return true end
local ap=an:lower()
for aq,ar in ipairs(j.BossKeywords)do
if ap:find(ar:lower(),1,true)then return true end
end
return false
end

local function enemyCandidates(an)
local ao=ah:FindFirstChild(j.EnemyFolder)
local ap={}
if not ao then return ap end
local aq=(an and an~="")and an:lower()or nil
for ar,as in ipairs(ao:GetChildren())do
if as:IsA"Model"and(not aq or as.Name:lower():find(aq,1,true))then
local T=as:FindFirstChildOfClass"Humanoid"
local U=as:FindFirstChild"HumanoidRootPart"
if T and U and T.Health>0 then
table.insert(ap,{model=as,pos=U.Position})
end
end
end
return ap
end




local an={Hits=0,Total=0,Last=0,LastAt=0,Window={},TestResult="not run"}

do
local ao=findRemote{"Remotes","Combo"}
if ao and ao.ClassName=="RemoteEvent"then
track(ao.OnClientEvent:Connect(function(ap)
if type(ap)~="number"then return end
an.Hits=an.Hits+(1)
an.Total=an.Total+(ap)
an.Last=ap
an.LastAt=os.clock()
local aq=an.Window
aq[#aq+1]={os.clock(),ap}
if#aq>200 then table.remove(aq,1)end
end))
end
end

local function hitsSince(ao)
local ap=0
for aq,ar in ipairs(an.Window)do
if ar[1]>=ao then ap=ap+(1)end
end
return ap
end

function an.dps()
local ao,ap,aq=os.clock(),0
for ar,as in ipairs(an.Window)do
if ao-as[1]<=5 then
ap=ap+(as[2])
aq=aq or as[1]
end
end
if not aq then return 0 end
return ap/math.max(ao-aq,1)
end


function an.test()
local ao=getRoot()
if not ao then an.TestResult="no character"return end
local ap=pickNearest(enemyCandidates"",ao.Position,300)
if not ap then an.TestResult="no enemy within 300 studs; stand next to one"return end
local aq=ap.model:FindFirstChild"HumanoidRootPart"
local ar=os.clock()
for as=1,6 do
netAttack(aq)
sleep(0.15)
end
sleep(0.5)
local as=hitsSince(ar)
if as>0 then
an.TestResult=string.format("OK: %d confirmations from 6 shots (last %.1f)",as,an.Last)
else
an.TestResult="no Combo reply: HitArgs wrong, not equipped, or out of range"
end
end

g.Fish,g.FishPress=(function()





j.FishRemotePath={"Modules","Net","RE/FishingRemote"}
j.RodPatterns={"rod"}

local ao={
Status="Idle",Caught=0,Biggest=0,Last="-",Log={},BobberOut=false,
LastBiteAt=0,LastActionAt=0,BiteHandled=true,
}

local function fishLog(ap)
table.insert(ao.Log,1,ap)
while#ao.Log>12 do table.remove(ao.Log)end
end

do
local ap=findRemote(j.FishRemotePath)
if ap and ap.ClassName=="RemoteEvent"then
track(ap.OnClientEvent:Connect(function(aq,ar,as,T)
if aq~=e then return end
if ar=="SpawnFishOnBob"and type(as)=="table"then
local U=tonumber(as.Weight)or 0
ao.Caught=ao.Caught+(1)
ao.Biggest=math.max(ao.Biggest,U)
ao.LastBiteAt=os.clock()
ao.BiteHandled=false
ao.Last=string.format("%s [%s] %.2f kg",tostring(as.Name),tostring(as.RarityName),U)
fishLog(ao.Last)
elseif ar=="ReplicateBobber"then
ao.BobberOut=(T~="Destroy")
end
end))
end
end

local function findRod()
local function scan(ap)
if not ap then return nil end
for aq,ar in ipairs(ap:GetChildren())do
if ar:IsA"Tool"and matchesAny(ar.Name,j.RodPatterns)then return ar end
end
end
local ap=getChar()
return scan(ap),scan(e:FindFirstChildOfClass"Backpack")
end

local function fishPress()
local ap,aq=findRod()
local ar=ap
if not ar and aq then
local as=getHum()
if as then as:EquipTool(aq)end
ao.LastActionAt=os.clock()
return"equipping "..aq.Name
end
if not ar then return"no rod found (name must contain 'rod')"end
pcall(ar.Activate,ar)
pcall(function()ag:ClickButton1(Vector2.new(0,0))end)
ao.LastActionAt=os.clock()
return"pressed "..ar.Name
end

task.spawn(function()
while g.Running do
if k.AutoFish then
local ap=os.clock()
if not ao.BiteHandled and ap-ao.LastBiteAt>=l.FishReelDelay then
ao.BiteHandled=true
ao.Status="Reeling: "..fishPress()
elseif not ao.BobberOut and ap-ao.LastActionAt>=l.FishCastDelay then
ao.Status="Casting: "..fishPress()
elseif ao.BobberOut and ap-ao.LastActionAt>=l.FishTimeout then
ao.Status="Waiting too long, pressing rod: "..fishPress()
elseif ao.BobberOut then
ao.Status="Waiting for a bite"
end
else
ao.Status="Idle"
end
task.wait(0.25)
end
end)

return ao,fishPress
end)()


local ao={Status="Idle",Kills=0,Anchor=nil,Target="-",InRange=0}


local function standCFrame(ap)
local aq=ap.Position
if l.StandMode=="Behind"then
local ar=aq-ap.CFrame.LookVector*l.StandDistance+Vector3.new(0,3,0)
return g.faceFlat(ar,aq,ap.CFrame.LookVector)
end
return g.faceFlat(aq+Vector3.new(0,l.HoverHeight,0),aq,ap.CFrame.LookVector)
end

g.enemyCandidates,g.pickNearest,g.standCFrame,g.hitsSince=enemyCandidates,pickNearest,standCFrame,hitsSince

local function nearestStep()
local ap=getRoot()
if not ap then sleep(0.5)return end
ao.Anchor=ao.Anchor or ap.Position
local aq=enemyCandidates(l.NearestName)
ao.InRange=0
for ar,as in ipairs(aq)do
if(as.pos-ao.Anchor).Magnitude<=l.FarmRange then ao.InRange=ao.InRange+(1)end
end
local ar=pickNearest(aq,ao.Anchor,l.FarmRange)
if not ar then
ao.Status=string.format("No loaded enemy within %d studs of the start point",math.floor(l.FarmRange))
ao.Target="-"
if(ap.Position-ao.Anchor).Magnitude>60 then
travel(CFrame.new(ao.Anchor+Vector3.new(0,l.HoverHeight,0)),function()return k.NearestFarm end,l.LevelSpeed)
end
sleep(0.5)
return
end

local as=ar.model
ao.Target=as.Name
ao.Status="Farming "..as.Name local
T, U=(os.clock())
while g.Running and k.NearestFarm do
local V=as:FindFirstChildOfClass"Humanoid"
local W=as:FindFirstChild"HumanoidRootPart"
local X=getRoot()
U=V or U
if not(as.Parent and V and W and V.Health>0 and X)then break end
if(W.Position-ao.Anchor).Magnitude>l.FarmRange+60 then break end
local Y=standCFrame(W)
if(X.Position-Y.Position).Magnitude>150 then
travel(Y,function()return k.NearestFarm end,l.LevelSpeed)
else
X.CFrame=Y
X.AssemblyLinearVelocity=Vector3.zero
attack(W)
end
if os.clock()-T>6 and hitsSince(T)==0 then
ao.Status="Farming "..as.Name.." (no hit confirmations from Remotes.Combo)"
end
ab.Heartbeat:Wait()
if os.clock()-T>60 then break end
end
if U and U.Health<=0 then ao.Kills=ao.Kills+(1)end
end

task.spawn(function()
while g.Running do
if k.NearestFarm then
local ap,aq=pcall(nearestStep)
if not ap then
g.lastErr="nearest farm: "..tostring(aq)
sleep(0.03)
end
else
ao.Status="Idle"
end
ab.Heartbeat:Wait()
end
end)

local ap={Status="Idle",Target="-",Kills=0}

local function raidEnemyCandidates()
local aq=ah:FindFirstChild(j.EnemyFolder)
local ar={}
if not aq then return ar end
for as,T in ipairs(aq:GetChildren())do
if T:IsA"Model"then
local U=T:FindFirstChildOfClass"Humanoid"
local V=T:FindFirstChild"HumanoidRootPart"
if U and V and U.Health>0 then
table.insert(ar,{model=T,pos=V.Position})
end
end
end
return ar
end

local function raidStep()
local aq=getRoot()
if not aq then sleep(0.4)return end
local ar=raidEnemyCandidates()
local as=pickNearest(ar,aq.Position,l.RaidRange)
if not as then
ap.Status="No raid enemy loaded"
ap.Target="-"
sleep(0.5)
return
end

local T=as.model
ap.Target=T.Name
ap.Status="Fighting "..T.Name local

U, V=(os.clock())
while g.Running and k.RaidFarm do
local W=T:FindFirstChildOfClass"Humanoid"
local X=T:FindFirstChild"HumanoidRootPart"
local Y=getRoot()
V=W or V
if not(T.Parent and W and X and W.Health>0 and Y)then break end

local Z=X.Position+Vector3.new(0,l.RaidHoverHeight,0)
local _=X.CFrame.RightVector
local at=math.sin(os.clock()*l.RaidDodgeSpeed)*l.RaidDodge
local au=Z+_*at
if k.RaidAvoidLava then
local av=g.hazardPush(Vector3.new(au.X,X.Position.Y,au.Z),l.RaidAvoidRadius)
if av then au=au+av end
end

local av=Y.Position-au
if av.Magnitude>180 then
travel(g.faceFlat(au,X.Position,X.CFrame.LookVector),function()return k.RaidFarm end,l.LevelSpeed)
else
Y.CFrame=g.faceFlat(au,X.Position,X.CFrame.LookVector)
Y.AssemblyLinearVelocity=Vector3.zero
attack(X)
end
ab.Heartbeat:Wait()
if os.clock()-U>90 then break end
end
if V and V.Health<=0 then
ap.Kills=ap.Kills+(1)
end
end

task.spawn(function()
while g.Running do
if k.RaidFarm then
local aq,ar=pcall(raidStep)
if not aq then
g.lastErr="raid farm: "..tostring(ar)
sleep(0.03)
end
else
ap.Status="Idle"
end
ab.Heartbeat:Wait()
end
end)


local aq={
Status="Idle",Collected=0,Stored=0,Target="-",ScanStart=os.clock(),HopAt=0,
Skip=setmetatable({},{__mode="k"}),LastStore="-",
}

local function worldFruitCandidates()
local ar={}
local as=os.clock()
for at,au in ipairs(ah:GetChildren())do
if(au:IsA"BasePart"or au:IsA"Model"or au:IsA"Tool")
and(aq.Skip[au]or 0)<as
and not aa:GetPlayerFromCharacter(au)
and not(au:IsA"Model"and au:FindFirstChildOfClass"Humanoid")
and matchesAny(au.Name,j.FruitNamePatterns)then
local av=primaryPart(au)
if av then table.insert(ar,{inst=au,part=av,pos=av.Position})end
end
end
return ar
end

local function heldFruitTools()
local ar={}
local function scan(as)
if not as then return end
for at,au in ipairs(as:GetChildren())do
if au:IsA"Tool"and au.Name:lower():find("fruit",1,true)then table.insert(ar,au)end
end
end
scan(e:FindFirstChildOfClass"Backpack")
scan(getChar())
return ar
end



local function storeFruit(ar)
local as=fruitId(ar.Name)
for at=1,j.StoreRetries do
task.spawn(function()
if j.StoreFruitCall then
pcall(j.StoreFruitCall,ar,as)
return
end
local au=findRemote(j.QuestRemotePath)
if not au then return end
if au.ClassName=="RemoteFunction"then pcall(au.InvokeServer,au,"StoreFruit",as)
else pcall(au.FireServer,au,"StoreFruit",as)end
end)
sleep(0.6)
local au=e:FindFirstChildOfClass"Backpack"
if not ar.Parent or(ar.Parent~=au and ar.Parent~=getChar())then
aq.Stored=aq.Stored+(1)
aq.LastStore=ar.Name.." stored (attempt "..at..")"
return true
end
end
aq.LastStore=ar.Name.." NOT stored; call is unverified, see Config.StoreFruitCall"
return false
end

local function storeAllHeld()
for ar,as in ipairs(heldFruitTools())do storeFruit(as)end
end

local function sniperStep()
local ar=getRoot()
if not ar then sleep(0.5)return end
local as=pickNearest(worldFruitCandidates(),ar.Position,l.FruitRange)
if not as then
aq.Target="-"
aq.Status="Scanning for dropped fruit"
if k.FruitAutoHop and os.clock()-aq.ScanStart>l.HopAfter and os.clock()>aq.HopAt then
aq.HopAt=os.clock()+15
aq.Status="Nothing here, hopping server"
task.spawn(serverHop)
end
sleep(j.ScanInterval)
return
end
aq.ScanStart=os.clock()
local at,au=as.inst,as.part
aq.Target=at.Name
aq.Status="Flying to "..at.Name
local av=travel(CFrame.new(au.Position+Vector3.new(0,3,0)),function()
return k.FruitSniper and at.Parent~=nil
end,l.FruitSpeed)
if not av then
if at.Parent then aq.Skip[at]=os.clock()+5 end
return
end
aq.Status="Collecting "..at.Name
local T=getRoot()
if T and au.Parent and type(firetouchinterest)=="function"then
pcall(firetouchinterest,T,au,0)
pcall(firetouchinterest,T,au,1)
end
local U=os.clock()
while g.Running and k.FruitSniper and at.Parent and os.clock()-U<1.5 do
T=getRoot()
if T and au.Parent then T.CFrame=CFrame.new(au.Position+Vector3.new(0,1,0))end
ab.Heartbeat:Wait()
end
if not at.Parent then
aq.Collected=aq.Collected+(1)
aq.Status="Picked up "..at.Name
if k.FruitAutoStore then
sleep(0.5)
storeAllHeld()
end
else
aq.Skip[at]=os.clock()+30
aq.Status=at.Name.." did not disappear; skipping it for 30 s"
end
end

task.spawn(function()
while g.Running do
if k.FruitSniper then
local ar,as=pcall(sniperStep)
if not ar then
warn("[VoidHub] fruit sniper error: "..tostring(as))
sleep(1)
end
else
aq.Status="Idle"
aq.ScanStart=os.clock()
end
ab.Heartbeat:Wait()
end
end)


local function scanBosses()
local ar=ah:FindFirstChild(j.EnemyFolder)
local as=getRoot()
local at={}
if not ar or not as then return at end
for au,av in ipairs(ar:GetChildren())do
if av:IsA"Model"then
local T=av:FindFirstChildOfClass"Humanoid"
local U=av:FindFirstChild"HumanoidRootPart"
if T and U and T.Health>0 and isBossName(av.Name,T.MaxHealth)then
table.insert(at,{
model=av,name=av.Name,hp=T.Health,max=T.MaxHealth,
dist=(U.Position-as.Position).Magnitude,
})
end
end
end
table.sort(at,function(au,av)return au.dist<av.dist end)
return at
end





local function callComm(...)
local ar=findRemote(j.QuestRemotePath)
if not ar then return end
if ar.ClassName=="RemoteFunction"then pcall(ar.InvokeServer,ar,...)
else pcall(ar.FireServer,ar,...)end
end

task.spawn(function()
local ar,as=0,0
while g.Running do
local at=getChar()
if at then
if k.AutoBuso and os.clock()-ar>6 and not at:FindFirstChild(j.BusoMarker)then
ar=os.clock()
task.spawn(callComm,"Buso")
end
if k.AutoKen and os.clock()-as>l.KenInterval then
as=os.clock()
task.spawn(callComm,"Ken")
end
end
if k.BringFruit then
local au=getRoot()
if au then
for av,T in ipairs(worldFruitCandidates())do
if(T.pos-au.Position).Magnitude<=l.BringRange then
pcall(function()T.inst:PivotTo(au.CFrame*CFrame.new(0,0,-4))end)
end
end
end
end
task.wait(0.5)
end
end)


local ar={water=nil,fog=nil,perf=nil,white=false}

local function restoreFog()
if not ar.fog then return end
pcall(function()
af.FogEnd,af.FogStart=ar.fog.End,ar.fog.Start
local as=af:FindFirstChildOfClass"Atmosphere"
if as and ar.fog.Density then as.Density=ar.fog.Density end
end)
ar.fog=nil
end

local function restorePerf()
if not ar.perf then return end
pcall(function()
settings().Rendering.QualityLevel=ar.perf.Quality
af.GlobalShadows=ar.perf.Shadows
for as,at in pairs(ar.perf.Effects)do
if as.Parent then as.Enabled=at end
end
end)
ar.perf=nil
end

local function applyPerf()
if ar.perf then return end
local as={Effects={}}
pcall(function()
as.Quality=settings().Rendering.QualityLevel
as.Shadows=af.GlobalShadows
settings().Rendering.QualityLevel=Enum.QualityLevel.Level01
af.GlobalShadows=false
for at,au in ipairs(af:GetChildren())do
if au:IsA"PostEffect"then
as.Effects[au]=au.Enabled
au.Enabled=false
end
end
end)
ar.perf=as
end

local function restoreExtras()
if ar.water then ar.water:Destroy()ar.water=nil end
for as,at in ipairs(ar.tiles or{})do at:Destroy()end
ar.tiles=nil
restoreFog()
restorePerf()
if ar.white then
pcall(function()ab:Set3dRenderingEnabled(true)end)
ar.white=false
end
end

track(ab.Heartbeat:Connect(function()
local as,at=pcall(function()



if k.WalkOnWater then
local as=getRoot()
if as then
local at=RaycastParams.new()
at.IgnoreWater=false
at.FilterType=Enum.RaycastFilterType.Exclude
at.FilterDescendantsInstances={getChar(),ar.water}
local au=ah:Raycast(as.Position+Vector3.new(0,3,0),Vector3.new(0,-60,0),at)
if not ar.water then
ar.water=create("Part",{
Name=randName(),Anchored=true,CanCollide=false,CanQuery=false,CastShadow=false,
Material=Enum.Material.Ice,Color=Color3.fromRGB(170,225,255),Transparency=1,
Size=Vector3.new(30,1,30),
},ah)
ar.tiles={}
end
local av
if au and(au.Material==Enum.Material.Water or au.Instance.Name:lower():find("water",1,true))then
av=au.Position.Y
elseif as.Position.Y<=j.SeaLevelY+12 and(not au or au.Position.Y<j.SeaLevelY-1)then
av=j.SeaLevelY
end
if av then

if as.Position.Y<av+2.5 and as.Position.Y>av-8 then
as.CFrame=as.CFrame+Vector3.new(0,av+3.5-as.Position.Y,0)
local T=as.AssemblyLinearVelocity
as.AssemblyLinearVelocity=Vector3.new(T.X,0,T.Z)
end
ar.water.CFrame=CFrame.new(as.Position.X,av-0.5,as.Position.Z)
ar.water.CanCollide=true
ar.water.Transparency=0.4
if os.clock()-(ar.tileAt or 0)>0.2 then
ar.tileAt=os.clock()
local T=create("Part",{
Name=randName(),Anchored=true,CanCollide=false,CanQuery=false,CastShadow=false,
Material=Enum.Material.Ice,Color=Color3.fromRGB(190,235,255),Transparency=0.2,
Size=Vector3.new(9,0.3,9),CFrame=CFrame.new(as.Position.X,av-0.1,as.Position.Z),
},ah)
table.insert(ar.tiles,T)
if#ar.tiles>40 then
local U=table.remove(ar.tiles,1)
if U then U:Destroy()end
end
pcall(function()ad:Create(T,TweenInfo.new(2.5),{Transparency=1}):Play()end)
task.delay(2.6,function()if T then T:Destroy()end end)
end
else
ar.water.CanCollide=false
ar.water.Transparency=1
end
end
elseif ar.water then
ar.water:Destroy()
ar.water=nil
for as,at in ipairs(ar.tiles or{})do at:Destroy()end
ar.tiles=nil
end

if k.NoFog then
if not ar.fog then
local as=af:FindFirstChildOfClass"Atmosphere"
ar.fog={End=af.FogEnd,Start=af.FogStart,Density=as and as.Density or nil}
end
af.FogEnd,af.FogStart=1000000,999999
local as=af:FindFirstChildOfClass"Atmosphere"
if as then as.Density=0 end
elseif ar.fog then
restoreFog()
end

if k.PerfMode then applyPerf()elseif ar.perf then restorePerf()end

if k.WhiteScreen~=ar.white then
ar.white=k.WhiteScreen
pcall(function()ab:Set3dRenderingEnabled(not ar.white)end)
end
end)
if not as then warn("[VoidHub] extras: "..tostring(at))end
end))


do
local as=false
track(ab.Heartbeat:Connect(function()
local at=false
for au,av in ipairs(am)do
if k[av]then at=true break end
end
if as and not at then
local au=getRoot()
if au then
au.AssemblyLinearVelocity=Vector3.zero
au.AssemblyAngularVelocity=Vector3.zero
local av=au.CFrame.LookVector
if Vector3.new(av.X,0,av.Z).Magnitude>0.05 then
au.CFrame=CFrame.lookAt(au.Position,au.Position+Vector3.new(av.X,0,av.Z))
end
end
local av=getHum()
if av then
av.PlatformStand=false
pcall(av.ChangeState,av,Enum.HumanoidStateType.GettingUp)
end
end
as=at
end))
end


local function readNumberValue(as,at)
for au,av in ipairs{"leaderstats","Data"}do
local T=as:FindFirstChild(av)
local U=T and T:FindFirstChild(at)
if U and U:IsA"ValueBase"then return U.Value end
end
return nil
end

function g.statDump(as,at)
local au={}
for av,T in ipairs{"leaderstats","Data"}do
local U=as:FindFirstChild(T)
if U then
for V,W in ipairs(U:GetChildren())do
if#au>=at then return au end
if W:IsA"ValueBase"then
local X=W.Value
if type(X)=="number"then X=fmtNum(X)end
table.insert(au,W.Name..": "..tostring(X))
end
end
end
end
return au
end

function g.heldTool(as)
local at=as and as:FindFirstChildOfClass"Tool"
return at and at.Name or"none"
end

local function playerRosterText()
local as=getRoot()
local at={}
for au,av in ipairs(aa:GetPlayers())do
local T=av.Character
local U=T and T:FindFirstChild"HumanoidRootPart"
local V=T and T:FindFirstChildOfClass"Humanoid"
local W=(as and U)and(as.Position-U.Position).Magnitude or math.huge
local X=readNumberValue(av,"Level")
table.insert(at,{
d=W,
text=string.format("%s%s (@%s) | Lv %s | %s | %s | team %s | holds %s | age %dd",
av==e and"(you) "or"",av.DisplayName,av.Name,X~=nil and tostring(X)or"?",
V and(math.floor(V.Health).."/"..math.floor(V.MaxHealth).." HP")or"no char",
W==math.huge and"-"or(math.floor(W).."m"),
av.Team and av.Team.Name or"none",g.heldTool(T),av.AccountAge),
})
end
table.sort(at,function(au,av)return au.d<av.d end)
local au={string.format("%d / %d players",#at,aa.MaxPlayers)}
for av,T in ipairs(at)do
if av>40 then break end
au[#au+1]=T.text
end
return table.concat(au,"\n")
end

function g.pickedPlayer()
local as=l.PlayerPick
if as==""then return nil end
for at,au in ipairs(aa:GetPlayers())do
if au.Name==as then return au end
end
return nil
end

local function islandNames()
local as={}
for at,au in ipairs(j.Islands)do table.insert(as,au.name)end
return as
end

local function findIsland(as)
for at,au in ipairs(j.Islands)do
if au.name==as then return au end
end
end




local as=addTab("Info","Your account, this server and live status")
local at=addTab("Level","Quest-aware auto level farming")
local au=addTab("Nearest","Farm the closest enemy inside a chosen range")
local av=addTab("Fishing","Fish log and rod automation")
local T=addTab("Chests","Collect every chest in the world")
local U=addTab("Fruit","Collect, store and hunt dropped fruit")
local V=addTab("Raids","Raid Master teleports")
g.tDungeon=addTab("Dungeon","Room farm, cards, shrines")
local W=addTab("Bosses","Boss radar and teleport")
local X=addTab("Travel","Island travel")
local Y=addTab("Teleport","NPCs, enemy spawns and players")
local Z=addTab("Combat","Attack mode, auto click, Buso and Ken")
local _=addTab("Players","Live roster of this server")
local aw=addTab("Move","Speed, jump, fly and noclip")
local ax=addTab("ESP","ESP and lighting")
local ay=addTab("Util","Anti-AFK, server tools and helpers")
g.tCodes=addTab("Codes","Redeem every active code")
g.tStats=addTab("Stats","Auto-distribute stat points")
g.tShop=addTab("Shop","Buy swords, guns and accessories")
g.tChat=addTab("Chat","Auto chat with full customization")
g.tPvp=addTab("PvP","Fly to players and fight them")
g.tMat=addTab("Mats","Farm enemies that drop a material")
g.tCandy=addTab("Candy","Christmas gift boxes and candy enemies")
g.tKat=addTab("Katakuri","Cake Prince and Dough King helper")
g.tSea=addTab("Sea","Sail the sea and hunt sea beasts")
local az=addTab("Settings","Interface, saved settings and exit")


g.SpeedRows={}
function g.speedMeter(aA,aB,aC,aD)
local aE=aA:Info"Speed meter"
aA:Note(string.format("Suggested %d to %d st/s. This range is an uncalibrated starting guess, not a measured safe limit: faster can rubber-band, glitch or get you reset. Instant teleport ignores it.",aC,aD))
table.insert(g.SpeedRows,{set=aE,key=aB,hi=aD})
end

function g.refreshSpeedRows()
local aA=math.floor(g.Meter.Speed+0.5)
for aB,aC in ipairs(g.SpeedRows)do
local aD=l[aC.key]or 0
local aE=aD<=aC.hi and p.Good or(aD<=aC.hi*1.6 and p.Warn or p.Bad)
local aF=aD<=aC.hi and"in range"or(aD<=aC.hi*1.6 and"fast"or"too fast")
aC.set(string.format("now %d | set %s | %s",aA,tostring(aD),aF),aE)
end
end


g.infoRows={}
as:Section"Account"
for aA,aB in ipairs{"Player","User ID","Account age","Membership","Team","Executor"}do
g.infoRows[aB]=as:Info(aB)
end
as:Section"Game and server"
for aA,aB in ipairs{"Game","Place ID","Sea","Server","Players","Ping","FPS","API"}do
g.infoRows[aB]=as:Info(aB)
end
as:Section"Character"
for aA,aB in ipairs{"Health","Position","Walk speed","Quest"}do
g.infoRows[aB]=as:Info(aB)
end
as:Section"Account stats (leaderstats / Data folders)"
local aA=as:Block()

do
local aB,aC=pcall(function()return b:GetProductInfo(game.PlaceId).Name end)
al.GameName=aB and aC or"Unknown"
end

local function readValueFolder(aB,aC,aD)
if not aB then return end
for aE,aF in ipairs(aB:GetChildren())do
if#aC>=aD then return end
if aF:IsA"ValueBase"then
local aG=aF.Value
if type(aG)=="number"then aG=fmtNum(aG)end
table.insert(aC,string.format("%s: %s",aF.Name,tostring(aG)))
end
end
end

local function refreshInfo()
g.infoRows.Player(e.DisplayName.." (@"..e.Name..")")
g.infoRows["User ID"](e.UserId)
g.infoRows["Account age"](e.AccountAge.." days")
local aB,aC=pcall(function()return e.MembershipType.Name end)
g.infoRows.Membership(aB and aC or"Unknown")
g.infoRows.Team(e.Team and e.Team.Name or"None")
local aD="Unknown"
if type(identifyexecutor)=="function"then
local aE,aF,aG=pcall(identifyexecutor)
if aE and aF then aD=tostring(aF)..(aG and(" "..tostring(aG))or"")end
end
g.infoRows.Executor(aD)

g.infoRows.Game(al.GameName or"Unknown")
g.infoRows["Place ID"](game.PlaceId)
g.infoRows.Sea(j.SeaNames[game.PlaceId]or"Unknown")
g.infoRows.Server(game.JobId~=""and game.JobId:sub(1,8).."..."or"Studio / none")
g.infoRows.Players(#aa:GetPlayers().." / "..aa.MaxPlayers)
local aE,aF=pcall(function()return d.Network.ServerStatsItem["Data Ping"]:GetValue()end)
g.infoRows.Ping(aE and string.format("%d ms",math.floor(aF))or"n/a")
g.infoRows.FPS(string.format("%d",math.floor(g.fpsAvg)))

local aG,aH=getHum(),getRoot()
g.infoRows.Health(aG and string.format("%d / %d",math.floor(aG.Health),math.floor(aG.MaxHealth))or"n/a")
g.infoRows.Position(aH and string.format("%.0f, %.0f, %.0f",aH.Position.X,aH.Position.Y,aH.Position.Z)or"n/a")
g.infoRows["Walk speed"](aG and string.format("%.0f",aG.WalkSpeed)or"n/a")
local aI=al.Quest
g.infoRows.Quest(aI and(tostring(aI.Info.Name).." ["..tostring(aI.InternalQuestName).."]")or"none seen")

local aJ={}
readValueFolder(e:FindFirstChild"leaderstats",aJ,12)
readValueFolder(e:FindFirstChild"Data",aJ,30)
aA(#aJ>0 and table.concat(aJ,"\n")or"No leaderstats or Data values found on your player.")
end


at:Section"Automation"
at:Toggle{text="Auto level farm",flag="LevelFarm",desc="Flies above enemies of your active quest and attacks",onChange=function(aB)if aB then al.NoQuest=false;al.AcceptFails=0 end exclusive"LevelFarm"(aB)end}
at:Toggle{text="Cancel the old quest when it blocks a new one",flag="CancelWrongQuest",desc="Only when the server refuses the new quest and no quest is known to the script: the old quest is cancelled once, then the new one is taken. A quest you are doing is never cancelled"}
at:Toggle{text="Auto retake quest",flag="AutoQuest",desc="Accepts the quest again when it completes",onChange=function(aB)if aB then al.NoQuest=false;al.AcceptFails=0 end end}
at:Dropdown{text="Farm method",key="FarmMethod",options=function()return{"Learned quest (old)","Mob database"}end}
at:Slider{text="Manual level (only if the game level cannot be read)",key="PlayerLevel",min=0,max=2600,step=1}
at:Dropdown{text="Weapon",key="Weapon",options=toolNames}
at:Input{text="Enemy name (override)",key="EnemyName",placeholder="blank = from quest"}
at:Section"Tuning (uncalibrated)"
at:Slider{text="Hover height",key="HoverHeight",min=2,max=30,step=1,suffix=" studs"}
at:Slider{text="Travel speed",key="LevelSpeed",min=30,max=600,step=10,suffix=" st/s"}
g.speedMeter(at,"LevelSpeed",100,180)
at:Slider{text="Attack delay",key="AttackDelay",min=0.03,max=1,step=0.01,suffix=" s"}
at:Slider{text="Quest answer timeout",key="QuestTimeout",min=2,max=10,step=1,suffix=" s"}
at:Section"Status"
g.lvRows={}
for aB,aC in ipairs{"State","Quest","Reward","Target","Progress","Learned quest","Accept result"}do
g.lvRows[aC]=at:Info(aC)
end
at:Button{
text="Forget learned quest",
callback=function()
al.Memory=nil
al.AcceptFails=0
notify("Level farm","Learned quest cleared. Accept a quest by hand to teach it again.","warn")
end,
}
at:Note"How auto-quest works: accept your quest by hand once, next to the quest giver. Void Hub records the quest and where you stood, then flies back and re-accepts it after each completion. The accept call is a recalled guess and is verified against the server's QuestUpdate reply; if the server never confirms, auto quest switches itself off."

local function refreshLevel()
local aB=al.Quest
local aC=al.Memory
g.lvRows.State(al.Status)
g.lvRows.Quest(aB and(tostring(aB.Info.Name).." ["..tostring(aB.InternalQuestName).."]")or"none")
if aB and type(aB.Info.Reward)=="table"then
g.lvRows.Reward(string.format("%s EXP, %s Beli",fmtNum(aB.Info.Reward.Exp),fmtNum(aB.Info.Reward.Beli)))
else
g.lvRows.Reward"-"
end
g.lvRows.Target(al.Target)
if aB then
local aD={}
for aE,aF in pairs(aB.Info.Task)do
local aG=type(aB.Progress)=="table"and(tonumber(aB.Progress[aE])or 0)or 0
table.insert(aD,string.format("%s %d/%s",tostring(aE),math.floor(aG),tostring(aF)))
end
g.lvRows.Progress(table.concat(aD,", ")..string.format("  (kills %d)",math.floor(al.Kills)))
else
g.lvRows.Progress"-"
end
g.lvRows["Learned quest"](aC and(tostring(aC.name)..(aC.index and(" #"..aC.index)or" (index unknown)"))or"not learned")
g.lvRows["Accept result"](al.LastAcceptNote)
end

do
local aB,aC=g.Fish,g.FishPress

av:Section"Automation (unverified)"
av:Toggle{text="Auto fish",flag="AutoFish",desc="Presses the rod: cast, then reel after a bite event"}
av:Slider{text="Cast delay",key="FishCastDelay",min=0.5,max=10,step=0.1,suffix=" s"}
av:Slider{text="Reel delay after bite",key="FishReelDelay",min=0,max=5,step=0.1,suffix=" s"}
av:Slider{text="Re-press if nothing happens",key="FishTimeout",min=10,max=120,step=5,suffix=" s"}
av:Button{text="Press rod once",callback=function()notify("Fishing",aC(),"good")end}
av:Section"Status"
local aD={}
for aE,aF in ipairs{"State","Fish events","Last fish","Biggest (kg)"}do aD[aF]=av:Info(aF)end
av:Section"Recent fish"
local aE=av:Block()
av:Note"The fish log is real: it reads RE/FishingRemote events addressed to you. The automation is a guess, because your logs never showed the outgoing cast and reel calls. 'Fish events' counts SpawnFishOnBob messages, which may be bites rather than catches."

g.refreshFish=function()
aD.State(aB.Status)
aD["Fish events"](aB.Caught)
aD["Last fish"](aB.Last)
aD["Biggest (kg)"](string.format("%.2f",aB.Biggest))
aE(#aB.Log>0 and table.concat(aB.Log,"\n")or"No fish events yet.")
end

end


T:Section"Automation"
T:Toggle{text="Auto chest farm",flag="ChestFarm",desc="Visits the nearest chest, then the next one",onChange=exclusive"ChestFarm"}
T:Slider{text="Scan radius",key="ChestRange",min=500,max=50000,step=500,suffix=" studs"}
T:Section"Tuning (uncalibrated)"
T:Slider{text="Travel speed",key="ChestSpeed",min=30,max=600,step=10,suffix=" st/s"}
g.speedMeter(T,"ChestSpeed",100,200)
T:Slider{text="Wait per chest",key="ChestWait",min=0.3,max=6,step=0.1,suffix=" s"}
T:Toggle{text="Instant teleport",flag="InstantTP",desc="Skips the tween entirely. Fastest and riskiest."}
T:Section"Status"
g.chRows={}
for aB,aC in ipairs{"State","Collected","Chests loaded","Skipped now"}do
g.chRows[aC]=T:Info(aC)
end
T:Button{
text="Reset skipped chests",
callback=function()
al.ChestSkip=setmetatable({},{__mode="k"})
notify("Chest farm","Skip list cleared","good")
end,
}

local function refreshChest()
g.chRows.State(al.ChestStatus)
g.chRows.Collected(al.ChestsCollected)
local aB=ah:FindFirstChild(j.ChestFolder)
g.chRows["Chests loaded"](aB and#aB:GetChildren()or"folder not found")
local aC,aD=0,os.clock()
for aE,aF in pairs(al.ChestSkip)do
if aF>aD then aC=aC+(1)end
end
g.chRows["Skipped now"](aC)
end


Y:Section"Destinations"
Y:Dropdown{text="NPC",key="NpcChoice",options=npcNames}
Y:Button{
text="Teleport to NPC",
callback=function()
local aB=ah:FindFirstChild(j.NpcFolder)
local aC=aB and l.NpcChoice~=""and aB:FindFirstChild(l.NpcChoice)
local aD=aC and pivotPos(aC)
if aD then teleportTo(CFrame.new(aD+Vector3.new(0,3,4)),l.NpcChoice)
else notify("Teleport","Pick an NPC first","warn")end
end,
}
Y:Dropdown{text="Enemy spawn",key="SpawnChoice",options=spawnEnemyNames}
Y:Button{
text="Teleport to nearest spawn of that enemy",
callback=function()
local aB=l.SpawnChoice~=""and findSpawn(l.SpawnChoice)
if aB then teleportTo(aB.CFrame*CFrame.new(0,l.HoverHeight+4,0),aB.Name)
else notify("Teleport","Pick an enemy first","warn")end
end,
}
Y:Input{text="Player",key="PlayerName",placeholder="partial name"}
Y:Button{text="Teleport to player",callback=function()teleportToPlayer(l.PlayerName)end}
Y:Section"Control"
Y:Slider{text="Teleport speed",key="TeleportSpeed",min=30,max=600,step=10,suffix=" st/s"}
g.speedMeter(Y,"TeleportSpeed",120,200)
Y:Toggle{text="Instant teleport",flag="InstantTP",desc="Skips the tween entirely. Fastest and riskiest."}
Y:Button{
text="Cancel current teleport",
callback=function()
k.Teleporting=false
end,
}


au:Section"Automation"
au:Toggle{
text="Auto farm nearest enemy",flag="NearestFarm",desc="Range is measured from where you switched it on",
onChange=function(aB)
if aB then
local aC=getRoot()
ao.Anchor=aC and aC.Position or nil
exclusive"NearestFarm"(true)
else
ao.Anchor=nil
end
end,
}
au:Slider{text="Range",key="FarmRange",min=50,max=20000,step=50,suffix=" studs"}
au:Input{text="Enemy name filter",key="NearestName",placeholder="blank = any enemy"}
au:Dropdown{text="Weapon",key="Weapon",options=toolNames}
au:Dropdown{text="Stand position",key="StandMode",options=function()return{"Above","Behind"}end}
au:Slider{text="Hover height (Above)",key="HoverHeight",min=2,max=30,step=1,suffix=" studs"}
au:Slider{text="Distance (Behind)",key="StandDistance",min=2,max=20,step=1,suffix=" studs"}
au:Slider{text="Travel speed",key="LevelSpeed",min=30,max=600,step=10,suffix=" st/s"}
g.speedMeter(au,"LevelSpeed",100,180)
au:Slider{text="Attack delay",key="AttackDelay",min=0.03,max=1,step=0.01,suffix=" s"}
au:Button{
text="Re-center range on my position",
callback=function()
local aB=getRoot()
if aB then ao.Anchor=aB.Position notify("Nearest farm","Range centre moved here","good")end
end,
}
au:Section"Status"
g.neRows={}
for aB,aC in ipairs{"State","Target","Enemies in range","Kills"}do g.neRows[aC]=au:Info(aC)end
au:Note"Only enemies currently streamed into Workspace.Enemies can be seen, so a huge range just means 'everything loaded near you'."

local function refreshNearest()
g.neRows.State(ao.Status)
g.neRows.Target(ao.Target)
g.neRows["Enemies in range"](ao.InRange)
g.neRows.Kills(ao.Kills)
end


U:Section"Automation"
U:Toggle{text="Fruit sniper",flag="FruitSniper",desc="Flies to the nearest dropped fruit and touches it",onChange=exclusive"FruitSniper"}
U:Toggle{text="Auto store fruit",flag="FruitAutoStore",desc="StoreFruit call is unverified; success is checked by inventory"}
U:Toggle{text="Auto server hop when none found",flag="FruitAutoHop",desc="Re-run the script after a hop unless your executor autoexecutes"}
U:Toggle{text="Bring fruit to me",flag="BringFruit",desc="Moves nearby fruit to you; may be client-side only"}
U:Slider{text="Travel speed",key="FruitSpeed",min=30,max=600,step=10,suffix=" st/s"}
g.speedMeter(U,"FruitSpeed",120,200)
U:Slider{text="Scan range",key="FruitRange",min=200,max=50000,step=100,suffix=" studs"}
U:Slider{text="Hop after nothing for",key="HopAfter",min=3,max=60,step=1,suffix=" s"}
U:Slider{text="Bring range",key="BringRange",min=50,max=2000,step=10,suffix=" studs"}
U:Button{text="Store held fruit now",callback=function()task.spawn(storeAllHeld)end}
U:Button{text="Server hop now",callback=function()task.spawn(serverHop)end}
U:Section"Status"
g.snRows={}
for aB,aC in ipairs{"State","Target","Collected","Stored","Last store"}do g.snRows[aC]=U:Info(aC)end
U:Note"Fruit detection is a heuristic (Workspace children whose name contains 'fruit'); where dropped fruit really lives is not confirmed yet."

local function refreshSniper()
g.snRows.State(aq.Status)
g.snRows.Target(aq.Target)
g.snRows.Collected(aq.Collected)
g.snRows.Stored(aq.Stored)
g.snRows["Last store"](aq.LastStore)
end


V:Section"Raid Master"
V:Dropdown{text="Sea",key="RaidSea",options=function()return{"Sea 1","Sea 2","Sea 3"}end}
V:Button{
text="Teleport to Raid Master",
callback=function()
for aB,aC in ipairs(j.RaidMasters)do
if aC.sea==l.RaidSea then teleportTo(CFrame.new(aC.pos+Vector3.new(0,5,0)),aC.name)return end
end
notify("Raids","No pad for that sea","warn")
end,
}
V:Slider{text="Teleport speed",key="TeleportSpeed",min=30,max=600,step=10,suffix=" st/s"}
g.speedMeter(V,"TeleportSpeed",120,200)

V:Section"Raid farm"
V:Toggle{
text="Auto raid farm",
flag="RaidFarm",
desc="Hard-lock hover + side dodge on nearest loaded enemy",
onChange=exclusive"RaidFarm",
}
V:Slider{text="Hover height",key="RaidHoverHeight",min=2,max=45,step=1,suffix=" studs"}
V:Slider{text="Dodge width",key="RaidDodge",min=0,max=20,step=1,suffix=" studs"}
V:Slider{text="Dodge speed",key="RaidDodgeSpeed",min=0.5,max=6,step=0.1}
V:Slider{text="Attack delay",key="AttackDelay",min=0.03,max=1,step=0.01,suffix=" s"}
V:Dropdown{text="Weapon",key="Weapon",options=toolNames}
V:Toggle{text="Auto equip combat style",flag="RaidCombat",desc="On by default: holds your fighting style during the raid farm"}
V:Toggle{text="Avoid lava",flag="RaidAvoidLava",desc="Moves the hover point away from lava parts near the enemy"}
V:Slider{text="Lava avoid radius",key="RaidAvoidRadius",min=6,max=50,step=1,suffix=" studs"}
V:Slider{text="Raid search radius",key="RaidRange",min=500,max=50000,step=500,suffix=" studs"}

V:Section"Status"
g.raidRows={}
for aB,aC in ipairs{"State","Target","Kills"}do
g.raidRows[aC]=V:Info(aC)
end
V:Note"Higher hover + side weave. Same attack path as level farm. Only streamed enemies in Workspace.Enemies."

local function refreshRaid()
g.raidRows.State(ap.Status)
g.raidRows.Target(ap.Target)
g.raidRows.Kills(ap.Kills)
end

W:Section"Radar"
local aB=W:Block()
W:Dropdown{
text="Boss",key="BossChoice",
options=function()
local aC={}
for aD,aE in ipairs(scanBosses())do table.insert(aC,aE.name)end
return aC
end,
}
W:Button{
text="Teleport to chosen boss",
callback=function()
for aC,aD in ipairs(scanBosses())do
if aD.name==l.BossChoice then
local aE=aD.model:FindFirstChild"HumanoidRootPart"
if aE then teleportTo(aE.CFrame*CFrame.new(0,l.HoverHeight+4,0),aD.name)return end
end
end
notify("Bosses","Pick a boss that is currently loaded","warn")
end,
}
W:Button{
text="Teleport to nearest boss",
callback=function()
local aC=scanBosses()[1]
local aD=aC and aC.model:FindFirstChild"HumanoidRootPart"
if aD then teleportTo(aD.CFrame*CFrame.new(0,l.HoverHeight+4,0),aC.name)
else notify("Bosses","No boss loaded near you","warn")end
end,
}
W:Note"Looks only inside Workspace.Enemies for models with 50,000+ max health or a known boss name. Bosses far away are not streamed in."

local function refreshBosses()
local aC=scanBosses()
if#aC==0 then aB"No boss loaded near you."return end
local aD={}
for aE,aF in ipairs(aC)do
if aE>15 then break end
aD[aE]=string.format("%s | %s / %s HP | %dm",aF.name,fmtNum(aF.hp),fmtNum(aF.max),math.floor(aF.dist))
end
aB(table.concat(aD,"\n"))
end


X:Section"Islands"
X:Dropdown{text="Island",key="IslandChoice",options=islandNames}
X:Button{
text="Travel to island",
callback=function()
local aC=findIsland(l.IslandChoice)
if aC then teleportTo(CFrame.new(aC.pos+Vector3.new(0,5,0)),aC.name)else notify("Travel","Pick an island first","warn")end
end,
}
X:Slider{text="Travel speed",key="TeleportSpeed",min=30,max=600,step=10,suffix=" st/s"}
g.speedMeter(X,"TeleportSpeed",120,200)
X:Toggle{text="Instant teleport",flag="InstantTP",desc="Skips the tween entirely. Fastest and riskiest."}
X:Button{text="Cancel travel",callback=function()k.Teleporting=false end}
X:Note"Island coordinates come from another script, not your logs, and mix all three seas. Islands that do not exist in your sea will drop you in empty space."


Z:Section"Attacking"
Z:Slider{text="Bring range",key="BringEnemyRange",min=50,max=1500,step=10,suffix=" studs"}
Z:Slider{text="Bring depth under me",key="BringDown",min=2,max=30,step=1,suffix=" studs"}
Z:Button{
text="Bring enemies near now",
callback=function()
local aC=g.bringEnemies()
notify("Bring enemies",aC.." enemies moved to you",aC>0 and"good"or"warn")
end,
}
Z:Input{text="Hit token (4th RegisterHit argument)",key="HitToken",placeholder="from Simple Spy; not saved between sessions"}
Z:Toggle{text="Hit relay (remote hits, no click)",flag="ForgeHit",desc="Learns the game's hit call from one manual punch, then sends hits by remote on any body part. Needs Net attack on",onChange=function(aC)if aC then g.hlInstall()end end}
g.hlRow=Z:Info"Hit relay status"
g.hlRow(g.hlStatus())
Z:Button{text="Refresh hit relay status",callback=function()g.hlRow(g.hlStatus())end}
Z:Slider{text="Relay delay between hit bursts",key="RelayDelay",min=0.01,max=0.3,step=0.01,suffix=" s"}
Z:Slider{text="Max hits per second (lower if the log says queue exhausted)",key="RelayRate",min=20,max=400,step=10}
Z:Slider{text="Relay hits per burst",key="RelayHits",min=1,max=20,step=1}
Z:Toggle{text="Allow hand swing fallback",flag="HandsFallback",desc="Off (default) = no continuous swinging; Void Hub only swings once every few seconds while it learns the hit call. On = also swing for real whenever hits do not land"}
Z:Toggle{text="Hit nearby enemies too",flag="MultiHit",desc="Level, Nearest, Raid: also sends hits to the closest extra enemies using the proven hit call"}
Z:Slider{text="Extra enemies per frame",key="MultiExtra",min=1,max=5,step=1}
Z:Slider{text="Extra enemy range",key="MultiRange",min=5,max=60,step=1,suffix=" studs"}
Z:Toggle{text="Equip like the game (hotbar key)",flag="GameEquip",desc="The game's combat code rejects tools equipped by a script. On = press the hotbar number to equip the weapon, like a player"}
Z:Slider{text="Counter step per hit (experimental, 0 = off)",key="CounterStep",min=0,max=10,step=1}
Z:Toggle{text="Native click attack (fallback, moves camera)",flag="NativeClick",desc="Farms face the enemy and send a real click, so the game fires its own valid hit call. Replaces Net attack while on"}
Z:Slider{text="Native click distance",key="NativeDistance",min=1,max=8,step=0.5,suffix=" studs"}
Z:Toggle{text="Net attack (RegisterAttack + RegisterHit)",flag="NetAttack",desc="Your remote call, used by every farm; arguments are in Config.HitArgs"}
Z:Toggle{text="Auto click (equipped tool)",flag="AutoClick"}
Z:Slider{text="Click delay",key="ClickDelay",min=0.03,max=2,step=0.01,suffix=" s"}
do
Z:Section"Hit confirmation (Remotes.Combo)"
local aC={}
for aD,aE in ipairs{"Hits confirmed","Last hit","Total damage","Damage per second","Remote attack test"}do aC[aE]=Z:Info(aE)end
Z:Button{text="Test remote attack on nearest enemy",callback=function()task.spawn(an.test)end}
g.refreshCombat=function()
aC["Hits confirmed"](an.Hits)
aC["Last hit"](string.format("%.1f",an.Last))
aC["Total damage"](fmtNum(an.Total))
aC["Damage per second"](fmtNum(an.dps()))
aC["Remote attack test"](an.TestResult)
end
end
Z:Section"Haki (unverified calls)"
Z:Toggle{text="Auto Buso",flag="AutoBuso",desc="Skipped while the Buso marker exists on your character"}
Z:Toggle{text="Auto Ken",flag="AutoKen",desc="No marker known; resends on an interval and may toggle it off"}
Z:Slider{text="Ken interval",key="KenInterval",min=5,max=60,step=1,suffix=" s"}


_:Section"Roster, nearest first"
local aC=_:Block()
_:Section"Inspect a player"
_:Dropdown{
text="Player",key="PlayerPick",
options=function()
local aD={}
for aE,aF in ipairs(aa:GetPlayers())do table.insert(aD,aF.Name)end
table.sort(aD)
return aD
end,
}
g.plRows={}
for aD,aE in ipairs{"Name","User ID","Account age","Membership","Team","Level","Health","Distance","Position","Holding","Walk speed"}do
g.plRows[aE]=_:Info(aE)
end
g.setPlayerStats=_:Block()
_:Button{text="Teleport to this player",callback=function()teleportToPlayer(l.PlayerPick)end}
_:Button{
text="Copy user ID",
callback=function()
local aD=g.pickedPlayer()
if aD then copyText(tostring(aD.UserId),"User ID")else notify("Players","Pick a player first","warn")end
end,
}
local function refreshPlayers()
aC(playerRosterText())
local aD,aE=g.plRows,g.pickedPlayer()
if not aE then
for aF,aG in ipairs{"Name","User ID","Account age","Membership","Team","Level","Health","Distance","Position","Holding","Walk speed"}do aD[aG]"-"end
g.setPlayerStats"Pick a player above."
return
end
local aF=aE.Character
local aG=aF and aF:FindFirstChild"HumanoidRootPart"
local aH=aF and aF:FindFirstChildOfClass"Humanoid"
local aI=getRoot()
local aJ,aK=pcall(function()return aE.MembershipType.Name end)
aD.Name(aE.DisplayName.." (@"..aE.Name..")")
aD["User ID"](aE.UserId)
aD["Account age"](aE.AccountAge.." days")
aD.Membership(aJ and aK or"Unknown")
aD.Team(aE.Team and aE.Team.Name or"none")
local aL=readNumberValue(aE,"Level")
aD.Level(aL~=nil and tostring(aL)or"not visible")
aD.Health(aH and string.format("%d / %d",math.floor(aH.Health),math.floor(aH.MaxHealth))or"no character")
aD.Distance((aI and aG)and(math.floor((aI.Position-aG.Position).Magnitude).." studs")or"-")
aD.Position(aG and string.format("%.0f, %.0f, %.0f",aG.Position.X,aG.Position.Y,aG.Position.Z)or"-")
aD.Holding(g.heldTool(aF))
aD["Walk speed"](aH and string.format("%.0f",aH.WalkSpeed)or"-")
local aM=g.statDump(aE,30)
g.setPlayerStats(#aM>0 and table.concat(aM,"\n")or"No leaderstats or Data values visible for this player.")
end


aw:Section"Speed and jump"
aw:Toggle{
text="Walk speed",flag="Speed",
onChange=function(aD)
local aE=getHum()
if aD then
if aE then n.Speed=aE.WalkSpeed end
elseif aE then
aE.WalkSpeed=n.Speed
end
end,
}
aw:Slider{text="Speed value",key="Speed",min=1,max=500,step=1}
g.speedMeter(aw,"Speed",16,80)
aw:Toggle{
text="Jump power",flag="Jump",
onChange=function(aD)
local aE=getHum()
if aD then
if aE then n.Jump=aE.JumpPower end
elseif aE then
aE.JumpPower=n.Jump
end
end,
}
aw:Slider{text="Jump value",key="Jump",min=1,max=500,step=1}
aw:Toggle{text="Infinite jump",flag="InfJump"}
aw:Section"Flight and collision"
aw:Toggle{text="Noclip",flag="Noclip"}
aw:Toggle{text="Fly",flag="Fly",desc="Press F or use this switch. Flies where the camera looks"}
aw:Toggle{text="Fly: only move while W/A/S/D held",flag="FlyControlled",desc="Space up, Left Ctrl down; off = always glide forward"}
aw:Slider{text="Fly speed",key="FlySpeed",min=5,max=500,step=5}
g.speedMeter(aw,"FlySpeed",20,120)


ax:Section"ESP"
ax:Toggle{text="Player ESP",flag="PlayerESP"}
ax:Toggle{text="Enemy ESP",flag="EnemyESP",desc="Reads Workspace.Enemies (only nearby enemies are loaded)"}
ax:Toggle{text="Chest ESP",flag="ChestESP",desc="Reads Workspace.ChestModels, colored by chest type"}
ax:Toggle{text="Fruit ESP",flag="FruitESP",desc="Heuristic: Workspace children with 'fruit' in the name (unverified)"}
ax:Slider{text="Max ESP distance",key="ESPDistance",min=200,max=20000,step=100,suffix=" studs"}
ax:Section"World"
ax:Toggle{text="Fullbright",flag="Fullbright"}


ay:Section"Automation"
ay:Toggle{text="Anti-AFK",flag="AntiAFK"}
ay:Section"World"
ay:Toggle{text="Walk on ice (water turns to ice)",flag="WalkOnWater",desc="Solid ice under your feet over water, fading ice trail. Client side only"}
ay:Button{
text="Water check (what is under me)",
callback=function()
local aD=getRoot()
if not aD then notify("Water check","No character","warn")return end
local aE=RaycastParams.new()
aE.FilterType=Enum.RaycastFilterType.Exclude
aE.FilterDescendantsInstances={getChar(),ar.water}
local aF=ah:Raycast(aD.Position+Vector3.new(0,3,0),Vector3.new(0,-200,0),aE)
if aF then
notify("Under you",string.format("%s | %s | y %.1f",aF.Instance:GetFullName():sub(-60),aF.Material.Name,aF.Position.Y),"good")
else
notify("Under you",string.format("nothing queryable below; your y is %.1f",aD.Position.Y),"warn")
end
end,
}
ay:Toggle{text="Remove fog",flag="NoFog"}
ay:Toggle{text="White screen (3D rendering off)",flag="WhiteScreen",desc="Saves GPU while AFK farming"}
ay:Toggle{text="Performance mode",flag="PerfMode",desc="Lowest quality, no shadows, post effects off (restored when off)"}
ay:Section"Server"
ay:Button{text="Server hop",callback=function()task.spawn(serverHop)end}
ay:Button{text="Rejoin server",callback=rejoin}
ay:Section"Copy"
ay:Button{
text="Copy my position",
callback=function()
local aD=getRoot()
if not aD then notify("Position","No character","warn")return end
local aE=aD.Position
copyText(string.format("Vector3.new(%.2f, %.2f, %.2f)",aE.X,aE.Y,aE.Z),"Position")
end,
}
ay:Button{text="Copy server job ID",callback=function()copyText(game.JobId,"Job ID")end}







j.DungeonEnter=nil
j.SimulationHubPos=nil
j.DungeonEnergyNames={"DungeonEnergy","Dungeon Energy"}
j.ShrinePatterns={"shrine","vent"}
j.DungeonRooms={Normal=15,Hard=20,Challenge=100}



function g.nameHasWord(aD,aE)
for aF in tostring(aD):lower():gmatch"%a+"do
for aG,aH in ipairs(aE)do
if aF==aH or aF==aH.."s"then return true end
end
end
return false
end


function g.parsePriority(aD)
local aE={}
for aF in tostring(aD):gmatch"[^,]+"do
local aG=trim(aF):lower()
if aG~=""then aE[#aE+1]=aG end
end
return aE
end


function g.pickCard(aD,aE)
local aF,aG
for aH,aI in ipairs(aD)do
local aJ=tostring(aI):lower()
for aK,aL in ipairs(aE)do
if aJ:find(aL,1,true)then
if not aG or aK<aG then aF,aG=aH,aK end
break
end
end
end
return aF,aG
end

do(function()
local aD={Status="Off",Target="-",Kills=0,Cards=0,LastCard="-",Gate="-"}

local function energyValue()
for aE,aF in ipairs{"Data","leaderstats"}do
local aG=e:FindFirstChild(aF)
if aG then
for aH,aI in ipairs(j.DungeonEnergyNames)do
local aJ=aG:FindFirstChild(aI)
if aJ and aJ:IsA"ValueBase"and tonumber(aJ.Value)then return tonumber(aJ.Value)end
end
end
end
return nil
end


local function shrineTargets()
local aE={}
local function scan(aF)
if not aF then return end
for aG,aH in ipairs(aF:GetChildren())do
if(aH:IsA"Model"or aH:IsA"BasePart")and not aa:GetPlayerFromCharacter(aH)and g.nameHasWord(aH.Name,j.ShrinePatterns)then
local aI=primaryPart(aH)
if aI then aE[#aE+1]={inst=aH,part=aI,pos=aI.Position,isShrine=true}end
end
end
end
scan(ah:FindFirstChild(j.EnemyFolder))
scan(ah)
return aE
end

local function alive(aE)
if not aE.inst.Parent then return false end
local aF=aE.inst:IsA"Model"and aE.inst:FindFirstChildOfClass"Humanoid"
return not aF or aF.Health>0
end

local function pickTarget(aE)
local aF=shrineTargets()
local aG=pickNearest(aF,aE.Position,l.DungeonRange)
if aG then return aG end
local aH={}
for aI,aJ in ipairs(enemyCandidates"")do
aH[#aH+1]={inst=aJ.model,part=aJ.model:FindFirstChild"HumanoidRootPart",pos=aJ.pos}
end
return(pickNearest(aH,aE.Position,l.DungeonRange))
end

local function dungeonStep()
local aE=getRoot()
if not aE then sleep(0.5)return end
local aF=pickTarget(aE)
if not aF or not aF.part then
aD.Target="-"
aD.Status="No target in range (waiting for the next room)"
if k.DungeonAutoEnter then
if not j.DungeonEnter then
aD.Gate="Auto-enter needs Config.DungeonEnter (not captured yet)"
elseif(energyValue()or 0)>=l.DungeonMinEnergy and os.clock()-(aD.EnterAt or 0)>20 then
aD.EnterAt=os.clock()
aD.Gate="Entering "..l.DungeonDifficulty
pcall(j.DungeonEnter,l.DungeonDifficulty)
elseif not energyValue()then
aD.Gate="Dungeon energy value not found"
end
end
sleep(0.4)
return
end
aD.Target=(aF.isShrine and"[shrine/vent] "or"")..aF.inst.Name
aD.Status="Clearing "..aF.inst.Name local
aG=os.clock()
while g.Running and k.DungeonFarm and alive(aF)and os.clock()-aG<45 do
local aH=getRoot()
local aI=aF.inst:IsA"Model"and aF.inst:FindFirstChild"HumanoidRootPart"or aF.part
if not(aH and aI and aI.Parent)then break end
local aJ=aI.Position+Vector3.new(0,l.DungeonHeight,0)
if k.RaidAvoidLava then
local aK=g.hazardPush(aI.Position,l.RaidAvoidRadius)
if aK then aJ=aJ+aK end
end
local aK=g.faceFlat(aJ,aI.Position,aI.CFrame.LookVector)
if(aH.Position-aK.Position).Magnitude>150 then
travel(aK,function()return k.DungeonFarm end,l.LevelSpeed)
else
aH.CFrame=aK
aH.AssemblyLinearVelocity=Vector3.zero
attack(aI)
end
ab.Heartbeat:Wait()
end
if not alive(aF)then aD.Kills=aD.Kills+(1)end
end

task.spawn(function()
while g.Running do
if k.DungeonFarm then
local aE,aF=pcall(dungeonStep)
if not aE then
g.lastErr="dungeon: "..tostring(aF)
sleep(0.03)
end
else
aD.Status="Off"
end
ab.Heartbeat:Wait()
end
end)


task.spawn(function()
while g.Running do
if(k.DungeonFarm and k.DungeonCombat)or(k.RaidFarm and k.RaidCombat)then
local aE=g.combatStyleName()
local aF,aG=getChar(),getHum()
local aH=aF and aF:FindFirstChildOfClass"Tool"
if aE and aG and(not aH or aH.Name~=aE)then
local aI=e:FindFirstChildOfClass"Backpack"
local aJ=aI and aI:FindFirstChild(aE)
if aJ and aJ:IsA"Tool"then pcall(aG.EquipTool,aG,aJ)end
end
end
task.wait(0.5)
end
end)


local function visible(aE)
local aF=aE
while aF and not aF:IsA"PlayerGui"do
if aF:IsA"GuiObject"and not aF.Visible then return false end
if aF:IsA"ScreenGui"and not aF.Enabled then return false end
aF=aF.Parent
end
return aE.AbsoluteSize.X>0
end

local function click(aE)
if type(firesignal)=="function"then
local aF=pcall(firesignal,aE.MouseButton1Click)
local aG=pcall(firesignal,aE.Activated)
if aF or aG then return end
end
local aF,aG=aE.AbsolutePosition,aE.AbsoluteSize
pcall(function()ag:ClickButton1(Vector2.new(aF.X+aG.X/2,aF.Y+aG.Y/2+36))end)
end

task.spawn(function()
local aE=0
while g.Running do
if k.DungeonCards and os.clock()-aE>3 then
local aF=g.parsePriority(l.DungeonCardPriority)
local aG=e:FindFirstChildOfClass"PlayerGui"
if aG and#aF>0 then
local aH,aI={},{}
local aJ=0
for aK,aL in ipairs(aG:GetDescendants())do
aJ=aJ+(1)
if aJ>4000 then break end
if(aL:IsA"TextLabel"or aL:IsA"TextButton")and aL.Text~=""and visible(aL)then
local aM=aL:IsA"TextButton"and aL or aL:FindFirstAncestorWhichIsA"GuiButton"
if aM and visible(aM)then
aH[#aH+1]=aL.Text
aI[#aI+1]=aM
end
end
end
local aK=g.pickCard(aH,aF)
if aK then
aE=os.clock()
click(aI[aK])
aD.Cards=aD.Cards+(1)
aD.LastCard=aH[aK]:sub(1,50)
end
end
end
task.wait(0.5)
end
end)

local aE=g.tDungeon
aE:Section"Automation"
aE:Toggle{text="Dungeon room farm",flag="DungeonFarm",desc="Hovers above the nearest enemy; shrines and vents first",onChange=exclusive"DungeonFarm"}
aE:Toggle{text="Auto pick buff cards",flag="DungeonCards",desc="Clicks the visible card that matches your priority list"}
aE:Toggle{text="Always equip combat style",flag="DungeonCombat",desc="On by default: holds your fighting style while the room farm runs"}
aE:Input{text="Style name (blank = auto detect)",key="CombatStyle",placeholder="e.g. Godhuman"}
aE:Toggle{text="Auto enter dungeon",flag="DungeonAutoEnter",desc="Needs Config.DungeonEnter; stays gated until set"}
aE:Dropdown{text="Difficulty",key="DungeonDifficulty",options=function()return{"Normal","Hard","Challenge"}end}
aE:Input{text="Card priority (best first)",key="DungeonCardPriority",placeholder="lifesteal, hyper, +500, cooldown"}
aE:Slider{text="Hover height above enemy",key="DungeonHeight",min=3,max=40,step=1,suffix=" studs"}
aE:Slider{text="Target range",key="DungeonRange",min=50,max=3000,step=50,suffix=" studs"}
aE:Slider{text="Minimum dungeon energy to enter",key="DungeonMinEnergy",min=1,max=50,step=1}
aE:Slider{text="Travel speed",key="LevelSpeed",min=30,max=600,step=10,suffix=" st/s"}
g.speedMeter(aE,"LevelSpeed",100,180)
aE:Button{
text="Teleport to Simulation Hub",
callback=function()
if j.SimulationHubPos then teleportTo(CFrame.new(j.SimulationHubPos+Vector3.new(0,5,0)),"Simulation Hub")
else notify("Dungeon","Config.SimulationHubPos is not set yet","warn")end
end,
}
aE:Section"Status"
local aF={}
for aG,aH in ipairs{"State","Target","Enemies cleared","Cards picked","Last card","Dungeon energy","Gate","Combat style"}do aF[aH]=aE:Info(aH)end
aE:Note"Rooms: Normal 15, Hard 20, Challenge 100. Boss rooms 5, 10, 15 and 20 are handled only by the shrine/vent priority and the hover height; nothing here reacts to specific boss attacks. Shrine/vent names, the card UI and the enter call are unverified, see the comment above this block."
g.refreshDungeon=function()
local aG=energyValue()
local aH=j.DungeonRooms[l.DungeonDifficulty]
aF.State(aD.Status..(aH and(" | "..l.DungeonDifficulty..": "..aH.." rooms")or""))
aF.Target(aD.Target)
aF["Enemies cleared"](aD.Kills)
aF["Cards picked"](aD.Cards)
aF["Last card"](aD.LastCard)
aF["Dungeon energy"](aG and tostring(aG)or"not found")
aF.Gate(aD.Gate)
aF["Combat style"](g.combatStyleName()or"none found (type the name)")
end
end)()end






function g.parseMessages(aD)
local aE={}
for aF in tostring(aD):gmatch"[^|]+"do
local aG=trim(aF)
if aG~=""then aE[#aE+1]=aG end
end
return aE
end



function g.decorateChat(aD,aE,aF,aG,aH)
local aI=(aE~=""and(aE.." ")or"")..aD..(aF~=""and(" "..aF)or"")
if aG=="Number"then
aI=aI.." ["..aH(1000,9999).."]"
elseif aG=="Letters"then
local aJ={}
for aK=1,4 do aJ[aK]=string.char(aH(97,122))end
aI=aI.." ["..table.concat(aJ).."]"
end
return aI:sub(1,200)
end

do(function()
local aD={Sent=0,Index=0,Last="-",Method="-",Error="-",Next="-"}
local aE=Random.new()

local function sendRaw(aF)
local aG=svc"TextChatService"
local aH=false
pcall(function()aH=aG.ChatVersion==Enum.ChatVersion.TextChatService end)
if aH then
local aI=aG:FindFirstChild"TextChannels"
local aJ=aI and aI:FindFirstChild(l.ChatChannel=="Team"and"RBXTeam"or"RBXGeneral")
if not aJ then return false,"TextChannels."..(l.ChatChannel=="Team"and"RBXTeam"or"RBXGeneral").." not found"end
aD.Method="TextChatService"
local aK,aL=pcall(function()aJ:SendAsync(aF)end)
return aK,aK and nil or tostring(aL)
end
local aI=ai:FindFirstChild"DefaultChatSystemChatEvents"
local aJ=aI and aI:FindFirstChild"SayMessageRequest"
if not aJ then return false,"no chat remote found (SayMessageRequest)"end
aD.Method="legacy chat"
local aK,aL=pcall(function()aJ:FireServer(aF,l.ChatChannel=="Team"and"Team"or"All")end)
return aK,aK and nil or tostring(aL)
end

local function nextText()
local aF=g.parseMessages(l.ChatMessages)
if#aF==0 then return nil end
local aG
if l.ChatOrder=="Random"then aG=aE:NextInteger(1,#aF)
else
aD.Index=aD.Index%#aF+1
aG=aD.Index
end
return g.decorateChat(aF[aG],l.ChatPrefix,l.ChatSuffix,l.ChatTag,function(aH,aI)return aE:NextInteger(aH,aI)end)
end

local function sendOne()
local aF=nextText()
if not aF then aD.Error="no messages: type some separated by |"return false end
local aG,aH=sendRaw(aF)
if aG then
aD.Sent=aD.Sent+(1)
aD.Last=aF
aD.Error="-"
else
aD.Error=aH or"send failed"
end
return aG
end

task.spawn(function()
while g.Running do
if k.ChatSpam then
local aF=math.floor(l.ChatMax)
if aF>0 and aD.Sent>=aF then
k.ChatSpam=false
if t.ChatSpam then t.ChatSpam.Set(false,true)end
notify("Chat spammer","Reached "..aF.." messages, stopped","good")
else
for aG=1,math.floor(l.ChatBurst)do
if not(k.ChatSpam and g.Running)then break end
if not sendOne()then

k.ChatSpam=false
if t.ChatSpam then t.ChatSpam.Set(false,true)end
notify("Chat spammer stopped",aD.Error,"bad")
break
end
sleep(0.35)
end
local aG=l.ChatDelay+aE:NextNumber(0,l.ChatJitter)
local aH=os.clock()
while k.ChatSpam and g.Running and os.clock()-aH<aG do
aD.Next=string.format("%.1f s",aG-(os.clock()-aH))
task.wait(0.1)
end
end
else
aD.Next="-"
task.wait(0.2)
end
end
end)

local aF=g.tChat
aF:Section"Messages"
aF:Input{text="Messages (separate with |)",key="ChatMessages",placeholder="hello | join my server | gg"}
aF:Input{text="Prefix",key="ChatPrefix",placeholder="optional text before every message"}
aF:Input{text="Suffix",key="ChatSuffix",placeholder="optional text after every message"}
aF:Dropdown{text="Order",key="ChatOrder",options=function()return{"In order","Random"}end}
aF:Dropdown{text="Anti-duplicate tag",key="ChatTag",options=function()return{"None","Number","Letters"}end}
aF:Dropdown{text="Channel",key="ChatChannel",options=function()return{"All","Team"}end}
aF:Section"Timing"
aF:Slider{text="Delay between rounds",key="ChatDelay",min=1,max=60,step=0.5,suffix=" s"}
aF:Slider{text="Random extra delay",key="ChatJitter",min=0,max=20,step=0.5,suffix=" s"}
aF:Slider{text="Messages per round",key="ChatBurst",min=1,max=5,step=1}
aF:Slider{text="Stop after (0 = never)",key="ChatMax",min=0,max=500,step=1}
aF:Section"Control"
aF:Toggle{text="Chat spammer",flag="ChatSpam",desc="Stops by itself if sending fails"}
aF:Button{text="Send one now",callback=function()task.spawn(sendOne)end}
aF:Button{text="Reset counter",callback=function()aD.Sent=0 aD.Index=0 end}
aF:Section"Status"
local aG={}
for aH,aI in ipairs{"Sent","Last message","Next round in","Method","Last error"}do aG[aI]=aF:Info(aI)end
aF:Note"Short delays and repeated text get filtered or muted by the game's own chat limits; the tag option makes every line unique. Sending is checked only by the call not erroring, not by the message showing up."
g.refreshChat=function()
aG.Sent(aD.Sent)
aG["Last message"](aD.Last)
aG["Next round in"](aD.Next)
aG.Method(aD.Method)
aG["Last error"](aD.Error)
end
end)()end






do(function()
local aD={Status="Off",Target="-",TargetHp="-",Kills=0,Orig=setmetatable({},{__mode="k"})}

local function ignoredName(aE,aF)
local aG,aH=aE.Name:lower(),aE.DisplayName:lower()
for aI,aJ in ipairs(aF)do
if aG==aJ or aH==aJ then return true end
end
return false
end

local function candidates()
local aE=g.parsePriority(l.PvpIgnore)
local aF={}
for aG,aH in ipairs(aa:GetPlayers())do
if aH~=e and not ignoredName(aH,aE)then
local aI=aH.Character
local aJ=aI and aI:FindFirstChildOfClass"Humanoid"
local aK=aI and aI:FindFirstChild"HumanoidRootPart"
local aL=k.PvpSkipTeam and aH.Team~=nil and aH.Team==e.Team
if aJ and aK and aJ.Health>0 and not aL and not aI:FindFirstChildOfClass"ForceField"then
aF[#aF+1]={plr=aH,hum=aJ,hrp=aK,pos=aK.Position}
end
end
end
return aF
end

local function choose(aE)
local aF=candidates()
if l.PvpMode=="Selected player"then
for aG,aH in ipairs(aF)do
if aH.plr.Name==l.PvpPick then return aH end
end
return nil
end
if l.PvpMode=="Lowest health"then
local aG
for aH,aI in ipairs(aF)do
if(aI.pos-aE.Position).Magnitude<=l.PvpRange and(not aG or aI.hum.Health<aG.hum.Health)then aG=aI end
end
return aG
end
return(pickNearest(aF,aE.Position,l.PvpRange))
end

local function stand(aE)
if l.PvpStand=="Behind"then
local aF=aE.Position-aE.CFrame.LookVector*l.PvpDistance+Vector3.new(0,1.5,0)
return g.faceFlat(aF,aE.Position,aE.CFrame.LookVector)
end
return g.faceFlat(aE.Position+Vector3.new(0,l.PvpHeight,0),aE.Position,aE.CFrame.LookVector)
end

local function pvpStep()
local aE=getRoot()
if not aE then sleep(0.5)return end
local aF=choose(aE)
if not aF then
aD.Target,aD.TargetHp="-","-"
aD.Status=l.PvpMode=="Selected player"and"Selected player not available"or"No valid player in range"
sleep(0.5)
return
end
aD.Target=aF.plr.DisplayName.." (@"..aF.plr.Name..")"
aD.Status="Attacking"
local aG,aH=os.clock(),0
while g.Running and k.PvpFarm and os.clock()-aG<25 do
local aI=aF.plr.Character
local aJ=aI and aI:FindFirstChildOfClass"Humanoid"
local aK=aI and aI:FindFirstChild"HumanoidRootPart"
local aL=getRoot()
if not(aL and aJ and aK and aJ.Health>0)or aI:FindFirstChildOfClass"ForceField"then break end
aD.TargetHp=string.format("%d / %d",math.floor(aJ.Health),math.floor(aJ.MaxHealth))
local aM=stand(aK)
if(aL.Position-aM.Position).Magnitude>150 then
travel(aM,function()return k.PvpFarm end,l.LevelSpeed)
else
aL.CFrame=aM
aL.AssemblyLinearVelocity=Vector3.zero
end
if os.clock()>=aH then
attack(aK)
aH=os.clock()+math.max(l.AttackDelay,0.02)
end
ab.Heartbeat:Wait()
end
local aI=aF.plr.Character
local aJ=aI and aI:FindFirstChildOfClass"Humanoid"
if not aJ or aJ.Health<=0 then aD.Kills=aD.Kills+(1)end
end

task.spawn(function()
while g.Running do
if k.PvpFarm then
local aE,aF=pcall(pvpStep)
if not aE then
warn("[VoidHub] pvp error: "..tostring(aF))
sleep(1)
end
else
aD.Status="Off"
end
ab.Heartbeat:Wait()
end
end)

local aE=g.tPvp
aE:Section"Automation"
aE:Toggle{text="Hunt players",flag="PvpFarm",desc="Flies to the chosen player and attacks until they die",onChange=exclusive"PvpFarm"}
aE:Dropdown{text="Target",key="PvpMode",options=function()return{"Nearest","Lowest health","Selected player"}end}
aE:Dropdown{
text="Selected player",key="PvpPick",
options=function()
local aF={}
for aG,aH in ipairs(aa:GetPlayers())do
if aH~=e then table.insert(aF,aH.Name)end
end
table.sort(aF)
return aF
end,
}
aE:Toggle{text="Skip my own team",flag="PvpSkipTeam"}
aE:Input{text="Never attack (names, comma separated)",key="PvpIgnore",placeholder="friend1, friend2"}
aE:Dropdown{text="Stand position",key="PvpStand",options=function()return{"Above","Behind"}end}
aE:Slider{text="Height above target",key="PvpHeight",min=2,max=25,step=1,suffix=" studs"}
aE:Slider{text="Distance behind target",key="PvpDistance",min=2,max=15,step=1,suffix=" studs"}
aE:Slider{text="Search range",key="PvpRange",min=50,max=5000,step=50,suffix=" studs"}
aE:Slider{text="Travel speed",key="LevelSpeed",min=30,max=600,step=10,suffix=" st/s"}
g.speedMeter(aE,"LevelSpeed",100,180)
aE:Slider{text="Attack delay",key="AttackDelay",min=0.03,max=1,step=0.01,suffix=" s"}
aE:Section"Status"
local aF={}
for aG,aH in ipairs{"State","Target","Target health","Kills","Hits confirmed"}do aF[aH]=aE:Info(aH)end
aE:Note"Switch it off and it stops at once and stands you upright. Hits are only confirmed if the Hits confirmed row climbs; if it stays at 0 the remote attack is not accepted against players. Players with a force field, on your team (option) or on the ignore list are skipped."
g.refreshPvp=function()
aF.State(aD.Status)
aF.Target(aD.Target)
aF["Target health"](aD.TargetHp)
aF.Kills(aD.Kills)
aF["Hits confirmed"](an.Hits)
end
end)()end





j.MaterialSources={
["Magma Ore"]={"Military Soldier","Military Spy","Magma Admiral"},
["Angel Wings"]={"God's Guard","Shanda"},
["Radioactive Material"]={"Factory Staff"},
["Vampire Fang"]={"Vampire"},
["Demonic Wisp"]={"Demonic Soul"},Bones=
{"Reborn Skeleton","Living Zombie","Demonic Soul","Posessed Mummy"},
["Conjured Cocoa"]={"Cocoa Warrior","Chocolate Bar Battler"},
["Dragon Scale"]={"Dragon Crew Warrior","Dragon Crew Archer","Hydra Enforcer","Venomous Assailant"},Gunpowder=
{"Pistol Billionaire"},
["Fish Tail"]={"Fishman Warrior","Fishman Commando"},Ectoplasm=
{"Ship Deckhand","Ship Engineer","Ship Steward","Ship Officer"},
["Leather and Scrap Metal"]={"Pirate","Brute"},
}
j.HazardNames={"lava","magma"}



function g.hazardPush(aD,aE)
local aF=os.clock()
local aG=g.HazardCache
if aG and aF-aG.at<0.25 and(aG.center-aD).Magnitude<4 then return aG.push end
local aH=OverlapParams.new()
aH.FilterType=Enum.RaycastFilterType.Exclude
local aI={}
if getChar()then aI[#aI+1]=getChar()end
local aJ=ah:FindFirstChild(j.EnemyFolder)
if aJ then aI[#aI+1]=aJ end
aH.FilterDescendantsInstances=aI
aH.MaxParts=80
local aK,aL=Vector3.zero,0
local aM,aN=pcall(function()return ah:GetPartBoundsInRadius(aD,aE,aH)end)
if aM then
for aO,aP in ipairs(aN)do
local aQ=aP.Material==Enum.Material.CrackedLava or g.nameHasWord(aP.Name,j.HazardNames)
or(aP.Parent and g.nameHasWord(aP.Parent.Name,j.HazardNames))
if aQ then
local aR=Vector3.new(aD.X-aP.Position.X,0,aD.Z-aP.Position.Z)
aK=aK+((aR.Magnitude<0.1)and Vector3.new(1,0,0)or aR.Unit)
aL=aL+(1)
end
end
end
local aO
if aL>0 then
local aP=Vector3.new(aK.X,0,aK.Z)
aP=(aP.Magnitude<0.1)and Vector3.new(1,0,0)or aP.Unit
aO=aP*aE*0.8+Vector3.new(0,6,0)
end
g.HazardCache={at=aF,center=aD,push=aO}
return aO
end

do(function()
local aD={Status="Off",Target="-",Kills=0}

local function sourceSet()
local aE,aF={},false
local aG=g.parsePriority(l.MatCustom)
local aH={}
if#aG>0 then aH=aG
else
for aI,aJ in ipairs(j.MaterialSources[l.MatChoice]or{})do aH[#aH+1]=aJ:lower()end
end
for aI,aJ in ipairs(aH)do aE[aJ]=true aF=true end
return aE,aF,aH
end

local function matStep()
local aE=getRoot()
if not aE then sleep(0.5)return end
local aF,aG,aH=sourceSet()
if not aG then aD.Status="Pick a material or type enemy names"sleep(0.5)return end
local aI={}
for aJ,aK in ipairs(enemyCandidates"")do
if aF[aK.model.Name:lower()]then aI[#aI+1]=aK end
end
local aJ=pickNearest(aI,aE.Position,l.MatRange)
if not aJ then

local aK,aL
for aM,aN in ipairs(aH)do
local aO
for aP,aQ in ipairs(spawnEnemyNames())do
if aQ:lower()==aN then aO=findSpawn(aQ)end
end
if aO then
local aP=(aO.Position-aE.Position).Magnitude
if not aL or aP<aL then aK,aL=aO,aP end
end
end
if aK then
aD.Status="Flying to "..aK.Name
travel(aK.CFrame*CFrame.new(0,l.HoverHeight+4,0),function()return k.MatFarm end,l.LevelSpeed)
else
aD.Status="No source enemy or spawn found in this sea"
end
sleep(0.4)
return
end
local aK=aJ.model
aD.Target=aK.Name
aD.Status="Farming "..aK.Name local
aL, aM=(os.clock())
while g.Running and k.MatFarm do
local aN=aK:FindFirstChildOfClass"Humanoid"
local aO=aK:FindFirstChild"HumanoidRootPart"
local aP=getRoot()
aM=aN or aM
if not(aK.Parent and aN and aO and aN.Health>0 and aP)then break end
local aQ=g.faceFlat(aO.Position+Vector3.new(0,l.HoverHeight,0),aO.Position,aO.CFrame.LookVector)
if(aP.Position-aQ.Position).Magnitude>150 then
travel(aQ,function()return k.MatFarm end,l.LevelSpeed)
else
aP.CFrame=aQ
aP.AssemblyLinearVelocity=Vector3.zero
attack(aO)
end
ab.Heartbeat:Wait()
if os.clock()-aL>60 then break end
end
if aM and aM.Health<=0 then aD.Kills=aD.Kills+(1)end
end

task.spawn(function()
while g.Running do
if k.MatFarm then
local aE,aF=pcall(matStep)
if not aE then
g.lastErr="materials: "..tostring(aF)
sleep(0.03)
end
else
aD.Status="Off"
end
ab.Heartbeat:Wait()
end
end)

local aE=g.tMat
aE:Section"Material"
aE:Dropdown{
text="Material",key="MatChoice",
options=function()
local aF={}
for aG in pairs(j.MaterialSources)do aF[#aF+1]=aG end
table.sort(aF)
return aF
end,
}
aE:Input{text="Or custom enemy names (comma separated)",key="MatCustom",placeholder="overrides the dropdown"}
aE:Toggle{text="Farm material",flag="MatFarm",desc="Kills the source enemies, flying to their spawn when none are loaded",onChange=exclusive"MatFarm"}
aE:Dropdown{text="Weapon",key="Weapon",options=toolNames}
aE:Slider{text="Search range",key="MatRange",min=200,max=50000,step=100,suffix=" studs"}
aE:Slider{text="Hover height",key="HoverHeight",min=2,max=30,step=1,suffix=" studs"}
aE:Slider{text="Travel speed",key="LevelSpeed",min=30,max=600,step=10,suffix=" st/s"}
g.speedMeter(aE,"LevelSpeed",100,180)
aE:Section"Status"
local aF={}
for aG,aH in ipairs{"State","Target","Kills","Enemies used"}do aF[aH]=aE:Info(aH)end
aE:Note"The enemy list per material is recalled, not verified. If 'No source enemy or spawn found' shows, the material comes from other enemies in your sea: type their names in the custom box. Inventory counts are not read."
g.refreshMat=function()local
aG, aH, aI=sourceSet()
aF.State(aD.Status)
aF.Target(aD.Target)
aF.Kills(aD.Kills)
aF["Enemies used"](#aI>0 and table.concat(aI,", ")or"-")
end
end)()end







do(function()
local aD={Status="Off",Target="-",Kills=0,Leg=1,Seen="-"}

local function parseV3(aE)
local aF,aH,aI=tostring(aE or""):match"^%s*(-?[%d%.]+)%s*,%s*(-?[%d%.]+)%s*,%s*(-?[%d%.]+)%s*$"
aF,aH,aI=tonumber(aF),tonumber(aH),tonumber(aI)
if not(aF and aH and aI)then return nil end
return Vector3.new(aF,aH,aI)
end

local function nameTokens()
local aE={}
for aF in tostring(l.SeaNames):gmatch"[^,]+"do
aF=aF:lower():gsub("^%s+",""):gsub("%s+$","")
if aF~=""then aE[#aE+1]=aF end
end
return aE
end

local function findBeast(aE)
local aF=nameTokens()
if#aF==0 then return nil end
local aH={ah}
for aI,aJ in ipairs{"Enemies","SeaBeasts","SeaEvents"}do
local aK=ah:FindFirstChild(aJ)
if aK then aH[#aH+1]=aK end
end
local aI,aJ
for aK,aL in ipairs(aH)do
for aM,aN in ipairs(aL:GetChildren())do
if aN:IsA"Model"then
local aO=aN.Name:lower()
for aP,aQ in ipairs(aF)do
if aO:find(aQ,1,true)then
local aR=aN.PrimaryPart or aN:FindFirstChild"HumanoidRootPart"or aN:FindFirstChildWhichIsA("BasePart",true)
local aS=aN:FindFirstChildOfClass"Humanoid"
if aR and not(aS and aS.Health<=0)then
local aT=(aR.Position-aE).Magnitude
if aT<=l.SeaRange and(not aJ or aT<aJ)then aI,aJ=aN,aT end
end
break
end
end
end
end
end
return aI
end

local function nearestPart(aE,aF)
local aH=aD.cache
local aI=os.clock()
if not aH or aH.m~=aE or aI-aH.at>1 then
local aJ={}
for aK,aL in ipairs(aE:GetDescendants())do
if aL:IsA"BasePart"then
aJ[#aJ+1]=aL
if#aJ>=400 then break end
end
end
aH={m=aE,at=aI,list=aJ}
aD.cache=aH
end
local aJ,aK
for aL,aM in ipairs(aH.list)do
if aM.Parent then
local aN=(aM.Position-aF).Magnitude
if not aK or aN<aK then aJ,aK=aM,aN end
end
end
return aJ
end

local function fight(aE)
aD.Target=aE.Name
aD.Status="Fighting "..aE.Name
if aD.Notified~=aE then
aD.Notified=aE
aD.Seen=aE.Name
notify("Sea event",aE.Name.." found, fighting it","good")
end
local aF=os.clock()
while g.Running and k.SeaFarm do
local aH=getRoot()
if not(aH and aE.Parent)then break end
local aI=aE:FindFirstChildOfClass"Humanoid"
if aI and aI.Health<=0 then break end
local aJ=nearestPart(aE,aH.Position)
if not aJ then break end
local aK=g.faceFlat(aJ.Position+Vector3.new(0,l.SeaHeight,0),aJ.Position,aJ.CFrame.LookVector)
if(aH.Position-aK.Position).Magnitude>200 then
travel(aK,function()return k.SeaFarm end,l.SeaSpeed)
else
aH.CFrame=aK
aH.AssemblyLinearVelocity=Vector3.zero
attack(aJ)
attack(aJ)
end
ab.Heartbeat:Wait()
if os.clock()-aF>300 then break end
end
if not aE.Parent then aD.Kills=aD.Kills+1 end
aD.Target="-"
end

local function seaStep()
local aE=getRoot()
if not aE then sleep(0.5)return end
local aF=findBeast(aE.Position)
if aF then fight(aF)return end
local aH,aI=parseV3(l.SeaStart),parseV3(l.SeaEnd)
if not(aH and aI)then
aD.Status="Set the START and END of the sea first"
aD.Target="-"
sleep(0.4)
return
end
local aJ=(aD.Leg==1)and aI or aH
aD.Status=(aD.Leg==1)and"Sailing to the end of the sea"or"Sailing back to the start"
aD.Target="-"
local aK=0
while g.Running and k.SeaFarm do
local aL=getRoot()
if not aL then break end
local aM=aJ-aL.Position
local aN=aM.Magnitude
if aN<6 then
if aD.Leg==1 and not k.SeaLoop then
aD.Status="Reached the end of the sea"
if t.SeaFarm then t.SeaFarm.Set(false)end
else
aD.Leg=(aD.Leg==1)and 2 or 1
end
break
end
local aO=os.clock()
if aO>=aK then
aK=aO+0.4
if findBeast(aL.Position)then break end
end
local aP=math.min(ab.Heartbeat:Wait(),0.1)
local aQ=aL.Position+aM.Unit*math.min(l.SeaSpeed*aP,aN)
aL.CFrame=g.faceFlat(aQ,aJ,aL.CFrame.LookVector)
aL.AssemblyLinearVelocity=Vector3.zero
end
end

task.spawn(function()
while g.Running do
if k.SeaFarm then
local aE,aF=pcall(seaStep)
if not aE then
g.lastErr="sea: "..tostring(aF)
sleep(0.03)
end
else
aD.Status="Off"
end
ab.Heartbeat:Wait()
end
end)

local aE=g.tSea
aE:Section"Hunt"
aE:Toggle{text="Sail and hunt sea beasts",flag="SeaFarm",desc="Flies along the sea, then fights any sea beast it finds with your fighting style",onChange=exclusive"SeaFarm"}
aE:Toggle{text="Go back and forth",flag="SeaLoop",desc="Off: stops when it reaches the end of the sea"}
aE:Section"Sea path"
local aF=aE:Input{text="Start (x, y, z)",key="SeaStart",placeholder="stand at the start, press the button"}
aE:Button{text="Set START to my position",callback=function()
local aH=getRoot()
if not aH then return end
local aI=aH.Position
l.SeaStart=string.format("%.1f, %.1f, %.1f",aI.X,aI.Y,aI.Z)
aF.Text=l.SeaStart
scheduleSave()
end}
local aH=aE:Input{text="End (x, y, z)",key="SeaEnd",placeholder="stand at the end, press the button"}
aE:Button{text="Set END to my position",callback=function()
local aI=getRoot()
if not aI then return end
local aJ=aI.Position
l.SeaEnd=string.format("%.1f, %.1f, %.1f",aJ.X,aJ.Y,aJ.Z)
aH.Text=l.SeaEnd
scheduleSave()
end}
aE:Input{text="Sea beast names",key="SeaNames",placeholder="comma separated, part of the model name"}
aE:Slider{text="Sail speed",key="SeaSpeed",min=30,max=600,step=10,suffix=" st/s"}
aE:Slider{text="Hover height over the beast",key="SeaHeight",min=2,max=30,step=1,suffix=" studs"}
aE:Slider{text="Beast search range",key="SeaRange",min=200,max=10000,step=100,suffix=" studs"}
aE:Section"Status"
local aI={}
for aJ,aK in ipairs{"State","Target","Beasts finished","Last seen"}do aI[aK]=aE:Info(aK)end
aE:Note"Stand on the boat or water at one end of the sea and press Set START, then fly to the other end and press Set END (keep the same height). The farm uses your fighting style automatically. The sea beast's model name is a guess: if it is never found, type the real name part in 'Sea beast names'."
g.refreshSea=function()
aI.State(aD.Status)
aI.Target(aD.Target)
aI["Beasts finished"](aD.Kills)
aI["Last seen"](aD.Seen)
end
end)()end







do(function()
local aD=game:GetService"CollectionService"
local aE={Status="Off",Target="-",Boxes=0,Kills=0,Skip=setmetatable({},{__mode="k"}),WpIdx=1,Spawned=setmetatable({},{__mode="k"}),Body=setmetatable({},{__mode="k"}),Parts=setmetatable({},{__mode="k"}),Known={["present thief"]=true,["evil elf"]=true},BoxPos=nil,BoxAt=0,Learned=0}
g.CandyState=aE

local function boxCandidates()
local aF={}
local aH=os.clock()
local function consider(aI,aJ)
if not aI or(aE.Skip[aI]or 0)>=aH then return end
if not aJ or not aJ.Parent or not aJ:IsA"BasePart"then return end
if aJ.Transparency>=1 then return end
aE.Body[aI]=aJ
aF[#aF+1]={kind="box",model=aI,part=aJ,pos=aJ.Position}
end
local function fromFolder(aI)
if not aI then return end
for aJ,aK in ipairs(aI:GetChildren())do
local aL=aE.Body[aK]
if not(aL and aL.Parent)then
aL=aK:FindFirstChild("BoxBody",true)or aK:FindFirstChild("BoxLid",true)or aK:FindFirstChildWhichIsA("BasePart",true)
end
consider(aK,aL)
end
end
fromFolder(ah:FindFirstChild"ChristmasGiftBoxes")
fromFolder(ah:FindFirstChild"ChristmasGiftSacks")
if#aF==0 then
local aI=ah:FindFirstChild"ChristmasGiftSacks"
if aI then
local aJ={}
for aK,aL in ipairs(aI:GetDescendants())do
if aL:IsA"BasePart"and(aL.Name=="BoxBody"or aL.Name=="BoxLid")then
local aM=aL:FindFirstAncestorOfClass"Model"or aL
if not aJ[aM]then
aJ[aM]=true
consider(aM,aL)
end
end
end
end
end
return aF
end



local function watchEnemies()
local aF=ah:FindFirstChild(j.EnemyFolder)
while g.Running and not aF do
task.wait(1)
aF=ah:FindFirstChild(j.EnemyFolder)
end
if not aF then return end
track(aF.ChildAdded:Connect(function(aH)
if not aH:IsA"Model"then return end
task.wait(0.25)
local aI=aH.Parent and aH:FindFirstChild"HumanoidRootPart"
if aI and aE.BoxPos and os.clock()-aE.BoxAt<12 and(aI.Position-aE.BoxPos).Magnitude<120 then
aE.Spawned[aH]=true
aE.Learned=aE.Learned+(1)
end
end))
end
task.spawn(watchEnemies)

local function enemyList()

local aF,aH={},false
for aI,aJ in ipairs(g.parsePriority(l.CandyEnemyNames))do aF[aJ]=true aH=true end
local aI={}
for aJ,aK in ipairs(enemyCandidates"")do
local aL
if k.CandyAnyEnemy then aL=(not aH)or aF[aK.model.Name:lower()]
else aL=aE.Spawned[aK.model]or aE.Known[aK.model.Name:lower()]end
local aM=aL and aK.model:FindFirstChildOfClass"Humanoid"
if aM and aM.Health>0 then
aI[#aI+1]={kind="enemy",model=aK.model,pos=aK.pos}
end
end
return aI
end


local function hitParts(aF)
local aH=aE.Parts[aF]
local aI=not aH or os.clock()-aH.at>1
if aH and not aI then
for aJ,aK in ipairs(aH.list)do
if not aK.Parent then aI=true break end
end
end
if aI then
local aJ={}
for aK,aL in ipairs(aF:GetDescendants())do
if aL:IsA"BasePart"and aD:HasTag(aL,"M1HitRegistry")then aJ[#aJ+1]=aL end
end
aH={at=os.clock(),list=aJ}
aE.Parts[aF]=aH
end
return aH.list
end



local aF=0
local function holdWeapon()
local aH=getChar()
local aI=getHum()
if not aH or not aI then return nil end

local aJ=e:FindFirstChildOfClass"Backpack"
local aK=aH:FindFirstChild"Combat"or(aJ and aJ:FindFirstChild"Combat")
local aL=(not k.CandyStyle and l.Weapon~=""and l.Weapon)or(aK and"Combat")or g.combatStyleName()or""
local aM=aH:FindFirstChildOfClass"Tool"
if aL~=""and(not aM or aM.Name~=aL)and os.clock()-aF>1.5 then
aF=os.clock()
local aN=e:FindFirstChildOfClass"Backpack"
local aO=aN and aN:FindFirstChild(aL)
if aO and aO:IsA"Tool"then g.gameEquip(aI,aO)end
aM=aH:FindFirstChildOfClass"Tool"
elseif not aM and os.clock()-aF>1.5 then
aF=os.clock()
local aN=e:FindFirstChildOfClass"Backpack"
local aO=aN and aN:FindFirstChildOfClass"Tool"
if aO then g.gameEquip(aI,aO)end
aM=aH:FindFirstChildOfClass"Tool"
end
return aM
end

local aH=0
local function pressM1()
if os.clock()-aH<0.06 then return end
aH=os.clock()
local aI=holdWeapon()
if aI and g.handsAllowed()then pcall(aI.Activate,aI)end
end



local function boxBurst(aI)
if not aI or#aI==0 then return end
if not g.ensureBFNet()then return end
local aJ=aI[1]
local aK={}
for aL=1,math.min(#aI,8)do
local aM=aI[aL]
local aN=aM.Parent
while aN and not aN:IsA"Model"do aN=aN.Parent end
aK[#aK+1]={aN or aM,aM}
end
pcall(function()
g.netAtk:FireServer(0.5,1)
for aL=1,3 do
g.netHit:FireServer(aJ,aK)
end
end)
if k.ForgeHit and g.hlForgeParts then
pcall(g.hlForgeParts,aI,8)
end
end

local function fireHit(aI)

netAttack(aI)
end

local function candyStep()
local aI=getRoot()
if not aI then sleep(0.5)return end
local aJ={}
if k.CandyBoxes then for aK,aL in ipairs(boxCandidates())do aJ[#aJ+1]=aL end end
if k.CandyKill then for aK,aL in ipairs(enemyList())do aJ[#aJ+1]=aL end end

local aK={}
for aL,aM in ipairs(aJ)do
if aM.kind=="enemy"and(aM.pos-aI.Position).Magnitude<=80 then aK[#aK+1]=aM end
end
local aL=pickNearest(aK,aI.Position,80)or pickNearest(aJ,aI.Position,l.CandyRange)
if not aL then
if k.CandyScan and g.chestWaypoints then
g.cwp2=g.cwp2 or g.chestWaypoints()
if#g.cwp2>0 then
if aE.WpIdx>#g.cwp2 then aE.WpIdx=1 end
local aM=g.cwp2[aE.WpIdx]
aE.WpIdx=aE.WpIdx+(1)
aE.Status=string.format("Nothing loaded, scanning %d/%d",aE.WpIdx-1,#g.cwp2)
travel(CFrame.new(aM),function()return k.CandyFarm end,l.ChestSpeed)
sleep(0.35)
return
end
end
aE.Status="No gift box or candy enemy loaded in range"
aE.Target="-"
sleep(0.2)
return
end

local aM,aN,aO=os.clock(),0,1
local aP,aQ=0
aE.Target=aL.model.Name
aE.Status=(aL.kind=="box"and"Breaking "or"Fighting ")..aL.model.Name
local aR=false
local aS
while g.Running and k.CandyFarm do
local aT=getRoot()
local aU=aL.model
if not(aU.Parent and aT)then aR=true break end

if aL.kind=="box"and k.CandyKill then
local aV=false
for aW,aX in ipairs(enemyList())do
if(aX.pos-aT.Position).Magnitude<=80 then aV=true break end
end
if aV then
aE.Status="Enemy spawned — switching"
break
end
end
local aV,aW,aX
if aL.kind=="box"then
aE.BoxPos,aE.BoxAt=aL.pos,os.clock()
local aY=hitParts(aU)
aX=aY
if#aY==0 then aR=true break end
aO=(math.floor((os.clock()-aM)/0.15)%#aY)+1
aV=aY[aO]
aW=aV.Position
else
local aY=aU:FindFirstChildOfClass"Humanoid"
aV=aU:FindFirstChild"HumanoidRootPart"
aS=aY or aS
if not(aY and aV and aY.Health>0)then break end
aW=aV.Position
end
local aY=Vector3.new(0,l.CandyHeight,l.CandyDistance)
local aZ=g.faceFlat(aW+aY,aW,Vector3.zAxis)
if(aT.Position-aZ.Position).Magnitude>150 then
travel(aZ,function()return k.CandyFarm end,l.LevelSpeed)
else
aT.CFrame=aZ
aT.AssemblyLinearVelocity=Vector3.zero
if aL.kind=="box"then
if os.clock()>=aN then
pressM1()
boxBurst(aX)
aN=os.clock()+l.CandyBoxDelay
end
elseif os.clock()>=aN then
fireHit(aV)
if k.MultiHit and not k.CandyMulti then pcall(g.hlSend,aV,aV.Position)end
if aL.kind=="enemy"and k.CandyMulti then

if os.clock()-aP>0.3 then
aP=os.clock()
aQ=nil
local a_=40
for a0,a1 in ipairs(enemyList())do
if a1.model~=aL.model then
local a2=(a1.pos-aT.Position).Magnitude
if a2<a_ then aQ,a_=a1.model,a2 end
end
end
end
local a_=aQ and aQ.Parent and aQ:FindFirstChild"HumanoidRootPart"
if a_ then netAttack(a_)end
end
aN=os.clock()
end
end
ab.Heartbeat:Wait()
if os.clock()-aM>4 and hitsSince(aM)==0 then
aE.Status="No hit confirmations from Remotes.Combo on "..aL.model.Name
end
local a_=aL.kind=="box"and 10 or 60
if os.clock()-aM>a_ then
if aL.kind=="box"then aE.Skip[aL.model]=os.clock()+30 end
break
end
end
if aL.kind=="box"then
if aR then aE.Boxes=aE.Boxes+(1)end
elseif aS and aS.Health<=0 then
aE.Kills=aE.Kills+(1)
end
end

task.spawn(function()
while g.Running do
if k.CandyFarm then
local aI,aJ=pcall(candyStep)
if not aI then
g.lastErr="candy farm: "..tostring(aJ)
sleep(0.03)
end
else
aE.Status="Off"
end
ab.Heartbeat:Wait()
end
end)






local aI,aJ=Vector3.new(182,36,-3820),Vector3.new(402,26,-3651)
local aK={Stage=0,Status="Off"}

local function talkTreeElf()
local aL=ah:FindFirstChild"NPCs"
local aM=aL and aL:FindFirstChild"Tree Elf"
local aN=ai:FindFirstChild"Remotes"
local aO=aN and aN:FindFirstChild"OnTalkToNPC"
if not(aM and aO)then return false,"Tree Elf or OnTalkToNPC is not loaded here (fly closer first)"end
aO:FireServer(aM)
return true
end

local function krampusStep()
local aL=function()return k.KrampusAuto end
if aK.Stage==0 then
aK.Status="Flying to the Tree Elf"
if not travel(CFrame.new(aI+Vector3.new(0,3,0)),aL,l.LevelSpeed)then return end
sleep(0.6)
local aM,aN=talkTreeElf()
if not aM then aK.Status=aN sleep(2)return end
aK.Stage=1
if t.CandyBoxes then t.CandyBoxes.Set(true,true)end
if t.CandyFarm then t.CandyFarm.Set(true)end
aK.Status="Talked to the Tree Elf, farming boxes"
elseif aK.Stage==1 then
aK.Status="Farming boxes: press 'I have everything' when you have 10 stockings and 30 ornaments"
if not k.CandyFarm then aK.Status=aK.Status.." (Farm candy is off)"end
sleep(1)
elseif aK.Stage==2 then
if t.CandyFarm and k.CandyFarm then t.CandyFarm.Set(false)end
aK.Status="Back to the Tree Elf to summon"
if not travel(CFrame.new(aI+Vector3.new(0,3,0)),aL,l.LevelSpeed)then return end
sleep(0.6)
talkTreeElf()
aK.Status="Flying to Krampus"
travel(CFrame.new(aJ+Vector3.new(0,5,0)),aL,l.LevelSpeed)
aK.Status="At Krampus: fight it yourself (summon step is an assumption)"
aK.Stage=3
if t.KrampusAuto then t.KrampusAuto.Set(false,true)end
end
end

task.spawn(function()
while g.Running do
if k.KrampusAuto then
local aL,aM=pcall(krampusStep)
if not aL then aK.Status="error: "..tostring(aM)warn("[VoidHub] krampus: "..tostring(aM))sleep(1)end
elseif aK.Status~="Off"and aK.Stage~=3 then
aK.Status="Off"
end
ab.Heartbeat:Wait()
end
end)

local aL=g.tCandy
aL:Section"Candy farm"
aL:Toggle{text="Farm candy",flag="CandyFarm",desc="Breaks gift boxes and kills candy enemies, nearest first",onChange=exclusive"CandyFarm"}
aL:Toggle{text="Break gift boxes",flag="CandyBoxes"}
aL:Toggle{text="Kill enemies spawned by boxes",flag="CandyKill",desc="Enemies that appear next to a box right after you hit it"}
aL:Toggle{text="Scan the map when nothing is loaded",flag="CandyScan",desc="Flies through island points of the mob database (first sea coordinates only)"}
aL:Toggle{text="Always use my fighting style",flag="CandyStyle",desc="Equips your fighting style instead of the weapon below"}
aL:Dropdown{text="Weapon (only when the switch above is off)",key="Weapon",options=toolNames}
aL:Slider{text="Search range",key="CandyRange",min=200,max=50000,step=100,suffix=" studs"}
aL:Slider{text="Box hit delay (0 = every frame)",key="CandyBoxDelay",min=0,max=0.5,step=0.01,suffix=" s"}
aL:Slider{text="Height above box",key="CandyHeight",min=0,max=15,step=0.5,suffix=" studs"}
aL:Slider{text="Distance to box",key="CandyDistance",min=1,max=10,step=0.5,suffix=" studs"}
aL:Slider{text="Hover height (enemies)",key="HoverHeight",min=2,max=30,step=1,suffix=" studs"}
aL:Slider{text="Travel speed",key="LevelSpeed",min=30,max=600,step=10,suffix=" st/s"}
g.speedMeter(aL,"LevelSpeed",100,180)
aL:Section"Krampus boss"
local aM={}
for aN,aO in ipairs{"Quest giver: Tree Elf (182, 36, -3820)","Krampus boss: (402, 26, -3651)","Krampus state"}do aM[aO]=aL:Info(aO)end
aM["Quest giver: Tree Elf (182, 36, -3820)"]"182, 36, -3820"
aM["Krampus boss: (402, 26, -3651)"]"402, 26, -3651"
aL:Toggle{text="Krampus helper",flag="KrampusAuto",desc="Flies to the Tree Elf, talks once, farms gift boxes until you have 10 stockings and 30 ornaments, then talks again and flies to Krampus",
onChange=function(aN)
if aN then
aK.Stage=0 aK.Status="Starting"
else
aK.Status="Off"
if t.CandyFarm and k.CandyFarm then t.CandyFarm.Set(false)end
if t.CandyBoxes and k.CandyBoxes then t.CandyBoxes.Set(false,true)end
end
end}
aL:Button{text="Fly to the Tree Elf",callback=function()
task.spawn(function()travel(CFrame.new(aI+Vector3.new(0,3,0)),function()return true end,l.LevelSpeed)end)
end}
aL:Button{text="Talk to the Tree Elf (once)",callback=function()
local aN,aO=talkTreeElf()
notify("Krampus",aN and"Talked to the Tree Elf"or aO,aN and"good"or"warn")
end}
aL:Button{text="Fly to Krampus",callback=function()
task.spawn(function()travel(CFrame.new(aJ+Vector3.new(0,5,0)),function()return true end,l.LevelSpeed)end)
end}
aL:Button{text="I have everything: talk and fly to Krampus",callback=function()
aK.Stage=2
if t.KrampusAuto and not k.KrampusAuto then t.KrampusAuto.Set(true,true)end
notify("Krampus","Going to the Tree Elf, then Krampus","good")
end}
aL:Note"The coordinates and the Tree Elf call come from your notes. The helper farms boxes until you press the I have everything button. How Krampus is summoned is an assumption: talking to the Tree Elf again."
aL:Section"Status"
local aN={}
for aO,aP in ipairs{"State","Target","Boxes broken","Enemies killed","Box enemies seen","Boxes loaded","Hit relay"}do aN[aP]=aL:Info(aP)end
aL:Note"Candies go straight to your inventory, so no pickup is needed. Boxes only exist where they are streamed in near you: if 'Boxes loaded' stays 0, fly around or turn on the map scan. If a box never breaks, the status skips it after 8 seconds; check that the Combat tab hit token matches Simple Spy."
g.refreshCandy=function()
do
aM["Quest giver: Tree Elf (182, 36, -3820)"]"182, 36, -3820"
aM["Krampus boss: (402, 26, -3651)"]"402, 26, -3651"
aM["Krampus state"](aK.Status)
end
aN.State(aE.Status)
aN.Target(aE.Target)
aN["Boxes broken"](aE.Boxes)
aN["Enemies killed"](aE.Kills)
aN["Box enemies seen"](aE.Learned)
aN["Hit relay"](g.hlStatus().."; hits sent "..tostring(g.hl.hits))
local aO=ah:FindFirstChild"ChristmasGiftBoxes"
aN["Boxes loaded"](aO and#aO:GetChildren()or 0)
end
end)()end





do(function()
local aD={Status="Off",Target="-",Kills=0}
local aE={
["Cake Land enemies"]={"cookie crafter","cake guard","baking staff","head baker"},
["Conjured Cocoa enemies"]={"cocoa warrior","chocolate bar battler"},
["Boss (Cake Prince / Dough King)"]={"cake prince","dough king"},
}
local aF={"Cake Land enemies","Conjured Cocoa enemies","Boss (Cake Prince / Dough King)"}

local function wanted()
local aH=g.parsePriority(l.KatCustom)
if#aH==0 then aH=aE[l.KatMode]or{}end
return aH
end
local function matches(aH,aI)
aH=aH:lower()
for aJ,aK in ipairs(aI)do
if aH:find(aK,1,true)then return true end
end
return false
end

local function katStep()
local aH=getRoot()
if not aH then sleep(0.5)return end
local aI=wanted()
if#aI==0 then aD.Status="Pick a mode or type enemy names"sleep(0.5)return end
local aJ={}
for aK,aL in ipairs(enemyCandidates"")do
if matches(aL.model.Name,aI)then aJ[#aJ+1]=aL end
end
local aK=l.KatMode==aF[3]and#g.parsePriority(l.KatCustom)==0
local aL=pickNearest(aJ,aH.Position,l.KatRange)
if not aL then

local aM,aN
for aO,aP in ipairs(spawnEnemyNames())do
if matches(aP,aI)then
local aQ=findSpawn(aP)
if aQ then
local aR=(aQ.Position-aH.Position).Magnitude
if not aN or aR<aN then aM,aN=aQ,aR end
end
end
end
if aM then
aD.Status="Flying to "..aM.Name
travel(aM.CFrame*CFrame.new(0,l.HoverHeight+4,0),function()return k.KatFarm end,l.LevelSpeed)
elseif aK then
aD.Status="Boss not loaded: summon it with drip_mama and enter the portal"
else
aD.Status="No matching enemy or spawn marker found (are you on Cake Land / Chocolate Land?)"
end
sleep(0.5)
return
end
local aM=aL.model
aD.Target=aM.Name
aD.Status="Fighting "..aM.Name
local aN,aO=(os.clock())
local aP=aK and 900 or 60
while g.Running and k.KatFarm do
local aQ=aM:FindFirstChildOfClass"Humanoid"
local aR=aM:FindFirstChild"HumanoidRootPart"
local aS=getRoot()
aO=aQ or aO
if not(aM.Parent and aQ and aR and aQ.Health>0 and aS)then break end
local aT=g.faceFlat(aR.Position+Vector3.new(0,l.HoverHeight,0),aR.Position,aR.CFrame.LookVector)
if(aS.Position-aT.Position).Magnitude>150 then
travel(aT,function()return k.KatFarm end,l.LevelSpeed)
else
aS.CFrame=aT
aS.AssemblyLinearVelocity=Vector3.zero
attack(aR)
end
ab.Heartbeat:Wait()
if os.clock()-aN>aP then break end
end
if aO and aO.Health<=0 then aD.Kills=aD.Kills+(1)end
end

task.spawn(function()
while g.Running do
if k.KatFarm then
local aH,aI=pcall(katStep)
if not aH then
g.lastErr="katakuri: "..tostring(aI)
sleep(0.03)
end
else
aD.Status="Off"
end
ab.Heartbeat:Wait()
end
end)


local function findMama()
local aH="drip_mama"
for aI,aJ in ipairs{ah:FindFirstChild(j.NpcFolder),ah}do
if aJ then
for aK,aL in ipairs(aJ:GetChildren())do
if aL.Name:lower():find(aH,1,true)and(aL:IsA"Model"or aL:IsA"BasePart")then return aL end
end
end
end
return nil
end
local function mamaCFrame(aH)
local aI,aJ=pcall(function()return aH:IsA"Model"and aH:GetPivot()or aH.CFrame end)
return aI and aJ or nil
end

local aH=g.tKat
aH:Section"Farm"
aH:Dropdown{text="What to farm",key="KatMode",options=function()return aF end}
aH:Input{text="Or custom enemy names (comma separated)",key="KatCustom",placeholder="overrides the mode"}
aH:Toggle{text="Start farming",flag="KatFarm",desc="Nearest matching enemy first, flies to its spawn when none is loaded",onChange=exclusive"KatFarm"}
aH:Dropdown{text="Weapon",key="Weapon",options=toolNames}
aH:Slider{text="Search range",key="KatRange",min=200,max=50000,step=100,suffix=" studs"}
aH:Slider{text="Hover height",key="HoverHeight",min=2,max=30,step=1,suffix=" studs"}
aH:Slider{text="Travel speed",key="LevelSpeed",min=30,max=600,step=10,suffix=" st/s"}
g.speedMeter(aH,"LevelSpeed",100,180)
aH:Section"drip_mama"
aH:Button{text="Teleport to drip_mama",callback=function()
local aI=findMama()
local aJ=aI and mamaCFrame(aI)
if not aJ then
notify("Katakuri","drip_mama is not loaded. Fly to Cake Land (Sea of Treats) first.","warn")
return
end
teleportTo(CFrame.new(aJ.Position+Vector3.new(0,3,6)),"drip_mama")
end}
aH:Button{text="Talk to drip_mama (when next to her)",callback=function()
local aI=findMama()
if not aI then notify("Katakuri","drip_mama is not loaded","warn")return end
local aJ=aI:FindFirstChildWhichIsA("ProximityPrompt",true)
local aK=aI:FindFirstChildWhichIsA("ClickDetector",true)
if aJ and type(fireproximityprompt)=="function"then
pcall(fireproximityprompt,aJ)
notify("Katakuri","Prompt triggered. Pick the dialogue option yourself.","good")
elseif aK and type(fireclickdetector)=="function"then
pcall(fireclickdetector,aK)
notify("Katakuri","Click sent. Pick the dialogue option yourself.","good")
else
notify("Katakuri","No prompt or click function available: press the NPC's prompt yourself","warn")
end
end}
aH:Section"Status"
local aI={}
for aJ,aK in ipairs{"State","Target","Kills this session","drip_mama"}do aI[aK]=aH:Info(aK)end
g.refreshKat=function()
aI.State(aD.Status)
aI.Target(aD.Target)
aI["Kills this session"](aD.Kills)
aI.drip_mama(findMama()and"loaded"or"not loaded")
end
aH:Section"Katakuri V1 (Cake Prince)"
aH:Note"No special items. 1) Go to Cake Land (Sea of Treats, third sea). 2) Talk to drip_mama behind the Cake Quest Giver to see the kills left (starts at 500, shared by the whole server). 3) Kill 500 Cake Land enemies: Cookie Crafters, Cake Guards, Baking Staff, Head Bakers (mode 'Cake Land enemies'). 4) At zero, talk to drip_mama again: the screen shakes and a portal opens behind her. 5) Walk into the portal to fight Cake Prince (mode 'Boss')."
aH:Section"Katakuri V2 (Dough King)"
aH:Note"Needed for the Mirror Fractal and the Red Key. 1) Farm 10 Conjured Cocoa from Cocoa Warriors and Chocolate Bar Battlers on Chocolate Land (mode 'Conjured Cocoa enemies'). 2) Get a God's Chalice: Elite Pirate drop (2%), Haunted Castle gravestone at night (1%), or chests in a server at least 4 hours old. 3) Bring the chalice and 10 Conjured Cocoa to the Sweet Crafter on Chocolate Land (behind the Door of Time) to craft a Sweet Chalice. 4) Kill 500 Cake Land enemies and keep the chalice safe: do not die, switch teams or leave the server. 5) HOLD the Sweet Chalice and talk to drip_mama yourself; if someone without a chalice talks to her, the normal Cake Prince spawns. 6) Walk through the portal behind her to fight the Dough King."
aH:Note"Not automated: the drip_mama dialogue choice, crafting, holding the chalice and entering the portal (their remotes and names are not known to me). The enemy and NPC names come from the guide text, so if 'No matching enemy' shows, type the real names in the custom box. Progress counters and your Conjured Cocoa count are not read."
end)()end



do(function()
function g.bringEnemies()
local aD=getRoot()
local aE=ah:FindFirstChild(j.EnemyFolder)
if not aD or not aE then return 0 end
if type(sethiddenproperty)=="function"then
pcall(sethiddenproperty,e,"SimulationRadius",math.huge)
end
local aF=aD.Position-Vector3.new(0,l.BringDown,0)
local aH=0
for aI,aJ in ipairs(aE:GetChildren())do
if aH>=30 then break end
if aJ:IsA"Model"then
local aK=aJ:FindFirstChildOfClass"Humanoid"
local aL=aJ:FindFirstChild"HumanoidRootPart"
if aK and aL and aK.Health>0 and(aL.Position-aD.Position).Magnitude<=l.BringEnemyRange then
aH=aH+(1)
local aM=aH*2.4
aL.CFrame=CFrame.new(aF+Vector3.new(math.cos(aM)*2.5,0,math.sin(aM)*2.5))
aL.AssemblyLinearVelocity=Vector3.zero
end
end
end
return aH
end
end)()end




j.StatNames={Melee="Melee",Fruit="Demon Fruit",Defense="Defense",Sword="Sword",Gun="Gun"}
j.StatOrder={"Melee","Fruit","Defense","Sword","Gun"}
j.StatPointsNames={"Points","StatPoints","AvailablePoints"}


function g.splitPoints(aD,aE,aF)
local aH=0
for aI,aJ in ipairs(aF)do aH=aH+(math.max(aE[aJ]or 0,0))end
local aI={}
if aD<=0 or aH<=0 then return aI end
local aJ,aK=0,{}
for aL,aM in ipairs(aF)do
local aN=math.max(aE[aM]or 0,0)
local aO=aD*aN/aH
local aP=math.floor(aO)
aI[aM]=aP
aJ=aJ+(aP)
table.insert(aK,{n=aM,r=aO-aP,w=aN})
end
table.sort(aK,function(aL,aM)
if aL.r~=aM.r then return aL.r>aM.r end
return aL.n<aM.n
end)
local aL=1
while aJ<aD do
local aM=aK[aL]
if aM.w>0 then
aI[aM.n]=aI[aM.n]+(1)
aJ=aJ+(1)
end
aL=aL%#aK+1
end
return aI
end

do(function()
local aD={Status="Off",Last="-",Fails=0}
local function pointsValue()
for aE,aF in ipairs{"Data","leaderstats"}do
local aH=e:FindFirstChild(aF)
if aH then
for aI,aJ in ipairs(j.StatPointsNames)do
local aK=aH:FindFirstChild(aJ)
if aK and aK:IsA"ValueBase"and tonumber(aK.Value)then return aK end
end
end
end
return nil
end

local function distribute()
local aE=pointsValue()
if not aE then aD.Status="No unspent-points value found under Data or leaderstats"return false end
local aF=math.floor(tonumber(aE.Value)or 0)
if aF<math.max(l.StatMinPoints,1)then aD.Status="Waiting for points ("..aF..")"return true end
local aH=g.splitPoints(aF,{
Melee=l.StatWMelee,Fruit=l.StatWFruit,Defense=l.StatWDefense,
Sword=l.StatWSword,Gun=l.StatWGun,
},j.StatOrder)
local aI=false
for aJ,aK in ipairs(j.StatOrder)do
local aL=aH[aK]
if aL and aL>0 and g.Running then
aI=true
local aM=tonumber(aE.Value)or 0
aD.Status=string.format("Adding %d to %s",aL,aK)
task.spawn(callComm,"AddPoint",j.StatNames[aK],aL)
local aN=os.clock()
while g.Running and os.clock()-aN<2 and(tonumber(aE.Value)or 0)>=aM do task.wait(0.1)end
local aO=tonumber(aE.Value)or 0
if aO<aM then
aD.Fails=0
aD.Last=string.format("%s +%d (points %d -> %d)",aK,aM-aO,aM,aO)
else
aD.Fails=aD.Fails+(1)
aD.Last=aK..": points did not change, call unverified"
if aD.Fails>=3 then return false end
end
end
end
if not aI then aD.Status="All weights are 0"end
return true
end

task.spawn(function()
while g.Running do
if k.AutoStats then
local aE,aF=pcall(distribute)
if not aE or aF==false then
k.AutoStats=false
if t.AutoStats then t.AutoStats.Set(false,true)end
aD.Status=aE and"Stopped: the server did not accept AddPoint"or("Error "..tostring(aF))
notify("Auto stats",aD.Status,"bad")
aD.Fails=0
end
sleep(2)
else
aD.Status="Off"
sleep(0.5)
end
end
end)

local aE=g.tStats
aE:Section"Automation"
aE:Toggle{text="Auto distribute stat points",flag="AutoStats",desc="Splits new points by the weights below"}
aE:Slider{text="Melee weight",key="StatWMelee",min=0,max=100,step=1}
aE:Slider{text="Blox fruit weight",key="StatWFruit",min=0,max=100,step=1}
aE:Slider{text="Defense weight",key="StatWDefense",min=0,max=100,step=1}
aE:Slider{text="Sword weight",key="StatWSword",min=0,max=100,step=1}
aE:Slider{text="Gun weight",key="StatWGun",min=0,max=100,step=1}
aE:Slider{text="Minimum points before spending",key="StatMinPoints",min=1,max=50,step=1}
aE:Button{text="Distribute now",callback=function()task.spawn(function()safe(distribute)end)end}
aE:Section"Status"
local aF={}
for aH,aI in ipairs{"State","Unspent points","Last result"}do aF[aI]=aE:Info(aI)end
aE:Note"Weights are shares, not points: 34/33/33 gives about a third each. For a sword build, raise Sword and set Blox fruit to 0. The AddPoint call and the points value are recalled, not captured; if the points do not drop, auto stats turns itself off after 3 tries."
g.refreshStats=function()
local aH=pointsValue()
aF.State(aD.Status)
aF["Unspent points"](aH and fmtNum(aH.Value)or"not found")
aF["Last result"](aD.Last)
end
end)()end





j.ShopCall=nil
j.Shop={
{cat="Swords",items={"Cutlass","Katana","Iron Mace","Duel Katana","Triple Katana","Pipe","Dual-Headed Blade","Soul Cane","Bisento"}},
{cat="Guns",items={"Slingshot","Musket","Flintlock","Refined Slingshot","Dual Flintlock","Cannon","Bazooka"}},
{cat="Accessories",items={"Black Cape","Pink Coat","Tomoe Ring","Swordsman Hat"}},
}

do(function()
local aD,aE,aF={},false,false
local aH

local function show()
aH(#aD>0 and table.concat(aD,"\n")or"Nothing bought yet.")
end
local function beli()
for aI,aJ in ipairs{"Data","leaderstats"}do
local aK=e:FindFirstChild(aJ)
local aL=aK and aK:FindFirstChild"Beli"
if aL and aL:IsA"ValueBase"and tonumber(aL.Value)then return tonumber(aL.Value)end
end
return nil
end
local function itemsOf(aI)
for aJ,aK in ipairs(j.Shop)do
if aK.cat==aI then return aK.items end
end
return{}
end

local function buy(aI)
local aJ=beli()
local aK,aL,aM=false,false
task.spawn(function()
aL,aM=pcall(function()
if j.ShopCall then return j.ShopCall(aI)end
local aN=findRemote(j.QuestRemotePath)
if not aN then error"CommF_ not found"end
if aN.ClassName=="RemoteFunction"then return aN:InvokeServer("BuyItem",aI)end
aN:FireServer("BuyItem",aI)
return"fired, no reply expected"
end)
aK=true
end)
local aN=os.clock()
while not aK and os.clock()-aN<8 and g.Running do ab.Heartbeat:Wait()end
sleep(0.4)
local aO=beli()
local aP=not aK and"no reply in 8 s"or(not aL and("error: "..tostring(aM):sub(1,70))or tostring(aM):sub(1,70))
local aQ=(aJ and aO)and string.format(" | Beli %s -> %s",fmtNum(aJ),fmtNum(aO))or""
aD[#aD+1]=string.format("%s: %s%s",aI,aP,aQ)
while#aD>40 do table.remove(aD,1)end
show()
end

local function run(aI)
if aE then notify("Shop","Already buying","warn")return end
aE,aF=true,false
for aJ,aK in ipairs(aI)do
if aF or not g.Running then break end
buy(aK)
if aJ<#aI then sleep(1)end
end
aE=false
notify("Shop","Finished. Read the replies in the list.","good")
end

local aI=g.tShop
aI:Section"Buy one item"
aI:Dropdown{text="Category",key="ShopCategory",options=function()
local aJ={}
for aK,aL in ipairs(j.Shop)do table.insert(aJ,aL.cat)end
return aJ
end}
aI:Dropdown{text="Item",key="ShopItem",options=function()return itemsOf(l.ShopCategory)end}
aI:Button{
text="Buy selected item",
callback=function()
if l.ShopItem==""then notify("Shop","Pick an item first","warn")return end
task.spawn(run,{l.ShopItem})
end,
}
aI:Input{text="Any item by name",key="ShopCustom",placeholder="exact in-game name"}
aI:Button{
text="Buy that name",
callback=function()
if l.ShopCustom==""then notify("Shop","Type an item name first","warn")return end
task.spawn(run,{l.ShopCustom})
end,
}
aI:Section"Buy in bulk (spends Beli)"
aI:Button{
text="Buy everything in the category",
callback=function()
local aJ=itemsOf(l.ShopCategory)
confirm("Buy "..#aJ.." items?","Tries to buy every "..l.ShopCategory.." item in the list, one per second.","Buy",function()
task.spawn(run,aJ)
end)
end,
}
aI:Button{
text="Buy EVERYTHING in the shop list",
callback=function()
local aJ={}
for aK,aL in ipairs(j.Shop)do
for aM,aN in ipairs(aL.items)do table.insert(aJ,aN)end
end
confirm("Buy "..#aJ.." items?","Tries to buy every item in every category, one per second.","Buy all",function()
task.spawn(run,aJ)
end)
end,
}
aI:Button{text="Stop",callback=function()aF=true end}
aI:Section"Replies"
aH=aI:Block()
show()
aI:Note"Names and the buy call are recalled, not captured. The reply and your Beli change are shown for each item; an item you already own or cannot afford will say so, or the call is wrong if every reply looks the same. Edit Config.Shop to add or fix names."
end)()end


do(function()
local aD=g.tCodes

local aE={
{"SUB2GAMERROBOT_EXP1","exp","2x EXP, 30 min"},
{"EASTEREXP","exp","2x EXP, 20 min"},
{"AXIORE","exp","2x EXP, 20 min"},
{"BLUXXY","exp","2x EXP, 20 min"},
{"ENYU_IS_PRO","exp","2x EXP, 20 min"},
{"JCWK","exp","2x EXP, 20 min"},
{"KITTGAMING","exp","2x EXP, 20 min"},
{"MAGICBUS","exp","2x EXP, 20 min"},
{"STARCODEHEO","exp","2x EXP, 20 min"},
{"SUB2CAPTAINMAUI","exp","2x EXP, 20 min"},
{"SUB2FER999","exp","2x EXP, 20 min"},
{"SUB2OFFICIALNOOBIE","exp","2x EXP, 20 min"},
{"THEGREATACE","exp","2x EXP, 20 min"},
{"STRAWHATMAINE","exp","2x EXP, 15-20 min"},
{"SUB2DAIGROCK","exp","2x EXP, 15-20 min"},
{"SUB2NOOBMASTER123","exp","2x EXP, 15-20 min"},
{"TANTAIGAMING","exp","2x EXP, 15 min"},
{"LIGHTNINGABUSE","exp","2x EXP, 20 min"},
{"KITT_RESET","reset","free stat reset"},
{"SUB2GAMERROBOT_RESET1","reset","free stat reset"},
{"SUB2UNCLEKIZARU","reset","free stat reset"},
{"BIGNEWS","misc","Big News title"},
{"FUDD10_V2","misc","2 Beli"},
{"FUDD10","misc","1 Beli"},
{"CHANDLER","misc","joke code, 0 Beli"},
}


local aF,aH,aI={},false,false
local aJ

local function show()
aJ(#aF>0 and table.concat(aF,"\n")or"Nothing redeemed yet.")
end

local function redeem(aK)
local aL=findRemote{"Remotes","Redeem"}
if not aL then return"Remotes.Redeem not found"end
local aM,aN,aO=false,false
task.spawn(function()
aN,aO=pcall(function()
if aL.ClassName=="RemoteFunction"then return aL:InvokeServer(aK)end
aL:FireServer(aK)
return"fired, no reply expected"
end)
aM=true
end)
local aP=os.clock()
while not aM and os.clock()-aP<8 and g.Running do ab.Heartbeat:Wait()end
if not aM then return"no reply in 8 s"end
if not aN then return"error: "..tostring(aO):sub(1,80)end
if type(aO)=="table"then
local aQ,aR=pcall(ae.JSONEncode,ae,aO)
return aQ and aR:sub(1,90)or"table reply"
end
return tostring(aO)
end

local function run(aK)
if aH then notify("Codes","Already redeeming","warn")return end
aH,aI=true,false
aF={}
local aL=0
for aM,aN in ipairs(aK)do
if aI or not g.Running then break end
local aO=redeem(aN[1])
aL=aL+(1)
aF[#aF+1]=string.format("%s (%s): %s",aN[1],aN[3],aO)
show()
if aM<#aK then sleep(1.5)end
end
aH=false
notify("Codes",string.format("%d code(s) sent. Read the replies in the list.",aL),"good")
end

aD:Section"Redeem"
aD:Button{
text="Redeem all codes",
callback=function()
local aK={}
for aL,aM in ipairs(aE)do
if aM[2]~="reset"or k.CodesReset then table.insert(aK,aM)end
end
task.spawn(run,aK)
end,
}
aD:Toggle{text="Include stat reset codes",flag="CodesReset",desc="Off by default: these codes reset your allocated stats"}
aD:Button{text="Stop",callback=function()aI=true end}
aD:Input{text="Single code",key="CodeInput",placeholder="type a code"}
aD:Button{
text="Redeem this code",
callback=function()
local aK=l.CodeInput
if aK==""then notify("Codes","Type a code first","warn")return end
task.spawn(run,{{aK,"custom","typed"}})
end,
}
aD:Section"Replies"
aJ=aD:Block()
show()
aD:Note("Codes: "..#aE.." loaded from your list. EXP codes are 2x for 15 to 30 minutes each and, per your list, their time stacks. The replies are the server's raw answers; this hub does not guess whether a code worked.")
end)()end


az:Section"Interface"
az:Keybind{text="Menu key"}
az:Accents()
az:Toggle{text="Notifications",flag="Notifications"}
az:Section"Key"
do(function()
local aD=(type(getgenv)=="function"and getgenv())or _G
local aE,aF,aH=az:Info"Key running for",az:Info"Key expires in",az:Info"Key status"
local function fmt(aI)
aI=math.max(0,math.floor(aI))
local aJ,aK,aL,aM=math.floor(aI/86400),math.floor((aI%86400)/3600),math.floor((aI%3600)/60),aI%60
if aJ>0 then return string.format("%dd %02d:%02d:%02d",aJ,aK,aL,aM)end
return string.format("%02d:%02d:%02d",aK,aL,aM)
end

local function findExpiry(aI)
local function scan(aJ,aK)
for aL,aM in pairs(aJ)do
local aN=tostring(aL):lower()
if(aN:find("expir",1,true)or aN:find("remain",1,true)or aN:find("timeleft",1,true)
or aN:find("time_left",1,true)or aN:find("ttl",1,true))and type(aM)~="table"and type(aM)~="boolean"then
return aL,aM
end
if type(aM)=="table"and aK<2 then
local aO,aP=scan(aM,aK+1)
if aO then return aO,aP end
end
end
end
return scan(aI,0)
end
task.spawn(function()
while g.Running do
local aI=aD.VoidHubKeyInfo
if not z.Visible or aj then

elseif not aI then
aE"-"
aF"-"
aH"No key was verified this session"
else
aE(fmt(os.time()-aI.at))
local aJ,aK=findExpiry(aI.res)
local aL=tonumber(aK)
if aL then
local aM
if aL>1000000000000 then aM=aL/1000-os.time()
elseif aL>1000000000 then aM=aL-os.time()
else aM=aL-(os.time()-aI.at)end
if aM>3153600000 then aF"Lifetime"else aF(aM>0 and fmt(aM)or"Expired")end
aH("Valid ("..tostring(aJ)..")")
elseif aK~=nil then
aF(tostring(aK))
aH("Valid ("..tostring(aJ)..")")
else
aF"Not reported by the key service"
local aM={}
for aN in pairs(aI.res)do aM[#aM+1]=tostring(aN)end
table.sort(aM)
aH("Valid. Reply fields: "..table.concat(aM,", "))
end
end
task.wait(1)
end
end)
end)()end
az:Section"Saved settings"
az:Button{
text="Save settings now",
callback=function()
if saveSettings()then notify("Settings","Saved to "..j.SaveFile,"good")
else notify("Settings","This executor cannot write files","warn")end
end,
}
az:Button{
text="Delete saved settings",
callback=function()
local aD=pcall(function()
if delfile and isfile and isfile(j.SaveFile)then delfile(j.SaveFile)end
end)
notify("Settings",aD and"Saved file removed. Defaults load next time."or"Could not delete the file",aD and"good"or"warn")
end,
}
az:Section"Exit"
az:Button{
text="Exit Void Hub",
danger=true,
callback=function()
confirm("Exit Void Hub?","This turns everything off, restores your character and removes the menu.","Exit",function()
g.Unload()
end)
end,
}
az:Note"Settings that persist: sliders, text fields, ESP toggles, Anti-AFK, notifications, accent color and menu key. Farms, fly, noclip and teleport never start on their own."




function g.Unload()
if not g.Running then return end

pcall(saveSettings)
local aD,aE=k.Speed,k.Jump
g.Running=false
for aF in pairs(k)do k[aF]=false end
pcall(stopFly)
pcall(restoreLighting)
pcall(restoreNoclip)
pcall(restoreExtras)
pcall(function()
local aF=getHum()
if aF then
if aD then aF.WalkSpeed=n.Speed end
if aE then aF.JumpPower=n.Jump end
end
end)
pcall(function()for aF in pairs(S.Objects)do destroyEntry(aF)end end)
pcall(cleanup)
pcall(function()
local aF=(type(getgenv)=="function"and getgenv())or _G
aF.__VOIDHUB_HL=nil
aF.__VOIDHUB_BOATCAP=nil
if aF.__VOIDHUB_LOGOVERLAY then pcall(function()aF.__VOIDHUB_LOGOVERLAY:Destroy()end)aF.__VOIDHUB_LOGOVERLAY=nil end
if aF.__VOIDHUB==g then aF.__VOIDHUB=nil end
end)
pcall(function()u:Destroy()end)
pcall(function()if f.__VOIDHUB==g then f.__VOIDHUB=nil end end)
end




task.spawn(function()
while g.Running do
if z.Visible and not aj and N then
safe(g.refreshSpeedRows)
if N==as then safe(refreshInfo)
elseif N==at then safe(refreshLevel)
elseif N==T then safe(refreshChest)
elseif N==au then safe(refreshNearest)
elseif N==U then safe(refreshSniper)
elseif N==W then safe(refreshBosses)
elseif N==V then safe(refreshRaid)
elseif N==Z then safe(g.refreshCombat)
elseif N==av then safe(g.refreshFish)
elseif N==g.tStats then safe(g.refreshStats)
elseif N==g.tChat then safe(g.refreshChat)
elseif N==g.tPvp then safe(g.refreshPvp)
elseif N==g.tMat then safe(g.refreshMat)
elseif N==g.tSea then safe(g.refreshSea)
elseif N==g.tCandy then safe(g.refreshCandy)
elseif N==g.tKat then safe(g.refreshKat)
elseif N==g.tDungeon then safe(g.refreshDungeon)
elseif N==_ then safe(refreshPlayers)end
end
task.wait(0.4)
end
end)





do(function()
g.settingsBtn.MouseButton1Click:Connect(function()selectTab(az)end)

local aD=g.searchBox
aD:GetPropertyChangedSignal"Text":Connect(function()
local aE=aD.Text:lower()
for aF,aH in ipairs(M)do
aH.btn.Visible=aE==""or aH.name:lower():find(aE,1,true)~=nil
end
end)

local function modal(aE,aF,aH)
local aI=create("Frame",{
Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(0,0,0),BackgroundTransparency=0.45,
BorderSizePixel=0,ZIndex=80,Active=true,
},u)
local aJ=create("Frame",{
Size=UDim2.fromOffset(aF,aH),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),
BackgroundColor3=p.Panel,BorderSizePixel=0,ZIndex=81,
},aI)
corner(aJ,12)
stroke(aJ,p.Accent,1)
create("UIScale",{Scale=math.clamp(math.min(workspace.CurrentCamera.ViewportSize.X/(aF+30),workspace.CurrentCamera.ViewportSize.Y/(aH+30)),0.5,1)},aJ)
create("TextLabel",{
Size=UDim2.new(1,-24,0,30),Position=UDim2.fromOffset(14,6),BackgroundTransparency=1,Text=aE,
TextColor3=p.Text,Font=Enum.Font.GothamBold,TextSize=15,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=82,
},aJ)
return aI,aJ
end
g.modal=modal


g.creditsBtn.MouseButton1Click:Connect(function()
local aE,aF=modal("Credits",300,250)
local aH=create("Frame",{
Size=UDim2.new(1,-28,0,56),Position=UDim2.fromOffset(14,48),BackgroundColor3=p.Card,BorderSizePixel=0,ZIndex=82,
},aF)
corner(aH,9)
stroke(aH,Color3.fromRGB(240,182,72),1)
local aI=create("TextLabel",{
Size=UDim2.fromOffset(36,36),Position=UDim2.fromOffset(10,10),BackgroundColor3=p.Bg,Text="D",
TextColor3=Color3.fromRGB(240,182,72),Font=Enum.Font.GothamBlack,TextSize=18,ZIndex=83,
},aH)
corner(aI,18)
do
local aJ=create("ImageLabel",{
Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Image="",ScaleType=Enum.ScaleType.Crop,
BorderSizePixel=0,ZIndex=84,
},aI)
corner(aJ,18)
g.applyIcon(aJ,nil,"rbxassetid://103672260889411")
end
create("TextLabel",{
Size=UDim2.new(1,-170,0,20),Position=UDim2.fromOffset(54,10),BackgroundTransparency=1,Text="Darshith",
TextColor3=p.Text,Font=Enum.Font.GothamBold,TextSize=14,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=83,
},aH)
create("TextLabel",{
Size=UDim2.new(1,-170,0,16),Position=UDim2.fromOffset(54,30),BackgroundTransparency=1,Text="Void Hub",
TextColor3=p.Sub,Font=Enum.Font.Gotham,TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=83,
},aH)
local aJ=create("TextLabel",{
Size=UDim2.fromOffset(106,22),Position=UDim2.new(1,-116,0,17),BackgroundColor3=p.Bg,Text="Script Developer",
TextColor3=p.Accent,Font=Enum.Font.GothamBold,TextSize=10,ZIndex=83,
},aH)
corner(aJ,6)
stroke(aJ,p.Accent,1)
local aK=create("Frame",{
Size=UDim2.new(1,-28,0,56),Position=UDim2.fromOffset(14,112),BackgroundColor3=p.Card,BorderSizePixel=0,ZIndex=82,
},aF)
corner(aK,9)
stroke(aK,Color3.fromRGB(240,182,72),1)
local aL=create("TextLabel",{
Size=UDim2.fromOffset(36,36),Position=UDim2.fromOffset(10,10),BackgroundColor3=p.Bg,Text="X",
TextColor3=Color3.fromRGB(240,182,72),Font=Enum.Font.GothamBlack,TextSize=18,ZIndex=83,
},aK)
corner(aL,18)
do
local aM=create("ImageLabel",{
Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Image="",ScaleType=Enum.ScaleType.Crop,
BorderSizePixel=0,ZIndex=84,
},aL)
corner(aM,18)
g.applyIcon(aM,nil,"rbxassetid://113809648254741")
end
create("TextLabel",{
Size=UDim2.new(1,-170,0,20),Position=UDim2.fromOffset(54,10),BackgroundTransparency=1,Text="XRAVAN",
TextColor3=p.Text,Font=Enum.Font.GothamBold,TextSize=14,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=83,
},aK)
create("TextLabel",{
Size=UDim2.new(1,-170,0,16),Position=UDim2.fromOffset(54,30),BackgroundTransparency=1,Text="Void Hub",
TextColor3=p.Sub,Font=Enum.Font.Gotham,TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=83,
},aK)
local aM=create("TextLabel",{
Size=UDim2.fromOffset(106,22),Position=UDim2.new(1,-116,0,17),BackgroundColor3=p.Bg,Text="Managing Director",
TextColor3=p.Accent,Font=Enum.Font.GothamBold,TextSize=10,ZIndex=83,
},aK)
corner(aM,6)
stroke(aM,p.Accent,1)
local aN=create("TextButton",{
Size=UDim2.new(1,-28,0,30),Position=UDim2.new(0,14,1,-44),BackgroundColor3=p.Card,Text="Close",
TextColor3=p.Text,Font=Enum.Font.GothamMedium,TextSize=13,AutoButtonColor=true,BorderSizePixel=0,ZIndex=82,
},aF)
corner(aN,8)
aN.MouseButton1Click:Connect(function()aE:Destroy()end)
end)

g.Unlocked=true


g.UpdateLog={
{"What's new",{
"New Sea tab: sail along the sea between two points you set and fight any sea beast it finds (equips your fighting style, M1 through the hit relay). The beast name is unverified, edit it in the tab if needed.",
"Version 1.1.5: faster hits (with an automatic send budget: if the server log says the hit queue is exhausted, the rate halves and recovers by itself; limit in the Combat tab), hover height now 8 studs by default for Level, Nearest, Raid and Candy, and extra enemies next to your target are hit at the same time (Combat tab: Hit nearby enemies too). Candy farm rescans faster, rotates box parts faster, and equips the weapon like the game. The key window has a pulsing JOIN DISCORD FOR FREE KEYS button.",
"Version 1.1.4: the script now loads from the Void Hub API and reads its settings (attack arguments, mob database, announcement) from it. The Info tab shows the API state. If the API is offline the built-in defaults are used.",
"Fixed the farm standing above the enemy doing nothing: the game rejected a weapon equipped by the script (LocalEquippedWeaponPointer error), so no swing ever reached the server. The weapon is now equipped by pressing its hotbar number, like a player (switch: Equip like the game). While the hit call is not learned the script swings once every few seconds; once learned the hands stay still.",
"Fixed buttons not clicking and toggles switching themselves off: the hit-learning click used to land on the middle of the screen, which is where the Void Hub window sits. Synthetic clicks now avoid the Void Hub window and launcher, and the held tool is swung without the mouse.",
"The script now starts with --!nocheck and --!nolint so editors and obfuscators do not flag Roblox type warnings, and the unknown global syn is read safely.",
"Farm loops no longer pause or print when something errors: the farm keeps going on the next frame. The last error text shows in the Combat tab Hit relay status.",
"Quest cancel fixed: a quest is only cancelled when the server refuses a new one (an old quest taken before the script loaded blocks it), at most twice, then the new one is taken. A quest you are working on is never cancelled. The cancel call is recalled and unverified.",
"Hand movement removed: the hands never swing or click on their own now. Hit one enemy or box by hand once so the hit call is learned (the status row says WAITING until then). The old behaviour is the Allow hand swing fallback switch.",
"Fixed the attack stopping after the first damage: the relay no longer throws away its working key between two enemies, remembers the key that worked, and only asks the game for a fresh hit call when the same target takes no damage for 2.5 s.",
"Hands stay completely still once the hit call is learned (new switch: Allow hand swing fallback, off by default). The old 4 second refresh click is gone. New experimental slider Counter step per hit.",
"Fixed the hit relay for the new game build: the game now keeps its hit remote (a number like 288) parented to nil, and the relay used to treat that as removed and never attack. It now accepts nil-parented remotes.",
"Hit relay status now says WHY hits stop (no hook, nothing learned, remote removed, too far from the target, no token, wrong key). More hits per burst (default 10, up to 20).",
"The hit relay refreshes its learned call every 4 seconds with one quick click (slider in the Combat tab, 0 = off) so the game never sees a stale call. Raid and Nearest farms use exactly the same attack and loop as Level farm.",
"Fixed attacks stopping in the middle of a farm: when the game changes its hit call, the relay now relearns within about 2 seconds, probes keys 2x faster, and sends 6 hits per burst with a shorter delay.",
"Hands stay still: once the hit relay lands damage, no click or tool swing is used at all. They only come back as a short fallback when the relay stops working. Raid, Nearest, Materials and Candy farms use the same rules.",
"Mob database level farm stays with the enemies around the database position and waits there for respawns instead of flying back and forth.",
"Faster and smoother attacks: the backup click no longer teleports you when you are already in reach, the camera turns only when it looks away, and click and swing speed went up.",
"Candy farm: the real swing keeps running until the relay proves it breaks boxes, and the hit key is no longer changed while the game's own key is fresh.",
"Level farm now always uses your real level from the game. The Manual level slider is only a fallback (a leftover manual level could send you to the wrong island).",
"Version 1.1.3: farm safety net. If the hit relay has not proven that it lands damage, the farm also clicks for real (like before) until the relay works, so auto farm never stops.",
"Hit relay now hooks the game two ways (the same way Void Spy sees calls), so it also learns on executors where one way fails. The status row shows which hooks are on.",
"Version 1.1.2: Happy New Year from the Void Hub Limited Team!",
"New Hit relay: every farm now sends its hits by remote, on any body part of the enemy, with no swinging hands, no clicking and no camera movement.",
"The relay learns the game's hit call by itself. It sends a few real clicks at the start, then stops. You can also hit something once by hand.",
"Candy farm fixed for the latest game update: gift boxes use their own hit format, enemies use theirs, and attacks are much faster.",
"Two new Combat sliders set the relay speed: delay between bursts and hits per burst.",
"Native click attack stays as a backup and is off by default.",
"The exit button is more reliable: every cleanup step runs on its own and the menu always closes.",
"The Sea and Secret Quest tabs were removed.",
"A New Year banner flashes once a day when the script is updated.",
"Version 1.1.1: the Krampus boss was added. Find it in the Candy tab.",
"Candy tab: the Krampus helper flies to the Tree Elf, talks to it, farms gift boxes until you press I have everything (10 Christmas Stockings and 30 Christmas Ornaments), then goes to Krampus.",
"New Katakuri tab: farm the Cake Land or Chocolate Land enemies, visit drip_mama and fight Cake Prince or Dough King.",
"A compact menu with tabs along the top and a search box to find any tab fast.",
"Fly is easier: press F to start or stop flying. You fly in the direction you are looking.",
"Speed is smoother and holds even when the game tries to slow you down.",
"Level farm goes after the closest enemy for your quest. Choose the Farm method and turn Auto retake quest on or off.",
"The Dungeon, Fishing and Bosses tabs were removed, and invisibility was removed from the PvP tab.",
}},
{"Good to know",{
"Open Settings any time to see this list again with Show update log.",
"Credits: Darshith, Script Developer. XRAVAN, Managing Director.",
"Questions or ideas? Join our Discord: https://discord.gg/EhMmF5Yafe",
}},
}
function g.showUpdateLog()

local aE=(type(getgenv)=="function"and getgenv())or _G
local aF=aE.__VOIDHUB_LOGOVERLAY
if aF and aF.Parent then pcall(function()aF:Destroy()end)end
local aH,aI=g.modal("Void Hub - Update log  v"..g.Version,420,330)
aE.__VOIDHUB_LOGOVERLAY=aH
local aJ=create("ScrollingFrame",{
Size=UDim2.new(1,-28,1,-96),Position=UDim2.fromOffset(14,44),BackgroundColor3=p.Card,
BorderSizePixel=0,ScrollBarThickness=4,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ZIndex=82,
},aI)
corner(aJ,8)
create("UIPadding",{PaddingLeft=UDim.new(0,10),PaddingRight=UDim.new(0,10),PaddingTop=UDim.new(0,8),PaddingBottom=UDim.new(0,8)},aJ)
create("UIListLayout",{Padding=UDim.new(0,4),SortOrder=Enum.SortOrder.LayoutOrder},aJ)
local aK=0
local function line(aL,aM,aN,aO)
aK=aK+(1)
create("TextLabel",{
Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Text=aL,
TextColor3=aM,Font=aN,TextSize=aO,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,
TextYAlignment=Enum.TextYAlignment.Top,LayoutOrder=aK,ZIndex=83,
},aJ)
end
for aL,aM in ipairs(g.UpdateLog)do
line(aM[1],p.Accent,Enum.Font.GothamBold,13)
for aN,aO in ipairs(aM[2])do
line("-  "..aO,p.Text,Enum.Font.Gotham,11)
end
end
local aL=create("TextButton",{
Size=UDim2.new(1,-28,0,30),Position=UDim2.new(0,14,1,-42),BackgroundColor3=p.Accent,Text="Close",
TextColor3=p.Text,Font=Enum.Font.GothamBold,TextSize=13,AutoButtonColor=true,BorderSizePixel=0,ZIndex=82,
},aI)
corner(aL,8)
aL.MouseButton1Click:Connect(function()aH:Destroy()end)
end
az:Button{text="Show update log",callback=g.showUpdateLog}


for aE,aF in ipairs{"AutoFish","DungeonFarm","DungeonCards","DungeonAutoEnter"}do
if t[aF]then pcall(t[aF].Set,false,true)end
k[aF]=false
end
for aE=#M,1,-1 do
local aF=M[aE]
if aF.name=="Fishing"or aF.name=="Bosses"or aF.name=="Dungeon"then
pcall(function()aF.btn:Destroy()end)
pcall(function()aF.page:Destroy()end)
table.remove(M,aE)
end
end


task.spawn(function()
while g.Running do
task.wait(300)
if not g.Running then break end
notify("VOID HUB","[SECURED BY KNOX SECURITY]","good")
end
end)
task.spawn(function()
task.wait(5)
while g.Running do
task.wait(600)
if not g.Running then break end
notify("VOID HUB","We would love to connect with our players. Join our Discord: https://discord.gg/EhMmF5Yafe","good")
end
end)


g.API="https://blox-fruits-api-blji.onrender.com"
function g.apiLoad()
local function show(aE)if g.infoRows and g.infoRows.API then g.infoRows.API(aE)end end
show"connecting..."
local aE=httpGet(g.API.."/config.json")
if not aE then show"offline (built-in defaults)"return end
local aF,aH=pcall(ae.JSONDecode,ae,aE)
if not aF or type(aH)~="table"then show"bad config.json (built-in defaults)"return end
local aI={}
if type(aH.attack)=="table"and tonumber(aH.attack.arg1)and tonumber(aH.attack.arg2)then
j.AttackArg,j.AttackArg2=tonumber(aH.attack.arg1),tonumber(aH.attack.arg2)
aI[#aI+1]="attack args"
end
if type(aH.mobDatabase)=="table"and#aH.mobDatabase>0 then
local aJ={}
for aK,aL in ipairs(aH.mobDatabase)do
if type(aL)=="table"and tonumber(aL.Level)and type(aL.Name)=="string"and type(aL.Quest)=="string"
and type(aL.MobLocation)=="string"and type(aL.QuestGiverLocation)=="string"and tonumber(aL.QuestOrder)then
aJ[#aJ+1]={Level=tonumber(aL.Level),Name=aL.Name,Quest=aL.Quest,MobLocation=aL.MobLocation,
QuestGiverLocation=aL.QuestGiverLocation,QuestOrder=tonumber(aL.QuestOrder)}
end
end
if#aJ==#aH.mobDatabase then
j.MobDatabase=aJ
al.Memory=nil
aI[#aI+1]="mob database ("..#aJ.." rows)"
end
end
local aJ=type(aH.version)=="string"and aH.version or"?"
show("connected, API version "..aJ..(#aI>0 and(", applied: "..table.concat(aI,", "))or""))
if type(aH.announcement)=="string"and aH.announcement~=""then notify("Void Hub",aH.announcement:sub(1,160),"good")end
end
task.defer(function()pcall(g.apiLoad)end)
task.defer(function()pcall(g.showUpdateLog)end)

task.defer(function()
local aE=os.date"%Y-%m-%d".."|"..g.Version
local aF="VoidHub_lastupdate.txt"
local aH=(type(getgenv)=="function"and getgenv())or _G
if aH.__VOIDHUB_BANNER==aE then return end
local aI
pcall(function()if type(isfile)=="function"and isfile(aF)then aI=readfile(aF):match"^%s*(.-)%s*$"end end)
if aI==aE then return end
aH.__VOIDHUB_BANNER=aE
pcall(function()if type(writefile)=="function"then writefile(aF,aE)end end)
local aJ,aK,aL=Color3.fromRGB(255,215,90),Color3.fromRGB(255,90,170),Color3.fromRGB(90,220,255)
local aM=create("TextButton",{
Size=UDim2.fromOffset(430,160),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),
BackgroundColor3=Color3.fromRGB(14,12,34),BorderSizePixel=0,Text="",AutoButtonColor=false,ZIndex=95,ClipsDescendants=true,
},u)
corner(aM,12)
local aN=stroke(aM,aJ,3)
local aO={aJ,aK,aL,Color3.fromRGB(150,255,120),Color3.fromRGB(190,130,255),Color3.new(1,1,1)}
local aP={}
for aQ=1,30 do
local aR=create("Frame",{
Size=UDim2.fromOffset(4+(aQ%3)*2,6+(aQ%4)*2),BackgroundColor3=aO[(aQ%#aO)+1],BorderSizePixel=0,ZIndex=96,
Position=UDim2.fromOffset((aQ*41)%420,-((aQ*29)%160)),
},aM)
aP[aQ]={f=aR,x=(aQ*41)%420,y=-((aQ*29)%160),v=60+(aQ%6)*22,sway=(aQ%7)+1,spin=(aQ%5)*30-60}
end
local function label(aQ,aR,aS,aT,aU,aV)
return create("TextLabel",{
Size=UDim2.new(1,-20,0,aS),Position=UDim2.fromOffset(10,aR),BackgroundTransparency=1,Text=aQ,
TextColor3=aU,Font=aV,TextSize=aT,ZIndex=97,
},aM)
end
label("SCRIPT UPDATED  v"..g.Version,8,26,20,p.Accent,Enum.Font.GothamBlack)
local aQ=label("HAPPY NEW YEAR!",36,40,32,aJ,Enum.Font.GothamBlack)
label("New: auto farm safety net + stronger hit hooks",82,20,13,p.Text,Enum.Font.GothamMedium)
label("From the Void Hub Limited Team",108,20,13,aK,Enum.Font.GothamBold)
label("(click to close)",134,16,10,p.Sub,Enum.Font.Gotham)
local aR=true
aM.MouseButton1Click:Connect(function()aR=false end)
local aS,aT=os.clock(),os.clock()
while aR and g.Running and os.clock()-aS<10 and aM.Parent do
local aU=os.clock()
local aV=aU-aT
aT=aU
local aW=math.floor((aU-aS)*4)
pcall(function()
aN.Color=aO[(aW%#aO)+1]
aQ.TextColor3=aO[((aW+1)%#aO)+1]
for aX,aY in ipairs(aP)do
aY.y=aY.y+aY.v*aV
if aY.y>160 then aY.y=-10 end
aY.f.Position=UDim2.fromOffset(aY.x+math.sin(aU*2+aY.sway)*10,aY.y)
aY.f.Rotation=(aU*aY.spin)%360
end
end)
task.wait()
end
pcall(function()aM:Destroy()end)
end)
end)()end
selectTab(as)
safe(refreshInfo)
notify("Void Hub loaded","Press "..r.Name.." or the V button to show or hide the menu.","good")
