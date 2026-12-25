--!strict

local SCRATCHPAD_SCALE = 0.85
local WORK_COMMS_WORKSPACE = "10"
local TEAMS_BUNDLE_ID = "com.microsoft.teams2"
local READS: { ConfigRead } = { "windows", "monitors", "frames", "columns", "details" }
local WORK_COMMS_READS: { ConfigRead } = { "windows", "columns", "details" }

local sized: { [string]: boolean } = {}

local function findMonitor(monitors: { read [number]: ConfigMonitorRow }?, nameOrId: string?): ConfigMonitorRow?
    if not monitors then
        return nil
    end

    local fallback: ConfigMonitorRow? = nil
    for _, monitor in monitors do
        if nameOrId and (monitor.id == nameOrId or monitor.name == nameOrId) then
            return monitor
        end
        if monitor.current then
            fallback = monitor
        elseif monitor.main and not fallback then
            fallback = monitor
        end
    end

    return fallback or monitors[1]
end

local function centerScratchpadWindow(
    win: ConfigWindowRow,
    monitors: { read [number]: ConfigMonitorRow }?,
    force: boolean
)
    if not win.scratchpad then
        return
    end
    if not force and sized[win.id] then
        return
    end

    local monitor = findMonitor(monitors, win.monitor)
    if not monitor then
        return
    end

    local rect = monitor.workingFrame or monitor.visibleFrame or monitor.frame
    if not rect then
        return
    end

    local width = math.floor(rect.width * SCRATCHPAD_SCALE)
    local height = math.floor(rect.height * SCRATCHPAD_SCALE)
    local x = math.floor(rect.x + (rect.width - width) / 2)
    local y = math.floor(rect.y + (rect.height - height) / 2)

    omniwm.dispatch("window", "set-floating-frame", win.id, {
        x = x,
        y = y,
        width = width,
        height = height,
    })
    sized[win.id] = true
end

local function findWindow(windows: { read [number]: ConfigWindowRow }?, id: string): ConfigWindowRow?
    if not windows then
        return nil
    end
    for _, win in windows do
        if win.id == id then
            return win
        end
    end
    return nil
end

local function ensureTeamsFirst(windows: { read [number]: ConfigWindowRow }?)
    if not windows then
        return
    end

    local candidate: ConfigWindowRow? = nil
    for _, win in windows do
        if
            win.workspace == WORK_COMMS_WORKSPACE
            and win.bundleId == TEAMS_BUNDLE_ID
            and not win.floating
            and not win.scratchpad
        then
            if win.column == 1 then
                return
            end
            if not candidate or (win.column and candidate.column and win.column < candidate.column) then
                candidate = win
            end
        end
    end

    if candidate then
        omniwm.dispatch("window", "move-column-to-first", candidate.id)
    end
end

omniwm.on("config.reloaded", function(event)
    if event.windows then
        for _, win in event.windows do
            centerScratchpadWindow(win, event.monitors, true)
        end
    end
    ensureTeamsFirst(event.windows)
end, { reads = READS })

omniwm.on("window.open", function(event)
    local win = findWindow(event.windows, event.id)
    if win then
        centerScratchpadWindow(win, event.monitors, false)
    end
    ensureTeamsFirst(event.windows)
end, { reads = READS })

omniwm.on("window.move_to_workspace", function(event)
    ensureTeamsFirst(event.windows)
end, { reads = WORK_COMMS_READS })

omniwm.on("window.active", function(event)
    if not event.id then
        return
    end
    local win = findWindow(event.windows, event.id)
    if win then
        centerScratchpadWindow(win, event.monitors, false)
    end
end, { reads = READS })

omniwm.on("window.update_state", function(event)
    if not event.floating then
        sized[event.id] = nil
        return
    end
    local win = findWindow(event.windows, event.id)
    if win then
        centerScratchpadWindow(win, event.monitors, false)
    end
end, { reads = READS })

omniwm.on("window.close", function(event)
    sized[event.id] = nil
end)

omniwm.keymap.set("Control+Option+Shift+Command+E", function(context)
    local hasFinder = false
    if context.windows then
        for _, win in context.windows do
            if win.scratchpadSlot == 7 then
                hasFinder = true
                break
            end
        end
    end

    if hasFinder then
        omniwm.dispatch(omniwm.cmd.scratchpad("toggle", 7))
    else
        omniwm.launch({ "/usr/bin/open", "/Users/vmas" })
    end
end, {
    label = "Toggle Finder scratchpad",
    reads = { "windows", "details" },
})

omniwm.keymap.set("Control+Option+Shift+Command+B", function(context)
    local hasBitwarden = false
    if context.windows then
        for _, win in context.windows do
            if win.scratchpadSlot == 8 then
                hasBitwarden = true
                break
            end
        end
    end

    if hasBitwarden then
        omniwm.dispatch(omniwm.cmd.scratchpad("toggle", 8))
    else
        omniwm.openApp("com.bitwarden.desktop")
    end
end, {
    label = "Toggle Bitwarden scratchpad",
    reads = { "windows", "details" },
})
