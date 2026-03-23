-- @Maxylan "neomax"
-- Editor Configuration

-- Clipboard
vim.opt.clipboard = ""

-- Linenumber and relative.
vim.opt.nu = true
vim.opt.relativenumber = true
vim.opt.showbreak = "↪"
vim.opt.linebreak = false
vim.opt.list = false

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
vim.g.autoformat = false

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
vim.opt.showmode = false
vim.g.snacks_animate = false

-- Scroll
vim.opt.scrolloff = 8
vim.opt.colorcolumn = "128"
vim.opt.signcolumn = "yes"

-- LazyVim
vim.g.lazyvim_picker = "auto"

-- Copilot
vim.o.completeopt = "menu,popup"
