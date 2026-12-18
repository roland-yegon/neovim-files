-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Absolute line numbers (no relative numbering)
vim.opt.number = true
vim.opt.relativenumber = false

-- Soft wrap: long lines wrap visually, nothing is changed in the file
vim.opt.wrap = true
vim.opt.linebreak = true    -- wrap at word boundaries, not mid-word
vim.opt.breakindent = true  -- wrapped lines keep the indent of the line they belong to
vim.opt.showbreak = "↪ "    -- marker on wrapped continuation lines

-- Needed for transparency
vim.opt.termguicolors = true
