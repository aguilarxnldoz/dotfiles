-- Set mapleader before loading lazy
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Choose "native" or "cmp" for LSP completion; restart Neovim after changing.
vim.g.completion_engine = "cmp"

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath .. "/lua/lazy/init.lua") then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable",
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

-- Install plugins
require("lazy").setup("plugin")

-- Load config
require("config")

-- Personal shi
