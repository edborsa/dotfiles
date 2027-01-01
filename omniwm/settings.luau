--!strict
-- OmniWM settings (https://omniwm.app). Ported from the old AeroSpace config.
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
    hotkeys = {
        {
            binding = "Unassigned",
            id = "toggleScratchpad.1",
        },
        {
            binding = "Unassigned",
            id = "assignFocusedWindowToScratchpad.1",
        },
        {
            binding = "Unassigned",
            id = "toggleScratchpad.2",
        },
        {
            binding = "Unassigned",
            id = "assignFocusedWindowToScratchpad.2",
        },
        {
            binding = "Unassigned",
            id = "toggleScratchpad.3",
        },
        {
            binding = "Unassigned",
            id = "assignFocusedWindowToScratchpad.3",
        },
        {
            binding = "Unassigned",
            id = "toggleScratchpad.4",
        },
        {
            binding = "Unassigned",
            id = "assignFocusedWindowToScratchpad.4",
        },
        {
            binding = "Unassigned",
            id = "toggleScratchpad.5",
        },
        {
            binding = "Unassigned",
            id = "assignFocusedWindowToScratchpad.5",
        },
        {
            binding = "Unassigned",
            id = "toggleScratchpad.6",
        },
        {
            binding = "Unassigned",
            id = "assignFocusedWindowToScratchpad.6",
        },
        {
            binding = "Unassigned",
            id = "toggleScratchpad.7",
        },
        {
            binding = "Unassigned",
            id = "assignFocusedWindowToScratchpad.7",
        },
        {
            binding = "Unassigned",
            id = "toggleScratchpad.8",
        },
        {
            binding = "Unassigned",
            id = "assignFocusedWindowToScratchpad.8",
        },
        {
            binding = "Unassigned",
            id = "toggleScratchpad.9",
        },
        {
            binding = "Unassigned",
            id = "assignFocusedWindowToScratchpad.9",
        },
        {
            binding = "Unassigned",
            id = "toggleScratchpad.10",
        },
        {
            binding = "Unassigned",
            id = "assignFocusedWindowToScratchpad.10",
        },
        {
            binding = "Option+1",
            id = "switchWorkspace.0",
        },
        {
            binding = "Option+Shift+1",
            id = "moveToWorkspace.0",
        },
        {
            binding = "Option+2",
            id = "switchWorkspace.1",
        },
        {
            binding = "Option+Shift+2",
            id = "moveToWorkspace.1",
        },
        {
            binding = "Option+3",
            id = "switchWorkspace.2",
        },
        {
            binding = "Option+Shift+3",
            id = "moveToWorkspace.2",
        },
        {
            binding = "Option+4",
            id = "switchWorkspace.3",
        },
        {
            binding = "Option+Shift+4",
            id = "moveToWorkspace.3",
        },
        {
            binding = "Option+5",
            id = "switchWorkspace.4",
        },
        {
            binding = "Option+Shift+5",
            id = "moveToWorkspace.4",
        },
        {
            binding = "Option+6",
            id = "switchWorkspace.5",
        },
        {
            binding = "Option+Shift+6",
            id = "moveToWorkspace.5",
        },
        {
            binding = "Option+7",
            id = "switchWorkspace.6",
        },
        {
            binding = "Option+Shift+7",
            id = "moveToWorkspace.6",
        },
        {
            binding = "Option+8",
            id = "switchWorkspace.7",
        },
        {
            binding = "Option+Shift+8",
            id = "moveToWorkspace.7",
        },
        {
            binding = "Option+9",
            id = "switchWorkspace.8",
        },
        {
            binding = "Option+Shift+9",
            id = "moveToWorkspace.8",
        },
        {
            binding = "Unassigned",
            id = "switchWorkspaceSlot.1",
        },
        {
            binding = "Unassigned",
            id = "moveToWorkspaceSlot.1",
        },
        {
            binding = "Unassigned",
            id = "switchWorkspaceSlot.2",
        },
        {
            binding = "Unassigned",
            id = "moveToWorkspaceSlot.2",
        },
        {
            binding = "Unassigned",
            id = "switchWorkspaceSlot.3",
        },
        {
            binding = "Unassigned",
            id = "moveToWorkspaceSlot.3",
        },
        {
            binding = "Unassigned",
            id = "switchWorkspaceSlot.4",
        },
        {
            binding = "Unassigned",
            id = "moveToWorkspaceSlot.4",
        },
        {
            binding = "Unassigned",
            id = "switchWorkspaceSlot.5",
        },
        {
            binding = "Unassigned",
            id = "moveToWorkspaceSlot.5",
        },
        {
            binding = "Unassigned",
            id = "switchWorkspaceSlot.6",
        },
        {
            binding = "Unassigned",
            id = "moveToWorkspaceSlot.6",
        },
        {
            binding = "Unassigned",
            id = "switchWorkspaceSlot.7",
        },
        {
            binding = "Unassigned",
            id = "moveToWorkspaceSlot.7",
        },
        {
            binding = "Unassigned",
            id = "switchWorkspaceSlot.8",
        },
        {
            binding = "Unassigned",
            id = "moveToWorkspaceSlot.8",
        },
        {
            binding = "Unassigned",
            id = "switchWorkspaceSlot.9",
        },
        {
            binding = "Unassigned",
            id = "moveToWorkspaceSlot.9",
        },
        {
            binding = "Control+Option+Tab",
            id = "workspaceBackAndForth",
        },
        {
            binding = "Unassigned",
            id = "switchWorkspace.next",
        },
        {
            binding = "Unassigned",
            id = "switchWorkspace.previous",
        },
        {
            binding = "Option+Left Arrow",
            id = "focus.left",
        },
        {
            binding = "Option+Down Arrow",
            id = "focus.down",
        },
        {
            binding = "Option+Up Arrow",
            id = "focus.up",
        },
        {
            binding = "Option+Right Arrow",
            id = "focus.right",
        },
        {
            binding = "Option+Tab",
            id = "focusPrevious",
        },
        {
            binding = "Unassigned",
            id = "focusDownOrLeft",
        },
        {
            binding = "Unassigned",
            id = "focusUpOrRight",
        },
        {
            binding = "Unassigned",
            id = "focusWindowTop",
        },
        {
            binding = "Unassigned",
            id = "focusWindowBottom",
        },
        {
            binding = "Unassigned",
            id = "focusWindowDownOrTop",
        },
        {
            binding = "Unassigned",
            id = "focusWindowUpOrBottom",
        },
        {
            binding = "Unassigned",
            id = "focusWindowOrWorkspaceDown",
        },
        {
            binding = "Unassigned",
            id = "focusWindowOrWorkspaceUp",
        },
        {
            binding = "Unassigned",
            id = "alignColumn.left",
        },
        {
            binding = "Unassigned",
            id = "alignColumn.center",
        },
        {
            binding = "Unassigned",
            id = "alignColumn.right",
        },
        {
            binding = "Unassigned",
            id = "centerVisibleColumns",
        },
        {
            binding = "Control+Option+Shift+Up Arrow",
            id = "moveWindowToWorkspaceUp",
        },
        {
            binding = "Control+Option+Shift+Down Arrow",
            id = "moveWindowToWorkspaceDown",
        },
        {
            binding = "Control+Option+Shift+Page Up",
            id = "moveColumnToWorkspaceUp",
        },
        {
            binding = "Control+Option+Shift+Page Down",
            id = "moveColumnToWorkspaceDown",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToWorkspace.0",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToWorkspace.1",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToWorkspace.2",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToWorkspace.3",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToWorkspace.4",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToWorkspace.5",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToWorkspace.6",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToWorkspace.7",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToWorkspace.8",
        },
        {
            binding = "Option+Shift+Left Arrow",
            id = "move.left",
        },
        {
            binding = "Option+Shift+Down Arrow",
            id = "move.down",
        },
        {
            binding = "Option+Shift+Up Arrow",
            id = "move.up",
        },
        {
            binding = "Option+Shift+Right Arrow",
            id = "move.right",
        },
        {
            binding = "Unassigned",
            id = "moveWindowDown",
        },
        {
            binding = "Unassigned",
            id = "moveWindowUp",
        },
        {
            binding = "Unassigned",
            id = "moveWindowDownOrToWorkspaceDown",
        },
        {
            binding = "Unassigned",
            id = "moveWindowUpOrToWorkspaceUp",
        },
        {
            binding = "Unassigned",
            id = "consumeWindowIntoColumn",
        },
        {
            binding = "Unassigned",
            id = "expelWindowFromColumn",
        },
        {
            binding = "Control+Command+Tab",
            id = "focusMonitorNext",
        },
        {
            binding = "Unassigned",
            id = "focusMonitorPrevious",
        },
        {
            binding = "Control+Command+Grave",
            id = "focusMonitorLast",
        },
        {
            binding = "Unassigned",
            id = "moveWorkspaceToMonitor.left",
        },
        {
            binding = "Unassigned",
            id = "moveWorkspaceToMonitor.right",
        },
        {
            binding = "Unassigned",
            id = "moveWorkspaceToMonitor.up",
        },
        {
            binding = "Unassigned",
            id = "moveWorkspaceToMonitor.down",
        },
        {
            binding = "Unassigned",
            id = "moveWindowToMonitor.left",
        },
        {
            binding = "Unassigned",
            id = "moveWindowToMonitor.right",
        },
        {
            binding = "Unassigned",
            id = "moveWindowToMonitor.up",
        },
        {
            binding = "Unassigned",
            id = "moveWindowToMonitor.down",
        },
        {
            binding = "Unassigned",
            id = "toggleFullscreen",
        },
        {
            binding = "Unassigned",
            id = "toggleNativeFullscreen",
        },
        {
            binding = "Control+Option+Shift+Left Arrow",
            id = "moveColumn.left",
        },
        {
            binding = "Control+Option+Shift+Right Arrow",
            id = "moveColumn.right",
        },
        {
            binding = "Unassigned",
            id = "moveColumn.up",
        },
        {
            binding = "Unassigned",
            id = "moveColumn.down",
        },
        {
            binding = "Control+Option+Home",
            id = "moveColumnToFirst",
        },
        {
            binding = "Control+Option+End",
            id = "moveColumnToLast",
        },
        {
            binding = "Option+T",
            id = "toggleColumnTabbed",
        },
        {
            binding = "Option+Home",
            id = "focusColumnFirst",
        },
        {
            binding = "Option+End",
            id = "focusColumnLast",
        },
        {
            binding = "Control+Option+1",
            id = "focusColumn.0",
        },
        {
            binding = "Control+Option+2",
            id = "focusColumn.1",
        },
        {
            binding = "Control+Option+3",
            id = "focusColumn.2",
        },
        {
            binding = "Control+Option+4",
            id = "focusColumn.3",
        },
        {
            binding = "Control+Option+5",
            id = "focusColumn.4",
        },
        {
            binding = "Control+Option+6",
            id = "focusColumn.5",
        },
        {
            binding = "Control+Option+7",
            id = "focusColumn.6",
        },
        {
            binding = "Control+Option+8",
            id = "focusColumn.7",
        },
        {
            binding = "Control+Option+9",
            id = "focusColumn.8",
        },
        {
            binding = "Unassigned",
            id = "focusWindowInColumn.1",
        },
        {
            binding = "Unassigned",
            id = "focusWindowInColumn.2",
        },
        {
            binding = "Unassigned",
            id = "focusWindowInColumn.3",
        },
        {
            binding = "Unassigned",
            id = "focusWindowInColumn.4",
        },
        {
            binding = "Unassigned",
            id = "focusWindowInColumn.5",
        },
        {
            binding = "Unassigned",
            id = "focusWindowInColumn.6",
        },
        {
            binding = "Unassigned",
            id = "focusWindowInColumn.7",
        },
        {
            binding = "Unassigned",
            id = "focusWindowInColumn.8",
        },
        {
            binding = "Unassigned",
            id = "focusWindowInColumn.9",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToIndex.1",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToIndex.2",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToIndex.3",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToIndex.4",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToIndex.5",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToIndex.6",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToIndex.7",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToIndex.8",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToIndex.9",
        },
        {
            binding = "Option+Period",
            id = "cycleSizeForward",
        },
        {
            binding = "Option+Comma",
            id = "cycleSizeBackward",
        },
        {
            binding = "Unassigned",
            id = "cycleWindowPrimarySpanForward",
        },
        {
            binding = "Unassigned",
            id = "cycleWindowPrimarySpanBackward",
        },
        {
            binding = "Unassigned",
            id = "cycleWindowSecondarySpanForward",
        },
        {
            binding = "Unassigned",
            id = "cycleWindowSecondarySpanBackward",
        },
        {
            binding = "Option+Shift+F",
            id = "toggleContainerFullPrimarySpan",
        },
        {
            binding = "Control+Option+F",
            id = "expandContainerToAvailablePrimarySpan",
        },
        {
            binding = "Control+Option+R",
            id = "resetWindowSecondarySpan",
        },
        {
            binding = "Option+Minus",
            id = "resizeContainerPrimarySpan.shrink",
        },
        {
            binding = "Option+Equal",
            id = "resizeContainerPrimarySpan.grow",
        },
        {
            binding = "Unassigned",
            id = "resizeWindowPrimarySpan.shrink",
        },
        {
            binding = "Unassigned",
            id = "resizeWindowPrimarySpan.grow",
        },
        {
            binding = "Option+Shift+Minus",
            id = "resizeWindowSecondarySpan.shrink",
        },
        {
            binding = "Option+Shift+Equal",
            id = "resizeWindowSecondarySpan.grow",
        },
        {
            binding = "Option+Shift+B",
            id = "balanceSizes",
        },
        {
            binding = "Unassigned",
            id = "moveToRoot",
        },
        {
            binding = "Unassigned",
            id = "toggleSplit",
        },
        {
            binding = "Unassigned",
            id = "swapSplit",
        },
        {
            binding = "Unassigned",
            id = "setVisibleContainers.0",
        },
        {
            binding = "Unassigned",
            id = "setVisibleContainers.1",
        },
        {
            binding = "Unassigned",
            id = "setVisibleContainers.2",
        },
        {
            binding = "Unassigned",
            id = "setVisibleContainers.3",
        },
        {
            binding = "Unassigned",
            id = "setVisibleContainers.4",
        },
        {
            binding = "Unassigned",
            id = "setVisibleContainers.5",
        },
        {
            binding = "Unassigned",
            id = "setCenterFocusedColumn.never",
        },
        {
            binding = "Unassigned",
            id = "setCenterFocusedColumn.always",
        },
        {
            binding = "Unassigned",
            id = "setCenterFocusedColumn.onOverflow",
        },
        {
            binding = "Unassigned",
            id = "resizeGrow.horizontal",
        },
        {
            binding = "Unassigned",
            id = "resizeGrow.vertical",
        },
        {
            binding = "Unassigned",
            id = "resizeShrink.horizontal",
        },
        {
            binding = "Unassigned",
            id = "resizeShrink.vertical",
        },
        {
            binding = "Unassigned",
            id = "resizeFocusedWindow.grow",
        },
        {
            binding = "Unassigned",
            id = "resizeFocusedWindow.shrink",
        },
        {
            binding = "Unassigned",
            id = "resizeInDirection.left",
        },
        {
            binding = "Unassigned",
            id = "resizeInDirection.right",
        },
        {
            binding = "Unassigned",
            id = "resizeInDirection.up",
        },
        {
            binding = "Unassigned",
            id = "resizeInDirection.down",
        },
        {
            binding = "Unassigned",
            id = "preselect.left",
        },
        {
            binding = "Unassigned",
            id = "preselect.right",
        },
        {
            binding = "Unassigned",
            id = "preselect.up",
        },
        {
            binding = "Unassigned",
            id = "preselect.down",
        },
        {
            binding = "Unassigned",
            id = "preselectClear",
        },
        {
            binding = "Unassigned",
            id = "volumeUp",
        },
        {
            binding = "Unassigned",
            id = "volumeDown",
        },
        {
            binding = "Unassigned",
            id = "volumeMute",
        },
        {
            binding = "Unassigned",
            id = "mediaPlayPause",
        },
        {
            binding = "Unassigned",
            id = "mediaNext",
        },
        {
            binding = "Unassigned",
            id = "mediaPrevious",
        },
        {
            binding = "Unassigned",
            id = "toggleShortcutPause",
        },
        {
            binding = "Unassigned",
            id = "beginPrefix",
        },
        {
            binding = "Unassigned",
            id = "toggleWindowMode",
        },
        {
            binding = "Unassigned",
            id = "exitKeyboardMode",
        },
        {
            binding = "Unassigned",
            id = "openShellApp.example",
        },
        {
            binding = "Unassigned",
            id = "newShellAppWindow.example",
        },
        {
            binding = "Option+Command+Z",
            id = "undo",
        },
        {
            binding = "Option+Shift+Command+Z",
            id = "redo",
        },
        {
            binding = "Default",
            id = "palette.mode.windows",
        },
        {
            binding = "Default",
            id = "palette.mode.menu",
        },
        {
            binding = "Default",
            id = "palette.mode.clipboard",
        },
        {
            binding = "Default",
            id = "palette.mode.commands",
        },
        {
            binding = "Default",
            id = "palette.mode.applications",
        },
        {
            binding = "Default",
            id = "palette.mode.files",
        },
        {
            binding = "Default",
            id = "palette.topHit.1",
        },
        {
            binding = "Default",
            id = "palette.topHit.2",
        },
        {
            binding = "Default",
            id = "palette.topHit.3",
        },
        {
            binding = "Default",
            id = "palette.nextGroup",
        },
        {
            binding = "Default",
            id = "palette.previousGroup",
        },
        {
            binding = "Default",
            id = "palette.nextResult",
        },
        {
            binding = "Default",
            id = "palette.previousResult",
        },
        {
            binding = "Default",
            id = "palette.togglePreview",
        },
        {
            binding = "Default",
            id = "palette.quickLook",
        },
        {
            binding = "Default",
            id = "palette.reveal",
        },
        {
            binding = "Default",
            id = "palette.applicationActions",
        },
        {
            binding = "Default",
            id = "palette.alternate",
        },
        {
            binding = "Default",
            id = "palette.setMark",
        },
        {
            binding = "Default",
            id = "palette.removeMark",
        },
        {
            binding = "Default",
            id = "overview.nextDisplay",
        },
        {
            binding = "Default",
            id = "overview.previousDisplay",
        },
        {
            binding = "Default",
            id = "overview.nextSelection",
        },
        {
            binding = "Default",
            id = "overview.previousSelection",
        },
        {
            binding = "Default",
            id = "overview.closeSelection",
        },
        {
            binding = "Control+Option+Space",
            id = "openCommandPalette",
        },
        {
            binding = "Unassigned",
            id = "openCommandPalette.windows",
        },
        {
            binding = "Unassigned",
            id = "openCommandPalette.menu",
        },
        {
            binding = "Unassigned",
            id = "openCommandPalette.clipboard",
        },
        {
            binding = "Unassigned",
            id = "openCommandPalette.commands",
        },
        {
            binding = "Unassigned",
            id = "openCommandPalette.applications",
        },
        {
            binding = "Unassigned",
            id = "openCommandPalette.files",
        },
        {
            binding = "Option+Shift+R",
            id = "raiseAllFloatingWindows",
        },
        {
            binding = "Unassigned",
            id = "toggleFloatingFocus",
        },
        {
            binding = "Unassigned",
            id = "rescueOffscreenWindows",
        },
        {
            binding = "Unassigned",
            id = "toggleFocusedWindowFloating",
        },
        {
            binding = "Unassigned",
            id = "closeFocusedWindow",
        },
        {
            binding = "Control+Option+M",
            id = "openMenuAnywhere",
        },
        {
            binding = "Unassigned",
            id = "openSettings",
        },
        {
            binding = "Unassigned",
            id = "openCommunity",
        },
        {
            binding = "Unassigned",
            id = "setWindowMark",
        },
        {
            binding = "Unassigned",
            id = "removeWindowMark",
        },
        {
            binding = "Unassigned",
            id = "toggleInactiveDimming",
        },
        {
            binding = "Unassigned",
            id = "toggleWorkspaceBarVisibility",
        },
        {
            binding = "Unassigned",
            id = "toggleHiddenBarPanel",
        },
        {
            binding = "Option+Grave",
            id = "toggleQuakeTerminal",
        },
        {
            binding = "Option+Shift+L",
            id = "toggleWorkspaceLayout",
        },
        {
            binding = "Option+Shift+O",
            id = "toggleOverview",
        },
        {
            binding = "Unassigned",
            id = "toggleSystemStats",
        },
    },
}

return settings
