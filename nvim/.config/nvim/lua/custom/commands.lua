local cmd = vim.api.nvim_create_user_command

local function trim_whitespace()
  local win_save = vim.fn.winsaveview()
  vim.cmd([[keeppatterns %s/\s\+$//ec]])
  vim.fn.winrestview(win_save)
end
cmd("TrimWhitespace", trim_whitespace, { nargs = 0 })

cmd("CD", ":lcd %:h", { nargs = 0 })

cmd("RO", ":setlocal readonly nomodifiable", { nargs = 0 })

local update_leadmultispace = function()
  local lead = "┊"
  for _ = 1, vim.bo.shiftwidth - 1 do
    lead = lead .. " "
  end
  vim.opt_local.listchars:append({ leadmultispace = lead })
end

vim.api.nvim_create_autocmd("OptionSet", {
  group = vim.api.nvim_create_augroup("UpdateLeadmultispace", { clear = true }),
  pattern = { "shiftwidth", "filetype" },
  callback = update_leadmultispace,
})

vim.api.nvim_create_autocmd({ "BufWinEnter" }, {
  group = vim.api.nvim_create_augroup("UpdateLeadmultispace", { clear = true }),
  callback = update_leadmultispace,
})
