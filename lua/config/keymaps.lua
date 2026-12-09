local map = vim.keymap.set

map("n", "<leader>nc", "<cmd>NoiceDismiss<CR>", { desc = "Dismiss Noice" })
map("n", "<Tab>", "<cmd>BufferLineCycleNext<CR>", { desc = "Next Buffer" })
map("n", "<S-Tab>", "<cmd>BufferLineCyclePrev<CR>", { desc = "Prev Buffer" })

-- leave a sidekick terminal without losing its session
map("t", "<C-w>h", function()
  require("sidekick.cli").focus({ focus = false })
end, { desc = "Leave Sidekick CLI" })
