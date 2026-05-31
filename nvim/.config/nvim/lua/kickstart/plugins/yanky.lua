vim.pack.add { "https://github.com/gbprod/yanky.nvim" }

require("yanky").setup({
  ring = { history = 100 },
  picker = { select = { "default", "telescope" } },
})

vim.keymap.set({ "n", "x" }, "<leader>py", "<cmd>YankyRingHistory<CR>", { desc = "[P] Open [Y]anky ring history" })
vim.keymap.set({ "n", "x" }, "y", "<Plug>(YankyYank)")
vim.keymap.set("n", "<C-p>", "<Plug>(YankyPreviousPut)", { desc = "Cycle to previous yank entry" })
vim.keymap.set("n", "<C-n>", "<Plug>(YankyNextPut)", { desc = "Cycle to next yank entry" })
