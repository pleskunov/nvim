-- Just status line. No abstractions. No bloat. No bs dependencies. Just works.
-- https://github.com/pleskunov/justline.nvim

local M = {}

local function set_hl(mode, fg, bg)
  vim.api.nvim_set_hl(0, mode, {
    fg = fg,
    bg = bg,
    bold = true
  })
end

local function get_hl(name)
  local ok, hl = pcall(vim.api.nvim_get_hl, 0, { name = name })
  if not ok or not hl then
    return {}
  end

  local res = {}
  if hl.fg then
    res.fg = string.format("#%06x", hl.fg)
  end
  if hl.bg then
    res.bg = string.format("#%06x", hl.bg)
  end

  return res
end

local function setup_hls()
  local statusline = get_hl("StatusLine")
  local position = get_hl("LineNr")

  set_hl("StatusModeNormal",   statusline.fg or "#1d2021", statusline.bg or "#a9b665")
  set_hl("StatusModeInsert",   statusline.bg or "#1d2021", "#7daea3")
  set_hl("StatusModeVisual",   statusline.bg or "#1d2021", "#d8a657")
  set_hl("StatusModeReplace",  statusline.bg or "#1d2021", "#ea6962")
  set_hl("StatusModeCommand",  statusline.bg or "#1d2021", "#e78a4e")
  set_hl("StatusModeTerminal", statusline.bg or "#1d2021", "#89b482")

  vim.api.nvim_set_hl(0, "StatusLinePos", {
    fg = position.fg or "#d3869b",
    bold = true
  })
end


local mode_map = {
  n      = { label = "NORMAL",    hl = "StatusModeNormal"   },
  i      = { label = "INSERT",    hl = "StatusModeInsert"   },
  v      = { label = "VISUAL",    hl = "StatusModeVisual"   },
  V      = { label = "V-LINE",    hl = "StatusModeVisual"   },
  [""] = { label = "V-BLOCK",   hl = "StatusModeVisual"   },
  R      = { label = "REPLACE",   hl = "StatusModeReplace"  },
  c      = { label = "COMMAND",   hl = "StatusModeCommand"  },
  t      = { label = "TERMINAL",  hl = "StatusModeTerminal" },
}

local function mode_segment()
  local entry = mode_map[vim.fn.mode()]

  if not entry then
    return "[?]"
  end

  return table.concat {
    "%#", entry.hl, "#",
    " ", entry.label, " ",
    "%#StatusLine#",
  }
end

function M.statusline()
  return table.concat({
    mode_segment(),
    " %f",                                                  -- file path
    "%m",                                                   -- modified?
    "%=",                                                   -- right aling
    " %y",                                                  -- file type
    " %{&fileencoding != '' ? &fileencoding : &encoding}",  -- encoding
    " [%{&fileformat}]",                                    -- format
    " %#StatusLinePos#%p%%",                                -- percent through file
    " %l:%c",                                               -- line:column
    "%#StatusLine# ",
  })
end

function M.setup()
  vim.opt.laststatus = 3

  setup_hls()

  local group = vim.api.nvim_create_augroup("JustLine", { clear = true })

  vim.api.nvim_create_autocmd("ColorScheme", {
    group = group,
    callback = setup_hls,
  })

  vim.api.nvim_create_autocmd("ModeChanged", {
    group = group,
    pattern = "*",
    callback = function()
      vim.cmd("redrawstatus")
    end
  })

  vim.opt.statusline = "%!v:lua.require'line'.statusline()"
end

return M
