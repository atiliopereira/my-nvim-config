-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Enable Nerd Font icons
vim.g.have_nerd_font = true

-- Indentation settings
vim.opt.smartindent = true
vim.opt.autoindent = true
vim.opt.cindent = false -- Disable C-style indenting which can be aggressive

vim.g.lazyvim_python_lsp = "pyright"
vim.opt.winbar = "%=%m %f"
vim.g.lazyvim_eslint_auto_format = false -- Disable auto-format to reduce conflicts
