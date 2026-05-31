vim.g.neovide_opacity = 0.75
vim.g.neovide_normal_opacity = 1.0

local padding = 10
vim.g.neovide_padding_top = padding
vim.g.neovide_padding_bottom = padding
vim.g.neovide_padding_right = padding
vim.g.neovide_padding_left = padding

vim.g.neovide_window_blurred = true
local blur_radius = 2.4
vim.g.neovide_floating_blur_amount_x = blur_radius
vim.g.neovide_floating_blur_amount_y = blur_radius
vim.g.neovide_floating_shadow = true

vim.g.neovide_cursor_vfx_mode = "pixiedust"

vim.keymap.set({ "n", "i", "c", "v", "o", "t", "l" }, "<D-q>", "<NOP>")
vim.keymap.set("n", "<D-v>", '"+P')
vim.keymap.set("v", "<D-v>", '"+P')
vim.keymap.set("c", "<D-v>", "<C-R>+")
vim.keymap.set("i", "<D-v>", '<ESC>"+pa')

vim.g.neovide_scale_factor = 1.0
local change_scale_factor = function(delta)
  vim.g.neovide_scale_factor = vim.g.neovide_scale_factor * delta
end
vim.keymap.set("n", "<D-=>", function() change_scale_factor(1.25) end, { desc = "Zoom in" })
vim.keymap.set("n", "<D-->", function() change_scale_factor(1 / 1.25) end, { desc = "Zoom out" })
vim.keymap.set("n", "<D-0>", function() vim.g.neovide_scale_factor = 1.0 end, { desc = "Reset zoom" })
