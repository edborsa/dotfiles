--!strict
-- OmniWM settings (https://omniwm.app). Ported from dot_config/aerospace/aerospace.toml.
-- ~/.config/omniwm is a symlink to this folder, so edits from the Settings window land here too.
-- Anything not set here keeps OmniWM's default (default shortcuts, the built-in min-size app rules, ...).
-- Shortcuts and app rules live in init.luau. Reference: https://omniwm.app/config/settings-reference/
--
-- The Option layer must stay free for:
--   - Handy push-to-talk on Option+S
--   - US-layout dead keys for Portuguese accents: Option+E/I/N/U and Option+` (grave)

local settings: OmniWMSettings = {
    general = {
        -- Niri = scrolling columns; Option+/ toggles a workspace to Dwindle (split tiling, closest to AeroSpace tiles)
        defaultLayoutType = "niri",
        -- Lets omniwmctl query and drive OmniWM (local socket, owner-only, secret file)
        ipcEnabled = true,
    },

    focus = {
        -- Vorssaint already does focus-follows-mouse; keep only one of the two on
        followsMouse = false,
    },

    -- AeroSpace had no gaps
    gaps = {
        size = 0,
        outer = { left = 0, right = 0, top = 0, bottom = 0 },
    },

    -- The drop-down terminal defaults to Option+`, which is the grave dead key (à); Rex is the terminal anyway
    quakeTerminal = {
        enabled = false,
    },

    -- Workspaces 1-9, all on the main display (OmniWM's default puts 6 and 7 on a second monitor).
    -- Keep the ids stable; OmniWM uses them to remember windows.
    workspaces = {
        {
            id = "A7136E75-EB70-4607-8C19-3654A3DA36F9",
            name = "1",
            layoutType = "default",
            monitorAssignment = { type = "main" },
        },
        {
            id = "C70A0264-DB6F-4A33-BD73-9AC2941AEC42",
            name = "2",
            layoutType = "default",
            monitorAssignment = { type = "main" },
        },
        {
            id = "719293A5-B7B4-43EA-94E6-36754405EA36",
            name = "3",
            layoutType = "default",
            monitorAssignment = { type = "main" },
        },
        {
            id = "C58ADBF7-C5B9-4299-A2AB-5A951DC3C0AE",
            name = "4",
            layoutType = "default",
            monitorAssignment = { type = "main" },
        },
        {
            id = "73D63D90-C343-4CDF-B091-77D1B4223FA1",
            name = "5",
            layoutType = "default",
            monitorAssignment = { type = "main" },
        },
        {
            id = "EC190F89-7ED2-473A-8AA0-970E908AA749",
            name = "6",
            layoutType = "default",
            monitorAssignment = { type = "main" },
        },
        {
            id = "C8A05499-8301-4860-9BF5-79062FEA104D",
            name = "7",
            layoutType = "default",
            monitorAssignment = { type = "main" },
        },
        {
            id = "ED7956F6-1D24-4486-95F9-6AA922B0D7A3",
            name = "8",
            layoutType = "default",
            monitorAssignment = { type = "main" },
        },
        {
            id = "196BB999-0FCA-4B10-BE37-E6BBA11D2C8E",
            name = "9",
            layoutType = "default",
            monitorAssignment = { type = "main" },
        },
    },
}

return settings
