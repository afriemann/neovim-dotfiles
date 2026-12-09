vim.g.loaded_python_provider = 0
vim.g.python3_host_prog = "/usr/bin/python3"

vim.opt.title = true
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
