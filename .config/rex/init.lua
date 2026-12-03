-- Migrated from tmux (~/.tmux.conf) and Herdr (~/.config/herdr/config.toml).
-- Conflicting keys between tmux and Herdr use Herdr's bindings.

-- Prefix pass-through: ctrl+b twice sends ctrl+b to the program.
rex.bind("ctrl+b>ctrl+b", "pane.send_key", { key = "ctrl+b" })

-- Splits, close, zoom, reload (Herdr)
rex.bind("ctrl+b>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+b>-", "pane.split", { direction = "down" })
rex.bind("ctrl+b>q", "pane.close")
rex.bind("ctrl+b>m", "pane.zoom")
rex.bind("ctrl+b>shift+r", "client.config.reload")

-- Copy mode (tmux)
rex.bind("ctrl+b>[", "pane.copy_mode.enter")
rex.bind("ctrl+b>]", "pane.paste")

-- Pane focus (Herdr)
rex.bind("ctrl+b>left", "pane.focus", { direction = "left" })
rex.bind("ctrl+b>down", "pane.focus", { direction = "down" })
rex.bind("ctrl+b>up", "pane.focus", { direction = "up" })
rex.bind("ctrl+b>right", "pane.focus", { direction = "right" })

-- Pane resize (tmux)
rex.bind("ctrl+b>j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("ctrl+b>k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("ctrl+b>l", "pane.resize", { amount = 5, direction = "right" })
rex.bind("ctrl+b>h", "pane.resize", { amount = 5, direction = "left" })

-- Repeat mode for tmux's bind -r bindings
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+b>ctrl+r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")
rex.bind("repeat/j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("repeat/k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("repeat/l", "pane.resize", { amount = 5, direction = "right" })
rex.bind("repeat/h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("repeat/m", "pane.zoom")

-- Herdr's resize mode
rex.mode("resize", { exclusive = true })
rex.bind("resize/enter", "client.mode.exit")
rex.bind("resize/escape", "client.mode.exit")
rex.bind("ctrl+b>r", "client.mode.enter", { name = "resize" })
rex.bind("resize/left", "pane.resize", { direction = "left" })
rex.bind("resize/down", "pane.resize", { direction = "down" })
rex.bind("resize/up", "pane.resize", { direction = "up" })
rex.bind("resize/right", "pane.resize", { direction = "right" })
rex.bind("resize/h", "pane.resize", { direction = "left" })
rex.bind("resize/j", "pane.resize", { direction = "down" })
rex.bind("resize/k", "pane.resize", { direction = "up" })
rex.bind("resize/l", "pane.resize", { direction = "right" })

-- Vim-aware pane navigation (replaces vim-tmux-navigator / vim-herdr-navigation).
-- When Vim, Neovim or fzf is in the foreground, the key goes to it; otherwise
-- focus moves to the neighbouring pane.
local function is_vim(name)
  local n = name:lower():gsub("%-wrapped$", ""):gsub("diff$", "")
  n = n:gsub("^g", ""):gsub("^%.", "")
  return n == "view" or n == "fzf" or n:match("^l?n?vim?x?$") ~= nil
end

rex.action{
  name  = "smart_focus",
  title = "Focus Pane (Vim-aware)",
  args  = { direction = "string", key = "string" },
  run   = function(ctx, args)
    local p = ctx.block_id and rex.block.call("com.superlogical.terminal", "process", { block_id = ctx.block_id })
    local fg = p and p.foreground
    if fg and is_vim(fg.name or "") then
      rex.client.queue("pane.send_key", { key = args.key })
    else
      rex.client.queue("pane.focus", { direction = args.direction })
    end
  end,
}

rex.bind("ctrl+h", "smart_focus", { direction = "left",  key = "ctrl+h" })
rex.bind("ctrl+j", "smart_focus", { direction = "down",  key = "ctrl+j" })
rex.bind("ctrl+k", "smart_focus", { direction = "up",    key = "ctrl+k" })
rex.bind("ctrl+l", "smart_focus", { direction = "right", key = "ctrl+l" })
