# g---
name: "rgx"
description: "Dev tool and scripting assistant for Roblox (Delta Executor) using the GGDM UI Library. Supports /rgx for script generation/thinking and /help for themes and library documentation."
---
 
# rgx — Roblox / Delta Executor UI & Scripting Skill
 
## Overview
`rgx` เป็น Dev Tool สำหรับช่วยคิดและเขียนสคริปต์ Roblox (รองรับ Delta Executor และทุกสคริปต์ที่ใช้ `loadstring` / `game:HttpGet`) โดยเน้นการสร้าง UI ด้วยไลบรารี **GGDM** (v3.x)
 
## Commands
- `/help` — แสดงรายการธีม (Themes) ทั้งหมด, รายละเอียดเมธอด, วิดเจ็ต และวิธีใช้งานไลบรารี
- `/rgx` — โหมดคิดและเขียนโค้ด (Thinking & Writing) สำหรับสร้างหรือแก้ไขสคริปต์ตามที่ผู้ใช้ต้องการ
 
## Library Loader
ก่อนใช้งานไลบรารีทุกครั้ง ให้โหลดด้วย `loadstring` ดังนี้:
 
```lua
local GGDM = loadstring(game:HttpGet("https://techtools.cz/paste-api/pastes/ggdm/raw"))()```
 
 
 
---
##rgx
 
 
useing /help for show all theme and other details
use /rgx for thinking and writeing 
 
 
dev tool 
libloader
any scripting
delta exec scripting
---
 
 
 
before useing lib use loadstring for loadlib:
 
local GGDM = loadstring(game:HttpGet("https://techtools.cz/paste-api/pastes/ggdm/raw"))()
 
 
 
 
 
explame lib create:
 
 
```lua
--====
explame 
--====
 
 
local Players  = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local LocalPlayer = Players.LocalPlayer
 
local Window = GGDM:CreateWindow({
    Title = "GGDM",
    SubTitle = "Premium Interface",
    Blur = true,
    CloseOnBackdrop = false,
    -- Theme = "Ocean",            -- Violet / Ocean / Rose / Mint / Sunset / Sakura / Slate / Amber (หรือตารางสีเอง)
    -- Accent = Color3.fromRGB(255, 120, 80),   -- เปลี่ยนเฉพาะสี accent
    -- Logo = "rbxassetid://123456",            -- หรือ 123456 / "https://raw.githubusercontent.com/.../logo.png" / "logo.png"
    -- LogoText = "GG",            -- ตัวอักษรบนโลโก้ (ใช้เมื่อไม่ได้ใส่ Logo)
    -- BackdropTransparency = 0.3, -- ความโปร่งของฉากหลังแบบ modal
    -- Stars = 0,                  -- 0 = ปิดดาว
    -- Music = false,              -- ปิดเพลงพื้นหลัง/แถบควบคุมเพลง
    -- MusicVolume = 0.8,          -- ระดับเสียงเพลงเริ่มต้น (0-1)
    -- MusicTracks = {123, 456},   -- ใส่รายการเพลงของคุณเอง (asset id)
    -- Muffle = false,             -- ปิดการลดเสียงเกมตอนเปิด UI
})
 
-- AddTab(ชื่อ, คำอธิบาย, ไอคอน)  ไอคอนเป็น asset id / raw link ก็ได้ ไม่ใส่ = ใช้ตัวอักษรแรก
-- หรือ AddTab({Title = "Home", Description = "...", Icon = 123456, IconTint = false})
local Home     = Window:AddTab("Home", "welcome // start here", 107739421502217)
local Player   = Window:AddTab("Player", "movement // character", 110136909178205)
local Visual   = Window:AddTab("Visual", "camera // lighting", 78134819718605)
local Widgets  = Window:AddTab("Widgets", "all elements // layout", 77860784119644)
local Settings = Window:AddTab("Settings", "interface // config", 72597324329563)
local About    = Window:AddTab("About", "credits // info")
 
-- HOME
Home:AddParagraph({
    Title = "Welcome to GGDM v3.9",
    Content = "ลากการ์ดด้านขวาขึ้นลงหรือแตะเพื่อเปลี่ยนแท็บ แตะไอคอนโลโก้เพื่อเปิด/ปิด (แถบล่างขวาคือตัวควบคุมเพลง) ปุ่มวงกลมมุมขวาบนคือ Destroy",
})
Home:AddSection("Live Label")
-- Label อัปเดตเองได้: ผูกฟังก์ชัน หรือสั่ง :Set() เอง
local FpsLabel = Home:AddLabel("...", {Update = function()
    return string.format("เวลา %s  |  ผู้เล่น %d คน", os.date("%H:%M:%S"), #Players:GetPlayers())
end, Interval = 1})
local Counter, count = Home:AddLabel("Clicked: 0"), 0
Home:AddButton({
    Title = "Click me", Description = "label ด้านบนจะเปลี่ยนตาม", Primary = true,
    Callback = function() count = count + 1; Counter:Set("Clicked: " .. count) end,
})
Home:AddButtonRow({Buttons = {
    {Title = "Dim label", Callback = function() Counter:SetEnabled(false) end},
    {Title = "Undim", Callback = function() Counter:SetEnabled(true) end},
    {Title = "Hide", Callback = function() FpsLabel:SetVisible(false) end},
    {Title = "Show", Callback = function() FpsLabel:SetVisible(true) end},
}})
 
Home:AddSection("Quick Actions")
Home:AddButton({
    Title = "Open Dialog", Description = "ตัวอย่าง modal dialog",
    Tooltip = "Modal with confirm buttons",
    Callback = function()
        Window:Dialog({
            Title = "Confirm",
            Content = "ต้องการดำเนินการต่อหรือไม่?",
            Buttons = {
                {Title = "Cancel"},
                {Title = "Confirm", Primary = true, Callback = function()
                    Window:Notify({Title = "Success", Content = "ยืนยันเรียบร้อย", Type = "Success"})
                end},
            },
        })
    end,
})
local notifyType = "Info"
Home:AddSegmented({
    Title = "Notify Type", Options = {"Info", "Success", "Warning", "Error"}, Default = "Info",
    Callback = function(v) notifyType = v end,
})
Home:AddButton({
    Title = "Send Notification",
    Callback = function()
        Window:Notify({Title = notifyType, Content = "ตัวอย่างการแจ้งเตือนแบบ " .. notifyType, Type = notifyType})
    end,
})
 
-- PLAYER
local function GetHumanoid()
    local c = LocalPlayer.Character
    return c and c:FindFirstChildOfClass("Humanoid")
end
Player:AddSection("Movement")
local WS = Player:AddSlider({
    Title = "WalkSpeed", Min = 16, Max = 100, Default = 16, Flag = "WalkSpeed",
    Callback = function(v) local h = GetHumanoid(); if h then h.WalkSpeed = v end end,
})
local JP = Player:AddSlider({
    Title = "JumpPower", Min = 50, Max = 200, Default = 50, Flag = "JumpPower",
    Callback = function(v) local h = GetHumanoid(); if h then h.UseJumpPower = true; h.JumpPower = v end end,
})
Player:AddButtonRow({Buttons = {
    {Title = "Reset", Callback = function() WS:Set(16); JP:Set(50) end},
    {Title = "Fast", Callback = function() WS:Set(60) end},
    {Title = "Super", Primary = true, Callback = function() WS:Set(100); JP:Set(150) end},
}})
Player:AddCheckbox({Title = "Infinite Jump", Description = "กดกระโดดซ้ำกลางอากาศ", Flag = "InfJump"})
 
-- VISUAL
Visual:AddSection("Camera")
Visual:AddSlider({
    Title = "Field of View", Min = 30, Max = 120, Default = 70, Suffix = " deg", Flag = "FOV",
    Callback = function(v) if workspace.CurrentCamera then workspace.CurrentCamera.FieldOfView = v end end,
})
Visual:AddSection("Lighting")
local savedLighting
Visual:AddToggle({
    Title = "Fullbright", Description = "ทำให้แมพสว่าง (เห็นแค่เรา)", Flag = "Fullbright",
    Callback = function(on)
        if on then
            savedLighting = {Brightness = Lighting.Brightness, ClockTime = Lighting.ClockTime, FogEnd = Lighting.FogEnd,
                GlobalShadows = Lighting.GlobalShadows, Ambient = Lighting.Ambient}
            Lighting.Brightness, Lighting.ClockTime, Lighting.FogEnd = 2, 14, 100000
            Lighting.GlobalShadows, Lighting.Ambient = false, Color3.fromRGB(178, 178, 178)
        elseif savedLighting then
            for k, v in pairs(savedLighting) do Lighting[k] = v end
        end
    end,
})
Visual:AddColorPicker({
    Title = "Ambient Color", Default = Color3.fromRGB(139, 92, 246), Flag = "Ambient",
    Callback = function(c) Lighting.OutdoorAmbient = c end,
})
 
-- WIDGETS
local Left, Right = Widgets:AddColumns(2)
local G1 = Left:AddGroup({Title = "Controls"})
G1:AddToggle({Title = "Switch", Flag = "W_Switch"})
G1:AddCheckbox({Title = "Checkbox", Default = true, Flag = "W_Check"})
G1:AddSegmented({Title = "Mode", Options = {"Low", "Mid", "High"}, Default = "Mid", Flag = "W_Mode"})
G1:AddSlider({Title = "Amount", Min = 0, Max = 1, Increment = 0.05, Default = 0.5, Flag = "W_Amount"})
 
local G2 = Right:AddGroup({Title = "Inputs"})
G2:AddTextbox({Title = "Text", Placeholder = "hello...", Flag = "W_Text"})
G2:AddKeybind({Title = "Action", Default = Enum.KeyCode.F, Flag = "W_Key",
    Callback = function() Window:Notify({Title = "Keybind", Content = "Action key pressed"}) end})
G2:AddDropdown({Title = "Tags", Multi = true, Options = {"Retro", "Cute", "Neon", "Pixel"}, Default = {"Retro"}, Flag = "W_Tags"})
G2:AddColorPicker({Title = "Color", Default = Color3.fromRGB(212, 120, 255), Flag = "W_Color"})
 
Widgets:AddSection("Feedback")
local Prog = Widgets:AddProgress({Title = "Loading", Default = 35})
Widgets:AddButtonRow({Buttons = {
    {Title = "-10", Callback = function() Prog:Set(Prog:Get() - 10) end},
    {Title = "+10", Callback = function() Prog:Set(Prog:Get() + 10) end},
    {Title = "Random", Primary = true, Callback = function() Prog:Set(math.random(0, 100)) end},
}})
Widgets:AddDropdown({
    Title = "Big List (search)",
    Options = {"Alpha", "Bravo", "Charlie", "Delta", "Echo", "Foxtrot", "Golf", "Hotel", "India", "Juliet"},
    Callback = function(v) print("Picked:", v) end,
})
 
Widgets:AddSection("Code Box")
-- กล่องโค้ดมี syntax highlight, เลขบรรทัด, เลื่อนได้, ปุ่ม COPY
local Code = Widgets:AddCode({Title = "example.lua", Language = "lua", Height = 220, Code = [[
-- GGDM quick start
local GGDM = loadstring(game:HttpGet("https://example.com/ggdm.lib.lua"))()
local Window = GGDM:CreateWindow({Title = "My Hub", Theme = "Ocean"})
local Tab = Window:AddTab("Main", "features")
 
Tab:AddToggle({
    Title = "Auto Farm",
    Flag = "AutoFarm",
    Callback = function(on)
        while on and task.wait(0.5) do
            print("farming...", 0x1F, 3.14)
        end
    end,
})
]]})
Widgets:AddButton({Title = "Change code text", Callback = function()
    Code:Set('print("updated at " .. os.date("%H:%M:%S"))\nreturn true')
end})
 
local G3 = Widgets:AddGroup({Title = "Advanced", Collapsed = true})
G3:AddImage({Image = "rbxthumb://type=AvatarHeadShot&id=" .. LocalPlayer.UserId .. "&w=420&h=420", Height = 150,
    Caption = LocalPlayer.DisplayName})
G3:AddDivider()
G3:AddLabel("Groups can be collapsed and nested inside columns")
 
-- SETTINGS
Settings:AddSection("Theme")
Settings:AddDropdown({
    Title = "Theme", Options = GGDM.ThemeOrder, Default = Window.ThemeName, Flag = "Theme",
    Callback = function(name) Window:SetTheme(name) end,
})
Settings:AddColorPicker({
    Title = "Accent color", Default = GGDM.Theme.Accent, Flag = "AccentColor",
    Callback = function(c) Window:SetAccent(c) end,
})
 
Settings:AddSection("Logo")
local logoSrc = ""
Settings:AddTextbox({Title = "Logo (id / raw link)", Placeholder = "123456 หรือ https://.../logo.png",
    Callback = function(t) logoSrc = t end})
Settings:AddButtonRow({Buttons = {
    {Title = "Apply logo", Primary = true, Callback = function() Window:SetLogo(logoSrc) end},
    {Title = "Reset logo", Callback = function() Window:SetLogo(nil) end},
}})
 
Settings:AddSection("Interface")
Settings:AddToggle({
    Title = "Muffle game audio", Description = "ลดเสียงในเกมให้เหมือนอยู่ใต้น้ำตอนเปิด UI", Default = true,
    Callback = function(v) Window:SetMuffle(v) end,
})
Settings:AddToggle({
    Title = "Close on backdrop", Description = "แตะพื้นที่ว่างเพื่อปิด UI",
    Callback = function(v) Window.CloseOnBackdrop = v end,
})
Settings:AddSection("Audio")
Settings:AddSlider({Title = "Music volume", Min = 0, Max = 100, Default = 80, Suffix = "%", Flag = "MusicVolume",
    Callback = function(v) if Window.Music then Window.Music:SetVolume(v / 100) end end})
Settings:AddSlider({Title = "SFX volume", Min = 0, Max = 100, Default = 100, Suffix = "%",
    Callback = function(v) Window:SetVolume(v / 100) end})
Settings:AddToggle({Title = "Mute SFX", Callback = function(v) Window:SetMuted(v) end})
 
Settings:AddSection("Config")
local cfgName = "default"
Settings:AddTextbox({Title = "Config name", Placeholder = "default", Callback = function(t) cfgName = t end})
local CfgList = Settings:AddDropdown({Title = "Saved configs", Options = Window:ListConfigs(),
    Callback = function(v) cfgName = v end})
Settings:AddButtonRow({Buttons = {
    {Title = "Save", Primary = true, Callback = function() Window:SaveConfig(cfgName); CfgList:Refresh(Window:ListConfigs(), true) end},
    {Title = "Load", Callback = function() Window:LoadConfig(cfgName) end},
    {Title = "Refresh", Callback = function() CfgList:Refresh(Window:ListConfigs(), true) end},
}})
Settings:AddSection("Danger")
Settings:AddButton({
    Title = "Destroy UI", Description = "ลบ UI พร้อมแอนิเมชัน",
    Callback = function()
        Window:Dialog({
            Title = "Destroy UI", Type = "Error",
            Content = "ต้องการลบ UI ออกทั้งหมดใช่ไหม?",
            Buttons = {
                {Title = "Cancel"},
                {Title = "Destroy", Primary = true, Callback = function() Window:Destroy() end},
            },
        })
    end,
})
 
-- ABOUT
About:AddParagraph({Title = "GGDM Library v3.2", Content = "Full-screen osu!-style interface, modal backdrop, live themes, custom logo, syntax-highlighted code box, synthesized SFX."})
About:AddLabel("8 built-in themes + custom accent")
About:AddLabel("Supports PC and Mobile")
About:AddLabel("Config / theme / logo cache use writefile (falls back to memory)")
 
Window:LoadConfig("default", true)
Window:Notify({Title = "GGDM", Content = "Loaded successfully", Type = "Success", Duration = 5})
```
 
