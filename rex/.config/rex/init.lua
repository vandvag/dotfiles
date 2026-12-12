local leader = "ctrl+a>"

local pane_resize_amount_horizontal = 12
local pane_resize_amount_vertical   = 7

rex.mode("repeat", { exclusive = true })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")

rex.bind(leader .. "shift+r", "client.config.reload")

--- Panes
rex.bind(leader .. "shift+p", "pane.new_floating")
rex.bind(leader .. "z", "pane.zoom") -- fullscreen panel
rex.bind(leader .. "t", "client.toolbar.reveal")

rex.bind(leader .. "h", "pane.focus.left")
rex.bind(leader .. "j", "pane.focus.down")
rex.bind(leader .. "k", "pane.focus.up")
rex.bind(leader .. "l", "pane.focus.right")

rex.bind(leader .. "v", "pane.split.right")
rex.bind(leader .. "s", "pane.split.down")

rex.bind(leader .. ",", "pane.resize", { amount = pane_resize_amount_horizontal, direction = "left" })
rex.bind("repeat/,", "pane.resize", { amount = pane_resize_amount_horizontal, direction = "left" })
rex.bind(leader .. ".", "pane.resize", { amount = pane_resize_amount_horizontal, direction = "right" })
rex.bind("repeat/.", "pane.resize", { amount = pane_resize_amount_horizontal, direction = "right" })
rex.bind(leader .. "-", "pane.resize", { amount = pane_resize_amount_vertical, direction = "down" })
rex.bind("repeat/-", "pane.resize", { amount = pane_resize_amount_vertical, direction = "down" })
rex.bind(leader .. "=", "pane.resize", { amount = pane_resize_amount_vertical, direction = "up" })
rex.bind("repeat/=", "pane.resize", { amount = pane_resize_amount_vertical, direction = "up" })

--- Tabs
rex.bind(leader .. "c", "client.tab.new")
rex.bind(leader .. "r", "client.tab.rename")
rex.bind(leader .. "n", "client.tab.next")
rex.bind(leader .. "p", "client.tab.previous")
for index = 1, 9 do
    rex.bind(leader .. index, "client.tab.goto", { index = index })
end

-- Sessions
rex.bind(leader .. "shift+'", "session.switch")
