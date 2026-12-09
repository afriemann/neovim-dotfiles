return {
  {
    "saghen/blink.cmp",
    dependencies = {
      "disrupted/blink-cmp-conventional-commits",
      "Kaiser-Yang/blink-cmp-git",
      { "fang2hou/blink-copilot", opts = { max_completions = 3, max_attempts = 2 } },
    },
    opts = {
      signature = { enabled = true, window = { show_documentation = true } },
      sources = {
        default = { "copilot", "lsp", "path", "buffer", "conventional_commits" },
        providers = {
          lsp = { async = false, fallbacks = {} },
          snippets = { enabled = false },
          copilot = { name = "copilot", module = "blink-copilot", score_offset = 100, async = true },
          conventional_commits = {
            name = "Conventional Commits",
            module = "blink-cmp-conventional-commits",
            enabled = function()
              return vim.bo.filetype == "gitcommit"
            end,
          },
          git = {
            name = "Git",
            module = "blink-cmp-git",
            enabled = function()
              return vim.tbl_contains({ "octo", "gitcommit", "markdown" }, vim.bo.filetype)
            end,
          },
        },
      },
      completion = {
        ghost_text = { enabled = true },
        documentation = { auto_show = true, auto_show_delay_ms = 500 },
      },
      keymap = {
        ["<Tab>"] = {
          "snippet_forward",
          function()
            return require("sidekick").nes_jump_or_apply()
          end,
          function()
            return vim.lsp.inline_completion.get()
          end,
          "fallback",
        },
      },
    },
  },
}
