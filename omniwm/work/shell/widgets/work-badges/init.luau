function render(ctx)
    local badges = ctx.data.badges or {}
    local apps = {}
    for bundle, badge in pairs(badges) do
        if badge ~= "" then
            table.insert(apps, bundle)
        end
    end
    if #apps == 0 then
        return ui.box{ w = 0, h = 0 }
    end
    table.sort(apps)

    local targets = {}
    local bar = ctx.data.bar or {}
    local function collect(groups)
        for _, group in ipairs(groups or {}) do
            for _, item in ipairs(group.windows) do
                local bundle = string.lower(item.bundle)
                if not targets[bundle] or item.focused then
                    targets[bundle] = item.id
                end
            end
        end
    end
    collect(bar.workspaces)
    collect(bar.scratchpads)

    local row = { gap = 4 }
    for _, bundle in ipairs(apps) do
        local badge = badges[bundle]
        local target = targets[bundle]
        row[#row + 1] = ui.stack{
            key = bundle, w = 29, h = 26,
            onClick = target and ("window focus " .. target) or nil,
            help = bundle .. ": " .. badge,
            ui.icon{ app = bundle, placeholder = "app.dashed", w = 20, h = 20 },
            ui.row{
                align = "topTrailing", h = 12, radius = 6, fill = "badge", gap = 0,
                ui.box{ w = 2, h = 1 },
                ui.text{ text = badge, size = 9, weight = "semibold", color = "#ffffff" },
                ui.box{ w = 2, h = 1 },
            },
        }
    end
    return ui.row(row)
end
