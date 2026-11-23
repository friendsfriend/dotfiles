rex.bind("ctrl+b>ctrl+b", "pane.send_key", { key = "ctrl+b" })

rex.bind("ctrl+b>left", "pane.split", { direction = "left" })
rex.bind("ctrl+b>right", "pane.split", { direction = "right" })
rex.bind("ctrl+b>up", "pane.split", { direction = "up" })
rex.bind("ctrl+b>down", "pane.split", { direction = "down" })

rex.bind("shift+left", "client.tab.previous")
rex.bind("shift+right", "client.tab.next")
rex.bind("shift+up", "session.previous")
rex.bind("shift+down", "session.next")

rex.bind("cmd+r", "client.tab.rename")
rex.bind("shift+cmd+r", "session.rename")

rex.bind("ctrl+b>j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("repeat/j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("ctrl+b>k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("repeat/k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("ctrl+b>l", "pane.resize", { amount = 5, direction = "right" })
rex.bind("repeat/l", "pane.resize", { amount = 5, direction = "right" })
rex.bind("ctrl+b>h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("repeat/h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("ctrl+b>z", "pane.zoom")
rex.bind("repeat/z", "pane.zoom")

-- Requested direct bindings
rex.bind("cmd+o", "session.switch")
rex.bind("cmd+j", "client.tab.next")
rex.bind("cmd+k", "client.tab.previous")
