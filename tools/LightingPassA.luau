-- FEED IT art direction, Dragonhaven late afternoon. Run in Studio Edit, then save.
-- Restrained warm late-afternoon sun and cool ambient fill; no asset uploads.
local lighting=game:GetService("Lighting")
lighting.LightingStyle=Enum.LightingStyle.Realistic
lighting.GlobalShadows=true
lighting.PrioritizeLightingQuality=true
lighting.Brightness=2.4
lighting.ExposureCompensation=-.25
lighting.ClockTime=16.4
lighting.GeographicLatitude=25
lighting.ShadowSoftness=.35
lighting.Ambient=Color3.fromRGB(60,66,80)
lighting.OutdoorAmbient=Color3.fromRGB(95,100,112)
lighting.ColorShift_Top=Color3.fromRGB(255,214,170)
lighting.ColorShift_Bottom=Color3.fromRGB(109,120,143)
lighting.EnvironmentDiffuseScale=.35
lighting.EnvironmentSpecularScale=.5

local atmosphere=lighting:FindFirstChildOfClass("Atmosphere") or Instance.new("Atmosphere")
atmosphere.Name="SnackVillageAtmosphere"; atmosphere.Parent=lighting
atmosphere.Density=.34; atmosphere.Offset=.08; atmosphere.Haze=1.6; atmosphere.Glare=.15
atmosphere.Color=Color3.fromRGB(199,190,173)
atmosphere.Decay=Color3.fromRGB(132,137,160)

local color=lighting:FindFirstChildOfClass("ColorCorrectionEffect") or Instance.new("ColorCorrectionEffect")
color.Name="SnackVillageColor"; color.Parent=lighting; color.Enabled=true
color.Brightness=-.015; color.Contrast=.12; color.Saturation=-.06
color.TintColor=Color3.fromRGB(255,242,226)

local bloom=lighting:FindFirstChildOfClass("BloomEffect") or Instance.new("BloomEffect")
bloom.Name="SnackVillageBloom"; bloom.Parent=lighting; bloom.Enabled=true
bloom.Intensity=.35; bloom.Size=24; bloom.Threshold=1.9

local rays=lighting:FindFirstChildOfClass("SunRaysEffect") or Instance.new("SunRaysEffect")
rays.Name="SnackVillageSunRays"; rays.Parent=lighting; rays.Enabled=true
rays.Intensity=.12; rays.Spread=.78

for _,effect in lighting:GetChildren() do
 if effect:IsA("ColorGradingEffect") then effect.Enabled=false end
end
local sky=lighting:FindFirstChildOfClass("Sky") or Instance.new("Sky")
sky.Name="SnackVillageSky"; sky.Parent=lighting
local terrain=workspace.Terrain
local clouds=terrain:FindFirstChildOfClass("Clouds") or Instance.new("Clouds")
clouds.Name="SnackVillageClouds"; clouds.Parent=terrain
clouds.Cover=.22; clouds.Density=.35; clouds.Color=Color3.fromRGB(247,240,222)
return {style=tostring(lighting.LightingStyle),shadows=lighting.GlobalShadows,sky=sky.Name,clouds=clouds.Name}
