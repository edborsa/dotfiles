-- OmniShell user settings; these win over the bundled profile in default/ (managed by OmniWM).
return {
    profiles = {
        default = {
            -- The bundled style puts a full-width bar over the menu bar and auto-hides the
            -- macOS menu bar, which hides status icons (Vorssaint, Tailscale, Bitwarden...).
            workspaceBar = {
                position = "belowMenuBar",
            },
        },
    },
}
