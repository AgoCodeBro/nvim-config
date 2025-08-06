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
require("lazy").setup({
    -- ColorScheme
    {
        "fynnfluegge/monet.nvim",
        name = "monet",  -- Important: sets the module name
        priority = 1000, -- Load early
        config = function()
            require("monet").setup({
                transparent_background = true,
                semantic_tokens = true,
                dark_mode = true,
            })
            vim.cmd.colorscheme("monet")
        end
    },

    -- Tree Sitter set up
    {
        "nvim-treesitter/nvim-treesitter",
        branch = 'master',
        lazy = false,
        build = ":TSUpdate",
        config = function()
            require('nvim-treesitter.configs').setup({
                ensured_installed = {
                    "lua", "python", "javascript", "typescript", "html", "css", "bash", "json",
                    "markdown", "yaml", "go", "rust", "c", "cpp", "java", "vim", "vimdoc"
                },
                auto_install = true,
                highlight = {
                    enable = true,
                },
                indent = {
                    eneble = true,
                },
            })
        end
    },
    

})
