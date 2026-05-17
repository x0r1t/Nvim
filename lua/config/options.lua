local set = vim.opt
local o = vim.o

set.number = true
set.relativenumber = true
o.cursorline = true
o.undofile = true
o.shell = "/home/vis/.nix-profile/bin/zsh"
o.clipboard = "unnamedplus"

-- tabline
set.tabstop = 2
set.shiftwidth = 2
set.expandtab = true
set.colorcolumn = ""

-- terminal colors
set.termguicolors = true
set.signcolumn = "yes"
