--[[ GGDM v4.0 usage example
     1) Upload ggdm.lib.lua to GitHub/pastebin (raw link) and put the link below
     2) Or test locally: local GGDM = loadstring(readfile("ggdm.lib.lua"))()
]]
local GGDM = loadstring(game:HttpGet("https://raw.githubusercontent.com/UNYAR1N/ggdm-lib-rbx/refs/heads/main/sc/source%20%20ui.txt"))()

local Players  = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local LocalPlayer = Players.LocalPlayer

local Window = GGDM:CreateWindow({
    Title = "GGDM",
    SubTitle = "Premium Interface",
    Blur = true,
    CloseOnBackdrop = false,
    -- Theme = "Ocean",            -- Violet / Ocean / Rose / Mint / Sunset / Sakura / Slate / Amber (or your own color table)
    -- Accent = Color3.fromRGB(255, 120, 80),   -- change only the accent color
    -- Logo = "rbxassetid://123456",            -- or 123456 / "https://raw.githubusercontent.com/.../logo.png" / "logo.png"
    -- LogoText = "GG",            -- letters on the logo (used when no Logo is given)
    -- BackdropTransparency = 0.3, -- transparency of the modal backdrop
    -- Stars = 0,                  -- 0 = no stars
    -- Muffle = false,             -- don't lower the game audio while the UI is open

    -- Key system: a full-screen key screen opens first; nothing else of the library is built until the key is valid
    -- KeySystem = {
    --     Title = "My Hub", Note = "Join our discord to get a key", URL = "https://discord.gg/xxxx",
    --     Key = {"word1", "word2"},                    -- plain words ...
    --     -- KeyHash = "<sha256 hex of the key>",      -- ... or hashed (the key is not readable in the script)
    --     -- KeyValidator = function(key) return key == "x" end,
    --     -- API = {{Type = "platoboost", ServiceId = 1, Secret = "..."}},  -- or platoboost / pandadevelopment / luarmor / junkiedevelopment
    --     SaveKey = true,
    --     GetKey = false,                              -- hide the Get Key button (default: shown only when URL / API gives a link)
    -- },

    -- Music
    -- Music = false,              -- disable background music and the music controls
    -- MusicVolume = 0.8,          -- starting volume (0-1)
    -- MusicTracks = {123, {Id = 456, Title = "My song", Artist = "Me"}},  -- your own default library (asset ids)
    -- MusicShuffle = true,        -- shuffled by default (also switchable in the library panel)
    -- RememberMusic = true,       -- remember added/removed tracks, shuffle and loop mode between sessions

    -- Language
    -- Language = "auto",          -- "en", "th", "es", "pt", "id", "vi", "ru", "zh", "ja", "ko" or "auto" (Roblox locale)
    -- RememberLanguage = true,    -- remember the language picked at runtime
    Translations = {               -- your own texts: English text is the key (texts without a translation stay as written)
        th = {
            ["Click me"] = "กดฉัน", ["Clicked: %d"] = "กดแล้ว: %d ครั้ง", ["Open Dialog"] = "เปิดกล่องข้อความ",
            ["Send Notification"] = "ส่งการแจ้งเตือน", ["Welcome to GGDM"] = "ยินดีต้อนรับสู่ GGDM",
        },
    },
})

-- AddTab(name, description, icon)  icon = asset id or raw link; omitted = first letter of the name
-- or AddTab({Title = "Home", Description = "...", Icon = 123456, IconTint = false})
local Home     = Window:AddTab("Home", "welcome // start here", 107739421502217)
local Player   = Window:AddTab("Player", "movement // character", 110136909178205)
local Visual   = Window:AddTab("Visual", "camera // lighting", 78134819718605)
local Widgets  = Window:AddTab("Widgets", "all elements // layout", 77860784119644)
local Settings = Window:AddTab("Settings", "interface // config", 72597324329563)
local About    = Window:AddTab("About", "credits // info")

-- HOME
Home:AddParagraph({
    Title = "Welcome to GGDM",
    Content = "Drag the cards on the right or tap one to switch tabs. Tap the logo bubble to open/close the UI. The bottom right is the music player (tap the list icon for the music library). The round button at the top right is Destroy.",
})
Home:AddSection("Live Label")
-- Labels can update themselves: bind a function (Update / :Bind) or call :Set() yourself
local FpsLabel = Home:AddLabel("...", {Update = function()
    return string.format("Time %s  |  Players %d", os.date("%H:%M:%S"), #Players:GetPlayers())
end, Interval = 1})
-- Window:T(key, ...) translates + formats with the active language; refresh it when the language changes
local count = 0
local Counter = Home:AddLabel(Window:T("Clicked: %d", count))
Window:OnLanguageChanged(function() Counter:Set(Window:T("Clicked: %d", count)) end)
Home:AddButton({
    Title = "Click me", Description = "the label above follows", Primary = true,
    Callback = function() count = count + 1; Counter:Set(Window:T("Clicked: %d", count)) end,
})
Home:AddButtonRow({Buttons = {
    {Title = "Dim label", Callback = function() Counter:SetEnabled(false) end},
    {Title = "Undim", Callback = function() Counter:SetEnabled(true) end},
    {Title = "Hide", Callback = function() FpsLabel:SetVisible(false) end},
    {Title = "Show", Callback = function() FpsLabel:SetVisible(true) end},
}})

Home:AddSection("Quick Actions")
Home:AddButton({
    Title = "Open Dialog", Description = "modal dialog example",
    Tooltip = "Modal with confirm buttons",
    Callback = function()
        Window:Dialog({
            Title = "Confirm",
            Content = "Do you want to continue?",
            Buttons = {
                {Title = "Cancel"},
                {Title = "Confirm", Primary = true, Callback = function()
                    Window:Notify({Title = "Success", Content = "Confirmed", Type = "Success"})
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
        Window:Notify({Title = notifyType, Content = "Example " .. notifyType .. " notification", Type = notifyType})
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
Player:AddCheckbox({Title = "Infinite Jump", Description = "jump again in mid-air", Flag = "InfJump"})

-- VISUAL
Visual:AddSection("Camera")
Visual:AddSlider({
    Title = "Field of View", Min = 30, Max = 120, Default = 70, Suffix = " deg", Flag = "FOV",
    Callback = function(v) if workspace.CurrentCamera then workspace.CurrentCamera.FieldOfView = v end end,
})
Visual:AddSection("Lighting")
local savedLighting
Visual:AddToggle({
    Title = "Fullbright", Description = "brightens the map (only you see it)", Flag = "Fullbright",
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
-- Code box: syntax highlight, line numbers, scrollable, COPY button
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
    FollowTheme = "Accent",   -- glides to the theme colour whenever the theme changes (picker:Set / :Tween also animate)
    Callback = function(c) Window:SetAccent(c) end,
})

Settings:AddSlider({Title = "Window transparency", Min = 0, Max = 35, Default = 10, Suffix = "%",
    Callback = function(v) Window:SetTransparency(v / 100) end})   -- limited to 35% so the window stays readable
Settings:AddSection("Logo")
local logoSrc = ""
Settings:AddTextbox({Title = "Logo (id / raw link)", Placeholder = "123456 or https://.../logo.png",
    Callback = function(t) logoSrc = t end})
Settings:AddButtonRow({Buttons = {
    {Title = "Apply logo", Primary = true, Callback = function() Window:SetLogo(logoSrc) end},
    {Title = "Reset logo", Callback = function() Window:SetLogo(nil) end},
}})

Settings:AddSection("Language")
Settings:AddLanguagePicker()   -- lists GGDM.LocaleOrder; the whole UI switches live (Window:SetLanguage("th") does the same)

Settings:AddSection("Interface")
Settings:AddToggle({
    Title = "Muffle game audio", Description = "lowers the game audio (underwater feel) while the UI is open", Default = true,
    Callback = function(v) Window:SetMuffle(v) end,
})
Settings:AddToggle({
    Title = "Close on backdrop", Description = "tap the empty backdrop to close the UI",
    Callback = function(v) Window.CloseOnBackdrop = v end,
})
Settings:AddSection("Audio")
Settings:AddSlider({Title = "Music volume", Min = 0, Max = 100, Default = 80, Suffix = "%", Flag = "MusicVolume",
    Callback = function(v) if Window.Music then Window.Music:SetVolume(v / 100) end end})
Settings:AddSlider({Title = "SFX volume", Min = 0, Max = 100, Default = 100, Suffix = "%",
    Callback = function(v) Window:SetVolume(v / 100) end})
Settings:AddToggle({Title = "Mute SFX", Callback = function(v) Window:SetMuted(v) end})

-- Music library: now playing, seek bar, shuffle/loop, track list and an "add by asset id / link" box.
-- The same panel opens from the list icon in the bottom bar. Window.Music exposes the full API:
--   :AddTrack(src, title, artist, onDone)  :RemoveTrack(i)  :PlayTrack(i)  :Next()  :Prev()  :Toggle()  :Stop()
--   :Seek(sec)  :SetShuffle(bool)  :SetLoop("all"|"one"|"off")  :SetVolume(0-1)  :OnChanged(fn)
Settings:AddMusicLibrary({Height = 400})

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
    Title = "Destroy UI", Description = "removes the UI with an animation",
    Callback = function()
        Window:Dialog({
            Title = "Destroy UI", Type = "Error",
            Content = "Remove the whole UI?",
            Buttons = {
                {Title = "Cancel"},
                {Title = "Destroy", Primary = true, Callback = function() Window:Destroy() end},
            },
        })
    end,
})

-- ABOUT
About:AddParagraph({Title = "GGDM Library v5.0", Content = "Full-screen osu!-style interface, modal backdrop, live themes, custom logo, syntax-highlighted code box, synthesized SFX."})
About:AddLabel("8 built-in themes + custom accent")
About:AddLabel("Supports PC and Mobile")
About:AddLabel("10 built-in languages, switchable live")
About:AddLabel("Config / theme / logo cache use writefile (falls back to memory)")


--==================== Extra elements demo ====================--
local Wind = Window:Section({Title = "Extras"})
local WT = Wind:Tab({Title = "Extras", Desc = "Extra elements and API", Icon = "lucide:wind"})
Window:Tag({Title = "v5.0", Color = Color3.fromRGB(139, 92, 246)})
Window:CreateTopbarButton("Hello", "lucide:bell", function() Window:Notify({Title = "Topbar", Content = "Button clicked"}) end)

local Config = Window.ConfigManager:CreateConfig("demo")
Window:SetCurrentConfig(Config)

WT:Paragraph({Title = "Paragraph", Desc = "Title / Desc / Image / Buttons-style config keys work too"})
WT:Toggle({Title = "Toggle", Flag = "demo_toggle", Value = true, Callback = function(v) print("toggle", v) end})
WT:Toggle({Title = "Checkbox", Type = "Checkbox", Flag = "demo_check"})
WT:Slider({Title = "Slider", Flag = "demo_slider", Step = 1, Value = {Min = 0, Max = 100, Default = 40}, Callback = function(v) print(v) end})
WT:Dropdown({Title = "Dropdown", Flag = "demo_dd", Values = {"One", "Two", "Three"}, Value = "Two", Callback = function(v) print(v) end})
-- liquid glass switch (WindUI style, theme coloured): press = thumb grows, drag it, or just tap
WT:Toggle({Title = "Liquid switch", Desc = "drag the thumb or tap", Type = "Liquid", Value = true, Icon = "lucide:check", Flag = "demo_liquid",
    Callback = function(v) print("liquid", v) end})
-- the same switch as a standalone part: GGDM.LiquidSwitch.New({Parent = someFrame, Value = false, Callback = function(on) end})
WT:Slider({Title = "Liquid slider", Desc = "glass thumb while you hold it", Type = "Liquid", Value = {Min = 0, Max = 100, Default = 40}, Step = 1,
    Flag = "demo_liquid_slider", Callback = function(v) print("liquid slider", v) end})
-- Video: convert a picture/clip with index.html (colour-frame converter), upload the .json and .wav somewhere with a raw link, then:
-- WT:AddVideo({Title = "Clip", Json = "https://raw.githubusercontent.com/you/repo/main/clip.json", Sound = "https://raw.githubusercontent.com/you/repo/main/clip.wav", Height = 220})
-- tab:AddVideo draws the clip inside a GGDM window; GGDM.Video.New draws it in any Frame
WT:AddParagraph({
    Title = "How To Use / Tools",
    Content = "Go To https://ggdmcv.vercel.app/",
})
WT:AddButton({
    Title = "Enter Website", Description = "Cick To Enter / Copy",
    Tooltip = "Enter",
    Callback = function()
        Window:Dialog({
            Title = "Confirm",
            Content = "Do you want to continue?",
            Buttons = {
                {Title = "Cancel"},
                {Title = "Confirm", Primary = true, Callback = function()
                    Window:Notify({Title = "Success", Content = "Confirmed", Type = "Success"})
                    wait(1.2)
                    GGDM.OpenLink("https://ggdmcv.vercel.app")
                end},
            },
        })
    end,
})

-- inside a GGDM window (tab = Window:Tab{...}); GGDM.Gif.New takes the same fields for any Frame
-- inside a GGDM window (tab = Window:Tab{...}); GGDM.Video.New takes the same fields for any Frame
WT:AddVideo({
    Title = "167029-835960468",
    Image = "https://techtools.cz/paste-api/pastes/vdo/raw",
    FrameWidth = 584, FrameHeight = 329, Columns = 7, Frames = 80,
    FPS = 8,
    Sound = "https://techtools.cz/paste-api/pastes/vdos/raw",
    Height = 220,
    Fit = false,
    Controls = true,
    Loop = true,
    Autoplay = true,
    Volume = 0.8,
})
-- stand-alone:
-- local v = GGDM.Video.New({Parent = someFrame, Json = ..., Sound = ...})
-- v:Play() v:Pause() v:Seek(2.5) v:SetVolume(0.6) v:Destroy()

--==================== Video / GIF extras (every option of the video player) ====================--
-- the same clip is reused below, so every line here runs as it is
local clip = {
    Image = "https://techtools.cz/paste-api/pastes/vdo/raw",
    FrameWidth = 584, FrameHeight = 329, Columns = 7, Frames = 80, FPS = 8,
    Sound = "https://techtools.cz/paste-api/pastes/vdos/raw",
}
local function clipWith(extra) local t = {} for k, v in pairs(clip) do t[k] = v end for k, v in pairs(extra) do t[k] = v end return t end

-- Aspect: a name (youtube / square / tiktok / ig / reel / story / portrait / cinema / ultrawide ...), a number, "9:16", "16/9", {9, 16} or AspectW/AspectH.
-- Height = card height when no Aspect; with Aspect the card follows the width (MaxHeight caps it)
WT:AddVideo(clipWith({Title = "Aspect = 'square'", Aspect = "square", Autoplay = false}))
WT:AddVideo(clipWith({Title = "Aspect = '9:16' (tiktok / reels)", Aspect = "9:16", MaxHeight = 380, Autoplay = false}))
WT:AddVideo(clipWith({Title = "Aspect = 1.5 (number)", Aspect = 1.5, Autoplay = false}))
WT:AddVideo(clipWith({Title = "AspectW / AspectH", AspectW = 21, AspectH = 9, Autoplay = false, Fit = false}))

-- Player options: Speed, Loop, Volume, Controls (the YouTube-style bar), Fit (false = fill the frame), Autoplay
local Player2 = WT:AddVideo(clipWith({
    Title = "Options demo", Height = 200, Speed = 1, Loop = true, Volume = 0.6, Controls = true, Fit = true, Autoplay = false,
    -- Smooth = true,           -- cross-fades to the next frame (smoother at low fps, a soft fade on hard cuts); off by default
    -- Debug = true,            -- green box on the video that says which job caused every hitch (or set GGDM.VideoDebug = true for all videos)
}))
WT:AddButtonRow({Buttons = {
    {Title = "Play", Callback = function() Player2:Play() end},
    {Title = "Pause", Callback = function() Player2:Pause() end},
    {Title = "Seek 2s", Callback = function() Player2:Seek(2) end},
    {Title = "2x", Callback = function() Player2:SetSpeed(2) end},
}})
WT:AddButtonRow({Buttons = {
    {Title = "Fit", Callback = function() Player2:SetFit(true) end},
    {Title = "Fill", Callback = function() Player2:SetFit(false) end},
    {Title = "No bar", Callback = function() Player2:SetControls(false) end},
    {Title = "Bar", Callback = function() Player2:SetControls(true) end},
}})
WT:AddButtonRow({Buttons = {
    {Title = "Aspect 16:9", Callback = function() Player2:SetAspect("youtube") end},
    {Title = "Aspect 1:1", Callback = function() Player2:SetAspect("square") end},
    {Title = "Fullscreen", Callback = function() Player2:SetFullscreen(true) end},
    {Title = "Smooth on", Callback = function() Player2:SetSmooth(true) end},
}})

-- Several videos: MultiPlay = false pauses every other video when this one starts (GGDM.MultiPlay = false does it for all, default true)
local MA = WT:AddVideo(clipWith({Title = "Video A (MultiPlay = false)", Height = 150, MultiPlay = false, Autoplay = false}))
local MB = WT:AddVideo(clipWith({Title = "Video B (MultiPlay = false)", Height = 150, MultiPlay = false, Autoplay = false}))

-- Video focus: while a video WITH sound is playing and >= 30% of it is on screen (or fullscreen) the background music fades out.
-- UI sounds keep playing. Settings (put them before CreateWindow if you want them from the start):
--   GGDM.VideoFocus = false            -- never touch the music
--   GGDM.VideoFocusArea = 0.5          -- how much of the picture must be on screen
--   GGDM.MuteSfxDuringVideo = true     -- also hold back UI sounds while a video is in focus
--   GGDM.VideoDebug = true             -- debug box on every video

-- Long clips: the converter writes ImagePattern + SheetCount (+ PerSheet) when it makes many sheets; the library streams them
-- (current sheet + 2 ahead, the rest only downloaded to the disk cache) and shows "Buffering..." if the link is too slow
-- WT:AddVideo({
--     Title = "Long clip", Height = 220, FrameWidth = 960, FrameHeight = 540, Columns = 2, Frames = 1440, FPS = 24, PerSheet = 6,
--     ImagePattern = "https://raw.githubusercontent.com/you/repo/main/clip_{n}.jpg", SheetCount = 240,
--     Sound = "https://raw.githubusercontent.com/you/repo/main/clip.wav",
-- })

-- GIF: same options (frames come from the converter; delays are per frame)
-- WT:AddGif({Title = "Gif", Image = "https://.../gif.png", FrameWidth = 320, FrameHeight = 240, Columns = 6, Frames = 24, FPS = 12, Height = 180, Loop = true})

-- Video window: a floating window with a title bar, X, drag and a resize grip (Win:VideoDialog / Win:VideoWindow / GGDM:VideoDialog)
local VD
WT:AddButton({Title = "Open video window", Description = "floating, draggable, resizable", Callback = function()
    if VD and not VD.Closed then VD:Close() end
    VD = Window:VideoDialog(clipWith({
        Title = "Video window", Width = 420, Aspect = "youtube", Autoplay = true, Loop = true,
        Draggable = true, Resizable = true,
        -- Modal = true,            -- dim the game behind it
        -- Position = UDim2.fromScale(0.5, 0.4),
        OnClose = function() print("video window closed") end,
    }))
end})
WT:AddButtonRow({Buttons = {
    {Title = "Window: pause", Callback = function() if VD and not VD.Closed then VD:Pause() end end},
    {Title = "Window: wider", Callback = function() if VD and not VD.Closed then VD:SetWidth(640) end end},
    {Title = "Window: close", Callback = function() if VD and not VD.Closed then VD:Close() end end},
}})

--==================== Links ====================--
-- GGDM.OpenLink(url) opens the browser (executor open-url function -> GuiService:OpenBrowserWindow -> copies the link and tells you)
WT:AddLinkButton({Title = "Open website", Description = "opens the browser", Link = "https://ggdmcv.vercel.app"})   -- also WT:AddLink("https://...")
WT:AddButton({Title = "Open + do something", Link = "https://ggdmcv.vercel.app", Callback = function() print("link opened") end})
WT:AddButtonRow({Buttons = {
    {Title = "Site", Link = "https://ggdmcv.vercel.app"},
    {Title = "Copy only", Callback = function() if setclipboard then setclipboard("https://ggdmcv.vercel.app") end end},
}})
-- the key screen's "Get Key" button copies AND opens the link; GGDM.KeyOpenLink = false keeps it copy-only

WT:Colorpicker({Title = "Colorpicker", Flag = "demo_color", Default = Color3.fromRGB(139, 92, 246), Transparency = 0, Callback = function(c, a) print(c, a) end})
WT:Input({Title = "Input", Flag = "demo_input", Placeholder = "type here"})
WT:Keybind({Title = "Keybind", Flag = "demo_key", Value = "F", Callback = function() print("key") end})
local locked = WT:Button({Title = "Locked button", Desc = "press Unlock below", Locked = true, LockedTitle = "Locked"})
WT:Button({Title = "Unlock it", Callback = function() locked:Unlock() end})
WT:Space()
WT:Section({Title = "Section (collapsible)", Opened = true}):Button({Title = "Inside the section"})
WT:Button({Title = "Save config", Callback = function() Config:Save() end})
WT:Button({Title = "Load config", Callback = function() Config:Load() end})
-- Key locks: enforced in code, so deleting the lock overlay with Dex does not enable the function
local VIP = GGDM.KeySys.New({Key = "vip123", Title = "VIP", Note = "Enter the VIP key", SaveKey = true, SaveName = "vip"})
WT:Toggle({Title = "VIP: fly", Desc = "locked until the VIP key is entered", KeyLock = VIP, Callback = function(v) print("fly", v) end})
WT:Button({Title = "VIP: run a function", Desc = "key dialog opens first", Callback = VIP:Wrap(function() print("VIP function ran") end, Window)})
WT:Button({Title = "Toast", Desc = "small pill at the bottom", Callback = function()
    Window:Toast({Text = "Copied to clipboard", Type = "Success", Icon = "lucide:check"})
end})
WT:Button({Title = "Popup", Callback = function()
    Window:Popup({Title = "Popup", Content = "Popup", Buttons = {{Title = "Close", Variant = "Primary"}}})
end})
WT:Button({Title = "Rich notify", Callback = function()
    Window:Notify({Title = "Update", Content = "A new version is available", Icon = "lucide:download", Duration = 8,
        Buttons = {{Title = "Later"}, {Title = "Update", Variant = "Primary", Callback = function() print("update") end}}})
end})
WT:AddButton({
    Title = "EXIT GAME", Description = "quit current",
    Tooltip = "quit current game",
    Callback = function()
        Window:Dialog({
            Title = "Confirm",
            Content = "Do you want to continue?",
            Buttons = {
                {Title = "Cancel"},
                {Title = "Confirm", Primary = true, Callback = function()
                    Window:Notify({Title = "Success", Content = "Confirmed", Type = "Success"})
                    wait(1.2)
                    game:Shutdown()
                end},
            },
        })
    end,
})

--==================== Everything else in the library (one tab, each line is a tiny demo) ====================--
local API = Window:AddTab("API", "every other function", "lucide:code")

-- ---- layout: AddHStack / AddRow (side by side), AddVStack (stacked), AddSpacer, AddColumns, AddGroup ----
API:AddSection("Layout")
local Row = API:AddHStack({Gap = 8})
Row:AddButton({Title = "Left"})
Row:AddButton({Title = "Right", Primary = true})
local Col = API:AddVStack({Gap = 4})
Col:AddLabel("VStack: first")
Col:AddLabel("VStack: second")
API:AddSpacer(16)

-- ---- liquid controls as their own functions (same as Type = "Liquid") ----
API:AddLiquidToggle({Title = "AddLiquidToggle", Default = true, Callback = function(v) print("liquid toggle", v) end})
API:AddLiquidSlider({Title = "AddLiquidSlider", Min = 0, Max = 100, Default = 30, Callback = function(v) print("liquid slider", v) end})

-- ---- 3D viewer: any Model / BasePart (cloned); drag to rotate ----
API:AddSection("Viewport")
do
    local part = Instance.new("Part")
    part.Size = Vector3.new(4, 4, 4); part.Color = Color3.fromRGB(139, 92, 246); part.Material = Enum.Material.SmoothPlastic
    local vp = API:AddViewport({Title = "AddViewport", Object = part, Height = 170, Interactive = true})
    -- vp:SetObject(model) / vp:Focus() / vp:SetCamera(cam) / vp:SetInteractive(false) / vp:SetHeight(220) / vp:GetObject()
end

-- ---- tab API: SetTitle / SetDesc / SetIcon / SetHidden / Select / ScrollToTheElement / Lock ----
API:AddSection("Tab functions")
API:AddButtonRow({Buttons = {
    {Title = "Rename tab", Callback = function() API:SetTitle("API (renamed)") end},
    {Title = "New desc", Callback = function() API:SetDesc("changed description") end},
    {Title = "New icon", Callback = function() API:SetIcon("lucide:star") end},
}})
API:AddButtonRow({Buttons = {
    {Title = "Hide About tab", Callback = function() About:SetHidden(true) end},
    {Title = "Show About tab", Callback = function() About:SetHidden(false) end},
    {Title = "Go to Home", Callback = function() Home:Select() end},
}})
API:AddButtonRow({Buttons = {
    {Title = "Lock all here", Callback = function() API:LockAll() end},
    {Title = "Unlock all", Callback = function() API:UnlockAll() end},
    {Title = "Count locked", Callback = function() print("locked elements:", #API:GetLocked(), "unlocked:", #API:GetUnlocked()) end},
}})
API:AddButton({Title = "Scroll to the first element", Callback = function() API:ScrollToTheElement(1) end})

-- ---- window functions ----
API:AddSection("Window")
Window:OnOpen(function() print("UI opened") end)
Window:OnClose(function() print("UI closed") end)
Window:OnDestroy(function() print("UI destroyed") end)
Window:OnTabChange(function(tab) print("tab changed") end)
API:AddButtonRow({Buttons = {
    {Title = "SetTitle", Callback = function() Window:SetTitle("GGDM Hub") end},
    {Title = "SetAuthor", Callback = function() Window:SetAuthor("by me") end},
    {Title = "SetLogoText", Callback = function() Window:SetLogoText("HB") end},
}})
API:AddButtonRow({Buttons = {
    {Title = "Close UI", Callback = function() Window:Close(); task.delay(1.5, function() Window:Open() end) end},
    {Title = "Select tab 2", Callback = function() Window:SelectTab(2) end},
    {Title = "Languages", Callback = function() for _, l in ipairs(Window:GetLanguages()) do print(l.Code, l.Name) end end},
}})
API:AddButtonRow({Buttons = {
    {Title = "Panel glass on", Callback = function() Window:SetPanelBackground(true) end},
    {Title = "Panel glass off", Callback = function() Window:SetPanelBackground(false) end},
    {Title = "Toggle transp.", Callback = function() Window:ToggleTransparency(true) end},
}})
API:AddSlider({Title = "Backdrop transparency", Min = 0, Max = 100, Default = 30, Suffix = "%",
    Callback = function(v) Window:SetBackgroundTransparency(v / 100) end})
-- Window:SetBackgroundImage("rbxassetid://123456")      -- picture behind the UI (id / raw link)
-- Window:SetBackgroundImageTransparency(0.6)
-- Window:SetToggleKey("RightShift")                     -- keyboard key that opens / closes the UI
-- Window:DisableTopbarButtons({"close"})                -- hides the round Destroy button
-- Window:EditOpenButton({OnlyMobile = false, Draggable = true, Scale = 1.1, Color = Color3.fromRGB(255, 120, 80), StrokeThickness = 2})
-- Window:LockAll() / Window:UnlockAll() / Window:GetLocked() / Window:GetUnlocked()   -- lock every element of every tab

-- ---- audio: sound effects, music, visualizer ----
API:AddSection("Audio functions")
Window:SetSfxGain(1.6)         -- UI sounds loudness (0 - 6)
Window:SetMusicDuck(0.55)      -- how far the music is lowered while UI sounds play (false = never)
-- Window:SetBeatSource(someSound)   -- make the beat / visualizer follow a Sound you play yourself
API:AddButtonRow({Buttons = {
    {Title = "Open visualizer", Callback = function() Window:OpenVisualizer() end},
    {Title = "Close visualizer", Callback = function() Window:CloseVisualizer() end},
    {Title = "Toggle", Callback = function() Window:ToggleVisualizer() end},
}})
API:AddButtonRow({Buttons = {
    {Title = "Viz: sensitive", Callback = function() Window:SetVisualizer({Sensitivity = 2, AutoDetect = true, Quality = "auto"}) end},
    {Title = "Viz: low quality", Callback = function() Window:SetVisualizer({Quality = "low"}) end},
    {Title = "Music library", Callback = function() Window:ToggleMusicLibrary() end},
}})
API:AddButtonRow({Buttons = {
    {Title = "Test sounds", Callback = function() print(GGDM:TestSounds(true)) end},       -- plays / checks every UI sound
    {Title = "Custom click", Callback = function() GGDM:SetSound("Click", {Id = 9120146349, Volume = 1}) end},
    {Title = "Silence hover", Callback = function() GGDM:SetSound("Hover", {Id = false}) end},
}})
-- sound names: Focus Hover Tick Click Toggle Switch Scroll Type Tab Pop Pop2 Ding Open Minimize Destroy Notify Error DialogOpen DialogClose
print("sound id:", GGDM.NormalizeSoundId("https://www.roblox.com/library/9120146349/x"))
-- GGDM.ResolveAudio("https://raw.githubusercontent.com/you/repo/main/song.mp3", function(soundId, assetId) ... end)   -- raw link -> playable id
-- GGDM.AudioCachePath(link) / GGDM.ForgetAudio(link)       -- where a downloaded song is stored / delete it

-- ---- themes, fonts, colours, notifications ----
API:AddSection("Themes & look")
GGDM:AddTheme({Name = "Fire", Accent = Color3.fromRGB(255, 90, 40)})        -- appears in GGDM.ThemeOrder (and in the Theme dropdown after a rebuild)
GGDM:OnThemeChange(function(name) print("theme is now", name) end)
API:AddButtonRow({Buttons = {
    {Title = "Theme: Fire", Callback = function() Window:SetTheme("Fire") end},
    {Title = "Theme: Ocean", Callback = function() Window:SetTheme("Ocean") end},
    {Title = "Print theme", Callback = function() print(GGDM:GetCurrentTheme(), Window:GetTheme(), GGDM:GetTransparency()) end},
}})
API:AddButton({Title = "Notifications: top / bottom", Callback = function() GGDM:SetNotificationLower(math.random() > 0.5) end})
-- GGDM:SetFont(Enum.Font.Gotham, Enum.Font.GothamBold)    -- body font, title font
do   -- gradient helper: GGDM.Gradient({[0] = {Color = ..., Transparency = ...}, [100] = {...}}, {Rotation = 45, Parent = frame})
    local f = Instance.new("Frame")
    local g = GGDM.Gradient({[0] = {Color = Color3.fromRGB(139, 92, 246)}, [100] = {Color = Color3.fromRGB(255, 90, 40)}}, {Rotation = 45, Parent = f})
end
-- syntax highlighting as rich text (the code box uses this): returns a string for a TextLabel with RichText = true
print(#GGDM.Highlight('local x = 1 -- hi'), "chars of highlighted code")

-- ---- icons: "pack:name" or a bare name (uses GGDM.IconsType) ----
GGDM.AddIcons("mine", {home = 107739421502217, star = "rbxassetid://78134819718605"})   -- your own icon pack
-- GGDM.SetIconsType("mine")                  -- bare names now come from your pack ("lucide" is the default)
-- GGDM.LoadIconPack("lucide", function(ok) end)
local img, off, size = GGDM.GetIcon("mine:home")   -- synchronous (nil if the pack is not loaded)
API:AddLabel("Icon pack 'mine' ready: " .. tostring(img ~= nil))
-- GGDM.ResolveIcon("lucide:bell", function(image, rectOffset, rectSize) ... end)
-- GGDM.ResolveImage("https://.../pic.png", function(assetId) ... end)    -- raw link -> rbxasset (writefile + getcustomasset)

-- ---- languages ----
API:AddSection("Languages")
Window:AddTranslation("th", {["Left"] = "ซ้าย", ["Right"] = "ขวา", ["Rename tab"] = "เปลี่ยนชื่อแท็บ"})   -- extra texts for a language
GGDM:AddLocale("xx", {["Left"] = "<-"}, "My language")                                                    -- a whole new language
-- GGDM:Localization({Enabled = true, Prefix = "loc:", DefaultLanguage = "en", Translations = {th = {hello = "สวัสดี"}}})   -- WindUI style keys ("loc:hello")
print("detected language:", GGDM.DetectLanguage())

-- ---- key system: every function of the VIP key object made above ----
API:AddSection("Key system functions")
VIP:OnUnlock(function() Window:Notify({Title = "VIP", Content = "VIP key accepted", Type = "Success"}) end)
API:AddButtonRow({Buttons = {
    {Title = "Ask for key", Callback = function() VIP:Prompt(Window, {OnSuccess = function() print("unlocked") end}) end},
    {Title = "Status", Callback = function() print("unlocked:", VIP:IsUnlocked(), "saved key:", VIP:HasSavedKey(), "has link:", VIP:HasLink()) end},
    {Title = "Forget key", Callback = function() VIP:ForgetKey() end},
}})
-- VIP:Guard(toggleA, buttonB)                 -- lock several elements with the same key at once
-- VIP:LoadSaved()                              -- unlock silently with the key saved on this device

-- load the "default" config automatically if it exists (silent when missing)
Window:LoadConfig("default", true)
Window:Notify({Title = "GGDM", Content = "Loaded successfully", Type = "Success", Duration = 5})
