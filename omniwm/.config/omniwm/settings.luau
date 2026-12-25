--!strict
local settings: OmniWMSettings = {
    appRules = {
        {
            bundleId = "com.openai.codex",
            id = "6A31F08A-4051-4354-B439-42F4C71894A3",
            minHeight = 600,
            minWidth = 800,
        },
        {
            bundleId = "com.eltima.cmd1.pro.mas",
            id = "4BA546DA-2875-4BEF-B13F-1539E833B1A0",
            minHeight = 550,
            minWidth = 950,
        },
        {
            bundleId = "com.google.Chrome",
            id = "486CEFA6-69AA-4A3C-AF27-BCD38F4F138B",
            minHeight = 375,
            minWidth = 500,
        },
        {
            bundleId = "dev.zed.Zed",
            id = "979F05F4-FFA2-4EDD-B23F-08A9944C759F",
            minHeight = 240,
            minWidth = 360,
        },
        {
            bundleId = "com.apple.Safari",
            id = "81426D13-C1A5-475E-AFBC-00BBA05042D0",
            minHeight = 220,
            minWidth = 574,
        },
        {
            bundleId = "app.zen-browser.zen",
            id = "1CF39647-F30D-4E76-9686-79B551F1B094",
            minHeight = 495,
            minWidth = 500,
        },
        {
            bundleId = "org.mozilla.firefox",
            id = "005C00D3-F665-47F8-BDAE-D80790E9E46B",
            minHeight = 120,
            minWidth = 500,
        },
        {
            bundleId = "company.thebrowser.dia",
            id = "C21156B1-0224-4998-97E3-8F4FA65B9F3B",
            minHeight = 420,
            minWidth = 500,
        },
        {
            bundleId = "com.spotify.client",
            id = "2DE9390B-0DB4-4D0C-9ABA-06F76F1D4EA9",
            minHeight = 600,
            minWidth = 800,
        },
        {
            bundleId = "com.hnc.Discord",
            id = "AF752D95-8497-4844-BE20-4C93E73BAEF2",
            minHeight = 500,
            minWidth = 800,
        },
        {
            bundleId = "com.mitchellh.ghostty",
            id = "7876C9EF-437E-4D4F-9C27-B1B02F4AABCE",
            minHeight = 48,
            minWidth = 90,
        },
        {
            assignToWorkspace = "10",
            bundleId = "com.microsoft.Outlook",
            id = "8ECAB78B-BCDD-4245-BC25-1609A49B1C86",
            initialContainerPrimarySpan = 0.3333333333333333,
            minHeight = 650,
            minWidth = 930,
        },
        {
            assignToWorkspace = "8",
            bundleId = "com.apple.MobileSMS",
            id = "552FB77D-BF0E-4737-90A6-B5BC6986C579",
            minHeight = 320,
            minWidth = 660,
        },
        {
            assignToWorkspace = "3",
            bundleId = "com.superlogical.rex",
            id = "B27C006E-5E1A-42DA-BD22-BE0343B16591",
            passThrough = {
                "Option+H",
                "Option+J",
                "Option+K",
                "Option+L",
            },
        },
        {
            bundleId = "com.brave.Browser.app.caidcmannjgahlnbpmidmiecjcoiiigg",
            id = "B4EEA55E-7E62-4CE6-B5FF-5928A253C2DF",
            scratchpad = 6,
        },
        {
            assignToWorkspace = "7",
            bundleId = "com.brave.Browser.app.eikjhbkpemdappjfcmdeeeamdpkgabmk",
            id = "F12AA9C8-C005-4C54-812E-879192C396D2",
        },
        {
            assignToWorkspace = "7",
            bundleId = "com.brave.Browser.app.bjmbbldgcpfanppmagkiopicngcdenje",
            id = "B32C8BFB-A2D0-4635-9B37-4A71254BBE36",
        },
        {
            assignToWorkspace = "8",
            bundleId = "net.whatsapp.WhatsApp",
            id = "A29476D1-AF6F-4627-804B-C27C4E680C06",
        },
        {
            assignToWorkspace = "8",
            bundleId = "com.brave.Browser.app.hnpfjngllnobngcgfapefoaidbinmjnm",
            id = "76504A18-F96C-4510-ADE6-90DDEF0D9610",
        },
        {
            axSubrole = "AXStandardWindow",
            bundleId = "com.apple.finder",
            id = "03D63E9E-21B5-4F71-BD0A-E44F986694E3",
            scratchpad = 7,
        },
        {
            assignToWorkspace = "1",
            bundleId = "com.brave.Browser",
            id = "BAEC3128-918D-49AB-B8FB-F639A4125DB6",
        },
        {
            assignToWorkspace = "10",
            bundleId = "com.microsoft.teams2",
            id = "E379C5FB-C0D7-4AF6-8363-3778D1854280",
            initialContainerPrimarySpan = 0.6666666666666666,
        },
        {
            assignToWorkspace = "4",
            bundleId = "com.elasticvue.app",
            id = "E05BFC3F-ED6C-4EF9-AE1E-675BB2B2E7AA",
        },
        {
            assignToWorkspace = "4",
            bundleId = "com.brave.Browser.app.dnfpoenibinnbbckgbhendmlljoobcfg",
            id = "D548FA64-5C61-405F-B9DF-0371F4A0A17E",
        },
        {
            bundleId = "com.bitwarden.desktop",
            id = "3F7EC33E-C0D5-4342-9F55-D78ACFCD8B3E",
            scratchpad = 8,
        },
        {
            bundleId = "com.fortinet.FortiClient",
            id = "01760946-2296-4427-9EE9-67A80D0D023E",
            layout = "float",
        },
        {
            bundleId = "com.apple.systempreferences",
            id = "82CE964C-FA3F-4F36-A5FC-11046B7FC9CD",
            layout = "float",
        },
        {
            bundleId = "org.pqrs.Karabiner-Elements.Settings",
            id = "A5AB142C-B7C9-45D5-B517-53E35B2FEE82",
            layout = "float",
        },
        {
            bundleId = "org.pqrs.Karabiner-EventViewer",
            id = "D31E9CDC-D3F4-4ACC-B39F-014A32789224",
            layout = "float",
        },
        {
            bundleId = "com.naotanhaocan.BetterMouse",
            id = "AAB68A9D-33C8-4CE6-A20E-82C9ECDBCF42",
            layout = "float",
        },
        {
            bundleId = "com.macpaw.clearvpn.macos-site-ver",
            id = "7D7F5F48-909A-4765-B7ED-F32ED1027290",
            layout = "float",
        },
        {
            bundleId = "org.qbittorrent.qBittorrent",
            id = "0A5FA7EF-F83C-4FBF-BF11-762CE44A388A",
            layout = "float",
        },
    },
    appTheming = {
        custom = {},
        ghostty = {
            enabled = false,
        },
        kitty = {
            enabled = false,
        },
        neovim = {
            enabled = false,
        },
        terminalColors = "palette",
    },
    appearance = {
        tabRailAppIcons = false,
        tabRailMode = "reserved",
    },
    borders = {
        aboveWindows = false,
        color = {
            alpha = 0,
            blue = 0.5,
            green = 0.5,
            red = 0.5,
        },
        darkColor = {
            alpha = 0,
            blue = 0.5,
            green = 0.5,
            red = 0.5,
        },
        enabled = true,
        floatingColor = {
            alpha = 0.55,
            blue = 0.5,
            green = 0.4,
            red = 0.35,
        },
        floatingDarkColor = {
            alpha = 0.55,
            blue = 0.9,
            green = 0.8,
            red = 0.75,
        },
        inactiveWindowDimming = {
            direction = "dark",
            enabled = false,
            strength = 0.05,
        },
        width = 2,
    },
    clipboard = {
        historyEnabled = false,
        ignoredTypes = {},
        maxItemBytes = 8388608,
        maxItems = 200,
        maxTotalBytes = 67108864,
    },
    commandPalette = {
        disabledModes = {},
        openExpanded = false,
        searchedModes = {
            "windows",
            "applications",
            "commands",
            "files",
        },
        unifiedSearch = false,
    },
    dwindle = {
        defaultSplitRatio = 1,
        moveToRootStable = true,
        singleWindowFit = "fill",
        smartSplit = false,
        splitWidthMultiplier = 1,
        useGlobalGaps = true,
    },
    focus = {
        clickFocusWithoutScrolling = false,
        crossesMonitorAtEdge = false,
        edgeNavigationEnabled = true,
        edgeNavigationInterval = 1.5,
        followsMouse = false,
        followsMouseOnlyFullyVisible = false,
        followsWindowToMonitor = false,
        lockModifier = "off",
        moveCrossesMonitorAtEdge = false,
        moveMouseToFocusedWindow = false,
        parkingEdgeMasksEnabled = true,
        raiseOnMouseFocus = false,
    },
    gaps = {
        fullscreenUsesOuterGaps = false,
        outer = {
            bottom = 0,
            left = 0,
            right = 0,
            top = 0,
        },
        size = 0,
    },
    general = {
        animationSpeed = 1,
        animationsEnabled = false,
        defaultLayoutType = "niri",
        focusBorderFadeIn = false,
        focusBorderFadeInDuration = 0.12,
        hotkeysEnabled = true,
        hyperKeyModifiers = "Control+Option+Shift+Command",
        ipcEnabled = true,
        pausePalettePasteDuringSecureInput = true,
        preventSleepEnabled = false,
        restoreReopenedAppWindows = false,
        showSecureInputExplanation = true,
        slideWorkspaceSwitches = false,
        systemHyperTrigger = "None",
        tileSettingsWindow = false,
        updateChecksEnabled = true,
        workspaceAutoBackAndForth = true,
        workspaceSlideDirection = "swipe",
        workspaceSwitchWrapAround = true,
    },
    gestures = {
        dwindleGroupDragAcrossDisplays = "group",
        fingerCount = 3,
        invertDirection = true,
        mouseMoveModifier = "off",
        mouseResizeModifier = "off",
        mouseWheelSensitivity = 1,
        overviewGestureEnabled = false,
        overviewGestureFingerCount = 4,
        scrollEnabled = true,
        scrollModifierKey = "optionShift",
        scrollSensitivity = 5,
        trackpadScrollStyle = "snap",
        windowGestureSensitivity = 1,
        windowMoveEnabled = false,
        windowMoveFingerCount = 4,
        windowMoveSensitivity = 2,
        windowResizeEnabled = false,
        windowResizeFingerCount = 3,
        workspaceSwipeAxis = "vertical",
        workspaceSwipeEdgeBehavior = "cycle",
        workspaceSwipeEnabled = false,
        workspaceSwipeFingerCount = 3,
        workspaceSwipeSensitivity = 1,
    },
    hiddenBar = {
        enabled = true,
        hiddenBundleIDs = {},
        nativeMenuBundleIDs = {},
        rehideIntervalSeconds = 5,
    },
    hotkeys = {
        {
            binding = "Control+Option+Shift+Command+1",
            id = "toggleScratchpad.1",
        },
        {
            binding = "Unassigned",
            id = "assignFocusedWindowToScratchpad.1",
        },
        {
            binding = "Control+Option+Shift+Command+2",
            id = "toggleScratchpad.2",
        },
        {
            binding = "Unassigned",
            id = "assignFocusedWindowToScratchpad.2",
        },
        {
            binding = "Control+Option+Shift+Command+3",
            id = "toggleScratchpad.3",
        },
        {
            binding = "Unassigned",
            id = "assignFocusedWindowToScratchpad.3",
        },
        {
            binding = "Control+Option+Shift+Command+4",
            id = "toggleScratchpad.4",
        },
        {
            binding = "Unassigned",
            id = "assignFocusedWindowToScratchpad.4",
        },
        {
            binding = "Control+Option+Shift+Command+5",
            id = "toggleScratchpad.5",
        },
        {
            binding = "Unassigned",
            id = "assignFocusedWindowToScratchpad.5",
        },
        {
            binding = "Control+Option+Shift+Command+G",
            id = "toggleScratchpad.6",
        },
        {
            binding = "Unassigned",
            id = "assignFocusedWindowToScratchpad.6",
        },
        {
            binding = "Unassigned",
            id = "toggleScratchpad.7",
        },
        {
            binding = "Unassigned",
            id = "assignFocusedWindowToScratchpad.7",
        },
        {
            binding = "Unassigned",
            id = "toggleScratchpad.8",
        },
        {
            binding = "Unassigned",
            id = "assignFocusedWindowToScratchpad.8",
        },
        {
            binding = "Unassigned",
            id = "toggleScratchpad.9",
        },
        {
            binding = "Unassigned",
            id = "assignFocusedWindowToScratchpad.9",
        },
        {
            binding = "Unassigned",
            id = "toggleScratchpad.10",
        },
        {
            binding = "Unassigned",
            id = "assignFocusedWindowToScratchpad.10",
        },
        {
            binding = "Option+1",
            id = "switchWorkspace.0",
        },
        {
            binding = "Option+Shift+1",
            id = "moveToWorkspace.0",
        },
        {
            binding = "Option+2",
            id = "switchWorkspace.1",
        },
        {
            binding = "Option+Shift+2",
            id = "moveToWorkspace.1",
        },
        {
            binding = "Option+3",
            id = "switchWorkspace.2",
        },
        {
            binding = "Option+Shift+3",
            id = "moveToWorkspace.2",
        },
        {
            binding = "Option+4",
            id = "switchWorkspace.3",
        },
        {
            binding = "Option+Shift+4",
            id = "moveToWorkspace.3",
        },
        {
            binding = "Option+5",
            id = "switchWorkspace.4",
        },
        {
            binding = "Option+Shift+5",
            id = "moveToWorkspace.4",
        },
        {
            binding = "Option+6",
            id = "switchWorkspace.5",
        },
        {
            binding = "Option+Shift+6",
            id = "moveToWorkspace.5",
        },
        {
            binding = "Option+7",
            id = "switchWorkspace.6",
        },
        {
            binding = "Option+Shift+7",
            id = "moveToWorkspace.6",
        },
        {
            binding = "Option+8",
            id = "switchWorkspace.7",
        },
        {
            binding = "Option+Shift+8",
            id = "moveToWorkspace.7",
        },
        {
            binding = "Option+9",
            id = "switchWorkspace.8",
        },
        {
            binding = "Option+Shift+9",
            id = "moveToWorkspace.8",
        },
        {
            binding = "Option+0",
            id = "switchWorkspace.9",
        },
        {
            binding = "Option+Shift+0",
            id = "moveToWorkspace.9",
        },
        {
            binding = "Unassigned",
            id = "switchWorkspaceSlot.1",
        },
        {
            binding = "Unassigned",
            id = "moveToWorkspaceSlot.1",
        },
        {
            binding = "Unassigned",
            id = "switchWorkspaceSlot.2",
        },
        {
            binding = "Unassigned",
            id = "moveToWorkspaceSlot.2",
        },
        {
            binding = "Unassigned",
            id = "switchWorkspaceSlot.3",
        },
        {
            binding = "Unassigned",
            id = "moveToWorkspaceSlot.3",
        },
        {
            binding = "Unassigned",
            id = "switchWorkspaceSlot.4",
        },
        {
            binding = "Unassigned",
            id = "moveToWorkspaceSlot.4",
        },
        {
            binding = "Unassigned",
            id = "switchWorkspaceSlot.5",
        },
        {
            binding = "Unassigned",
            id = "moveToWorkspaceSlot.5",
        },
        {
            binding = "Unassigned",
            id = "switchWorkspaceSlot.6",
        },
        {
            binding = "Unassigned",
            id = "moveToWorkspaceSlot.6",
        },
        {
            binding = "Unassigned",
            id = "switchWorkspaceSlot.7",
        },
        {
            binding = "Unassigned",
            id = "moveToWorkspaceSlot.7",
        },
        {
            binding = "Unassigned",
            id = "switchWorkspaceSlot.8",
        },
        {
            binding = "Unassigned",
            id = "moveToWorkspaceSlot.8",
        },
        {
            binding = "Unassigned",
            id = "switchWorkspaceSlot.9",
        },
        {
            binding = "Unassigned",
            id = "moveToWorkspaceSlot.9",
        },
        {
            binding = "Control+Option+Tab",
            id = "workspaceBackAndForth",
        },
        {
            binding = "Unassigned",
            id = "switchWorkspace.next",
        },
        {
            binding = "Unassigned",
            id = "switchWorkspace.previous",
        },
        {
            binding = "Option+H",
            id = "focus.left",
        },
        {
            binding = "Option+J",
            id = "focus.down",
        },
        {
            binding = "Option+K",
            id = "focus.up",
        },
        {
            binding = "Option+L",
            id = "focus.right",
        },
        {
            binding = "Option+Tab",
            id = "focusPrevious",
        },
        {
            binding = "Unassigned",
            id = "focusDownOrLeft",
        },
        {
            binding = "Unassigned",
            id = "focusUpOrRight",
        },
        {
            binding = "Unassigned",
            id = "focusWindowTop",
        },
        {
            binding = "Unassigned",
            id = "focusWindowBottom",
        },
        {
            binding = "Unassigned",
            id = "focusWindowDownOrTop",
        },
        {
            binding = "Unassigned",
            id = "focusWindowUpOrBottom",
        },
        {
            binding = "Unassigned",
            id = "focusWindowOrWorkspaceDown",
        },
        {
            binding = "Unassigned",
            id = "focusWindowOrWorkspaceUp",
        },
        {
            binding = "Unassigned",
            id = "alignColumn.left",
        },
        {
            binding = "Unassigned",
            id = "alignColumn.center",
        },
        {
            binding = "Unassigned",
            id = "alignColumn.right",
        },
        {
            binding = "Unassigned",
            id = "centerVisibleColumns",
        },
        {
            binding = "Control+Option+Shift+Up Arrow",
            id = "moveWindowToWorkspaceUp",
        },
        {
            binding = "Control+Option+Shift+Down Arrow",
            id = "moveWindowToWorkspaceDown",
        },
        {
            binding = "Control+Option+Shift+Page Up",
            id = "moveColumnToWorkspaceUp",
        },
        {
            binding = "Control+Option+Shift+Page Down",
            id = "moveColumnToWorkspaceDown",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToWorkspace.0",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToWorkspace.1",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToWorkspace.2",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToWorkspace.3",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToWorkspace.4",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToWorkspace.5",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToWorkspace.6",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToWorkspace.7",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToWorkspace.8",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToWorkspace.9",
        },
        {
            binding = "Option+Shift+H",
            id = "move.left",
        },
        {
            binding = "Option+Shift+J",
            id = "move.down",
        },
        {
            binding = "Option+Shift+K",
            id = "move.up",
        },
        {
            binding = "Option+Shift+L",
            id = "move.right",
        },
        {
            binding = "Unassigned",
            id = "moveWindowDown",
        },
        {
            binding = "Unassigned",
            id = "moveWindowUp",
        },
        {
            binding = "Unassigned",
            id = "moveWindowDownOrToWorkspaceDown",
        },
        {
            binding = "Unassigned",
            id = "moveWindowUpOrToWorkspaceUp",
        },
        {
            binding = "Unassigned",
            id = "consumeWindowIntoColumn",
        },
        {
            binding = "Unassigned",
            id = "expelWindowFromColumn",
        },
        {
            binding = "Control+Command+Tab",
            id = "focusMonitorNext",
        },
        {
            binding = "Unassigned",
            id = "focusMonitorPrevious",
        },
        {
            binding = "Control+Command+Grave",
            id = "focusMonitorLast",
        },
        {
            binding = "Unassigned",
            id = "moveWorkspaceToMonitor.left",
        },
        {
            binding = "Unassigned",
            id = "moveWorkspaceToMonitor.right",
        },
        {
            binding = "Unassigned",
            id = "moveWorkspaceToMonitor.up",
        },
        {
            binding = "Unassigned",
            id = "moveWorkspaceToMonitor.down",
        },
        {
            binding = "Unassigned",
            id = "moveWindowToMonitor.left",
        },
        {
            binding = "Unassigned",
            id = "moveWindowToMonitor.right",
        },
        {
            binding = "Unassigned",
            id = "moveWindowToMonitor.up",
        },
        {
            binding = "Unassigned",
            id = "moveWindowToMonitor.down",
        },
        {
            binding = "Option+Return",
            id = "toggleFullscreen",
        },
        {
            binding = "Unassigned",
            id = "toggleNativeFullscreen",
        },
        {
            binding = "Control+Option+Shift+Left Arrow",
            id = "moveColumn.left",
        },
        {
            binding = "Control+Option+Shift+Right Arrow",
            id = "moveColumn.right",
        },
        {
            binding = "Unassigned",
            id = "moveColumn.up",
        },
        {
            binding = "Unassigned",
            id = "moveColumn.down",
        },
        {
            binding = "Control+Option+Home",
            id = "moveColumnToFirst",
        },
        {
            binding = "Control+Option+End",
            id = "moveColumnToLast",
        },
        {
            binding = "Option+T",
            id = "toggleColumnTabbed",
        },
        {
            binding = "Option+Home",
            id = "focusColumnFirst",
        },
        {
            binding = "Option+End",
            id = "focusColumnLast",
        },
        {
            binding = "Control+Option+1",
            id = "focusColumn.0",
        },
        {
            binding = "Control+Option+2",
            id = "focusColumn.1",
        },
        {
            binding = "Control+Option+3",
            id = "focusColumn.2",
        },
        {
            binding = "Control+Option+4",
            id = "focusColumn.3",
        },
        {
            binding = "Control+Option+5",
            id = "focusColumn.4",
        },
        {
            binding = "Control+Option+6",
            id = "focusColumn.5",
        },
        {
            binding = "Control+Option+7",
            id = "focusColumn.6",
        },
        {
            binding = "Control+Option+8",
            id = "focusColumn.7",
        },
        {
            binding = "Control+Option+9",
            id = "focusColumn.8",
        },
        {
            binding = "Unassigned",
            id = "focusWindowInColumn.1",
        },
        {
            binding = "Unassigned",
            id = "focusWindowInColumn.2",
        },
        {
            binding = "Unassigned",
            id = "focusWindowInColumn.3",
        },
        {
            binding = "Unassigned",
            id = "focusWindowInColumn.4",
        },
        {
            binding = "Unassigned",
            id = "focusWindowInColumn.5",
        },
        {
            binding = "Unassigned",
            id = "focusWindowInColumn.6",
        },
        {
            binding = "Unassigned",
            id = "focusWindowInColumn.7",
        },
        {
            binding = "Unassigned",
            id = "focusWindowInColumn.8",
        },
        {
            binding = "Unassigned",
            id = "focusWindowInColumn.9",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToIndex.1",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToIndex.2",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToIndex.3",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToIndex.4",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToIndex.5",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToIndex.6",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToIndex.7",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToIndex.8",
        },
        {
            binding = "Unassigned",
            id = "moveColumnToIndex.9",
        },
        {
            binding = "Option+Period",
            id = "cycleSizeForward",
        },
        {
            binding = "Option+Comma",
            id = "cycleSizeBackward",
        },
        {
            binding = "Unassigned",
            id = "cycleWindowPrimarySpanForward",
        },
        {
            binding = "Unassigned",
            id = "cycleWindowPrimarySpanBackward",
        },
        {
            binding = "Unassigned",
            id = "cycleWindowSecondarySpanForward",
        },
        {
            binding = "Unassigned",
            id = "cycleWindowSecondarySpanBackward",
        },
        {
            binding = "Option+Shift+F",
            id = "toggleContainerFullPrimarySpan",
        },
        {
            binding = "Control+Option+F",
            id = "expandContainerToAvailablePrimarySpan",
        },
        {
            binding = "Control+Option+R",
            id = "resetWindowSecondarySpan",
        },
        {
            binding = "Option+Minus",
            id = "resizeContainerPrimarySpan.shrink",
        },
        {
            binding = "Option+Equal",
            id = "resizeContainerPrimarySpan.grow",
        },
        {
            binding = "Unassigned",
            id = "resizeWindowPrimarySpan.shrink",
        },
        {
            binding = "Unassigned",
            id = "resizeWindowPrimarySpan.grow",
        },
        {
            binding = "Option+Shift+Minus",
            id = "resizeWindowSecondarySpan.shrink",
        },
        {
            binding = "Option+Shift+Equal",
            id = "resizeWindowSecondarySpan.grow",
        },
        {
            binding = "Option+Shift+B",
            id = "balanceSizes",
        },
        {
            binding = "Unassigned",
            id = "moveToRoot",
        },
        {
            binding = "Unassigned",
            id = "toggleSplit",
        },
        {
            binding = "Unassigned",
            id = "swapSplit",
        },
        {
            binding = "Unassigned",
            id = "setVisibleContainers.0",
        },
        {
            binding = "Unassigned",
            id = "setVisibleContainers.1",
        },
        {
            binding = "Unassigned",
            id = "setVisibleContainers.2",
        },
        {
            binding = "Unassigned",
            id = "setVisibleContainers.3",
        },
        {
            binding = "Unassigned",
            id = "setVisibleContainers.4",
        },
        {
            binding = "Unassigned",
            id = "setVisibleContainers.5",
        },
        {
            binding = "Unassigned",
            id = "setCenterFocusedColumn.never",
        },
        {
            binding = "Unassigned",
            id = "setCenterFocusedColumn.always",
        },
        {
            binding = "Unassigned",
            id = "setCenterFocusedColumn.onOverflow",
        },
        {
            binding = "Unassigned",
            id = "resizeGrow.horizontal",
        },
        {
            binding = "Unassigned",
            id = "resizeGrow.vertical",
        },
        {
            binding = "Unassigned",
            id = "resizeShrink.horizontal",
        },
        {
            binding = "Unassigned",
            id = "resizeShrink.vertical",
        },
        {
            binding = "Unassigned",
            id = "resizeFocusedWindow.grow",
        },
        {
            binding = "Unassigned",
            id = "resizeFocusedWindow.shrink",
        },
        {
            binding = "Unassigned",
            id = "resizeInDirection.left",
        },
        {
            binding = "Unassigned",
            id = "resizeInDirection.right",
        },
        {
            binding = "Unassigned",
            id = "resizeInDirection.up",
        },
        {
            binding = "Unassigned",
            id = "resizeInDirection.down",
        },
        {
            binding = "Unassigned",
            id = "preselect.left",
        },
        {
            binding = "Unassigned",
            id = "preselect.right",
        },
        {
            binding = "Unassigned",
            id = "preselect.up",
        },
        {
            binding = "Unassigned",
            id = "preselect.down",
        },
        {
            binding = "Unassigned",
            id = "preselectClear",
        },
        {
            binding = "Unassigned",
            id = "volumeUp",
        },
        {
            binding = "Unassigned",
            id = "volumeDown",
        },
        {
            binding = "Unassigned",
            id = "volumeMute",
        },
        {
            binding = "Unassigned",
            id = "mediaPlayPause",
        },
        {
            binding = "Unassigned",
            id = "mediaNext",
        },
        {
            binding = "Unassigned",
            id = "mediaPrevious",
        },
        {
            binding = "Unassigned",
            id = "toggleShortcutPause",
        },
        {
            binding = "Unassigned",
            id = "beginPrefix",
        },
        {
            binding = "Unassigned",
            id = "toggleWindowMode",
        },
        {
            binding = "Unassigned",
            id = "exitKeyboardMode",
        },
        {
            binding = "Unassigned",
            id = "openShellApp.example",
        },
        {
            binding = "Unassigned",
            id = "newShellAppWindow.example",
        },
        {
            binding = "Option+Command+Z",
            id = "undo",
        },
        {
            binding = "Option+Shift+Command+Z",
            id = "redo",
        },
        {
            binding = "Default",
            id = "palette.mode.windows",
        },
        {
            binding = "Default",
            id = "palette.mode.menu",
        },
        {
            binding = "Default",
            id = "palette.mode.clipboard",
        },
        {
            binding = "Default",
            id = "palette.mode.commands",
        },
        {
            binding = "Default",
            id = "palette.mode.applications",
        },
        {
            binding = "Default",
            id = "palette.mode.files",
        },
        {
            binding = "Default",
            id = "palette.topHit.1",
        },
        {
            binding = "Default",
            id = "palette.topHit.2",
        },
        {
            binding = "Default",
            id = "palette.topHit.3",
        },
        {
            binding = "Default",
            id = "palette.nextGroup",
        },
        {
            binding = "Default",
            id = "palette.previousGroup",
        },
        {
            binding = "Default",
            id = "palette.nextResult",
        },
        {
            binding = "Default",
            id = "palette.previousResult",
        },
        {
            binding = "Default",
            id = "palette.togglePreview",
        },
        {
            binding = "Default",
            id = "palette.quickLook",
        },
        {
            binding = "Default",
            id = "palette.reveal",
        },
        {
            binding = "Default",
            id = "palette.alternate",
        },
        {
            binding = "Default",
            id = "palette.setMark",
        },
        {
            binding = "Default",
            id = "palette.removeMark",
        },
        {
            binding = "Default",
            id = "overview.nextDisplay",
        },
        {
            binding = "Default",
            id = "overview.previousDisplay",
        },
        {
            binding = "Default",
            id = "overview.nextSelection",
        },
        {
            binding = "Default",
            id = "overview.previousSelection",
        },
        {
            binding = "Default",
            id = "overview.closeSelection",
        },
        {
            binding = "Control+Option+Shift+Command+Space",
            id = "openCommandPalette",
        },
        {
            binding = "Unassigned",
            id = "openCommandPalette.windows",
        },
        {
            binding = "Unassigned",
            id = "openCommandPalette.menu",
        },
        {
            binding = "Unassigned",
            id = "openCommandPalette.clipboard",
        },
        {
            binding = "Unassigned",
            id = "openCommandPalette.commands",
        },
        {
            binding = "Unassigned",
            id = "openCommandPalette.applications",
        },
        {
            binding = "Unassigned",
            id = "openCommandPalette.files",
        },
        {
            binding = "Option+Shift+R",
            id = "raiseAllFloatingWindows",
        },
        {
            binding = "Unassigned",
            id = "toggleFloatingFocus",
        },
        {
            binding = "Unassigned",
            id = "rescueOffscreenWindows",
        },
        {
            binding = "Control+Option+Shift+Command+F",
            id = "toggleFocusedWindowFloating",
        },
        {
            binding = "Unassigned",
            id = "closeFocusedWindow",
        },
        {
            binding = "Control+Option+M",
            id = "openMenuAnywhere",
        },
        {
            binding = "Unassigned",
            id = "openSettings",
        },
        {
            binding = "Unassigned",
            id = "openCommunity",
        },
        {
            binding = "Unassigned",
            id = "setWindowMark",
        },
        {
            binding = "Unassigned",
            id = "removeWindowMark",
        },
        {
            binding = "Unassigned",
            id = "toggleInactiveDimming",
        },
        {
            binding = "Unassigned",
            id = "toggleWorkspaceBarVisibility",
        },
        {
            binding = "Unassigned",
            id = "toggleHiddenBarPanel",
        },
        {
            binding = "Control+Option+Shift+Command+Grave",
            id = "toggleQuakeTerminal",
        },
        {
            binding = "Control+Option+Shift+Command+L",
            id = "toggleWorkspaceLayout",
        },
        {
            binding = "Control+Option+Shift+Command+O",
            id = "toggleOverview",
        },
        {
            binding = "Unassigned",
            id = "toggleSystemStats",
        },
    },
    island = {
        enabled = false,
    },
    keyboardModes = {},
    launcher = {
        appFolders = {},
        cliFolders = {},
        entries = {},
        shell = "system",
        shellExecutable = "",
        terminal = "ghostty",
    },
    monitorBarOverrides = {},
    monitorBorderOverrides = {},
    monitorDwindleOverrides = {},
    monitorGapOverrides = {},
    monitorNiriOverrides = {},
    monitorOrientationOverrides = {},
    mouseWarp = {
        constrainToArrangement = false,
        crossingAlignment = "proportional",
        enabled = true,
        margin = 1,
    },
    niri = {
        allowOverscroll = false,
        alwaysCenterSingleColumn = false,
        centerFocusedColumn = "onOverflow",
        containerPrimarySpanPresets = {
            0.3333333333333333,
            0.5,
            0.6666666666666666,
        },
        defaultContainerPrimarySpan = 0.5,
        edgeGaps = true,
        edgePeekPercent = 0,
        fitToVisibleContainerCount = false,
        infiniteLoop = false,
        keepExistingWindowWidth = false,
        keepSizeOnUnstack = false,
        keepSizesOnDisplayMove = false,
        keepSizesOnSettingsChange = false,
        keepStripEndsOnScreen = false,
        moveWindowStacksIntoColumn = true,
        overscrollVisibleStripPercent = 5,
        resizeStepPercent = 5,
        showSharedEdgePreviews = false,
        shrinkToFit = false,
        singleWindowFit = "fill",
        visibleContainerCount = 1,
    },
    overview = {
        backdrop = {
            alpha = 0,
            blue = 0.08,
            green = 0.05,
            red = 0.05,
        },
        enabled = true,
        invertScrollDirection = false,
        matchFocusBorder = true,
        mouseScrollSpeed = 1,
        windowBorders = {
            hovered = {
                alpha = 1,
                blue = 1,
                green = 0.6,
                red = 0.4,
            },
            normal = {
                alpha = 0.5,
                blue = 0.35,
                green = 0.3,
                red = 0.3,
            },
            selected = {
                alpha = 1,
                blue = 0.4,
                green = 0.8,
                red = 0.3,
            },
        },
        zoom = 1,
    },
    quakeTerminal = {
        animationDuration = 0.2,
        autoHide = false,
        backgroundBlurRadius = 0,
        backgroundEffect = "standardBlur",
        enabled = true,
        heightPercent = 50,
        monitorMode = "focusedWindow",
        opacity = 1,
        position = "center",
        provider = "ghostty",
        widthPercent = 50,
    },
    routing = {
        arrangements = {},
        mode = "macOS",
    },
    scratchpads = {
        autoHide = true,
        labels = {
            ["6"] = "Gemini",
            ["7"] = "Finder",
            ["8"] = "Bitwarden",
        },
    },
    shellPermissions = {
        links = {},
        programs = {},
        services = {
            lyrics = true,
            weather = true,
        },
        widgets = {},
    },
    statusBar = {
        enabled = true,
        pillStyle = false,
        showAllMonitors = false,
        showAppNames = false,
        showIcon = true,
        showLayout = false,
        showStateBadges = true,
        showWorkspaceName = false,
        useWorkspaceId = false,
    },
    statusMenu = {
        hiddenControls = {},
        hiddenMenuItems = {},
        showControlHelp = true,
        showControls = true,
        showMenuItems = true,
    },
    windowSwitcher = {
        commandTab = "activeWorkspace",
        enabled = true,
        optionTab = "allWorkspaces",
        order = "omniLayout",
        scope = "allWorkspaces",
        showFooter = true,
    },
    workspaceBar = {
        autoHide = false,
        autoHideHideDelayMilliseconds = 0,
        autoHideRevealDelayMilliseconds = 0,
        backgroundOpacity = 0.1,
        deduplicateAppIcons = false,
        edgeReveal = true,
        enabled = false,
        excludedBundleIDs = {},
        fullWidth = false,
        fullWidthIgnoresDock = false,
        fullWidthNotchMode = "rightOfNotch",
        height = 24,
        hideEmptyWorkspaces = false,
        hideInNativeFullscreen = false,
        hoverPreviewsEnabled = true,
        iconOverrides = {},
        notchActiveZoneWidth = 180,
        notchMode = "moveBelowMenuBar",
        notificationBadgeRefreshIntervalSeconds = 5,
        notificationBadges = "off",
        position = "overlappingMenuBar",
        reserveLayoutSpace = false,
        revealHoldMilliseconds = 200,
        revealModifier = "off",
        showAccentHighlights = true,
        showFloatingWindows = false,
        showItemBackgrounds = true,
        showLabels = true,
        solidBlackBackground = false,
        systemStatsButton = false,
        transparentBackground = false,
        windowLevel = "popup",
        xOffset = 0,
        yOffset = 0,
    },
    workspaces = {
        {
            id = "AD36F001-C57E-41A5-AC1D-DF5249D007F0",
            layoutType = "niri",
            monitorAssignment = {
                type = "main",
            },
            name = "1",
        },
        {
            id = "454CECD4-5E9D-4ED1-95D7-979D48817F5F",
            layoutType = "niri",
            monitorAssignment = {
                type = "main",
            },
            name = "2",
        },
        {
            id = "BEB842B5-E894-4791-9FD1-397C3CDD3538",
            layoutType = "niri",
            monitorAssignment = {
                type = "main",
            },
            name = "3",
        },
        {
            id = "248AA883-2261-4D45-943C-79C0E46A232B",
            layoutType = "niri",
            monitorAssignment = {
                type = "main",
            },
            name = "4",
        },
        {
            id = "8B8C45D6-CE9E-41D9-BD50-BE4989D5E3DE",
            layoutType = "niri",
            monitorAssignment = {
                type = "main",
            },
            name = "5",
        },
        {
            displayName = "❤️",
            id = "5953F2BF-A378-4266-91B2-287174C4FA4D",
            layoutType = "niri",
            monitorAssignment = {
                type = "secondary",
            },
            name = "6",
        },
        {
            displayName = "🚀",
            id = "A7D5E104-6985-4516-8ED5-07F144F2A33D",
            layoutType = "niri",
            monitorAssignment = {
                type = "secondary",
            },
            name = "7",
        },
        {
            id = "0E18F6B0-345A-4078-8B21-33641F07A861",
            layoutType = "niri",
            monitorAssignment = {
                type = "main",
            },
            name = "8",
        },
        {
            id = "8D4D711C-2B2F-4FEC-86BF-FA952037738A",
            layoutType = "niri",
            monitorAssignment = {
                type = "main",
            },
            name = "9",
        },
        {
            id = "7C2B3654-32A6-4446-BC61-3FE475246F04",
            layoutType = "niri",
            monitorAssignment = {
                type = "main",
            },
            name = "10",
        },
    },
}
return settings
