return {
  {
    "akinsho/bufferline.nvim",
    opts = { options = { separator_style = "thin" } },
  },
  {
    "rachartier/tiny-inline-diagnostic.nvim",
    event = "LspAttach",
    priority = 1000,
    opts = {},
    init = function()
      vim.diagnostic.config({ virtual_text = false })
    end,
  },
  {
    "sphamba/smear-cursor.nvim",
    event = "VeryLazy",
    opts = {},
  },
}
