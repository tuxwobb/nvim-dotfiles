-- numbering
vim.opt.number = true
vim.opt.relativenumber = false

-- spacing
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true
vim.opt.smartindent = true

-- finding
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true
vim.opt.incsearch = true

-- look
vim.opt.termguicolors = true
vim.opt.cursorline = true
vim.opt.signcolumn = "yes"
vim.opt.wrap = false
vim.opt.scrolloff = 8

-- behavior
vim.opt.mouse = "a"
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.clipboard = ""

-- files
vim.opt.swapfile = false
vim.opt.undofile = true

-- fast editor
vim.opt.updatetime = 250
vim.opt.timeoutlen = 300

-- colorscheme
vim.opt.termguicolors = true
vim.opt.background = "dark"
vim.cmd.colorscheme("catppuccin")

-- bufferline
require("bufferline").setup({})
