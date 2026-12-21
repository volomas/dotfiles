-- Migrated from ~/.tmux.conf (prefix: ctrl+a)

-- Send prefix to terminal
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })

-- Reload config
rex.bind("ctrl+a>r", "client.config.reload")

-- Split panes
rex.bind("ctrl+a>v", "pane.split", { direction = "right" })
rex.bind("ctrl+a>h", "pane.split", { direction = "down" })

-- Zoom pane (native shift+cmd+enter is taken by Ghostty's global quick terminal)
rex.bind("ctrl+a>z", "pane.zoom")

-- Jump to tab by index: see tracked() below (cmd+1..9)

-- Send Ctrl+L to clear terminal
rex.bind("ctrl+a>ctrl+l", "pane.send_key", { key = "ctrl+l" })

-- Smart pane switching with awareness of Vim splits (vim-tmux-navigator style)
local terminal = "com.superlogical.terminal"

local function is_vim_name(name)
  name = (name or ""):match("[^/]*$"):gsub("^g", ""):gsub("diff$", "")
  return name == "view" or name:match("^n?vim?x?$") ~= nil
end

local function is_vim(block_id)
  if not block_id then return false end
  local ok, p = pcall(rex.block.call, terminal, "process", { block_id = block_id })
  local fg = ok and p and p.foreground
  if not fg then return false end
  return is_vim_name(fg.argv0) or is_vim_name(fg.name)
end

local omniwmctl = "/opt/homebrew/bin/omniwmctl"

local function focused_block_in(session_id)
  local view = rex.session.view(session_id and { session_id = session_id } or {})
  if not view then return nil end
  for _, w in ipairs(view.windows or {}) do
    if w.window_id == view.active_window_id then
      return w.focused_block_id
    end
  end
  return nil
end

local function focus_or_wm(ctx, direction)
  local sid = ctx and ctx.session_id or nil
  local before = (ctx and ctx.block_id) or focused_block_in(sid)
  local args = { direction = direction }
  if sid then args.session_id = sid end
  rex.session.focus_direction(args)
  local after = focused_block_in(sid)
  if before == nil or after == nil or after == before then
    rex.exec({ omniwmctl, "command", "focus", direction })
  end
end

local function navigate(direction)
  return function(ctx)
    if is_vim(ctx.block_id) then
      return false
    end
    focus_or_wm(ctx, direction)
    return true
  end
end

for _, dir in ipairs({ "left", "down", "up", "right" }) do
  rex.action{
    name = "focus_or_wm_" .. dir,
    title = "Focus " .. dir .. " (Rex / OmniWM)",
    category = "Navigation",
    run = function(ctx)
      focus_or_wm(ctx, dir)
    end,
  }
end

rex.bind("alt+h", navigate("left"))
rex.bind("alt+j", navigate("down"))
rex.bind("alt+k", navigate("up"))
rex.bind("alt+l", navigate("right"))

-- Session/tab navigation uses Rex's native Mac shortcuts, plus strict
-- alternation (tmux "last-window" / "switch-client -l"):
--   cmd+k, ctrl+;  Change Session… (picker)
--   cmd+p          Go to Anything… (sessions, tabs, panes)
--   cmd+\          Last tab in this session (press again to come back)
--   cmd+', ctrl+'  Last session (press again to come back)
--   cmd+1..9, ctrl+tab, ctrl+shift+tab, shift+cmd+[ / ]  tabs
--
-- Rex sends the config no focus events, so the keys above record where you are
-- each time you press them, keeping a most-recently-used list of tabs. Moving
-- by mouse isn't recorded, but the place you land is recorded the next time
-- you press any of these keys.
local mru = {}  -- { session_id, window_id }, most recent first, one per tab

local function window_of(session_id, block_id)
  local view = rex.session.view{ session_id = session_id }
  if not view then return nil end
  for _, w in ipairs(view.windows or {}) do
    if w.focused_block_id == block_id then return w.window_id end
    for _, layer in ipairs(w.layers or {}) do
      for _, b in ipairs(layer.blocks or {}) do
        if b.block_id == block_id then return w.window_id end
      end
    end
  end
  return view.active_window_id
end

local function remember(ctx)
  if not ctx.session_id then return nil end
  local here = { session_id = ctx.session_id, window_id = window_of(ctx.session_id, ctx.block_id) }
  if not here.window_id then return nil end
  for i = #mru, 1, -1 do
    if mru[i].window_id == here.window_id then table.remove(mru, i) end
  end
  table.insert(mru, 1, here)
  while #mru > 50 do table.remove(mru) end
  return here
end

local function window_exists(entry)
  local view = rex.session.view{ session_id = entry.session_id }
  if not view then return false end
  for _, w in ipairs(view.windows or {}) do
    if w.window_id == entry.window_id then return true end
  end
  return false
end

-- Jump to the most recent tab that matches `want`, dropping closed ones.
local function alternate(want)
  return function(ctx)
    local here = remember(ctx)
    if not here then return end
    local i = 2
    while i <= #mru do
      local e = mru[i]
      if want(e, here) then
        if window_exists(e) then
          rex.client.queue("session.select", { session_id = e.session_id, window_id = e.window_id })
          return
        end
        table.remove(mru, i)
      else
        i = i + 1
      end
    end
  end
end

rex.action{
  name = "last_window", title = "Last Tab", category = "Tab",
  run = alternate(function(e, here) return e.session_id == here.session_id end),
}
rex.action{
  name = "last_session", title = "Last Session", category = "Session",
  run = alternate(function(e, here) return e.session_id ~= here.session_id end),
}
rex.bind("cmd+\\", "last_window")
rex.bind("cmd+'", "last_session")
rex.bind("ctrl+'", "last_session")

-- Record the current tab, then do the native action.
local function tracked(key, action, args)
  local name = "tracked_" .. key:gsub("%[", "lbracket"):gsub("%]", "rbracket"):gsub("[^%w]", "_")
  rex.action{
    name = name, title = "Tracked " .. action, category = "Navigation",
    run = function(ctx)
      remember(ctx)
      rex.client.queue(action, args)
    end,
  }
  rex.bind(key, name)
end

local home = os.getenv("HOME")
local rex_config_dir = (os.getenv("XDG_CONFIG_HOME") or (home .. "/.config")) .. "/rex"

-- Deterministic color-coding for session labels (hashed from base name).
local session_colors = {
  palette = { "🟥", "🟧", "🟨", "🟩", "🟦", "🟪", "🟫" },
}

function session_colors.strip(label)
  if type(label) ~= "string" then return "" end
  for _, sq in ipairs(session_colors.palette) do
    if label:sub(1, #sq) == sq then
      return (label:sub(#sq + 1):gsub("^%s+", ""))
    end
  end
  return label
end

function session_colors.format(label)
  local base = session_colors.strip(label)
  if base == "" then return label end
  local h = 5381
  for i = 1, #base do
    h = (h * 33 + base:byte(i)) % 2147483647
  end
  return session_colors.palette[(h % #session_colors.palette) + 1] .. " " .. base
end

function session_colors.apply(session_id, label)
  if not session_id or not label or label == "" then return false end
  local desired = session_colors.format(label)
  if desired == label then return false end
  return pcall(rex.call, "session.set_label", { session_id = session_id, label = desired })
end

function session_colors.apply_all()
  local list = rex.call("session.list") or {}
  for _, s in ipairs(list.sessions or {}) do
    session_colors.apply(s.session_id, s.label)
  end
end

tracked("cmd+p", "pane.go_to")
tracked("cmd+t", "client.tab.new")
tracked("ctrl+tab", "client.tab.next")
tracked("ctrl+shift+tab", "client.tab.previous")
tracked("shift+cmd+]", "client.tab.next")
tracked("shift+cmd+[", "client.tab.previous")
for n = 1, 9 do
  tracked("cmd+" .. n, "client.tab.goto", { index = n })
end

-- New session (cmd+n) with deterministic color-coded label.
rex.action{
  name = "new_session_colored", title = "New Session (Color-Coded)", category = "Session",
  run = function(ctx)
    remember(ctx)
    local created, err = rex.call("session.create", {
      initial_windows = { {
        layout = rex.layout.block{ flavor = "com.superlogical.terminal.shell" },
      } },
    })
    if not created then error(err, 0) end
    local list = rex.call("session.list") or {}
    for _, s in ipairs(list.sessions or {}) do
      if s.session_id == created.session_id then
        session_colors.apply(s.session_id, s.label)
        break
      end
    end
    rex.client.queue("session.select", { session_id = created.session_id })
  end,
}
rex.bind("cmd+n", "new_session_colored")

rex.action{
  name = "colorize_sessions", title = "Color-Code All Sessions", category = "Session",
  keywords = "color badge square label session",
  run = function()
    session_colors.apply_all()
  end,
}

-- Sessionizer (like ~/bin/tmux-sessionizer), on cmd+k: pick an existing
-- session or a folder. A folder switches to the session named after it
-- (basename, "." -> "_"), creating that session in the folder if needed.
-- Rex's own session picker is still in the command palette ("Change Session…").
-- Search paths + depths are loaded from ~/.config/rex/sessionizer.conf
-- (plus optional ~/.config/rex/sessionizer.conf.local for machine-specific paths).

local function expand_path(p)
  p = p:gsub("^%s+", ""):gsub("%s+$", "")
  if p == "~" or p == "$HOME" then
    return home
  elseif p:sub(1, 2) == "~/" then
    return home .. p:sub(2)
  elseif p:sub(1, 6) == "$HOME/" then
    return home .. p:sub(6)
  end
  return p
end

local function load_search_paths()
  local paths = {}
  local files = {
    rex_config_dir .. "/sessionizer.conf",
    rex_config_dir .. "/sessionizer.conf.local",
  }
  for _, file in ipairs(files) do
    local f = io.open(file, "r")
    if f then
      for line in f:lines() do
        line = line:gsub("^%s+", ""):gsub("%s+$", "")
        if line ~= "" and line:sub(1, 1) ~= "#" then
          local path, depth = line:match("^(.-)%s+(%d+)$")
          if not path then
            path, depth = line:match("^(.-):(%d+)$")
          end
          if not path then
            path, depth = line, "1"
          end
          path = expand_path(path):gsub("([^/])/+$", "%1")
          if path ~= "" then
            paths[#paths + 1] = { path, tonumber(depth) }
          end
        end
      end
      f:close()
    end
  end
  return paths
end

local function session_name(dir)
  return (dir:gsub("/+$", ""):match("[^/]+$") or dir):gsub("%.", "_")
end

local function list_dirs()
  local dirs, seen = {}, {}
  for _, sp in ipairs(load_search_paths()) do
    local root, depth = sp[1], sp[2]
    local cmd
    if depth == 0 then
      cmd = { "/usr/bin/find", "-H", root, "-maxdepth", "0", "-type", "d", "-print" }
    else
      cmd = { "/usr/bin/find", "-H", root, "-mindepth", "1", "-maxdepth", tostring(depth),
        "-path", "*/.git", "-prune", "-o", "-type", "d", "-print" }
    end
    local r = rex.exec(cmd)
    if r and r.stdout then
      for line in r.stdout:gmatch("[^\n]+") do
        local d = line:gsub("([^/])/+$", "%1")
        if d ~= "" and not seen[d] then
          seen[d] = true
          dirs[#dirs + 1] = d
        end
      end
    end
  end
  return dirs
end

rex.action{
  name = "sessionizer", title = "Sessionizer…", category = "Session",
  keywords = "session folder project directory new switch tmux-sessionizer",
  run = function(ctx)
    remember(ctx)
    local by_label, items = {}, {}
    local list = rex.call("session.list") or {}
    for _, s in ipairs(list.sessions or {}) do
      by_label[s.label] = s.session_id
      by_label[session_colors.strip(s.label)] = s.session_id
      if s.session_id ~= ctx.session_id then
        items[#items + 1] = { id = "s:" .. s.session_id, title = s.label, detail = "session" }
      end
    end
    for _, d in ipairs(list_dirs()) do
      items[#items + 1] = { id = "d:" .. d, title = d:gsub("^" .. home:gsub("%p", "%%%0"), "~") }
    end
    while #items > 2000 do table.remove(items) end

    local pick = rex.ui.pick{ title = "Switch to session or folder", items = items }
    if type(pick) ~= "string" then return end

    local session_id = pick:match("^s:(.+)$")
    if not session_id then
      local dir = pick:sub(3)
      local name = session_name(dir)
      session_id = by_label[name]
      if not session_id then
        local created, err = rex.call("session.create", {
          label = session_colors.format(name),
          initial_windows = { {
            layout = rex.layout.block{ flavor = "com.superlogical.terminal.shell", options = { cwd = dir } },
          } },
        })
        if not created then error(err, 0) end
        session_id = created.session_id
      end
    end
    rex.client.queue("session.select", { session_id = session_id })
  end,
}
rex.bind("cmd+k", "sessionizer")
rex.bind("ctrl+;", "sessionizer")

-- Kill the current session
rex.bind("ctrl+cmd+w", "session.close")

-- Rename session, keeping the color-coded square (recomputed from the new name).
rex.action{
  name = "rename_session_colored", title = "Rename Session (Color-Coded)…", category = "Session",
  keywords = "rename label session color",
  run = function(ctx)
    if not ctx.session_id then return end
    local current = ""
    local list = rex.call("session.list") or {}
    for _, s in ipairs(list.sessions or {}) do
      if s.session_id == ctx.session_id then current = s.label or "" break end
    end
    local name = rex.ui.input{
      title = "Rename session",
      value = session_colors.strip(current),
      confirm = "Rename",
    }
    if name == nil then return end
    name = name:gsub("^%s+", ""):gsub("%s+$", "")
    if name == "" then return end
    local ok, err = rex.call("session.set_label", {
      session_id = ctx.session_id, label = session_colors.format(name),
    })
    if not ok then error(err, 0) end
  end,
}

-- Rename
rex.bind("shift+cmd+r", "rename_session_colored")
rex.bind("alt+cmd+r", "client.tab.rename")

-- Appearance, mirrored from ~/.config/ghostty/config.ghostty
--
-- Rex 1.0 has no rex.set keys for fonts or themes yet: they are client settings.
-- These actions push the values below to the Rex app through its own
-- client.setting.* actions, so the file stays the source of truth.
-- Run "Apply Appearance" from the command palette (or ctrl+a>shift+a) after a
-- fresh install or after editing this table. Settings persist in the app.
--
-- Not available in Rex (Ghostty lines with no counterpart):
--   font-style-bold = ExtraBold / font-style-bold-italic  (bold face is Settings-only)
--   font-feature = +zero, cv01=2 cv02=10 cv03=3 cv10=3 cv53=2 cv57=2
--   scrollback-limit, font-thicken-strength
local appearance = {
  font          = "Iosevka Nerd Font Mono",                  -- font-family (primary)
  fallback      = "Iosevka Term, JetBrainsMono Nerd Font Mono", -- font-family (fallbacks)
  size          = 15,                                         -- font-size = 15.0
  line_height   = -8,                                         -- adjust-cell-height = -8%
  ligatures     = false,                                      -- font-feature = -calt
  smoothing     = true,                                       -- font-thicken = true
  theme         = "Kanagawa Wave",                            -- theme = Kanagawa Wave
  cursor_style  = "block",                                    -- cursor-style = block
  cursor_blink  = "off",                                      -- cursor-style-blink = false
  copy_on_select = false,                                     -- copy-on-select = false
  option_key    = "sends_alt",                                -- macos-option-as-alt = true
  -- Interface (Rex-only)
  pane_headers  = "hidden",                                   -- hide pane title bars
  pane_density  = "compact",                                  -- tighter pane spacing
  tabs_fill     = false,                                      -- tabs sized to content, not stretched
  tab_icons     = 1,                                          -- one pane icon per tab
  quick_switcher = true,                                      -- enables cmd+p Go to Anything (experimental in 1.0)
}

local function set(name, value)
  rex.client.queue("client.setting." .. name, { value = value })
end

rex.action{
  name     = "appearance_apply",
  title    = "Apply Appearance",
  category = "Settings",
  keywords = "font theme ghostty typography",
  run      = function()
    local a = appearance
    set("terminal.typography.font", a.font)
    set("terminal.advanced_fonts.fallback_fonts", a.fallback)
    set("terminal.typography.size", a.size)
    set("terminal.typography.line_height", a.line_height)
    set("terminal.advanced_fonts.ligatures", a.ligatures)
    set("terminal.advanced_fonts.smoothing", a.smoothing)
    set("terminal.cursor.style", a.cursor_style)
    set("terminal.cursor.blink", a.cursor_blink)
    set("terminal.selection.copy_on_select", a.copy_on_select)
    set("terminal.keyboard.option", a.option_key)
    set("interface.panes.headers", a.pane_headers)
    set("interface.panes.density", a.pane_density)
    set("interface.tab_behavior.fill", a.tabs_fill)
    set("interface.tabs.count", a.tab_icons)
    set("developer.experimental.new_quick_switcher", a.quick_switcher)
    rex.client.queue("client.theme.change", { name = a.theme })
  end,
}

-- One-time: import the vendored Ghostty theme file (themes/ next to this file)
-- into Rex's custom themes and select it. Run again only if it goes missing.
rex.action{
  name     = "appearance_import_theme",
  title    = "Import Appearance Theme",
  category = "Settings",
  keywords = "theme kanagawa ghostty",
  run      = function()
    local dir = (os.getenv("XDG_CONFIG_HOME") or (os.getenv("HOME") .. "/.config")) .. "/rex/themes/"
    rex.client.queue("client.theme.import", { path = dir .. appearance.theme })
  end,
}

rex.bind("ctrl+a>shift+a", "appearance_apply")
