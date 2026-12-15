return {
    views = {
        bar = function(ctx)
            local provider = assert(ctx.instance).provider
            local state = ctx.instance.state
            local count = provider.status == "running" and provider.state.outdated
            local label = "—"
            if type(count) == "number" then
                label = count == 0 and "✓" or tostring(count)
            end
            local help = "Homebrew update count unavailable"
            if type(count) == "number" then
                help = string.format("Homebrew: %d outdated packages", count)
            end
            local click
            if state.upgrading then
                label, help = "…", "Homebrew upgrade in progress"
            elseif provider.status == "running" then
                if state.upgradeError then
                    label, help = "!", state.upgradeError .. " · Click to retry"
                else
                    help = help .. " · Click to run brew upgrade"
                end
                click = function(next)
                    local current = assert(next.instance).state
                    if current.upgrading then return end
                    current.upgrading = true
                    current.upgradeError = nil
                    local handle = omniwm.provider.send("upgrade", {}, nil, function(result)
                        current.upgrading = false
                        if not result.ok then current.upgradeError = tostring(result.error or "Homebrew upgrade failed") end
                    end)
                    if not handle then
                        current.upgrading = false
                        current.upgradeError = "Homebrew upgrade could not start"
                    end
                end
            end
            return ui.stack{
                key = "brew-upgrade", w = 29, h = 26, help = help, onClick = click,
                ui.symbol{ name = "shippingbox", size = 17 },
                ui.row{
                    align = "topTrailing", h = 12, radius = 6, fill = "badge", gap = 0,
                    ui.box{ w = 2, h = 1 },
                    ui.text{ text = label, size = 9, weight = "semibold", color = "#ffffff" },
                    ui.box{ w = 2, h = 1 },
                },
            }
        end,
    },
}
