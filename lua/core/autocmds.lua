-- Create an autocommand group to prevent duplicates
local group = vim.api.nvim_create_augroup("MyAutoCmds", { clear = true })

-- Highlight yanked text briefly
vim.api.nvim_create_autocmd("TextYankPost", {
    group = group,
    pattern = "*",
    callback = function()
        vim.highlight.on_yank({ higroup = "IncSearch", timeout = 200 })
    end,
})


-- Dynamic line numbers
vim.api.nvim_create_autocmd({ "InsertEnter", "ModeChanged" }, {
    group = group,
    callback = function()
        -- When entering insert mode or when mode changes to insert
        if vim.fn.mode() == "i" then
            vim.opt.relativenumber = false
        end
    end
})

vim.api.nvim_create_autocmd({ "InsertLeave", "ModeChanged" }, {
    group = group,
    callback = function()
        -- When leaving insert mode or when mode changes from insert
        if vim.fn.mode():match("^[nvV\22]") then  -- n=normal, v=visual, V=line visual, ^V=block visual
            vim.opt.relativenumber = true
        end
    end
})
