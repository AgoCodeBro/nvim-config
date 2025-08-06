-- Disable vi compatibility 
vim.opt.compatible = false

-- Disable snippets
vim.g.loaded_snippet = 1

vim.opt.number = true
vim.opt.relativenumber = true -- Auto command disables relative nubmers in insert mode

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true

vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = false

vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"

vim.opt.scrolloff = 8


vim.opt.timeoutlen = 300 
vim.opt.ttimeoutlen = 10 

vim.g.have_nerd_font = true

vim.o.confirm = true

vim.schedule(function()
  vim.o.clipboard = 'unnamedplus'
end)
