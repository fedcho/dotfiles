local wm = omniwm
local cmd = wm.cmd
local bind = wm.keymap.set

local directions = { H = "left", J = "down", K = "up", L = "right" }
for key, direction in pairs(directions) do
    bind("Option+" .. key, cmd.focus(direction))
    bind("Option+Shift+" .. key, cmd.move(direction))
    bind("Option+Shift+Control+" .. key, cmd.moveColumn(direction))
end

bind("Control+Option+B", cmd.toggleWorkspaceBar())
bind("Control+Option+L", cmd.toggleWorkspaceLayout())

local function ignore() end
bind("Command+H", ignore, { label = "Block Hide" })
bind("Option+Command+H", ignore, { label = "Block Hide Others" })
bind("Command+M", ignore, { label = "Block Minimize" })
