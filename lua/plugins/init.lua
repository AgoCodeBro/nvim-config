local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

-- Check if Lazy is installed, if not, bootstrap it
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone",
    "--filter=blob:none",      
    "--branch=stable",          
    "https://github.com/folke/lazy.nvim.git",
    lazypath                     
  })
end

-- Add lazy to nvim runtime
vim.opt.rtp:prepend(lazypath)

-- Setup with empty plugin list
require("lazy").setup({})
