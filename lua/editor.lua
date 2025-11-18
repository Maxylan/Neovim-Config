-- @Maxylan "neomax" 
-- Editor Configuration

-- Linenumber and relative.
vim.opt.nu = true
vim.opt.relativenumber = true
vim.opt.showbreak = "↪"

-- Indentation
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.shiftround = true
vim.opt.expandtab = true
-- vim.opt.copyindent = true
vim.opt.smartindent = true
vim.opt.smarttab = true
vim.opt.wrap = true

-- Formatting
vim.opt.formatoptions:append({ "mM" })

-- Backups/Undos
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = os.getenv("HOME") .. "/.nvim/undodir"
vim.opt.undofile = true

-- Search
vim.opt.hlsearch = false
vim.opt.incsearch = true

-- Colors
vim.opt.termguicolors = true

-- UI
vim.opt.showmode = true

-- Scroll
vim.opt.scrolloff = 8
vim.opt.colorcolumn = "128"
vim.opt.signcolumn = "yes"
