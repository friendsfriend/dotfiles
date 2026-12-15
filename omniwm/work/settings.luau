local workspaces = {}
for index, label in ipairs({ "1", "B", "M", "I", "T", "O", "R", "E", "D", "V" }) do
    table.insert(workspaces, {
        id = string.format("40D631EC-F138-4BF3-8A51-%012d", index),
        name = tostring(index),
        displayName = label,
        layoutType = "default",
        monitorAssignment = { type = (label == "M" or label == "O" or label == "R") and "secondary" or "main" },
    })
end

return {
    general = { defaultLayoutType = "niri", workspaceAutoBackAndForth = false, animationsEnabled = false },
    niri = {
        fitToVisibleContainerCount = true,
        visibleContainerCount = 1,
        defaultContainerPrimarySpan = "auto",
        edgePeekPercent = 5,
        showSharedEdgePreviews = true,
    },
    workspaces = workspaces,
    focus = { followsMouse = false, moveMouseToFocusedWindow = true },
    gaps = { size = 0, outer = { top = 0, bottom = 0, left = 0, right = 0 } },
    borders = { enabled = true, width = 2.5, color = { red = 205/255, green = 214/255, blue = 244/255, alpha = 1 } },
    windowSwitcher = { optionTab = "disabled" },
    commandPalette = {
        unifiedSearch = true,
        searchedModes = { "applications", "clipboard", "windows", "commands", "files", "menu" },
    },
    hotkeys = {
        { id = "cycleSizeBackward", binding = "Unassigned" },
        { id = "openMenuAnywhere", binding = "Option+Comma" },
        { id = "toggleOverview", binding = "Option+Shift+Tab" },
        { id = "openCommandPalette", binding = "Command+Space" },
        { id = "focusPrevious", binding = "Unassigned" },
        { id = "workspaceBackAndForth", binding = "Option+Tab" },
        { id = "toggleFullscreen", binding = "Option+F" },
        { id = "closeFocusedWindow", binding = "Option+W" },
        { id = "toggleWorkspaceLayout", binding = "Option+Shift+L" },
    },
    workspaceBar = {
        enabled = true,
        autoHide = false,
        hideInNativeFullscreen = false,
        fullWidth = true,
        position = "belowMenuBar",
        reserveLayoutSpace = true,
        height = 32,
        hideEmptyWorkspaces = false,
        notificationBadges = "text",
    },
}
