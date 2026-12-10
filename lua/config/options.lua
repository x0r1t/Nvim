local set = vim.opt
local o = vim.o
local g = vim.g

set.number = true
set.relativenumber = true
o.cursorline = true
o.undofile = true
o.shell = "/home/vis/.nix-profile/bin/zsh"
o.clipboard = "unnamedplus"
o.ignorecase = true
o.smartcase = true

-- tabline
set.tabstop = 2
set.shiftwidth = 2
set.expandtab = true
set.colorcolumn = ""

-- terminal colors
set.termguicolors = true
set.signcolumn = "yes"

--nerd font
g.have_nerd_font = true
