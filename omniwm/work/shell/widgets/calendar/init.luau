interval = 60

local look = require("../lib/look")
local calendar = require("../lib/calendar")

function render(ctx)
    local state = calendar.state(ctx)
    if not state then
        return ui.box{ w = 0, h = 0 }
    end

    local scale = look.scale(ctx)
    local event = state.event
    local props = { onClick = ui.popout, help = "Open calendar agenda" }
    if event then
        props[1] = ui.box{ w = 5 * scale, h = 5 * scale, radius = 2.5 * scale, fill = event.color }
        props[2] = look.text{ text = event.title, size = 13 * scale, maxWidth = 280 * scale }
        props[3] = look.text{ text = event.countdown, size = 13 * scale, color = "secondaryForeground" }
    else
        props[1] = look.text{ text = "No upcoming meetings", size = 13 * scale, color = "secondaryForeground" }
    end
    return look.bar(ctx, props)
end

function popout(ctx)
    return calendar.popout(ctx)
end
