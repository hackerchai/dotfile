-- Shortcut choices confirmed by the user.
rex.bind("cmd+k", "com.superlogical.terminal.clear")
rex.bind("shift+cmd+k", "session.switch")

-- Match Ghostty's split shortcuts.
rex.bind("cmd+d", "pane.split", { direction = "right" })
rex.bind("shift+cmd+d", "pane.split", { direction = "down" })

-- tmux
-- ~/.tmux.conf:31
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })
-- ~/.tmux.conf:34
rex.bind("ctrl+a>shift+\\", "pane.split", { direction = "right" })
-- ~/.tmux.conf:35
rex.bind("ctrl+a>-", "pane.split", { direction = "down" })
-- ~/.tmux.conf:40
rex.bind("ctrl+a>shift+h", "pane.resize", { amount = 10, direction = "left" })
-- ~/.tmux.conf:41
rex.bind("ctrl+a>shift+l", "pane.resize", { amount = 10, direction = "right" })
-- ~/.tmux.conf:42
rex.bind("ctrl+a>shift+j", "pane.resize", { amount = 10, direction = "down" })
-- ~/.tmux.conf:43
rex.bind("ctrl+a>shift+k", "pane.resize", { amount = 10, direction = "up" })
-- ~/.tmux.conf:58
rex.bind("ctrl+a>r", "client.config.reload")

-- wezterm
-- ~/.config/wezterm/wezterm.lua:33
rex.bind("cmd+p", "client.palette.toggle")
-- ~/.config/wezterm/wezterm.lua:48
rex.bind("shift+cmd+up", "pane.resize", { direction = "up", amount = 1 })
-- ~/.config/wezterm/wezterm.lua:53
rex.bind("shift+cmd+down", "pane.resize", { direction = "down", amount = 1 })
-- ~/.config/wezterm/wezterm.lua:58
rex.bind("shift+cmd+left", "pane.resize", { direction = "left", amount = 1 })
-- ~/.config/wezterm/wezterm.lua:63
rex.bind("shift+cmd+right", "pane.resize", { direction = "right", amount = 1 })
-- ~/.config/wezterm/wezterm.lua:68
rex.bind("cmd+up", "pane.focus", { direction = "up" })
-- ~/.config/wezterm/wezterm.lua:73
rex.bind("cmd+down", "pane.focus", { direction = "down" })
-- ~/.config/wezterm/wezterm.lua:78
rex.bind("cmd+left", "pane.focus", { direction = "left" })
-- ~/.config/wezterm/wezterm.lua:83
rex.bind("cmd+right", "pane.focus", { direction = "right" })
-- ~/.config/wezterm/wezterm.lua:88
rex.bind("shift+cmd+w", "client.tab.close")
-- ~/.config/wezterm/wezterm.lua:108
rex.bind("cmd+z", "pane.zoom")
-- ~/.config/wezterm/wezterm.lua:113
rex.bind("cmd+r", "client.config.reload")

-- Restart Codex panes after a server restart. Nothing reports a resume command
-- for Codex, so let Rex read it from the command line (`codex resume <uuid>`).
rex.set("resume.trust.codex.detect", true)
