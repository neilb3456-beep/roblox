-- Bounded server-owned encounter. No client can choose damage, targets or rewards.
local Players=game:GetService("Players")
local RS=game:GetService("ReplicatedStorage")
local Timing=require(RS.Shared.GameConfig).WorldBoss
local B={}
local HOME=Vector3.new(82,6,6)
local function living(player)
 local ch=player.Character; local h=ch and ch:FindFirstChildOfClass("Humanoid")
 return h and h.Health>0 and ch:FindFirstChild("HumanoidRootPart"),h
end
local function flat(v) return Vector3.new(v.X,0,v.Z) end
local function state(b,name) b.State=name; b.Model:SetAttribute("State",name) end
local function pivotBoss(b,frame) b.Model:PivotTo(frame*CFrame.new(0,b.VisualLift or 0,0)) end
function B.ClearWarning(b)
 if b.Warning then b.Warning:Destroy(); b.Warning=nil end
 b.Attack=nil
end
function B.Reset(b,now)
 b.RestoreAt=nil
 for contributor in b.Contributors do b.Model:SetAttribute("Contribution_"..contributor.UserId,nil) end
 B.ClearWarning(b); b.Position=HOME; b.Health=b.MaxHealth; b.Dead=false; b.Contributors={}; b.LastFamily=nil
 b.Started=nil; b.EmptyAt=nil; b.NextAttack=now+3; b.RecoverUntil=nil; b.ImpactAt=nil; b.Phase=1; b.Stuck=0; b.VisualHealth=b.Health; b.FlashUntil=0; pivotBoss(b,CFrame.new(HOME))
 for _,part in b.Model:GetDescendants() do if part:IsA("BasePart") then part.Transparency=0 end end
 b.Model:SetAttribute("Health",b.Health); b.Model:SetAttribute("Phase",1); b.Model:SetAttribute("TimeLeft",180); state(b,"Idle")
end
function B.Create(maxHealth)
 local assets=RS:FindFirstChild("EnemyAssets")
 local template=assets and assets:FindFirstChild("BrambleGolem")
 if template and template:IsA("Model") then
  local model=template:Clone(); model.Name="BrambleGolem"
  local torso=model:FindFirstChild("torso",true)
  local body=torso and torso:FindFirstChildWhichIsA("BasePart",true) or model.PrimaryPart
  if not body then
   local bestVolume=0
   for _,piece in model:GetDescendants() do
    if piece:IsA("BasePart") then
     local volume=piece.Size.X*piece.Size.Y*piece.Size.Z
     local label=(piece.Parent.Name.." "..piece.Name):lower()
     if label:find("torso") or label:find("body") then volume*=3 end
     if volume>bestVolume then body=piece; bestVolume=volume end
    end
   end
  end
  if body then
   model.PrimaryPart=body
   for _,piece in model:GetDescendants() do
    if piece:IsA("BasePart") then piece.Anchored=true; piece.CanCollide=false; piece.CanTouch=false; piece.CanQuery=false end
   end
   local _,extent=model:GetBoundingBox()
   -- The generated six-piece model pivots at its center. Raise its feet to
   -- the arena while keeping b.Position at the original combat coordinate.
   local visualLift=math.max(0,1.5-(HOME.Y-extent.Y*.5))
   model:PivotTo(CFrame.new(HOME+Vector3.new(0,visualLift,0))); model.Parent=workspace
   local limbs={}
   for _,piece in model:GetDescendants() do
    if piece:IsA("BasePart") and piece~=body then
     local label=(piece.Parent.Name.." "..piece.Name):lower()
     local kind=label:find("arm") and "Arm" or (label:find("leg") or label:find("foot")) and "Foot" or label:find("head") and "Head" or nil
     if kind then
      local side=label:find("left") and -1 or label:find("right") and 1 or piece.Position.X<body.Position.X and -1 or 1
      limbs[piece]={Offset=body.CFrame:ToObjectSpace(piece.CFrame),Side=side,Kind=kind,Joint=kind=="Head" and Vector3.new(0,extent.Y*.22,0) or Vector3.new(side*extent.X*.3,kind=="Arm" and extent.Y*.12 or -extent.Y*.25,0)}
     end
    end
   end
   model:SetAttribute("MaxHealth",maxHealth); model:SetAttribute("DisplayName","BRAMBLE GOLEM")
   local b={Model=model,Position=HOME,Home=HOME,VisualLift=visualLift,MaxHealth=maxHealth,Health=maxHealth,Contributors={},LastAt=0,Dead=false,Limbs=limbs,Stats={Moves=0,Attacks=0,Hits=0,Recoveries=0}}
   B.Reset(b,os.clock()); return b
  end
  model:Destroy()
 end
 local model=Instance.new("Model"); model.Name="BrambleGolem"
 local limbs={}
 local function part(name,size,offset,color,shape,angle)
  local p=Instance.new("Part"); p.Name=name; p.Size=size; p.Color=Color3.fromHex(color); p.Shape=shape or Enum.PartType.Ball
  p.Anchored=true; p.CanCollide=false; p.CanTouch=false; p.Material=Enum.Material.SmoothPlastic
  p.CFrame=CFrame.new(HOME+offset)*(angle or CFrame.identity); p.Parent=model; return p
 end
 local body=part("BarkBody",Vector3.new(8,8,5),Vector3.zero,"5B4539"); body.Material=Enum.Material.Wood; model.PrimaryPart=body
 local function bindLimb(piece,kind,side)
  limbs[piece]={Offset=body.CFrame:ToObjectSpace(piece.CFrame),Side=side,Kind=kind,Joint=Vector3.new(side*(kind=="Arm" and 3.4 or 1.8),kind=="Arm" and 1 or -2.7,0)}
  return piece
 end
 part("ShoulderCanopy",Vector3.new(9.5,3,6.8),Vector3.new(0,2.4,.2),"486C50").Material=Enum.Material.LeafyGrass
 part("RootBelt",Vector3.new(8.4,1.5,5.7),Vector3.new(0,-2.5,.1),"48392F").Material=Enum.Material.Wood
 for i=1,5 do
  local ridge=part("ChestBarkRidge",Vector3.new(1.2,5.4,.8),Vector3.new((i-3)*1.35,-.4,-2.4),i%2==0 and "795B43" or "654B38",Enum.PartType.Block,CFrame.Angles(0,0,(i-3)*.15))
  ridge.Material=Enum.Material.Wood
 end
 part("Skull",Vector3.new(6.2,4.2,3.7),Vector3.new(0,2.2,-1.5),"74604B").Material=Enum.Material.Wood
 part("FaceMask",Vector3.new(5.2,3.1,.8),Vector3.new(0,1.7,-3.2),"A48C68").Material=Enum.Material.Sandstone
 for _,side in {-1,1} do
  part("Brow",Vector3.new(2.1,.65,1),Vector3.new(side*1.4,2.6,-3.65),"3F382F",Enum.PartType.Block,CFrame.Angles(0,0,side*.2)).Material=Enum.Material.Wood
  part("EyeSocket",Vector3.new(1.35,1.25,.35),Vector3.new(side*1.35,1.65,-3.71),"342E2A")
  local eye=part("AmberEye",Vector3.new(.65,.75,.38),Vector3.new(side*1.35,1.7,-3.94),"FAD77F"); eye.Material=Enum.Material.Neon
  part("CheekStone",Vector3.new(1.5,1.2,.9),Vector3.new(side*2.25,.35,-3),"9D846A").Material=Enum.Material.Sandstone
  local shoulder=bindLimb(part("RootShoulder",Vector3.new(3.6,3.3,3.6),Vector3.new(side*4.1,1.2,0),"59493A"),"Arm",side); shoulder.Material=Enum.Material.Wood
  local upper=bindLimb(part("UpperRootArm",Vector3.new(2.9,4.5,3),Vector3.new(side*5,-1,0),"745941",Enum.PartType.Cylinder,CFrame.Angles(0,0,side*.23)),"Arm",side); upper.Material=Enum.Material.Wood
  local fist=bindLimb(part("BarkFist",Vector3.new(3.7,3.4,3.7),Vector3.new(side*5.6,-2.4,-.35),"664B38"),"Arm",side); fist.Material=Enum.Material.Wood
  for i=1,3 do
   local knuckle=bindLimb(part("StoneKnuckle",Vector3.new(.95,1.2,1.1),Vector3.new(side*(5.5+(i-2)*.8),-3.4,-1.5),i==2 and "B49B74" or "8C765D"),"Arm",side)
   knuckle.Material=Enum.Material.Sandstone
  end
  local thigh=bindLimb(part("RootThigh",Vector3.new(3.1,3.5,3),Vector3.new(side*2.1,-2.5,.5),"624B3B"),"Foot",side); thigh.Material=Enum.Material.Wood
  local foot=bindLimb(part("RootFoot",Vector3.new(3.8,2.1,5),Vector3.new(side*2.35,-3.75,-1),"4B3D32"),"Foot",side); foot.Material=Enum.Material.Wood
  for i=1,3 do
   local toe=bindLimb(part("RootToe",Vector3.new(.85,1.1,1.8),Vector3.new(side*(2.35+(i-2)*.95),-4.15,-3.4),"8B7055"),"Foot",side); toe.Material=Enum.Material.Wood
  end
  local antler=part("BranchAntler",Vector3.new(1.15,5.5,1.15),Vector3.new(side*2.5,5.6,.1),"4F3C30",Enum.PartType.Cylinder,CFrame.Angles(0,0,-side*.3)); antler.Material=Enum.Material.Wood
  part("AntlerFork",Vector3.new(.75,3,.75),Vector3.new(side*3.7,7.1,.1),"5D4535",Enum.PartType.Cylinder,CFrame.Angles(0,0,-side*.72)).Material=Enum.Material.Wood
  for i=1,3 do
   part("CanopyLeaf",Vector3.new(2.4,1.1,1.8),Vector3.new(side*(2.6+i*.5),6.1+i*.5,-.2),i%2==0 and "A8BF73" or "709769",nil,CFrame.Angles(0,0,side*.4)).Material=Enum.Material.LeafyGrass
  end
 end
 part("Mouth",Vector3.new(2,.5,.45),Vector3.new(0,.1,-3.65),"302A27")
 part("LowerJaw",Vector3.new(2.5,.45,.85),Vector3.new(0,-.45,-3.3),"80694F").Material=Enum.Material.Wood
 local socket=part("HeartSocket",Vector3.new(3.4,3.3,.8),Vector3.new(0,-1.35,-2.9),"342D2A"); socket.Material=Enum.Material.Wood
 local core=part("SeedHeart",Vector3.new(2.1,2.55,.7),Vector3.new(0,-1.35,-3.35),"A8E19A"); core.Material=Enum.Material.Neon
 for i=1,4 do
  local rib=part("RootRib",Vector3.new(1.9,.55,1),Vector3.new((i-2.5)*1.7,-1.4,-3.1),"82644A",Enum.PartType.Cylinder,CFrame.Angles(0,0,(i-2.5)*.35))
  rib.Material=Enum.Material.Wood
 end
 for i=1,5 do part("MossCrest",Vector3.new(1.8,1.2,1.6),Vector3.new((i-3)*1.6,4,.5),"779565").Material=Enum.Material.LeafyGrass end
 for i=1,4 do
  local root=part("BackRoot",Vector3.new(.8,5,.8),Vector3.new((i-2.5)*1.8,1.1,2.5),"584332",Enum.PartType.Cylinder,CFrame.Angles((i-2.5)*.12,0,(i-2.5)*.15))
  root.Material=Enum.Material.Wood
 end
 model:SetAttribute("MaxHealth",maxHealth); model:SetAttribute("DisplayName","BRAMBLE GOLEM"); model.Parent=workspace
 local b={Model=model,Position=HOME,Home=HOME,MaxHealth=maxHealth,Health=maxHealth,Contributors={},LastAt=0,Dead=false,Limbs=limbs,Core=core,Stats={Moves=0,Attacks=0,Hits=0,Recoveries=0}}
 B.Reset(b,os.clock()); return b
end
local function pose(b,now)
 local base=b.Model.PrimaryPart.CFrame
 local moving=b.State=="Chasing"
 local warning=b.State=="Telegraph"
 for limb,info in b.Limbs do
  local phase=info.Kind=="Arm" and 0 or math.pi
  local swing=math.sin(now*(moving and 5 or 1.6)+phase)*info.Side*(moving and .22 or .025)
  if info.Kind=="Arm" then
   if warning and b.Attack then
    local duration=math.max(.1,b.Attack.ResolveAt-b.Attack.StartAt)
    local t=math.clamp((now-b.Attack.StartAt)/duration,0,1)
    -- Lift both arms in anticipation, then drive them down at the damage frame.
    swing=t<.78 and 1.8*(t/.78)^.65 or 1.8*(1-(t-.78)/.22)
   elseif b.ImpactAt and now-b.ImpactAt<.65 then
    swing=-.14*math.sin(math.clamp((now-b.ImpactAt)/.65,0,1)*math.pi)
   end
  elseif info.Kind=="Head" then
   swing=warning and -.18 or math.sin(now*1.4)*.035
  end
  local joint=CFrame.new(info.Joint)
  limb.CFrame=base*joint*CFrame.Angles(swing,0,info.Kind=="Arm" and swing*.5 or 0)*joint:Inverse()*info.Offset
 end
 if b.Core then
  local pulse=(math.sin(now*(warning and 13 or 2.3))+1)*.5
  b.Core.Color=now<(b.FlashUntil or 0) and Color3.fromHex("FFF8DC") or Color3.fromHex(warning and "FFD37F" or "91C885"):Lerp(Color3.fromHex("D9FFA9"),pulse*.55)
 end
end
-- One clock per server. The beginner fight stays available between world windows.
-- Deadlines advance from their original anchor, even if a server step arrives late.
function B.Schedule(b,now)
 b.NextWorld=now+Timing.Interval
 b.BaseHealth=b.MaxHealth
 b.Model:SetAttribute("NextWorld",b.NextWorld)
 b.Model:SetAttribute("WorldState","Inactive")
end

function B.CanJoin(b,now)
 return b and not b.Dead and b.WorldEnd~=nil and now<b.WorldEnd
end

function B.Advance(b,now,clock)
 if not b.NextWorld then return end
 local function event(name)
  if b.Model:GetAttribute("WorldState")~=name then b.Model:SetAttribute("WorldState",name) end
 end
 if b.WorldEnd then
  if not b.Dead and now<b.WorldEnd then
   event("Active")
   b.Model:SetAttribute("TimeLeft",math.ceil(b.WorldEnd-now))
   return
  end
  b.Model:SetAttribute("WorldResult",b.Dead and "Defeated" or "Expired")
  b.WorldEnd=nil
  b.Model:SetAttribute("WorldEnd",nil)
  b.RestoreAt=now+Timing.Recovery
  b.Dead=true
  B.ClearWarning(b)
 end
 if b.RestoreAt and now>=b.RestoreAt then
  b.MaxHealth=b.BaseHealth
  b.Model:SetAttribute("MaxHealth",b.MaxHealth)
  B.Reset(b,clock)
 end
 if now>=b.NextWorld then
  local start=b.NextWorld+math.floor((now-b.NextWorld)/Timing.Interval)*Timing.Interval
  b.NextWorld=start+Timing.Interval
  b.Model:SetAttribute("NextWorld",b.NextWorld)
  if now<start+Timing.Duration then
   -- Preserve earned damage and credit if players are in a beginner fight.
   if b.Dead or not next(b.Contributors) then B.Reset(b,clock) end
   b.Health+=Timing.MaxHealth-b.MaxHealth
   b.MaxHealth=Timing.MaxHealth
   b.VisualHealth=b.Health
   b.WorldEnd=start+Timing.Duration
   b.Model:SetAttribute("Health",b.Health)
   b.Model:SetAttribute("MaxHealth",b.MaxHealth)
   b.Model:SetAttribute("WorldEnd",b.WorldEnd)
   b.Model:SetAttribute("TimeLeft",math.ceil(b.WorldEnd-now))
   b.Model:SetAttribute("WorldResult",nil)
   event("Active")
   return
  end
 end
 local untilStart=b.NextWorld-now
 event(untilStart<=Timing.Prepare and "Preparing" or untilStart<=Timing.Announce and "Announced"
  or b.RestoreAt and "Cooldown" or "Inactive")
end

function B.Step(b,dt,now)
 B.Advance(b,workspace:GetServerTimeNow(),now)
 if b.Dead then B.ClearWarning(b); state(b,b.RestoreAt and b.Health>0 and "Expired" or "Defeated"); return end
 dt=math.clamp(dt,0,.2)
 b.Phase=b.Health<=b.MaxHealth*.2 and 3 or b.Health<=b.MaxHealth*.5 and 2 or 1; b.Model:SetAttribute("Phase",b.Phase)
 if b.Health<(b.VisualHealth or b.Health) then b.FlashUntil=now+.2 end
 b.VisualHealth=b.Health
 pose(b,now)
 local nearest,target,distance=nil,nil,math.huge
 for _,player in Players:GetPlayers() do
  local r=living(player)
  if r and math.abs(r.Position.Y-HOME.Y)<12 and flat(r.Position-HOME).Magnitude<=22 then
   local d=flat(r.Position-b.Position).Magnitude
   if d<distance then nearest=player; target=r; distance=d end
  end
 end
 if not target then
  B.ClearWarning(b); b.EmptyAt=b.EmptyAt or now; state(b,"Returning")
  local delta=HOME-b.Position
  if delta.Magnitude>.1 then b.Position+=delta.Unit*math.min(delta.Magnitude,dt*8); pivotBoss(b,CFrame.new(b.Position)) end
  if not b.WorldEnd and now-b.EmptyAt>=8 then B.Reset(b,now) end
  return
 end
 b.EmptyAt=nil; b.Started=b.Started or now
 if not b.WorldEnd then
  local left=math.max(0,math.ceil(180-(now-b.Started)))
  b.Model:SetAttribute("TimeLeft",left)
  if left==0 then B.Reset(b,now); b.Stats.Recoveries+=1; return end
 end
 if b.Attack then
  if now>=b.Attack.ResolveAt then
   local attack=b.Attack
   for _,player in Players:GetPlayers() do
    local r,h=living(player)
    if r and flat(r.Position-attack.Position).Magnitude<=attack.Radius and math.abs(r.Position.Y-attack.Position.Y)<8 then
     h:TakeDamage(attack.Damage); b.Stats.Hits+=1
    end
   end
   b.Stats.Attacks+=1; b.ImpactAt=now; b.Model:SetAttribute("LastImpactAt",workspace:GetServerTimeNow()); B.ClearWarning(b); b.NextAttack=now+(b.Phase>=2 and 2.6 or 3.4); b.RecoverUntil=now+.65; state(b,"Recovering")
  end
  return
 end
 if now<(b.RecoverUntil or 0) then return end
 local direction=flat(target.Position-b.Position)
 if distance>9 then
  state(b,"Chasing")
  local step=direction.Unit*math.min(distance-9,dt*(b.Phase==2 and 9 or 6))
  local params=RaycastParams.new(); params.FilterType=Enum.RaycastFilterType.Exclude
  local ignore={b.Model}; for _,p in Players:GetPlayers() do if p.Character then table.insert(ignore,p.Character) end end; params.FilterDescendantsInstances=ignore; params.RespectCanCollide=true
  local obstacle=workspace:Raycast(b.Position,step.Unit*4,params)
  if not obstacle then
   b.Position+=step; b.Stuck=0; b.Stats.Moves+=1
   pivotBoss(b,CFrame.lookAt(b.Position,b.Position+direction.Unit))
  else
   b.Stuck+=dt
   if b.Stuck>3 then b.Position=HOME; pivotBoss(b,CFrame.new(HOME)); b.Stuck=0; b.Stats.Recoveries+=1 end
  end
 elseif now>=b.NextAttack then
  state(b,"Telegraph")
  local radius=b.Phase==3 and 15 or b.Phase==2 and 13 or 10
  b.Attack={Position=Vector3.new(b.Position.X,1.8,b.Position.Z),Radius=radius,StartAt=now,ResolveAt=now+(b.Phase==3 and 2.1 or b.Phase==2 and 1.15 or 1.5),Damage=b.Phase==3 and 28 or b.Phase==2 and 24 or 16}
  b.Model:SetAttribute("AttackName",b.Phase==3 and "ANCIENT RUPTURE" or "GROUND SLAM")
  local warning=Instance.new("Part"); warning.Name="BrambleAttackWarning"; warning.Shape=Enum.PartType.Cylinder; warning.Size=Vector3.new(.12,radius*2,radius*2)
  warning.CFrame=CFrame.new(b.Attack.Position)*CFrame.Angles(0,0,math.pi/2); warning.Anchored=true; warning.CanCollide=false; warning.CanTouch=false; warning.CanQuery=false
  warning.Color=Color3.fromHex(b.Phase==3 and "C6FF78" or "FFB85E"); warning.Material=Enum.Material.Neon; warning.Transparency=.5; warning.Parent=workspace; b.Warning=warning
 else state(b,"Stalking") end
end
return B
