function render(ctx)
    local data = ctx.data
    if not data.app or data.app == "" then
        return ui.box{ w = 0, h = 0 }
    end

    local app = data.menuApp
    local title = data.title ~= "" and data.title or data.app
    local bundle = app and app.bundle or data.bundle
    local row = { gap = 3 }
    row[1] = ui.stack{
        key = "app-menu", w = 26, h = 26, radius = 4,
        hover = app and "foreground/0.12" or nil,
        help = app and ("Open " .. app.name .. " menu") or data.app,
        onClick = app and "menu app" or nil,
        ui.icon{ app = bundle ~= "" and bundle or nil,
            pid = app and bundle == "" and app.pid or nil,
            w = 18, h = 18, placeholder = "app.dashed" },
    }
    if not (data.bar.style and data.bar.style.vertical) then
        row[2] = ui.row{
            key = "window-title", maxWidth = 260, scroll = true, marquee = true,
            help = data.app .. " — " .. title,
            onClick = "open-command-palette windows",
            ui.text{ text = title, size = 13, weight = "medium" },
        }
    end
    return ui.row(row)
end
