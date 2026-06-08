vim.g.mapleader = " "
vim.g.maplocalleader = " "

local opt = vim.opt

opt.autoread = true
opt.backspace = { "indent", "eol", "start" }
opt.backup = false
opt.breakindent = true
opt.clipboard = "unnamedplus"
opt.colorcolumn = "80"
opt.completeopt = { "menu", "menuone", "noselect" }
opt.cursorline = true
opt.expandtab = true
opt.hidden = true
opt.hlsearch = true
opt.ignorecase = true
opt.incsearch = true
opt.infercase = true
opt.laststatus = 3
opt.list = true
opt.listchars = { tab = "> ", trail = "~", extends = ">", precedes = "<", nbsp = "+" }
opt.matchpairs:append("<:>")
opt.matchtime = 3
opt.mouse = "a"
opt.number = false
opt.relativenumber = true
opt.scrolloff = 4
opt.shiftround = true
opt.shiftwidth = 4
opt.showmatch = true
opt.signcolumn = "yes"
opt.smartcase = true
opt.smartindent = true
opt.smarttab = true
opt.splitbelow = true
opt.splitright = true
opt.swapfile = false
opt.switchbuf = "useopen"
opt.tabstop = 4
opt.termguicolors = true
opt.timeoutlen = 500
opt.ttimeout = true
opt.ttimeoutlen = 50
opt.undofile = true
opt.undodir = vim.fn.stdpath("state") .. "/undo"
opt.updatetime = 250
opt.virtualedit = "all"
opt.visualbell = true
opt.wildmode = { "longest:full", "list" }
opt.wrap = true
opt.writebackup = false

vim.cmd.colorscheme("habamax")
