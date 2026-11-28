-- hyprctl monitors lists what is connected. The Acer ultrawide is DP-1.
hl.monitor({ output = "DP-1", mode = "preferred", position = "0x0", scale = "1" })

-- DP-3 is the same Acer (same serial) on a second cable. The screen only shows
-- one input, so anything Hyprland put on DP-3 was invisible. Keep it off.
hl.monitor({ output = "DP-3", disabled = true })

-- Anything else that gets plugged in goes to the right of it.
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })
