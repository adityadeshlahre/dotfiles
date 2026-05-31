local pomodoroGetFormattedTime = require("custom.pomodoro").getFormattedTime

Tabline = {}

local logo = vim.g.have_nerd_font and " Kick " or " <Kickstart> "

local function filterFloatWins(winids)
  local nonFloats = {}
  for _, winid in pairs(winids) do
    if vim.api.nvim_win_get_config(winid).relative == "" then
      nonFloats[#nonFloats + 1] = winid
    end
  end
  return nonFloats
end

Tabline.build = function()
  local s = "%#TabLineFill#" .. logo
  s = s .. "%<"

  local currTabID = vim.api.nvim_get_current_tabpage()
  for _, tabID in pairs(vim.api.nvim_list_tabpages()) do
    if not vim.api.nvim_tabpage_is_valid(tabID) then break end

    local tabNum = vim.api.nvim_tabpage_get_number(tabID)
    local winids = filterFloatWins(vim.api.nvim_tabpage_list_wins(tabID))

    s = s .. ((tabID == currTabID) and "%#TabLineSel#" or "%#TabLine#")
    s = s .. " "
    s = s .. "%" .. tabNum .. "T"
    s = s .. tabNum .. " "

    if #winids > 1 then
      s = s .. (vim.g.have_nerd_font and "[ " .. (#winids) .. "]" or "[" .. (#winids) .. " WINS]")
    end

    s = s .. "%" .. tabNum .. "X"
    s = s .. (vim.g.have_nerd_font and "" or "X")
    s = s .. "%T"
    s = s .. " %#TabLineFill# "
  end

  s = s .. "%="
  s = s .. "%#TabLineSel#"
  s = s .. " " .. pomodoroGetFormattedTime() .. " "

  return s
end

Tabline.setup = function()
  vim.go.tabline = "%!v:lua.Tabline.build()"
end

return Tabline
