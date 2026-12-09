return {
  {
    "akinsho/bufferline.nvim",
    opts = { options = { separator_style = "thin" } },
  },
  {
    "rachartier/tiny-inline-diagnostic.nvim",
    event = "LspAttach",
    priority = 1000,
    opts = {
      preset = "minimal",
      options = {
        show_diags_only_under_cursor = true,
        show_related = { enabled = false },
        break_line = { enabled = true, after = 80 },
      },
    },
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
