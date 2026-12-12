-- Server owns all food claims, progression, mutations, currency and boss rewards.
local Players=game:GetService("Players")
local RS=game:GetService("ReplicatedStorage")
local Tween=game:GetService("TweenService")
local C=require(RS.Shared.GameConfig)
local DNA=require(RS.Shared.MutationDNA)
local Profiles=require(script.Parent.ProfileStore)
local BossEncounter=require(script.Parent.BossEncounter)
local S={Players={},Foods={},Metrics={Feeds=0,Rejected=0,Mutations=0,BossWins=0}}
local remoteFolder=Instance.new("Folder"); remoteFolder.Name="FeedItRemotes"; remoteFolder.Parent=RS
local action=Instance.new("RemoteEvent"); action.Name="Action"; action.Parent=remoteFolder
local state=Instance.new("RemoteEvent"); state.Name="State"; state.Parent=remoteFolder
local effect=Instance.new("RemoteEvent"); effect.Name="Effect"; effect.Parent=remoteFolder
local function root(player)
 local ch=player.Character; local h=ch and ch:FindFirstChildOfClass("Humanoid")
 return h and h.Health>0 and ch:FindFirstChild("HumanoidRootPart") or nil
end
function S.Push(player,notice)
 local s=S.Players[player]; if not s then return end
 local level,current,required=C.Progress(s.Data.XP)
 player:SetAttribute("FeedItLevel",level); player:SetAttribute("Mutation",s.Data.Mutation); player:SetAttribute("PetUnlocked",s.Data.PetUnlocked); player:SetAttribute("GuardianUnlocked",s.Data.GuardianUnlocked)
 local mix=DNA.Mix(s.Data.Elements)
 player:SetAttribute("NatureDNA",mix.Nature); player:SetAttribute("FireDNA",mix.Fire); player:SetAttribute("ElectricDNA",mix.Electric); player:SetAttribute("DNAStrength",mix.Strength)
 local ready={}; local now=os.clock(); local serverNow=workspace:GetServerTimeNow()
 for slot in C.CombatSlots do ready[slot]=serverNow+math.max(0,((s.CombatAt or {})[slot] or 0)-now) end
 local equipped=C.MutationById[s.Data.Mutation]
 state:FireClient(player,{Data=s.Data,Level=level,CurrentXP=current,RequiredXP=required,Notice=notice,AbilityReady=serverNow+math.max(0,(s.AbilityAt or 0)-now),CombatReady=ready,UltimateCharge=s.UltimateCharge or 0,CombatFamily=equipped and equipped.Family or "Nature"})
end
function S.Unlock(s)
 local chosen=nil
 for _,m in C.Mutations do
  local eligible=DNA.Eligible(m.Recipe,s.Data.Elements)
  if eligible and not s.Data.Mutations[m.Id] then
   s.Data.Mutations[m.Id]=true; chosen=m.Id; S.Metrics.Mutations+=1
  end
 end
 if chosen then s.Data.Mutation=chosen end
 return chosen
end
local function meadowProgress(s)
 local seeds=0; for i=1,6 do if s.Data.MeadowSeeds["Meadow_"..i] then seeds+=1 end end
 return seeds
end
function S.CheckMeadow(player)
 local s=S.Players[player]; if not s or s.Data.MeadowComplete then return false end
 if meadowProgress(s)<6 or s.Data.MeadowDefeats<2 then return false end
 s.Data.MeadowComplete=true; s.Data.PetUnlocked=true; s.Data.GuardianUnlocked=true; s.Data.Wins+=1; s.Data.Coins+=150; s.Data.XP+=160
 S.Push(player,"SUNNY MEADOW CLEARED! Pipseed and Thornheart join you • +1 win / +150 crumbs / +160 XP")
 return true
end
function S.Feed(player,id,abilityReach)
 local s=S.Players[player]; local food=S.Foods[id]; local r=root(player)
 if not s or not r or not food or not food.Available then return false,"Unavailable" end
 local now=os.clock(); local reach=abilityReach or C.BaseReach+s.Data.Upgrades.Reach*2
 if (food.Position-r.Position).Magnitude>reach then return false,"Too far" end
 if food.Region=="SunnyMeadow" and not s.Data.Region then return false,"Sunny Meadow is locked" end
 if not abilityReach and now<s.FeedAt then return false,"Cooldown" end
 local level=C.Progress(s.Data.XP)
 if level<food.Def.Level then return false,"Grow to level "..food.Def.Level end
 -- Claim before any yield. A second player/request cannot receive this food.
 food.Available=false; food.Model:SetAttribute("Available",false); food.Prompt.Enabled=false
 s.FeedAt=now+((s.MagnetUntil or 0)>now and .3 or C.FeedCooldown)
 local f=food.Def; local xp=math.floor(f.XP*(1+s.Data.Upgrades.Metabolism*.1))
 s.Data.XP+=xp; s.Data.Coins+=f.Coins; s.Data.Foods[f.Id]=true; s.Data.Elements[f.Family]+=1
 if food.Region=="SunnyMeadow" and not s.Data.MeadowSeeds[id] then s.Data.MeadowSeeds[id]=true end
 local unlocked=S.Unlock(s); S.Metrics.Feeds+=1
 s.UltimateCharge=math.min(100,(s.UltimateCharge or 0)+4)
 player:SetAttribute("LastEat",workspace:GetServerTimeNow())
 effect:FireAllClients("Eat",{Pickup=id,Position=food.Position,Color=f.Color,UserId=player.UserId,XP=xp,Mutation=unlocked})
 S.Push(player,unlocked and ("DISCOVERED "..C.MutationById[unlocked].Name) or nil)
 if food.Region=="SunnyMeadow" then S.CheckMeadow(player) end
 Tween:Create(food.Main,TweenInfo.new(.22),{Size=Vector3.one*.05,Transparency=1}):Play()
 for _,p in food.Model:GetChildren() do if p:IsA("BasePart") and p~=food.Main then p.Transparency=1 end end
 task.delay(C.FoodRespawn,function()
  if not food.Model.Parent then return end
  food.Main.Size=food.Size
  for _,p in food.Model:GetChildren() do if p:IsA("BasePart") then p.Transparency=0 end end
  food.Available=true; food.Model:SetAttribute("Available",true); food.Prompt.Enabled=true
 end)
 return true,"Consumed"
end
local function damageMeadow(player,chosen,damage,color)
 if not chosen or chosen.Dead then return false end
 chosen.Health=math.max(0,chosen.Health-damage); chosen.Model:SetAttribute("Health",chosen.Health)
 chosen.Contributors[player]=true
 effect:FireAllClients("BossHit",{Position=chosen.Position,Color=color,Combo=false,Damage=damage})
 if chosen.Health==0 then
  chosen.Dead=true; chosen.Model:SetAttribute("State","Defeated")
  for contributor in chosen.Contributors do
   local profile=S.Players[contributor]
   if profile then
    profile.Data.MeadowDefeats=math.min(2,profile.Data.MeadowDefeats+1)
    profile.Data.Coins+=18; profile.Data.XP+=28
    S.Push(contributor,"Brambleling defeated! +18 crumbs / +28 XP")
    S.CheckMeadow(contributor)
   end
  end
  for _,part in chosen.Model:GetChildren() do if part:IsA("BasePart") then part.Transparency=.8 end end
  chosen.RespawnAt=os.clock()+14
 end
 return true
end
function S.StageHit(player,def)
 local s=S.Players[player]; local r=root(player); if not s or not r or not s.Data.Region then return false end
 local chosen,distance=nil,math.huge
 for _,enemy in S.MeadowEnemies do
  if not enemy.Dead then
   local d=(enemy.Position-r.Position).Magnitude
   if d<distance and d<=19 then chosen=enemy; distance=d end
  end
 end
 if not chosen then return false end
 local damage=(def.Family=="Fire" and 35 or def.Family=="Electric" and 32 or 30)+(s.Data.GuardianUnlocked and 8 or 0)
 return damageMeadow(player,chosen,damage,def.Color)
end
local function nearby(player,range)
 local r=root(player); local list={}; if not r then return list end
 for id,f in S.Foods do
  if f.Available and f.Def.Level<=C.Progress(S.Players[player].Data.XP) then
   local distance=(f.Position-r.Position).Magnitude
   if distance<=range then table.insert(list,{Id=id,Distance=distance,Direction=f.Position-r.Position}) end
  end
 end
 table.sort(list,function(a,b) return a.Distance<b.Distance end); return list
end
local function bossHit(player,mutation,amount,reach)
 local boss=S.Boss; local r=root(player)
 if boss and boss.WorldEnd and not BossEncounter.CanJoin(boss,workspace:GetServerTimeNow()) then return false end
 if not boss or boss.Dead or not r or (r.Position-boss.Position).Magnitude>(reach or 28) then return false end
 local definition=C.MutationById[mutation]
 local family=definition and definition.Family or "Nature"
 local now=os.clock(); local combo=not amount and boss.LastFamily and boss.LastFamily~=family and now-boss.LastAt<10
 local damage=(amount or (combo and 65 or 30))+(S.Players[player].Data.GuardianUnlocked and 8 or 0)
 boss.LastFamily=family; boss.LastAt=now; boss.Health=math.max(0,boss.Health-damage)
 boss.Contributors[player]=(boss.Contributors[player] or 0)+damage; boss.Model:SetAttribute("Contribution_"..player.UserId,boss.Contributors[player]); boss.Model:SetAttribute("Health",boss.Health)
 effect:FireAllClients("BossHit",{Position=boss.Position,Color=definition and definition.Color or Color3.fromHex("A7E8AC"),Combo=combo,Damage=damage})
 if boss.Health==0 then
  boss.Dead=true; S.Metrics.BossWins+=1
  for contributor in boss.Contributors do
   local s=S.Players[contributor]
   if s then s.Data.Coins+=100; s.Data.XP+=180; S.Push(contributor,"TEAM FEAST! +100 crumbs / +180 XP") end
  end
  for _,p in boss.Model:GetDescendants() do if p:IsA("BasePart") then p.Transparency=.8 end end
  -- A single server clock owns recovery, so an old delay cannot reset a new event.
  boss.RestoreAt=workspace:GetServerTimeNow()+C.WorldBoss.Recovery
 end
 return true
end
local function combatGeometry(slot,family,origin,forward,target)
 local offset=Vector3.new(target.X-origin.X,0,target.Z-origin.Z)
 local distance=offset.Magnitude
 if math.abs(target.Y-origin.Y)>15 then return false end
 local facing=distance<.1 and 1 or forward:Dot(offset.Unit)
 if slot=="M1" then
  if family=="Nature" then return distance<=10 and facing>=.15 end
  return distance<=22 and facing>=.72
 elseif slot=="E" then
  if family=="Electric" then return distance<=24 end
  return distance<=(family=="Nature" and 20 or 18) and facing>=(family=="Nature" and .48 or .18)
 elseif slot=="R" then
  if family=="Fire" then return (target-(origin+forward*15)).Magnitude<=9 end
  return distance<=(family=="Nature" and 14 or 18)
 elseif slot=="F" then
  if family=="Fire" then return distance<=32 and facing>=-.1 end
  return distance<=(family=="Nature" and 26 or 30)
 end
 return false
end
local function resolveCombat(player,slot,mutation,family,origin,forward)
 local s=S.Players[player]; local r=root(player)
 if not s or not r or (r.Position-origin).Magnitude>35 then return end
 local definition=C.MutationById[mutation]
 local color=definition and definition.Color or Color3.fromHex("A7E8AC")
 local damage=C.CombatDamage[family][slot]
 local guardian=s.Data.GuardianUnlocked and 8 or 0
 local candidates={}
 if S.Boss and not S.Boss.Dead then table.insert(candidates,{Kind="Boss",Position=S.Boss.Position}) end
 if s.Data.Region and player:GetAttribute("CurrentStage")=="SunnyMeadow" then
  for _,enemy in S.MeadowEnemies do if not enemy.Dead then table.insert(candidates,{Kind="Enemy",Enemy=enemy,Position=enemy.Position}) end end
 end
 table.sort(candidates,function(a,b) return (a.Position-origin).Magnitude<(b.Position-origin).Magnitude end)
 local cap=slot=="M1" and 1 or slot=="E" and (family=="Electric" and 3 or 2) or slot=="R" and 4 or 8
 local hits={}
 for _,candidate in candidates do
  if #hits>=cap then break end
  if combatGeometry(slot,family,origin,forward,candidate.Position) then
   local applied
   if candidate.Kind=="Boss" then applied=bossHit(player,mutation,damage,35)
   else applied=damageMeadow(player,candidate.Enemy,damage+guardian,color) end
   if applied then table.insert(hits,candidate.Position) end
  end
 end
 if slot=="F" then
  local foods=nearby(player,24); local eaten=0
  for _,food in foods do
   if S.Feed(player,food.Id,24) then eaten+=1 end
   if eaten>=5 then break end
  end
 elseif #hits>0 then
  local charge=slot=="M1" and 8 or slot=="E" and 12 or 18
  s.UltimateCharge=math.min(100,(s.UltimateCharge or 0)+charge)
 end
 effect:FireAllClients("Combat",{Slot=slot,Family=family,Position=origin,Direction=forward,Targets=hits,Ultimate=slot=="F",Anticipation=false})
 S.Push(player,C.CombatNames[family][slot]..(#hits>0 and " hit!" or "!"))
end
function S.Combat(player,slot)
 local s=S.Players[player]; local r=root(player); local spec=type(slot)=="string" and C.CombatSlots[slot]
 if not s or not r or not spec then return false,"Invalid combat action" end
 local level=C.Progress(s.Data.XP)
 if level<spec.Level then return false,"Unlock at level "..spec.Level end
 local mutation=s.Data.Mutation; local definition=C.MutationById[mutation]
 if slot~="M1" and (not definition or not s.Data.Mutations[mutation]) then return false,"Discover a mutation first" end
 local family=definition and definition.Family or "Nature"
 local now=os.clock(); s.CombatAt=s.CombatAt or {}
 if now<(s.CombatAt[slot] or 0) then return false,"Attack cooling down" end
 if slot=="F" and (s.UltimateCharge or 0)<spec.Charge then return false,"Ultimate not charged" end
 -- Commit cooldown and charge before any delayed impact or remote effect.
 s.CombatAt[slot]=now+spec.Cooldown
 if slot=="F" then s.UltimateCharge=0 end
 local origin=r.Position
 local look=r.CFrame.LookVector; local forward=Vector3.new(look.X,0,look.Z)
 forward=forward.Magnitude>.1 and forward.Unit or Vector3.new(0,0,-1)
 if slot=="F" then
  effect:FireAllClients("Combat",{Slot=slot,Family=family,Position=origin,Direction=forward,Targets={},Ultimate=true,Anticipation=true})
  S.Push(player,C.CombatNames[family].F.."!")
  task.delay(.55,function() resolveCombat(player,slot,mutation,family,origin,forward) end)
 else resolveCombat(player,slot,mutation,family,origin,forward) end
 return true,"Activated"
end
function S.Ability(player)
 local s=S.Players[player]; local r=root(player); local now=os.clock()
 if not s or not r or now<(s.AbilityAt or 0) then return false,"Ability cooling down" end
 local mutation=s.Data.Mutation; local def=C.MutationById[mutation]
 if not def or not s.Data.Mutations[mutation] then return false,"Feed 4 snacks of one element to evolve" end
 s.AbilityAt=now+C.AbilityCooldown
 local range=({Sproutkin=22,Voltbit=16,Emberling=19,Stormbud=18,Sunflare=18,PlasmaPuff=26})[mutation]
 local cap=({Sproutkin=2,Voltbit=3,Emberling=3,Stormbud=1,Sunflare=5,PlasmaPuff=4})[mutation]
 if mutation=="Stormbud" then s.MagnetUntil=now+8 end
 local eaten=0
 for _,f in nearby(player,range) do
  if mutation=="Emberling" and f.Direction.Magnitude>0 and r.CFrame.LookVector:Dot(f.Direction.Unit)<.35 then continue end
  if S.Feed(player,f.Id,range) then eaten+=1 end
  if eaten>=cap then break end
 end
 bossHit(player,mutation)
 S.StageHit(player,def)
 effect:FireAllClients("Ability",{Position=r.Position,Color=def.Color,Mutation=mutation})
 S.Push(player,def.Ability.."!"); return true,"Activated"
end
function S.Upgrade(player,key)
 local s=S.Players[player]
 if not s or (key~="Reach" and key~="Metabolism") then return false end
 local rank=s.Data.Upgrades[key]; local cost=60*2^rank
 if rank>=3 then return false,"Already maxed" end
 if s.Data.Coins<cost then return false,"Need "..cost.." crumbs" end
 s.Data.Coins-=cost; s.Data.Upgrades[key]+=1; S.Push(player,key.." upgraded!"); return true
end
function S.Travel(player,destination)
 local s=S.Players[player]; local r=root(player)
 local humanoid=player.Character and player.Character:FindFirstChildOfClass("Humanoid")
 if not s or not r or not humanoid or humanoid.Health<=0 then return false,"Wait until you respawn" end
 local joining=destination=="WorldBoss"
 if joining then
  if not BossEncounter.CanJoin(S.Boss,workspace:GetServerTimeNow()) then return false,"The world event has closed" end
 elseif destination~="Village" and destination~="Meadow" then return false end
 if destination=="Meadow" and C.Progress(s.Data.XP)<5 then return false,"Reach level 5 to visit Sunny Meadow" end
 if (s.TravelAt or 0)>os.clock() then return false,"Portal recharging" end
 s.TravelAt=os.clock()+3
 local meadow=destination=="Meadow"
 player:SetAttribute("CurrentStage",meadow and "SunnyMeadow" or "SnackVillage")
 if meadow then s.Data.Region=true end
 if joining then
  local away=S.Boss.Position-S.Boss.Home
  -- Enter along the arena axis, clear of the electric orchard to the west.
  local landing=S.Boss.Home+Vector3.new(0,0,away.Z < -5 and 17 or -17)
  player.Character:PivotTo(CFrame.lookAt(landing,S.Boss.Home))
  effect:FireClient(player,"ArenaArrival",{Landing=landing,Focus=S.Boss.Position})
 else
  player.Character:PivotTo(CFrame.new(meadow and 230 or 0,6,meadow and 53 or 57))
 end
 r.AssemblyLinearVelocity=Vector3.zero; r.AssemblyAngularVelocity=Vector3.zero
 if joining then S.Push(player) else S.Push(player,meadow and "Welcome to Sunny Meadow" or "Welcome home to Dragonhaven") end
 return true
end
function S.Handle(player,kind,value)
 local s=S.Players[player]; if not s then return end
 local now=os.clock(); s.Tokens=math.min(12,s.Tokens+(now-s.TokenAt)*8); s.TokenAt=now
 if s.Tokens<1 then S.Metrics.Rejected+=1; return end; s.Tokens-=1
 if type(kind)~="string" or #kind>24 or (value~=nil and (type(value)~="string" or #value>40)) then S.Metrics.Rejected+=1; return end
 local ok,message
 if kind=="Sync" then S.Push(player); return
 elseif kind=="Feed" then ok,message=S.Feed(player,value)
 elseif kind=="Ability" then ok,message=S.Ability(player)
 elseif kind=="Combat" then ok,message=S.Combat(player,value)
 elseif kind=="Travel" then ok,message=S.Travel(player,value)
 elseif kind=="Upgrade" then ok,message=S.Upgrade(player,value)
 elseif kind=="Equip" then
  if s.Data.Mutations[value] then s.Data.Mutation=value; S.Push(player,"Mutation equipped"); return end
 elseif kind=="Setting" then
  if s.Data.Settings[value]~=nil then s.Data.Settings[value]=not s.Data.Settings[value]; S.Push(player); return end
 end
 if not ok then S.Metrics.Rejected+=1; if message then S.Push(player,message) end end
end
local function makeFood(folder,def,pos,id,region)
 local model=Instance.new("Model"); model.Name=id; model:SetAttribute("FoodId",def.Id); model:SetAttribute("Available",true)
 local assets=RS:FindFirstChild("FoodAssets")
 local template=assets and assets:FindFirstChild(def.Id)
 local sculpted=template and template:IsA("MeshPart")
 local main=sculpted and template:Clone() or Instance.new("Part")
 main.Name="Bite"
 if sculpted then
  main.Size*=def.Size/math.max(main.Size.X,main.Size.Y,main.Size.Z)
 else
  main.Size=Vector3.one*def.Size; main.Color=def.Color
  main.Shape=def.Shape=="Fruit" and Enum.PartType.Ball or Enum.PartType.Block
 end
 main.CFrame=CFrame.new(pos); if def.Shape=="Crystal" then main.CFrame*=CFrame.Angles(.3,.4,.3) end
 main.Anchored=true; main.CanCollide=false; main.CanTouch=false; main.Material=Enum.Material.SmoothPlastic; main.Parent=model
 if not sculpted then
  local detail=Instance.new("Part"); detail.Name="Detail"; detail.Anchored=true; detail.CanCollide=false; detail.CanTouch=false
  detail.Size=Vector3.new(def.Size*.22,def.Size*.4,def.Size*.22); detail.Position=pos+Vector3.new(0,def.Size*.6,0)
  detail.Color=def.Family=="Nature" and Color3.fromHex("68956E") or Color3.fromHex("FFF2CB"); detail.Parent=model
 end
 if def.Shape=="Battery" and not sculpted then
  main.Size=Vector3.new(def.Size*.75,def.Size*1.3,def.Size*.75)
  local stripe=Instance.new("Part"); stripe.Name="Band"; stripe.Size=Vector3.new(def.Size*.78,.3,def.Size*.78); stripe.Position=pos
  stripe.Color=Color3.fromHex("58536D"); stripe.Anchored=true; stripe.CanCollide=false; stripe.CanTouch=false; stripe.Parent=model
 end
 local prompt=Instance.new("ProximityPrompt"); prompt.Name="Eat"; prompt.ObjectText=def.Name.." / Lv."..def.Level; prompt.ActionText="Feed Mochi"
 prompt.MaxActivationDistance=C.BaseReach; prompt.RequiresLineOfSight=false; prompt.HoldDuration=0; prompt.KeyboardKeyCode=Enum.KeyCode.E; prompt.Parent=main
 model.PrimaryPart=main; model.Parent=folder
 S.Foods[id]={Def=def,Position=pos,Size=main.Size,Main=main,Model=model,Prompt=prompt,Available=true,Region=region}
 prompt.Triggered:Connect(function(player) S.Handle(player,"Feed",id) end)
end
function S.BuildFood()
 local old=workspace:FindFirstChild("Edibles"); if old then old:Destroy() end
 local folder=Instance.new("Folder"); folder.Name="Edibles"; folder.Parent=workspace
 local centers={Nature=Vector3.new(-38,0,-18),Electric=Vector3.new(44,0,-10),Fire=Vector3.new(52,0,-57)}
 for i,def in C.Foods do
  local center=centers[def.Family]; local offset=(i-1)%5
  for k=1,4 do
   local pos=center+Vector3.new((offset-2)*5,1.5+def.Size/2,(k-1)*4)
   makeFood(folder,def,pos,string.format("Food_%02d_%d",i,k))
  end
 end
 -- A snack trail immediately greets new players and teaches all three elements.
 local starter={C.Foods[1],C.Foods[6],C.Foods[11]}
 for i=1,15 do
  local def=starter[(i-1)%3+1]
  local pos=Vector3.new(i%2==0 and -8 or 8,2.5,62-i*3.2)
  makeFood(folder,def,pos,"Trail_"..i)
 end
 local meadow={C.Foods[1],C.Foods[2],C.Foods[3],C.Foods[4],C.Foods[6],C.Foods[11]}
 local positions={Vector3.new(205,3,33),Vector3.new(258,3,33),Vector3.new(201,3,-14),Vector3.new(259,3,-14),Vector3.new(209,3,-52),Vector3.new(251,3,-52)}
 for i,def in meadow do makeFood(folder,def,positions[i],"Meadow_"..i,"SunnyMeadow") end
end
function S.BuildBoss()
 S.Boss=BossEncounter.Create(C.BossHealth)
 BossEncounter.Schedule(S.Boss,workspace:GetServerTimeNow())
end
function S.BuildMeadowEnemies()
 S.MeadowEnemies={}
 for i,home in {Vector3.new(201,3,-31),Vector3.new(259,3,-31)} do
  local model=Instance.new("Model"); model.Name="Brambleling_"..i
  local function piece(name,size,offset,color,shape)
   local part=Instance.new("Part"); part.Name=name; part.Size=size; part.Shape=shape or Enum.PartType.Ball
   part.Color=Color3.fromHex(color); part.Anchored=true; part.CanCollide=false; part.CanTouch=false
   part.CFrame=CFrame.new(home+offset); part.Parent=model; return part
  end
  local body=piece("BarkBody",Vector3.new(4,3.2,3.4),Vector3.zero,"745847"); model.PrimaryPart=body
  piece("MossCap",Vector3.new(4.5,1.8,3.8),Vector3.new(0,1.45,0),"779E68")
  for _,side in {-1,1} do
   piece("Eye",Vector3.new(.65,.7,.4),Vector3.new(side*.9,.3,-1.6),"FFF0A7").Material=Enum.Material.Neon
   piece("RootLeg",Vector3.new(1.1,1.3,1.2),Vector3.new(side*1.2,-1.7,0),"5E483B")
  end
  model:SetAttribute("Health",65); model:SetAttribute("MaxHealth",65); model:SetAttribute("State","Idle"); model.Parent=workspace
  S.MeadowEnemies[i]={Model=model,Home=home,Position=home,Health=65,Contributors={},Dead=false,NextAttack=os.clock()+3}
 end
end
function S.StepMeadow(dt,now)
 for _,enemy in S.MeadowEnemies do
  if enemy.Dead then
   if now>=enemy.RespawnAt then
    enemy.Dead=false; enemy.Health=65; enemy.Contributors={}; enemy.Position=enemy.Home; enemy.NextAttack=now+2
    enemy.Model:PivotTo(CFrame.new(enemy.Home)); enemy.Model:SetAttribute("Health",65); enemy.Model:SetAttribute("State","Idle")
    for _,part in enemy.Model:GetChildren() do if part:IsA("BasePart") then part.Transparency=0 end end
   end
   continue
  end
  local target,distance=nil,math.huge
  for _,player in Players:GetPlayers() do
   local r=root(player)
   if r and S.Players[player] and S.Players[player].Data.Region and math.abs(r.Position.Y-3)<10 then
    local d=(Vector3.new(r.Position.X,0,r.Position.Z)-Vector3.new(enemy.Position.X,0,enemy.Position.Z)).Magnitude
    if d<distance and (r.Position-enemy.Home).Magnitude<32 then target=player; distance=d end
   end
  end
  if enemy.Warning and now>=enemy.StrikeAt then
   local r=target and root(target); if r and (r.Position-enemy.Position).Magnitude<7 then
    local h=target.Character:FindFirstChildOfClass("Humanoid"); if h then h:TakeDamage(8) end
   end
   enemy.Warning:Destroy(); enemy.Warning=nil; enemy.NextAttack=now+3.2; enemy.Model:SetAttribute("State","Recovering")
  elseif enemy.Warning and not target then enemy.Warning:Destroy(); enemy.Warning=nil; enemy.Model:SetAttribute("State","Idle") end
  if not enemy.Warning then
   local destination=target and target.Character.HumanoidRootPart.Position or enemy.Home
   local delta=Vector3.new(destination.X-enemy.Position.X,0,destination.Z-enemy.Position.Z)
   if delta.Magnitude>6 and (enemy.Position-enemy.Home).Magnitude<26 then
    enemy.Position+=delta.Unit*math.min(delta.Magnitude-6,dt*4.5)
    enemy.Model:PivotTo(CFrame.lookAt(enemy.Position,enemy.Position+delta.Unit)); enemy.Model:SetAttribute("State","Chasing")
   elseif target and now>=enemy.NextAttack and distance<8 then
    local warning=Instance.new("Part"); warning.Name="BramblelingWarning"; warning.Shape=Enum.PartType.Cylinder
    warning.Size=Vector3.new(.1,12,12); warning.CFrame=CFrame.new(enemy.Position.X,1.9,enemy.Position.Z)*CFrame.Angles(0,0,math.pi/2)
    warning.Color=Color3.fromHex("F6B675"); warning.Material=Enum.Material.Neon; warning.Transparency=.55
    warning.Anchored=true; warning.CanCollide=false; warning.CanTouch=false; warning.CanQuery=false; warning.Parent=workspace
    enemy.Warning=warning; enemy.StrikeAt=now+1.1; enemy.Model:SetAttribute("State","Telegraph")
   end
  end
  if (enemy.Position-enemy.Home).Magnitude>28 then enemy.Position=enemy.Home; enemy.Model:PivotTo(CFrame.new(enemy.Home)) end
 end
end
local function inIslandCircle(x,z,cx,cz,radius)
 local dx,dz=x-cx,z-cz
 return dx*dx+dz*dz<radius*radius
end
local function onAetherwild(position)
 local x,z=position.X,position.Z
 return inIslandCircle(x,z,0,0,108)
  or inIslandCircle(x,z,125,0,76)
  or inIslandCircle(x,z,122,-77,54)
  or inIslandCircle(x,z,173,-82,43)
  or inIslandCircle(x,z,230,0,69)
end
function S.Init()
 S.BuildFood(); S.BuildBoss(); S.BuildMeadowEnemies()
 task.spawn(function()
  local last=os.clock()
  while task.wait(.1) do local now=os.clock(); BossEncounter.Step(S.Boss,now-last,now); S.StepMeadow(now-last,now); last=now end
 end)
 local function join(player)
  local data,status=Profiles.Load(player)
  if not player.Parent then Profiles.Release(player); return end
  S.Players[player]={Data=data,FeedAt=0,AbilityAt=0,CombatAt={},UltimateCharge=0,Tokens=12,TokenAt=os.clock()}
  player:SetAttribute("CurrentStage","SnackVillage")
  player.CharacterAdded:Connect(function() player:SetAttribute("CurrentStage","SnackVillage") end)
  player:SetAttribute("SaveStatus",status); S.Push(player)
 end
 Players.PlayerAdded:Connect(join)
 Players.PlayerRemoving:Connect(function(player) Profiles.Release(player); S.Players[player]=nil end)
 for _,player in Players:GetPlayers() do task.spawn(join,player) end
 action.OnServerEvent:Connect(S.Handle)
 task.spawn(function()
  while task.wait(.5) do
   for player,s in S.Players do
    local r=root(player)
    local stage=player:GetAttribute("CurrentStage")
    if r and r.Position.Y>=-15 and onAetherwild(r.Position) then
     if stage~="SunnyMeadow" and r.Position.X>161 then
      if C.Progress(s.Data.XP)>=5 then
       s.Data.Region=true
       player:SetAttribute("CurrentStage","SunnyMeadow")
       S.Push(player,"SUNNY MEADOW • Find six seeds and defeat two Bramblelings")
       stage="SunnyMeadow"
      else
       player.Character:PivotTo(CFrame.new(143,5,0))
       r.AssemblyLinearVelocity=Vector3.zero
       S.Push(player,"Reach level 5 to explore beyond the crossing")
      end
     elseif stage=="SunnyMeadow" and r.Position.X<145 then
      player:SetAttribute("CurrentStage","SnackVillage")
      S.Push(player,"Back in Dragonhaven")
      stage="SnackVillage"
     end
    end
    local out=r and (r.Position.Y < -15 or not onAetherwild(r.Position))
    if out then
     player.Character:PivotTo(CFrame.new(stage=="SunnyMeadow" and 230 or 0,6,stage=="SunnyMeadow" and 53 or 57)); r.AssemblyLinearVelocity=Vector3.zero; r.AssemblyAngularVelocity=Vector3.zero
     S.Push(player,"Back on solid ground. Your progress is safe.")
    end
    if (s.MagnetUntil or 0)>os.clock() then
     local foods=nearby(player,18); if foods[1] then S.Feed(player,foods[1].Id,18) end
    end
   end
  end
 end)
 task.spawn(function()
  while task.wait(45) do for player in S.Players do task.spawn(Profiles.Save,player,false) end end
 end)
 game:BindToClose(function()
  local remaining=0
  for player in S.Players do remaining+=1; task.spawn(function() Profiles.Release(player); remaining-=1 end) end
  local deadline=os.clock()+25; while remaining>0 and os.clock()<deadline do task.wait(.1) end
 end)
 local gate=Instance.new("Part"); gate.Name="ExpeditionGate"; gate.Transparency=1; gate.Size=Vector3.new(12,8,2); gate.Position=Vector3.new(0,5,-91); gate.Anchored=true; gate.CanCollide=false; gate.Parent=workspace
 local prompt=Instance.new("ProximityPrompt"); prompt.ActionText="Enter Sunny Meadow"; prompt.ObjectText="Level 5"; prompt.MaxActivationDistance=12; prompt.Parent=gate
 function S.EnterMeadow(player)
  local s=S.Players[player]; local r=root(player)
  if not s or not r or (r.Position-gate.Position).Magnitude>15 then return false end
  if C.Progress(s.Data.XP)<5 then S.Push(player,"Reach level 5 to enter Sunny Meadow"); return false end
  s.Data.Region=true; player:SetAttribute("CurrentStage","SunnyMeadow")
  player.Character:PivotTo(CFrame.new(230,5,53)); r.AssemblyLinearVelocity=Vector3.zero
  S.Push(player,"SUNNY MEADOW • Find six seeds and defeat two Bramblelings")
  return true
 end
 prompt.Triggered:Connect(S.EnterMeadow)
 local returnGate=Instance.new("Part"); returnGate.Name="MeadowReturn"; returnGate.Transparency=1; returnGate.Size=Vector3.new(12,8,2); returnGate.Position=Vector3.new(230,5,65); returnGate.Anchored=true; returnGate.CanCollide=false; returnGate.Parent=workspace
 local returnPrompt=Instance.new("ProximityPrompt"); returnPrompt.ActionText="Return to Dragonhaven"; returnPrompt.ObjectText="Meadow portal"; returnPrompt.MaxActivationDistance=12; returnPrompt.Parent=returnGate
 function S.ReturnMeadow(player)
  local s=S.Players[player]; local r=root(player)
  if not s or not r or player:GetAttribute("CurrentStage")~="SunnyMeadow" or (r.Position-returnGate.Position).Magnitude>15 then return false end
  player:SetAttribute("CurrentStage","SnackVillage"); player.Character:PivotTo(CFrame.new(0,5,57)); r.AssemblyLinearVelocity=Vector3.zero
  S.Push(player,"Back in Dragonhaven")
  return true
 end
 returnPrompt.Triggered:Connect(S.ReturnMeadow)
 print("FEED IT ready: 81 edibles, 6 mutations, Sunny Meadow and moving Bramble Golem. Isolated Studio profile adapter active.")
end
return S
