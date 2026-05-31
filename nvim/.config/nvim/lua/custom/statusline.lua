Statusline = {}

Statusline.getMode = function()
  local modesTable = {
    ["n"] = { name = "N", hl = "%#MiniStatuslineModeNormal#" },
    ["v"] = { name = "V", hl = "%#MiniStatuslineModeVisual#" },
    ["V"] = { name = "V-LINE", hl = "%#MiniStatuslineModeVisual#" },
    ["s"] = { name = "SEL", hl = "%#MiniStatuslineModeVisual#" },
    ["S"] = { name = "SEL-LINE", hl = "%#MiniStatuslineModeVisual#" },
    ["i"] = { name = "I", hl = "%#MiniStatuslineModeInsert#" },
    ["R"] = { name = "R", hl = "%#MiniStatuslineModeReplace#" },
    ["c"] = { name = "CMD", hl = "%#MiniStatuslineModeCommand#" },
    ["r"] = { name = "PROMPT", hl = "%#MiniStatuslineModeOther#" },
    ["!"] = { name = "SH", hl = "%#MiniStatuslineModeOther#" },
    ["t"] = { name = "TERM", hl = "%#MiniStatuslineModeOther#" },
  }

  local modes = setmetatable(modesTable, {
    __index = function()
      return { name = "UNKNOWN", hl = "%#MiniStatuslineModeOther#" }
    end,
  })

  return modes[vim.fn.mode()]
end

Statusline.build = function()
  local modeInfo = Statusline.getMode()

  local cwd = string.format("%s %s ",
    (vim.g.have_nerd_font and " " or "<CWD>"), vim.fn.fnamemodify(vim.fn.getcwd(), ":t"))

  local filepath = (vim.g.have_nerd_font and " " or "") .. "%f"
  local filemodifier = "%m%r "

  local eol = vim.bo.fileformat
  local enc = (vim.bo.fileencoding == "") and (vim.go.encoding) or (vim.bo.fileencoding)

  local tab_icon = vim.g.have_nerd_font and "󰌒 " or "TAB:"
  local width = vim.bo.tabstop
  if vim.bo.expandtab then
    tab_icon = vim.g.have_nerd_font and "󱁐 " or "SPC:"
    width = vim.bo.shiftwidth
  end

  local location = " %l/%L:%2v/%-2{virtcol('$') - 1} "
  local percentage = (vim.g.have_nerd_font and "  " or " ") .. "%P "

  return table.concat({
    modeInfo.hl,
    " ",
    modeInfo.name,
    " ",
    "%#MiniStatuslineDevinfo#",
    " ",
    cwd,
    "%<",
    "%#MiniStatuslineFilename#",
    " ",
    filepath,
    filemodifier,
    "%#MiniStatuslineInactive#",
    "%=",
    "%#MiniStatuslineFilename#",
    "%Y",
    " | ",
    eol:upper(),
    " | ",
    enc:upper(),
    " | ",
    tab_icon,
    width,
    " ",
    "%#MiniStatuslineFileinfo#",
    location,
    modeInfo.hl,
    percentage,
  })
end

Statusline.setup = function()
  vim.go.statusline = "%!v:lua.Statusline.build()"
end

return Statusline
