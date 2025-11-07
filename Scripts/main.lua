local DevMode = {}


--#region DevMode Code
--*/shared/types/*
--*Lux*
DevMode.devMode = false
local function initDevMode()
    local luxGameSettings = FindFirstOf("LuxGameUserSettings") ---@cast luxGameSettings ULuxGameUserSettings
    if luxGameSettings:GetFullscreenMode() == 2 then
        DevMode.devMode = true
    else
        DevMode.devMode = false
    end
end
initDevMode()

local function toggleDevMode()
    DevMode.devMode = not DevMode.devMode
    print("Fullscreen toggler: " .. tostring(DevMode.devMode) .. "\n")
    ExecuteInGameThread(function()
        -- Get game user settings singleton
        local luxGameSettings = FindFirstOf("LuxGameUserSettings") ---@cast luxGameSettings ULuxGameUserSettings

        if DevMode.devMode then
            luxGameSettings:LuxRequestFullscreenModeChange(2) -- Windowed
            luxGameSettings:SetScreenResolution({ X = 1024, Y = 576 })
            luxGameSettings:ApplySettings(false)
        else
            
            luxGameSettings:LuxRequestFullscreenModeChange(0) -- Set to fullscreen
            luxGameSettings:SetScreenResolution({ X = 1920, Y = 1080 })
            luxGameSettings:ApplySettings(false)
        end
    end)
end
--#endregion

--#region Keybinds
RegisterKeyBind(Key.M, { ModifierKey.CONTROL }, toggleDevMode)
--#endregion