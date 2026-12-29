-- Rex configuration, migrated from tmux and WezTerm.
-- zellij and Alacritty were left out by choice; Herdr, Ghostty and iTerm2 have no key bindings to migrate.

-- cmd+k clears the terminal (as in Terminal.app, iTerm2 and Ghostty); the session picker moves to shift+cmd+k.
rex.bind("cmd+k", "com.superlogical.terminal.clear")
rex.bind("shift+cmd+k", "session.switch")

-- tmux (~/.tmux.conf), prefix ctrl+a
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })
rex.bind("ctrl+a>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+a>-", "pane.split", { direction = "down" })
rex.bind("ctrl+a>shift+h", "pane.resize", { amount = 10, direction = "left" })
rex.bind("ctrl+a>shift+l", "pane.resize", { amount = 10, direction = "right" })
rex.bind("ctrl+a>shift+j", "pane.resize", { amount = 10, direction = "down" })
rex.bind("ctrl+a>shift+k", "pane.resize", { amount = 10, direction = "up" })
rex.bind("ctrl+a>r", "client.config.reload")

-- WezTerm (~/.config/wezterm/wezterm.lua)
rex.bind("cmd+p", "client.palette.toggle")
rex.bind("shift+cmd+d", "pane.split", { direction = "right" })
rex.bind("cmd+d", "pane.split", { direction = "down" })
rex.bind("shift+cmd+up", "pane.resize", { amount = 1, direction = "up" })
rex.bind("shift+cmd+down", "pane.resize", { amount = 1, direction = "down" })
rex.bind("shift+cmd+left", "pane.resize", { amount = 1, direction = "left" })
rex.bind("shift+cmd+right", "pane.resize", { amount = 1, direction = "right" })
rex.bind("cmd+up", "pane.focus", { direction = "up" })
rex.bind("cmd+down", "pane.focus", { direction = "down" })
rex.bind("cmd+left", "pane.focus", { direction = "left" })
rex.bind("cmd+right", "pane.focus", { direction = "right" })
rex.bind("shift+cmd+w", "client.tab.close")
rex.bind("cmd+z", "pane.zoom")
rex.bind("cmd+r", "client.config.reload")
