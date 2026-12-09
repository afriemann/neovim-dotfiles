vim.g.loaded_python_provider = 0
vim.g.python3_host_prog = "/usr/bin/python3"

vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0

vim.opt.title = true
vim.opt.winborder = "rounded"
vim.opt.scrolloff = 8
vim.opt.confirm = true
vim.opt.splitkeep = "screen"
vim.opt.jumpoptions = "view"
vim.opt.colorcolumn = "120"
vim.opt.list = true

vim.lsp.log.set_level("off")

local space = "·"
vim.opt.listchars:append({
  tab = "·→",
  trail = space,
  nbsp = space,
  extends = "▶",
  precedes = "◀",
})
