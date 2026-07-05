local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "[CS] Animation Changer",
   Icon = 0, -- Icon in Topbar. Can use Lucide Icons (string) or Roblox Image (number). 0 to use no icon (default).
   LoadingTitle = "Loading Animation Changer...",
   LoadingSubtitle = "Made By IceCube",
   ShowText = "[CS]", -- for mobile users to unhide Rayfield, change if you'd like
   Theme = "Amethyst", -- Check https://docs.sirius.menu/rayfield/configuration/themes

   ToggleUIKeybind = "K", -- The keybind to toggle the UI visibility (string like "K" or Enum.KeyCode)

   DisableRayfieldPrompts = false,
   DisableBuildWarnings = false, -- Prevents Rayfield from emitting warnings when the script has a version mismatch with the interface.

   -- ScriptID = "sid_xxxxxxxxxxxx", -- Your Script ID from developer.sirius.menu — enables analytics, managed keys, and script hosting

   ConfigurationSaving = {
      Enabled = false,
      FolderName = nil, -- Create a custom folder for your hub/game
      FileName = "[CS]"
   },

   Discord = {
      Enabled = false, -- Prompt the user to join your Discord server if their executor supports it
      Invite = "noinvitelink", -- The Discord invite code, do not include Discord.gg/. E.g. Discord.gg/ABCD would be ABCD
      RememberJoins = true -- Set this to false to make them join the Discord every time they load it up
   },

   KeySystem = true, -- Set this to true to use our key system
   KeySettings = {
      Title = "[CS] Keysystem",
      Subtitle = "https://discord.gg/ZTWgn6qa4c",
      Note = "Join the Discord Server (link above) for Instant Access", -- Use this to tell the user how to get a key
      FileName = "Key", -- It is recommended to use something unique, as other scripts using Rayfield may overwrite your key file
      SaveKey = true, -- The user's key will be saved, but if you change the key, they will be unable to use your script
      GrabKeyFromSite = true, -- If this is true, set Key below to the RAW site you would like Rayfield to get the key from
      Key = {"https://pastebin.com/raw/wiQqAYTb"} -- List of keys that the system will accept, can be RAW file links (pastebin, github, etc.) or simple strings ("hello", "key22")
   }
})

Rayfield:Notify({
   Title = "[CS]",
   Content = "Animation Changer Successfully Loaded",
   Duration = 6.5,
   Image = 4483362458,
})

local Tab = Window:CreateTab("Animations", 4483362458) -- Title, Image

local Button = Tab:CreateButton({
   Name = "Apply Adidas Community Pack",
   Callback = function()
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local PACK = {
    WalkAnim = 122150855457006,
    RunAnim  = 82598234841035,
    JumpAnim = 75290611992385,
    FallAnim = 98600215928904,
    SwimIdle = 109346520324160,
    Swim     = 133308483266208,
    Animation1 = 122257458498464,
    Animation2 = 102357151005774,
    ClimbAnim = 88763136693023,
}

local function applyPack()
    local char = player.Character or player.CharacterAdded:Wait()
    local animate = char:WaitForChild("Animate")
    
    local hum = char:FindFirstChildOfClass("Humanoid")
    for _, t in ipairs(hum:GetPlayingAnimationTracks()) do pcall(function() t:Stop(0) end) end

    animate.walk.WalkAnim.AnimationId = "rbxassetid://" .. PACK.WalkAnim
    animate.run.RunAnim.AnimationId = "rbxassetid://" .. PACK.RunAnim
    animate.jump.JumpAnim.AnimationId = "rbxassetid://" .. PACK.JumpAnim
    animate.fall.FallAnim.AnimationId = "rbxassetid://" .. PACK.FallAnim
    animate.climb.ClimbAnim.AnimationId = "rbxassetid://" .. PACK.ClimbAnim
    animate.swim.Swim.AnimationId = "rbxassetid://" .. PACK.Swim
    animate.swimidle.SwimIdle.AnimationId = "rbxassetid://" .. PACK.SwimIdle
    animate.idle.Animation1.AnimationId = "rbxassetid://" .. PACK.Animation1
    animate.idle.Animation2.AnimationId = "rbxassetid://" .. PACK.Animation2

    animate.Disabled = true
    task.wait(0.1)
    animate.Disabled = false
end

local enabled = false
function ToggleAdidas()
    enabled = not enabled
    if enabled then
        applyPack()
        print("Adidas Community: AN")
    else
        local animate = player.Character and player.Character:FindFirstChild("Animate")
        if animate then
            animate.Disabled = true
            task.wait(0.1)
            animate.Disabled = false
        end
        print("Adidas Community: AUS")
    end
end

-- Einmal ausführen zum Starten
ToggleAdidas()
   end,
})

local Button = Tab:CreateButton({
   Name = "Apply Zombie Animation Pack",
   Callback = function()
 local pack = {WalkAnim=10921355261, RunAnim=616163682, JumpAnim=10921351278, FallAnim=10921350320, SwimIdle=10921353442, Swim=10921352344, Animation1=10921344533, Animation2=10921345304, ClimbAnim=10921343576}
local char = game.Players.LocalPlayer.Character
local animate = char:WaitForChild("Animate")
local hum = char:FindFirstChildOfClass("Humanoid")
for _, t in ipairs(hum:GetPlayingAnimationTracks()) do pcall(function() t:Stop(0) end) end
animate.walk.WalkAnim.AnimationId = "rbxassetid://"..pack.WalkAnim
animate.run.RunAnim.AnimationId = "rbxassetid://"..pack.RunAnim
animate.jump.JumpAnim.AnimationId = "rbxassetid://"..pack.JumpAnim
animate.fall.FallAnim.AnimationId = "rbxassetid://"..pack.FallAnim
animate.climb.ClimbAnim.AnimationId = "rbxassetid://"..pack.ClimbAnim
animate.swim.Swim.AnimationId = "rbxassetid://"..pack.Swim
animate.swimidle.SwimIdle.AnimationId = "rbxassetid://"..pack.SwimIdle
animate.idle.Animation1.AnimationId = "rbxassetid://"..pack.Animation1
animate.idle.Animation2.AnimationId = "rbxassetid://"..pack.Animation2
animate.Disabled = true; task.wait(0.1); animate.Disabled = false
   end,
})

local Button = Tab:CreateButton({
   Name = "Apply Ninja Pack",
   Callback = function()
   local pack = {WalkAnim=656121766, RunAnim=656118852, JumpAnim=656117878, FallAnim=656115606, SwimIdle=656121397, Swim=656119721, Animation1=656117400, Animation2=656118341, ClimbAnim=656114359}
local char = game.Players.LocalPlayer.Character
local animate = char:WaitForChild("Animate")
local hum = char:FindFirstChildOfClass("Humanoid")
for _, t in ipairs(hum:GetPlayingAnimationTracks()) do pcall(function() t:Stop(0) end) end
animate.walk.WalkAnim.AnimationId = "rbxassetid://"..pack.WalkAnim
animate.run.RunAnim.AnimationId = "rbxassetid://"..pack.RunAnim
animate.jump.JumpAnim.AnimationId = "rbxassetid://"..pack.JumpAnim
animate.fall.FallAnim.AnimationId = "rbxassetid://"..pack.FallAnim
animate.climb.ClimbAnim.AnimationId = "rbxassetid://"..pack.ClimbAnim
animate.swim.Swim.AnimationId = "rbxassetid://"..pack.Swim
animate.swimidle.SwimIdle.AnimationId = "rbxassetid://"..pack.SwimIdle
animate.idle.Animation1.AnimationId = "rbxassetid://"..pack.Animation1
animate.idle.Animation2.AnimationId = "rbxassetid://"..pack.Animation2
animate.Disabled = true; task.wait(0.1); animate.Disabled = false
   end,
})

local Button = Tab:CreateButton({
   Name = "Apply Adidas Sports Pack",
   Callback = function()
  local pack = {WalkAnim=18537392113, RunAnim=18537384940, JumpAnim=18537380791, FallAnim=18537367238, SwimIdle=18537387180, Swim=18537389531, Animation1=18537376492, Animation2=18537371272, ClimbAnim=18537363391}
local char = game.Players.LocalPlayer.Character
local animate = char:WaitForChild("Animate")
local hum = char:FindFirstChildOfClass("Humanoid")
for _, t in ipairs(hum:GetPlayingAnimationTracks()) do pcall(function() t:Stop(0) end) end
animate.walk.WalkAnim.AnimationId = "rbxassetid://"..pack.WalkAnim
animate.run.RunAnim.AnimationId = "rbxassetid://"..pack.RunAnim
animate.jump.JumpAnim.AnimationId = "rbxassetid://"..pack.JumpAnim
animate.fall.FallAnim.AnimationId = "rbxassetid://"..pack.FallAnim
animate.climb.ClimbAnim.AnimationId = "rbxassetid://"..pack.ClimbAnim
animate.swim.Swim.AnimationId = "rbxassetid://"..pack.Swim
animate.swimidle.SwimIdle.AnimationId = "rbxassetid://"..pack.SwimIdle
animate.idle.Animation1.AnimationId = "rbxassetid://"..pack.Animation1
animate.idle.Animation2.AnimationId = "rbxassetid://"..pack.Animation2
animate.Disabled = true; task.wait(0.1); animate.Disabled = false
   end,
})

local Button = Tab:CreateButton({
   Name = "Apply Adidas Aura Pack",
   Callback = function()
   local pack = {WalkAnim=83842218823011, RunAnim=118320322718866, JumpAnim=109996626521204, FallAnim=95603166884636, SwimIdle=94922130551805, Swim=134530128383903, Animation1=110211186840347, Animation2=114191137265065, ClimbAnim=97824616490448}
local char = game.Players.LocalPlayer.Character
local animate = char:WaitForChild("Animate")
local hum = char:FindFirstChildOfClass("Humanoid")
for _, t in ipairs(hum:GetPlayingAnimationTracks()) do pcall(function() t:Stop(0) end) end
animate.walk.WalkAnim.AnimationId = "rbxassetid://"..pack.WalkAnim
animate.run.RunAnim.AnimationId = "rbxassetid://"..pack.RunAnim
animate.jump.JumpAnim.AnimationId = "rbxassetid://"..pack.JumpAnim
animate.fall.FallAnim.AnimationId = "rbxassetid://"..pack.FallAnim
animate.climb.ClimbAnim.AnimationId = "rbxassetid://"..pack.ClimbAnim
animate.swim.Swim.AnimationId = "rbxassetid://"..pack.Swim
animate.swimidle.SwimIdle.AnimationId = "rbxassetid://"..pack.SwimIdle
animate.idle.Animation1.AnimationId = "rbxassetid://"..pack.Animation1
animate.idle.Animation2.AnimationId = "rbxassetid://"..pack.Animation2
animate.Disabled = true; task.wait(0.1); animate.Disabled = false
   end,
})

local Button = Tab:CreateButton({
   Name = "Apply Wicked Popular Pack",
   Callback = function()
   local pack = {WalkAnim=92072849924640, RunAnim=72301599441680, JumpAnim=104325245285198, FallAnim=121152442762481, SwimIdle=113199415118199, Swim=99384245425157, Animation1=118832222982049, Animation2=76049494037641, ClimbAnim=131326830509784}
local char = game.Players.LocalPlayer.Character
local animate = char:WaitForChild("Animate")
local hum = char:FindFirstChildOfClass("Humanoid")
for _, t in ipairs(hum:GetPlayingAnimationTracks()) do pcall(function() t:Stop(0) end) end
animate.walk.WalkAnim.AnimationId = "rbxassetid://"..pack.WalkAnim
animate.run.RunAnim.AnimationId = "rbxassetid://"..pack.RunAnim
animate.jump.JumpAnim.AnimationId = "rbxassetid://"..pack.JumpAnim
animate.fall.FallAnim.AnimationId = "rbxassetid://"..pack.FallAnim
animate.climb.ClimbAnim.AnimationId = "rbxassetid://"..pack.ClimbAnim
animate.swim.Swim.AnimationId = "rbxassetid://"..pack.Swim
animate.swimidle.SwimIdle.AnimationId = "rbxassetid://"..pack.SwimIdle
animate.idle.Animation1.AnimationId = "rbxassetid://"..pack.Animation1
animate.idle.Animation2.AnimationId = "rbxassetid://"..pack.Animation2
animate.Disabled = true; task.wait(0.1); animate.Disabled = false
   end,
})

local Button = Tab:CreateButton({
   Name = "Apply Elder Pack",
   Callback = function()
   local pack = {WalkAnim=10921111375, RunAnim=10921104374, JumpAnim=10921107367, FallAnim=10921105765, SwimIdle=10921110146, Swim=10921108971, Animation1=10921101664, Animation2=10921102574, ClimbAnim=10921100400}
local char = game.Players.LocalPlayer.Character
local animate = char:WaitForChild("Animate")
local hum = char:FindFirstChildOfClass("Humanoid")
for _, t in ipairs(hum:GetPlayingAnimationTracks()) do pcall(function() t:Stop(0) end) end
animate.walk.WalkAnim.AnimationId = "rbxassetid://"..pack.WalkAnim
animate.run.RunAnim.AnimationId = "rbxassetid://"..pack.RunAnim
animate.jump.JumpAnim.AnimationId = "rbxassetid://"..pack.JumpAnim
animate.fall.FallAnim.AnimationId = "rbxassetid://"..pack.FallAnim
animate.climb.ClimbAnim.AnimationId = "rbxassetid://"..pack.ClimbAnim
animate.swim.Swim.AnimationId = "rbxassetid://"..pack.Swim
animate.swimidle.SwimIdle.AnimationId = "rbxassetid://"..pack.SwimIdle
animate.idle.Animation1.AnimationId = "rbxassetid://"..pack.Animation1
animate.idle.Animation2.AnimationId = "rbxassetid://"..pack.Animation2
animate.Disabled = true; task.wait(0.1); animate.Disabled = false
   end,
})

local Button = Tab:CreateButton({
   Name = "Apply Mage Pack",
   Callback = function()
  local pack = {WalkAnim=10921152678, RunAnim=10921148209, JumpAnim=10921149743, FallAnim=10921148939, SwimIdle=10921151661, Swim=10921150788, Animation1=10921144709, Animation2=10921145797, ClimbAnim=10921143404}
local char = game.Players.LocalPlayer.Character
local animate = char:WaitForChild("Animate")
local hum = char:FindFirstChildOfClass("Humanoid")
for _, t in ipairs(hum:GetPlayingAnimationTracks()) do pcall(function() t:Stop(0) end) end
animate.walk.WalkAnim.AnimationId = "rbxassetid://"..pack.WalkAnim
animate.run.RunAnim.AnimationId = "rbxassetid://"..pack.RunAnim
animate.jump.JumpAnim.AnimationId = "rbxassetid://"..pack.JumpAnim
animate.fall.FallAnim.AnimationId = "rbxassetid://"..pack.FallAnim
animate.climb.ClimbAnim.AnimationId = "rbxassetid://"..pack.ClimbAnim
animate.swim.Swim.AnimationId = "rbxassetid://"..pack.Swim
animate.swimidle.SwimIdle.AnimationId = "rbxassetid://"..pack.SwimIdle
animate.idle.Animation1.AnimationId = "rbxassetid://"..pack.Animation1
animate.idle.Animation2.AnimationId = "rbxassetid://"..pack.Animation2
animate.Disabled = true; task.wait(0.1); animate.Disabled = false
   end,
})

local Button = Tab:CreateButton({
   Name = "Apply Catwalk Glam Pack",
   Callback = function()
   local pack = {WalkAnim=109168724482748, RunAnim=81024476153754, JumpAnim=116936326516985, FallAnim=92294537340807, SwimIdle=98854111361360, Swim=134591743181628, Animation1=133806214992291, Animation2=94970088341563, ClimbAnim=119377220967554}
local char = game.Players.LocalPlayer.Character
local animate = char:WaitForChild("Animate")
local hum = char:FindFirstChildOfClass("Humanoid")
for _, t in ipairs(hum:GetPlayingAnimationTracks()) do pcall(function() t:Stop(0) end) end
animate.walk.WalkAnim.AnimationId = "rbxassetid://"..pack.WalkAnim
animate.run.RunAnim.AnimationId = "rbxassetid://"..pack.RunAnim
animate.jump.JumpAnim.AnimationId = "rbxassetid://"..pack.JumpAnim
animate.fall.FallAnim.AnimationId = "rbxassetid://"..pack.FallAnim
animate.climb.ClimbAnim.AnimationId = "rbxassetid://"..pack.ClimbAnim
animate.swim.Swim.AnimationId = "rbxassetid://"..pack.Swim
animate.swimidle.SwimIdle.AnimationId = "rbxassetid://"..pack.SwimIdle
animate.idle.Animation1.AnimationId = "rbxassetid://"..pack.Animation1
animate.idle.Animation2.AnimationId = "rbxassetid://"..pack.Animation2
animate.Disabled = true; task.wait(0.1); animate.Disabled = false
   end,
})

local Button = Tab:CreateButton({
   Name = "Apply Astronaut Pack",
   Callback = function()
  local pack = {WalkAnim=10921046031, RunAnim=10921039308, JumpAnim=10921042494, FallAnim=10921040576, SwimIdle=10921045006, Swim=10921044000, Animation1=10921034824, Animation2=10921036806, ClimbAnim=10921032124}
local char = game.Players.LocalPlayer.Character
local animate = char:WaitForChild("Animate")
local hum = char:FindFirstChildOfClass("Humanoid")
for _, t in ipairs(hum:GetPlayingAnimationTracks()) do pcall(function() t:Stop(0) end) end
animate.walk.WalkAnim.AnimationId = "rbxassetid://"..pack.WalkAnim
animate.run.RunAnim.AnimationId = "rbxassetid://"..pack.RunAnim
animate.jump.JumpAnim.AnimationId = "rbxassetid://"..pack.JumpAnim
animate.fall.FallAnim.AnimationId = "rbxassetid://"..pack.FallAnim
animate.climb.ClimbAnim.AnimationId = "rbxassetid://"..pack.ClimbAnim
animate.swim.Swim.AnimationId = "rbxassetid://"..pack.Swim
animate.swimidle.SwimIdle.AnimationId = "rbxassetid://"..pack.SwimIdle
animate.idle.Animation1.AnimationId = "rbxassetid://"..pack.Animation1
animate.idle.Animation2.AnimationId = "rbxassetid://"..pack.Animation2
animate.Disabled = true; task.wait(0.1); animate.Disabled = false
   end,
})

local Button = Tab:CreateButton({
   Name = "Apply Wicked Dancing Pack",
   Callback = function()
   local pack = {WalkAnim=73718308412641, RunAnim=135515454877967, JumpAnim=78508480717326, FallAnim=78147885297412, SwimIdle=129183123083281, Swim=110657013921774, Animation1=92849173543269, Animation2=132238900951109, ClimbAnim=129447497744818}
local char = game.Players.LocalPlayer.Character
local animate = char:WaitForChild("Animate")
local hum = char:FindFirstChildOfClass("Humanoid")
for _, t in ipairs(hum:GetPlayingAnimationTracks()) do pcall(function() t:Stop(0) end) end
animate.walk.WalkAnim.AnimationId = "rbxassetid://"..pack.WalkAnim
animate.run.RunAnim.AnimationId = "rbxassetid://"..pack.RunAnim
animate.jump.JumpAnim.AnimationId = "rbxassetid://"..pack.JumpAnim
animate.fall.FallAnim.AnimationId = "rbxassetid://"..pack.FallAnim
animate.climb.ClimbAnim.AnimationId = "rbxassetid://"..pack.ClimbAnim
animate.swim.Swim.AnimationId = "rbxassetid://"..pack.Swim
animate.swimidle.SwimIdle.AnimationId = "rbxassetid://"..pack.SwimIdle
animate.idle.Animation1.AnimationId = "rbxassetid://"..pack.Animation1
animate.idle.Animation2.AnimationId = "rbxassetid://"..pack.Animation2
animate.Disabled = true; task.wait(0.1); animate.Disabled = false
   end,
})

local Button = Tab:CreateButton({
   Name = "Apply Werewolf Pack",
   Callback = function()
   local pack = {WalkAnim=10921342074, RunAnim=10921336997, JumpAnim=0, FallAnim=10921337907, SwimIdle=10921341319, Swim=10921340419, Animation1=10921330408, Animation2=10921333667, ClimbAnim=10921329322}
local char = game.Players.LocalPlayer.Character
local animate = char:WaitForChild("Animate")
local hum = char:FindFirstChildOfClass("Humanoid")
for _, t in ipairs(hum:GetPlayingAnimationTracks()) do pcall(function() t:Stop(0) end) end
animate.walk.WalkAnim.AnimationId = "rbxassetid://"..pack.WalkAnim
animate.run.RunAnim.AnimationId = "rbxassetid://"..pack.RunAnim
animate.jump.JumpAnim.AnimationId = "rbxassetid://"..pack.JumpAnim
animate.fall.FallAnim.AnimationId = "rbxassetid://"..pack.FallAnim
animate.climb.ClimbAnim.AnimationId = "rbxassetid://"..pack.ClimbAnim
animate.swim.Swim.AnimationId = "rbxassetid://"..pack.Swim
animate.swimidle.SwimIdle.AnimationId = "rbxassetid://"..pack.SwimIdle
animate.idle.Animation1.AnimationId = "rbxassetid://"..pack.Animation1
animate.idle.Animation2.AnimationId = "rbxassetid://"..pack.Animation2
animate.Disabled = true; task.wait(0.1); animate.Disabled = false
   end,
})

local Button = Tab:CreateButton({
   Name = "Apply Superhero Pack",
   Callback = function()
   local pack = {WalkAnim=10921298616, RunAnim=10921291831, JumpAnim=10921294559, FallAnim=10921293373, SwimIdle=10921297391, Swim=10921295495, Animation1=10921288909, Animation2=10921290167, ClimbAnim=10921286911}
local char = game.Players.LocalPlayer.Character
local animate = char:WaitForChild("Animate")
local hum = char:FindFirstChildOfClass("Humanoid")
for _, t in ipairs(hum:GetPlayingAnimationTracks()) do pcall(function() t:Stop(0) end) end
animate.walk.WalkAnim.AnimationId = "rbxassetid://"..pack.WalkAnim
animate.run.RunAnim.AnimationId = "rbxassetid://"..pack.RunAnim
animate.jump.JumpAnim.AnimationId = "rbxassetid://"..pack.JumpAnim
animate.fall.FallAnim.AnimationId = "rbxassetid://"..pack.FallAnim
animate.climb.ClimbAnim.AnimationId = "rbxassetid://"..pack.ClimbAnim
animate.swim.Swim.AnimationId = "rbxassetid://"..pack.Swim
animate.swimidle.SwimIdle.AnimationId = "rbxassetid://"..pack.SwimIdle
animate.idle.Animation1.AnimationId = "rbxassetid://"..pack.Animation1
animate.idle.Animation2.AnimationId = "rbxassetid://"..pack.Animation2
animate.Disabled = true; task.wait(0.1); animate.Disabled = false
   end,
})

local Button = Tab:CreateButton({
   Name = "Apply Toy Pack",
   Callback = function()
   local pack = {WalkAnim=10921312010, RunAnim=10921306285, JumpAnim=10921308158, FallAnim=10921307241, SwimIdle=10921310341, Swim=10921309319, Animation1=10921301576, Animation2=0, ClimbAnim=10921300839}
local char = game.Players.LocalPlayer.Character
local animate = char:WaitForChild("Animate")
local hum = char:FindFirstChildOfClass("Humanoid")
for _, t in ipairs(hum:GetPlayingAnimationTracks()) do pcall(function() t:Stop(0) end) end
animate.walk.WalkAnim.AnimationId = "rbxassetid://"..pack.WalkAnim
animate.run.RunAnim.AnimationId = "rbxassetid://"..pack.RunAnim
animate.jump.JumpAnim.AnimationId = "rbxassetid://"..pack.JumpAnim
animate.fall.FallAnim.AnimationId = "rbxassetid://"..pack.FallAnim
animate.climb.ClimbAnim.AnimationId = "rbxassetid://"..pack.ClimbAnim
animate.swim.Swim.AnimationId = "rbxassetid://"..pack.Swim
animate.swimidle.SwimIdle.AnimationId = "rbxassetid://"..pack.SwimIdle
animate.idle.Animation1.AnimationId = "rbxassetid://"..pack.Animation1
animate.idle.Animation2.AnimationId = "rbxassetid://"..pack.Animation2
animate.Disabled = true; task.wait(0.1); animate.Disabled = false
   end,
})

local Button = Tab:CreateButton({
   Name = "Apply No Boundaries Pack",
   Callback = function()
  local pack = {WalkAnim=18747074203, RunAnim=18747070484, JumpAnim=18747069148, FallAnim=18747062535, SwimIdle=18747071682, Swim=18747073181, Animation1=18747067405, Animation2=18747063918, ClimbAnim=18747060903}
local char = game.Players.LocalPlayer.Character
local animate = char:WaitForChild("Animate")
local hum = char:FindFirstChildOfClass("Humanoid")
for _, t in ipairs(hum:GetPlayingAnimationTracks()) do pcall(function() t:Stop(0) end) end
animate.walk.WalkAnim.AnimationId = "rbxassetid://"..pack.WalkAnim
animate.run.RunAnim.AnimationId = "rbxassetid://"..pack.RunAnim
animate.jump.JumpAnim.AnimationId = "rbxassetid://"..pack.JumpAnim
animate.fall.JumpAnim.AnimationId = "rbxassetid://"..pack.FallAnim
animate.climb.ClimbAnim.AnimationId = "rbxassetid://"..pack.ClimbAnim
animate.swim.Swim.AnimationId = "rbxassetid://"..pack.Swim
animate.swimidle.SwimIdle.AnimationId = "rbxassetid://"..pack.SwimIdle
animate.idle.Animation1.AnimationId = "rbxassetid://"..pack.Animation1
animate.idle.Animation2.AnimationId = "rbxassetid://"..pack.Animation2
animate.Disabled = true; task.wait(0.1); animate.Disabled = false
   end,
})

local Button = Tab:CreateButton({
   Name = "Apply NFL Pack",
   Callback = function()
   local pack = {WalkAnim=110358958299415, RunAnim=117333533048078, JumpAnim=119846112151352, FallAnim=129773241321032, SwimIdle=79090109939093, Swim=132697394189921, Animation1=92080889861410, Animation2=74451233229259, ClimbAnim=134630013742019}
local char = game.Players.LocalPlayer.Character
local animate = char:WaitForChild("Animate")
local hum = char:FindFirstChildOfClass("Humanoid")
for _, t in ipairs(hum:GetPlayingAnimationTracks()) do pcall(function() t:Stop(0) end) end
animate.walk.WalkAnim.AnimationId = "rbxassetid://"..pack.WalkAnim
animate.run.RunAnim.AnimationId = "rbxassetid://"..pack.RunAnim
animate.jump.JumpAnim.AnimationId = "rbxassetid://"..pack.JumpAnim
animate.fall.FallAnim.AnimationId = "rbxassetid://"..pack.FallAnim
animate.climb.ClimbAnim.AnimationId = "rbxassetid://"..pack.ClimbAnim
animate.swim.Swim.AnimationId = "rbxassetid://"..pack.Swim
animate.swimidle.SwimIdle.AnimationId = "rbxassetid://"..pack.SwimIdle
animate.idle.Animation1.AnimationId = "rbxassetid://"..pack.Animation1
animate.idle.Animation2.AnimationId = "rbxassetid://"..pack.Animation2
animate.Disabled = true; task.wait(0.1); animate.Disabled = false
   end,
})

local Button = Tab:CreateButton({
   Name = "Apply Amazon Unboxed Pack",
   Callback = function()
   local pack = {WalkAnim=90478085024465, RunAnim=134824450619865, JumpAnim=121454505477205, FallAnim=94788218468396, SwimIdle=129126268464847, Swim=105962919001086, Animation1=98281136301627, Animation2=0, ClimbAnim=121145883950231}
local char = game.Players.LocalPlayer.Character
local animate = char:WaitForChild("Animate")
local hum = char:FindFirstChildOfClass("Humanoid")
for _, t in ipairs(hum:GetPlayingAnimationTracks()) do pcall(function() t:Stop(0) end) end
animate.walk.WalkAnim.AnimationId = "rbxassetid://"..pack.WalkAnim
animate.run.RunAnim.AnimationId = "rbxassetid://"..pack.RunAnim
animate.jump.JumpAnim.AnimationId = "rbxassetid://"..pack.JumpAnim
animate.fall.FallAnim.AnimationId = "rbxassetid://"..pack.FallAnim
animate.climb.ClimbAnim.AnimationId = "rbxassetid://"..pack.ClimbAnim
animate.swim.Swim.AnimationId = "rbxassetid://"..pack.Swim
animate.swimidle.SwimIdle.AnimationId = "rbxassetid://"..pack.SwimIdle
animate.idle.Animation1.AnimationId = "rbxassetid://"..pack.Animation1
animate.idle.Animation2.AnimationId = "rbxassetid://"..pack.Animation2
animate.Disabled = true; task.wait(0.1); animate.Disabled = false
   end,
})

local Button = Tab:CreateButton({
   Name = "Apply Vampire Pack",
   Callback = function()
   local pack = {WalkAnim=10921326949, RunAnim=10921320299, JumpAnim=10921322186, FallAnim=10921321317, SwimIdle=10921325443, Swim=10921324408, Animation1=10921315373, Animation2=0, ClimbAnim=10921314188}
local char = game.Players.LocalPlayer.Character
local animate = char:WaitForChild("Animate")
local hum = char:FindFirstChildOfClass("Humanoid")
for _, t in ipairs(hum:GetPlayingAnimationTracks()) do pcall(function() t:Stop(0) end) end
animate.walk.WalkAnim.AnimationId = "rbxassetid://"..pack.WalkAnim
animate.run.RunAnim.AnimationId = "rbxassetid://"..pack.RunAnim
animate.jump.JumpAnim.AnimationId = "rbxassetid://"..pack.JumpAnim
animate.fall.FallAnim.AnimationId = "rbxassetid://"..pack.FallAnim
animate.climb.ClimbAnim.AnimationId = "rbxassetid://"..pack.ClimbAnim
animate.swim.Swim.AnimationId = "rbxassetid://"..pack.Swim
animate.swimidle.SwimIdle.AnimationId = "rbxassetid://"..pack.SwimIdle
animate.idle.Animation1.AnimationId = "rbxassetid://"..pack.Animation1
animate.idle.Animation2.AnimationId = "rbxassetid://"..pack.Animation2
animate.Disabled = true; task.wait(0.1); animate.Disabled = false
   end,
})

local Tab = Window:CreateTab("Fixes", 4483362458) -- Title, Image

local Button = Tab:CreateButton({
   Name = "Rejoin Server (unloads all features)",
   Callback = function()
   -- // REJOIN SCRIPT // --
local TeleportService = game:GetService("TeleportService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local function rejoin()
    -- Teleportiert den Spieler zum aktuellen Place (Server-Rejoin)
    TeleportService:Teleport(game.PlaceId, LocalPlayer)
end

-- Rejoin ausführen
rejoin()
   end,
})

local Button = Tab:CreateButton({
   Name = "Self Kick ",
   Callback = function()
   -- // KICK SCRIPT // --
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- Du kannst hier deine eigene Nachricht einfügen
local kickMessage = "You successfully kicked yourself."

LocalPlayer:Kick(kickMessage)
   end,
})

local Button = Tab:CreateButton({
   Name = "Self Kill (removes animations)",
   Callback = function()
   -- // SELF-KILL SCRIPT // --
local player = game:GetService("Players").LocalPlayer

if player.Character and player.Character:FindFirstChild("Humanoid") then
    player.Character.Humanoid.Health = 0
end
   end,
})
