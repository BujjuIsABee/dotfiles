-- Appearance
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.cursorlineopt = "number"
vim.opt.laststatus = 3
vim.opt.fillchars = { eob = " ", fold = " ", foldopen = "◂", foldclose = "▸", foldinner = " ", foldsep = " " }
vim.opt.listchars = { tab = "»»", space = "⋅", trail = "•", eol = "⮐" }

-- Whitespace
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4

-- Folds
vim.o.foldenable = true
vim.o.foldmethod = "expr"
vim.o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.o.foldtext = ""
vim.o.foldlevelstart = 99
vim.o.foldcolumn = "1"

-- Keymap
vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.keymap.set("n", "<leader>sn", "<cmd>set relativenumber!<cr>", { desc = "Toggle relative line numbers" })
vim.keymap.set("n", "<leader>sw", "<cmd>set list!<cr>", { desc = "Toggle visible whitespace" })
