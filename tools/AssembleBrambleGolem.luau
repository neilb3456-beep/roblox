-- Edit-mode repair after Studio closed before the generated template was saved.
-- The six meshes were created by Roblox Studio's native mesh generator for this project.
local storage = game:GetService("ReplicatedStorage")
local assets = storage:FindFirstChild("EnemyAssets") or Instance.new("Folder")
assets.Name = "EnemyAssets"
assets.Parent = storage
local previous = assets:FindFirstChild("BrambleGolem")
if previous then previous:Destroy() end
local model = Instance.new("Model")
model.Name = "BrambleGolem"
local pieces = {
 {"RecoveredGolemTorso", "torso", "torso_geom", Vector3.new(0,0,0), "104624568433526"},
 {"RecoveredGolem_head", "head", "head_geom", Vector3.new(0,3.8,-.95), "98043955447698"},
 {"RecoveredGolem_left_arm", "left arm", "left arm_geom", Vector3.new(-3.4,-.4,0), "126546192645147"},
 {"RecoveredGolem_right_arm", "right arm", "right arm_geom", Vector3.new(3.4,-.4,0), "135410078511472"},
 {"RecoveredGolem_left_leg", "left leg", "left leg_geom", Vector3.new(-1.5,-3.55,0), "102080864153136"},
 {"RecoveredGolem_right_leg", "right leg", "right leg_geom", Vector3.new(1.5,-3.55,0), "117945503688209"},
}
for _,definition in pieces do
 local source=storage:FindFirstChild(definition[1])
 assert(source and source:IsA("MeshPart"), "Missing generated mesh: "..definition[1])
 local group=Instance.new("Model")
 group.Name=definition[2]
 local part=source
 part.Name=definition[3]
 part.TextureID="rbxassetid://"..definition[5]
 part.CFrame=CFrame.new(definition[4])
 part.Anchored=true
 part.CanCollide=false
 part.CanTouch=false
 part.CanQuery=false
 part.Parent=group
 group.Parent=model
 if definition[2]=="torso" then model.PrimaryPart=part end
end
model.Parent=assets
return model:GetFullName().." / "..tostring(select(2,model:GetBoundingBox()))
