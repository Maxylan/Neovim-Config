-- @Maxylan Custom Neovim Configuration

-- Leaders (need to be defined before plugins load)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Define/Preload "lazy" plugin manager.
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- @Global
-- "neomax" Configuration Module, the "functions" module contains 
-- custom helper/utility functions enabling certain functionality.
_G.Nm = require("functions")

-- "Globally" defined configuration values, for convenience.
Nm.Global = require("globals")

-- Require "UI" configuration.
Nm.UI = Nm.Merge(require("ui"), { icons = require("icons") })
Nm.Editor = require("editor")
local theme = require("themes." .. Nm.UI.Theme.name)

-- Setup/Initialize "Lazy" Plugin Loader/Manager
-- @source https://github.com/folke/lazy.nvim
require("lazy").setup({
		require("plugins"),
        theme
	}, {
        checker = {
            enabled = true, -- automatically check for plugin updates
            concurrency = 1 ---@type number? set to 1 to check for updates very slowly
        }
    }
)

-- Post-install

-- Adding "custom" tree-sitter parsers:
-- @see https://github.com/nvim-treesitter/nvim-treesitter/?tab=readme-ov-file#adding-parsers

-- Actually set the colorscheme
vim.cmd("colorscheme " .. Nm.UI.Theme.colorscheme)

-- Load rest of my (@Maxylan) Custom Neovim Configuration
Nm.Mappings = require("mappings")
