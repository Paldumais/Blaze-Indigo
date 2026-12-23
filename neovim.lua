local c = {
  bg = "#001D29", dark_bg = "#000F1B", darker_bg = "#000F1B", lighter_bg = "#002934",
  fg = "#F0FDFF", dark_fg = "#72B6C3", light_fg = "#E2F7FB", bright_fg = "#F0FDFF",
  muted = "#72B6C3", accent = "#FE6700", cursor = "#FE6700", selection = "#003740",
  red = "#FF796B", green = "#63CDA3", yellow = "#FFD09F", blue = "#83A8F0",
  magenta = "#D79ACC", cyan = "#58C8DB", orange = "#FFB476", brown = "#FFB476",
  bright_red = "#FFA899", bright_green = "#99E8C5", bright_yellow = "#FFE5C2",
  bright_blue = "#B4CDFF", bright_magenta = "#F3BDE5", bright_cyan = "#9AEAF2",
}
c.background, c.foreground = c.bg, c.fg
c.selection_background, c.selection_foreground = c.selection, c.fg

local function highlights()
  local function set(groups, fg, bg, bold)
    for name in groups:gmatch("%S+") do
      vim.api.nvim_set_hl(0, name, { fg = fg, bg = bg, bold = bold })
    end
  end
  set("Normal NormalNC", c.fg, c.bg)
  set("NormalFloat Pmenu TabLine StatusLine", c.light_fg, c.lighter_bg)
  set("FloatBorder WinSeparator", "#5295A1")
  set("Visual PmenuSel TabLineSel", c.fg, c.selection, true)
  set("CursorLine", nil, c.lighter_bg)
  set("CursorLineNr", c.accent, nil, true)
  set("Cursor IncSearch CurSearch", c.dark_bg, c.accent)
  set("Search", "#FFF2DB", c.selection, true)
  set("Comment @comment LineNr NonText", c.muted)
  set("String Character @string", c.brown)
  set("Number Float Boolean Constant @number @number.float @boolean", c.yellow)
  set("Keyword Statement Conditional Repeat @keyword @keyword.return", c.bright_blue)
  set("Function @function @function.call", c.blue)
  set("Type @type Directory", c.cyan)
  set("Identifier @variable Operator", c.light_fg)
  set("DiagnosticError GitSignsDelete Removed", c.red)
  set("DiagnosticWarn", c.yellow)
  set("GitSignsAdd Added", c.green)
  set("GitSignsChange Changed", c.blue)
  set("Error ErrorMsg DiffDelete", c.bright_red, "#340000")
  set("DiffAdd", c.green, c.selection)
  set("DiffChange", c.bright_blue, c.lighter_bg)
  set("DiffText", c.bright_yellow, c.selection, true)
  vim.api.nvim_set_hl(0, "DiagnosticUnderlineError", { undercurl = true, sp = c.red })
end

return {
  {
    "omacom/aether.nvim",
    branch = "v3",
    name = "aether",
    priority = 1000,
    opts = { colors = c },
    init = function()
      vim.api.nvim_create_autocmd("ColorScheme", {
        group = vim.api.nvim_create_augroup("BlazeIndigo", { clear = true }),
        pattern = "aether",
        callback = highlights,
      })
    end,
  },
  { "LazyVim/LazyVim", opts = { colorscheme = "aether" } },
}
