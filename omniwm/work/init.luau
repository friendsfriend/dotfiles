local wm = omniwm
local rows = {
    { key = "1", app = "com.microsoft.teams2" },
    { key = "B", app = "com.brave.Browser" },
    { key = "M", app = "Mattermost.Desktop" },
    { key = "I", app = "com.jetbrains.intellij" },
    { key = "T", app = "com.superlogical.rex" },
    { key = "O", app = "com.microsoft.Outlook", title = "Inbox" },
    { key = "R" },
    { key = "E" },
    { key = "D", app = "com.jgraph.drawio.desktop" },
    { key = "V", app = "com.electron.realtimeboard" },
}

for number, row in ipairs(rows) do
    local switch = wm.cmd.switchWorkspace("anywhere", number)
    local app = row.app
    if app then
        wm.rule({ bundleId = app, titleRegex = row.title,
            assignToWorkspace = tostring(number), assignToWorkspaceForAllWindows = true })
        wm.keymap.set("Option+" .. row.key, function()
            wm.dispatch(switch)
            wm.openApp(app)
        end, { label = "Work workspace " .. row.key })
    else
        wm.keymap.set("Option+" .. row.key, switch)
    end
    wm.keymap.set("Option+Shift+" .. row.key, wm.cmd.moveToWorkspace(number))
end

for key, direction in pairs({ H = "left", L = "right", ["Left Arrow"] = "left", ["Right Arrow"] = "right" }) do
    wm.keymap.set("Option+" .. key, wm.cmd.focus(direction))
end
wm.keymap.set("Control+Option+B", wm.act.openApp("com.brave.Browser"))
wm.keymap.set("Control+Option+D", wm.act.openApp("com.jgraph.drawio.desktop"))
