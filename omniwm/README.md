# OmniWM work profile

This is a dormant migration candidate for **OmniWM 0.9.5**, based on the active AeroSpace and SketchyBar `work` profiles. It is not wired into the dotfiles installer. The `minimal` profiles and the existing desktop setup are unchanged.

## Window manager

The bar uses the familiar workspace names `1 B M I T O R E D V`; internally these are numeric workspaces 1–10. `Option+key` switches (and opens the same apps as before), and `Option+Shift+key` moves the focused window. `M`, `O`, and `R` prefer the secondary display. App routing retains the Outlook `Inbox` title filter. `Option+Tab` goes back and forth, `Option+F` toggles native fullscreen, and `Option+W` closes the focused window without quitting the app. Use `Option+Shift+L` to switch between Niri and Dwindle; Niri is a scrolling approximation, not AeroSpace's accordion. The native bar reserves its own space rather than reproducing the AeroSpace monitor-specific top gap.

## Bar

OmniShell's native widgets replace the Apple menu, front app, next meeting, clock, battery, and input source. Grant OmniWM Calendar access if prompted to populate the calendar agenda. The calendar replacement does not reproduce the SketchyBar flashing alert, blocking meeting dialog, or Join Teams button.

- **App badges** shows icons for apps with Dock badges. Clicking an icon focuses a matching window when the display's bar data contains one. The widget hides when no badges are available.
- **Brew** shows the local `brew outdated` count (or `—` when unavailable). Clicking the package icon immediately runs `brew upgrade` without a confirmation step, then refreshes the count. The badge shows `…` while running and `!` on failure. The provider needs `/opt/homebrew/bin/python3` and `/opt/homebrew/bin/brew`; approve it only if you want this behavior. Without approval, the other widgets still work.

## Try it later

1. Follow the [Quick Start](https://omniwm.app/guides/quick-start/) for macOS requirements and permissions. Quit OmniWM before editing its live files. Back up `${XDG_CONFIG_HOME:-$HOME/.config}/omniwm` first, including its existing `settings.luau` and `shell/shell.luau`.
2. Copy the contents of `omniwm/work/` into that config directory, preserving the executable bit on `provider.py` and leaving the bundled `shell/default/` alone. This is a replacement settings profile, not a merge with your current OmniWM preferences.
3. Quit AeroSpace, SketchyBar and JankyBorders before starting OmniWM so two apps don't manage the same windows, bind the same keys, or draw competing bars. Leave them installed. Don't enable OmniWM at login until you're ready for the cutover.
4. On one display and then on two, check workspace switching and moving, app routing (including an Outlook non-Inbox window), and the calendar/badge/package widgets. Approve the Homebrew provider only after reviewing it. To revert, quit OmniWM, restore its backup, and restart your existing AeroSpace setup.
