-- Pure numerical rules. Safe to test without Workspace, Players or Instances.
local DNA={}
local FAMILIES={"Nature","Fire","Electric"}
local function safeCount(value)
 if type(value)~="number" or value~=value or value==math.huge or value==-math.huge then return 0 end
 return math.clamp(math.floor(value),0,1000000)
end
function DNA.Mix(elements)
 local counts={}; local total=0
 for _,family in FAMILIES do counts[family]=safeCount(elements and elements[family]); total+=counts[family] end
 local mix={Total=total,Strength=math.min(total/4,1)}
 for _,family in FAMILIES do mix[family]=total>0 and counts[family]/total or 0 end
 return mix
end
function DNA.Eligible(recipe,elements)
 if type(recipe)~="table" or type(elements)~="table" then return false end
 for family,needed in recipe do
  if type(needed)~="number" or needed<1 or safeCount(elements[family])<needed then return false end
 end
 return next(recipe)~=nil
end
return DNA
