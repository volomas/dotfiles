-- Migrated from ~/.tmux.conf (prefix: ctrl+a)

-- Send prefix to terminal
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })

-- Reload config
rex.bind("ctrl+a>r", "client.config.reload")

-- Split panes
rex.bind("ctrl+a>v", "pane.split", { direction = "right" })
rex.bind("ctrl+a>h", "pane.split", { direction = "down" })

-- Jump to tab by index
rex.bind("alt+1", "client.tab.goto", { index = 1 })
rex.bind("alt+2", "client.tab.goto", { index = 2 })
rex.bind("alt+3", "client.tab.goto", { index = 3 })
rex.bind("alt+4", "client.tab.goto", { index = 4 })
rex.bind("alt+5", "client.tab.goto", { index = 5 })
rex.bind("alt+6", "client.tab.goto", { index = 6 })
rex.bind("alt+7", "client.tab.goto", { index = 7 })
rex.bind("alt+8", "client.tab.goto", { index = 8 })
rex.bind("alt+9", "client.tab.goto", { index = 9 })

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

local function navigate(direction)
  return function(ctx)
    if is_vim(ctx.block_id) then
      return false
    end
    rex.session.focus_direction{ direction = direction }
    return true
  end
end

rex.bind("ctrl+h", navigate("left"))
rex.bind("ctrl+j", navigate("down"))
rex.bind("ctrl+k", navigate("up"))
rex.bind("ctrl+l", navigate("right"))
