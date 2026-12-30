-- OmniWM shortcuts and app rules, ported from dot_config/aerospace/aerospace.toml.
-- Reference: https://omniwm.app/config/init-luau/
--
-- These add to (and, where a chord overlaps, take over) OmniWM's default shortcuts, which stay on:
--   Option+1..9 / Option+Shift+1..9   switch / move window to workspace
--   Option+Arrows / Option+Shift+Arrows  focus / move
--   Option+- / Option+=                 narrower / wider column
--   Option+T  tabbed column      Option+Return  fullscreen      Option+Shift+O  overview
--   Control+Option+Space  command palette
-- Keep Option+S (Handy) and Option+E/I/N/U/` (Portuguese dead keys) unbound.

local wm = omniwm

-- Focus and move with vim keys, like AeroSpace (the arrow keys keep working too)
wm.keymap.set("Option+H", wm.cmd.focus("left"))
wm.keymap.set("Option+J", wm.cmd.focus("down"))
wm.keymap.set("Option+K", wm.cmd.focus("up"))
wm.keymap.set("Option+L", wm.cmd.focus("right"))

wm.keymap.set("Option+Shift+H", wm.cmd.move("left"))
wm.keymap.set("Option+Shift+J", wm.cmd.move("down"))
wm.keymap.set("Option+Shift+K", wm.cmd.move("up"))
wm.keymap.set("Option+Shift+L", wm.cmd.move("right"))

-- AeroSpace alt-tab: jump back to the previous workspace
wm.keymap.set("Option+Tab", wm.cmd.switchWorkspace("back-and-forth"))

-- AeroSpace alt-slash: switch this workspace between scrolling columns (Niri) and split tiling (Dwindle)
wm.keymap.set("Option+Slash", wm.cmd.toggleWorkspaceLayout())

-- AeroSpace service mode (Option+Shift+;): one key, then back to normal. Escape cancels.
local service = wm.keymap.mode("service", { oneShot = true })
wm.keymap.set("Option+Shift+Semicolon", service, { label = "Service mode" })
wm.keymap.set("F", wm.cmd.toggleFocusedWindowFloating(), { mode = "service", label = "Float / tile" })
wm.keymap.set("R", wm.cmd.balanceSizes(), { mode = "service", label = "Balance sizes" })
wm.keymap.set("O", wm.cmd.rescueOffscreenWindows(), { mode = "service", label = "Rescue off-screen windows" })

-- Send apps to their workspace when a window opens
local workspaceFor = {
    -- 1: terminal
    ["com.superlogical.rex"] = "1",
    -- 2: browsers
    ["com.google.Chrome"] = "2",
    ["org.mozilla.firefox"] = "2",
    -- 3: chat
    ["com.tinyspeck.slackmacgap"] = "3",
    ["com.hnc.Discord"] = "3",
    ["com.microsoft.Outlook"] = "3",
    ["com.microsoft.teams2"] = "3",
    ["org.mozilla.thunderbird"] = "3",
    ["net.whatsapp.WhatsApp"] = "3",
    -- 4: databases
    ["org.jkiss.dbeaver.core.product"] = "4",
    -- 5: design
    ["com.figma.Desktop"] = "5",
    -- 6: notes
    ["md.obsidian"] = "6",
    -- 7: recording
    ["com.obsproject.obs-studio"] = "7",
    -- 8: coding agents
    ["com.t3tools.t3code"] = "8",
    -- 9: files
    ["com.apple.finder"] = "9",
}

for bundleId, ws in workspaceFor do
    wm.rule {
        bundleId = bundleId,
        assignToWorkspace = ws,
        assignToWorkspaceForAllWindows = true,
    }
end

-- Utility windows float instead of tiling
for _, bundleId in {
    "com.bitwarden.desktop",
    "org.keepassxc.keepassxc",
    "com.apple.systempreferences",
    "com.pais.handy",
    -- macOS screenshot thumbnail and toolbar (Cmd+Shift+3/4/5); tiled, it shows up as a blank column
    "com.apple.screencaptureui",
} do
    wm.rule { bundleId = bundleId, layout = "float" }
end
