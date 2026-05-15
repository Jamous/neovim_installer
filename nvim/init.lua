---- Global options
vim.opt.mouse = ""        -- Disable mouse
vim.opt.expandtab = true  -- Spaces instead of tabs
vim.opt.shiftwidth = 4    -- Default indent size of 4
vim.opt.tabstop = 4       -- Display width of tab

-- Setup lazy.nvim
require("config.lazy")

---- Language spceffic commands
local indent_group = vim.api.nvim_create_augroup("IndentSettings", { clear = true })  --Set indent corectly

-- Go
vim.api.nvim_create_autocmd("FileType", {
  group = indent_group,
  pattern = "go",
  callback = function()
    vim.opt_local.expandtab = false
    vim.opt_local.shiftwidth = 4
    vim.opt_local.tabstop = 4
  end,
})

-- Shell scripts
vim.api.nvim_create_autocmd("FileType", {
  group = indent_group,
  pattern = "sh",
  callback = function()
    vim.opt_local.shiftwidth = 2
    vim.opt_local.tabstop = 2
  end,
})

-- Lua
vim.api.nvim_create_autocmd("FileType", {
  group = indent_group,
  pattern = "lua",
  callback = function()
    vim.opt_local.shiftwidth = 2
    vim.opt_local.tabstop = 2
  end,
})
