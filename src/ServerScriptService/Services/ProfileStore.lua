-- Session-locked, versioned persistence. Studio uses isolated memory by default.
local RunService=game:GetService("RunService")
local Http=game:GetService("HttpService")
local C=require(game.ReplicatedStorage.Shared.GameConfig)
local P={Profiles={},Memory={}}
local dev=RunService:IsStudio() or C.DevelopmentData
local token=game.JobId..":"..Http:GenerateGUID(false)
local store=nil
local LEASE=180
local function clone(t) return Http:JSONDecode(Http:JSONEncode(t)) end
function P.Default()
 return {Version=5,XP=0,Coins=0,Foods={},Elements={Nature=0,Electric=0,Fire=0},Mutations={},Mutation="Mochi",Upgrades={Reach=0,Metabolism=0},Settings={Muted=false,ReducedMotion=false,ReducedEffects=false,ShowPets=true,ShowGuardians=true},Region=false,MeadowSeeds={},MeadowDefeats=0,MeadowComplete=false,Wins=0,PetUnlocked=false,GuardianUnlocked=false}
end
local function migrate(raw)
 if raw==nil then return P.Default() end
 if type(raw)~="table" or type(raw.Data)~="table" or type(raw.Data.Version)~="number" or raw.Data.Version>5 then return nil end
 local d=raw.Data; local out=P.Default()
 for _,key in {"XP","Coins"} do
  if type(d[key])~="number" or d[key]~=d[key] or d[key]<0 or d[key]>1e9 then return nil end
  out[key]=math.floor(d[key])
 end
 for _,f in C.Foods do out.Foods[f.Id]=type(d.Foods)=="table" and d.Foods[f.Id]==true or nil end
 for _,m in C.Mutations do out.Mutations[m.Id]=type(d.Mutations)=="table" and d.Mutations[m.Id]==true or nil end
 for key in out.Elements do
  local n=type(d.Elements)=="table" and d.Elements[key] or 0
  out.Elements[key]=type(n)=="number" and n==n and math.clamp(math.floor(n),0,1e7) or 0
 end
 for key in out.Upgrades do
  local n=type(d.Upgrades)=="table" and d.Upgrades[key] or 0
  out.Upgrades[key]=type(n)=="number" and n==n and math.clamp(math.floor(n),0,3) or 0
 end
 for key in out.Settings do out.Settings[key]=type(d.Settings)=="table" and d.Settings[key]==true end
 if type(d.Settings)~="table" or d.Settings.ShowPets==nil then out.Settings.ShowPets=true end
 if type(d.Settings)~="table" or d.Settings.ShowGuardians==nil then out.Settings.ShowGuardians=true end
 out.Mutation=out.Mutations[d.Mutation] and d.Mutation or "Mochi"
 out.Region=d.Region==true
 if type(d.MeadowSeeds)=="table" then for i=1,6 do out.MeadowSeeds["Meadow_"..i]=d.MeadowSeeds["Meadow_"..i]==true or nil end end
 if type(d.MeadowDefeats)=="number" and d.MeadowDefeats==d.MeadowDefeats then out.MeadowDefeats=math.clamp(math.floor(d.MeadowDefeats),0,2) end
 out.MeadowComplete=d.MeadowComplete==true; out.Wins=type(d.Wins)=="number" and d.Wins==d.Wins and math.clamp(math.floor(d.Wins),0,1000000) or 0
 out.PetUnlocked=d.PetUnlocked==true or out.MeadowComplete
 out.GuardianUnlocked=d.GuardianUnlocked==true or out.MeadowComplete
 return out
end
function P.Load(player)
 local id=player.UserId
 if dev then
  local data=clone(P.Memory[id] or P.Default()); P.Profiles[id]={Data=data,Writable=true,Dev=true}
  return data,"SESSION ONLY"
 end
 if not store then store=game:GetService("DataStoreService"):GetDataStore("FEEDIT_PROFILE_V2") end
 for attempt=1,3 do
  local ok,result=pcall(function()
   return store:UpdateAsync("User_"..id,function(old)
    if old and old.Lock and old.Lock.Token~=token and old.Lock.Expires>os.time() then return nil end
    local data=migrate(old); if not data then return nil end
    return {Data=data,Lock={Token=token,Expires=os.time()+LEASE}},{id}
   end)
  end)
  if ok then
   if result and result.Lock and result.Lock.Token==token then
    P.Profiles[id]={Data=result.Data,Writable=true,Expires=result.Lock.Expires}; return result.Data,"SAVED"
   end
   break
  end
  task.wait(attempt)
 end
 -- Never allow fallback defaults to overwrite valid or locked data.
 local data=P.Default(); P.Profiles[id]={Data=data,Writable=false}; return data,"TEMPORARY / SAVE UNAVAILABLE"
end
function P.Save(player,release)
 local id=player.UserId; local profile=P.Profiles[id]
 if not profile or not profile.Writable then return false end
 if profile.Saving then return false end
 profile.Saving=true
 local data=clone(profile.Data)
 if profile.Dev then
  P.Memory[id]=data; profile.Saving=false; return true
 end
 local success=false
 for attempt=1,3 do
  local now=os.time()
  if now>=profile.Expires then profile.Writable=false; break end
  local ok,result=pcall(function()
   return store:UpdateAsync("User_"..id,function(old)
    if not old or not old.Lock or old.Lock.Token~=token or old.Lock.Expires<=os.time() then return nil end
    return {Data=data,Lock=not release and {Token=token,Expires=os.time()+LEASE} or nil},{id}
   end)
  end)
  if ok and result then
   success=true; profile.Expires=not release and result.Lock.Expires or 0; break
  end
  if ok then profile.Writable=false; break end
  task.wait(attempt)
 end
 profile.Saving=false
 if not success then player:SetAttribute("SaveStatus","SAVE RETRY NEEDED") end
 return success
end
function P.Release(player)
 local profile=P.Profiles[player.UserId]
 if profile then
  while profile.Saving do task.wait(.1) end
  P.Save(player,true); P.Profiles[player.UserId]=nil
 end
end
return P
