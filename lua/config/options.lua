vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Indentation
vim.opt.expandtab = true -- Convert tabs to spaces
vim.opt.tabstop = 4 -- Number of spaces a <Tab> counts for
vim.opt.softtabstop = 4 -- Number of spaces inserted when pressing Tab
vim.opt.shiftwidth = 4 -- Number of spaces used for auto-indent
vim.opt.smartindent = true -- Automatically indent new lines inside blocks

-- Line wrapping
vim.opt.wrap = true -- Enable soft line wrapping
vim.opt.linebreak = true -- Wrap at whole words instead of splitting words mid-letter

-- Clipboard
vim.opt.clipboard = "unnamedplus" -- Sync Neovim and system clipboard

-- Line Number
vim.opt.number = true -- Show absolute line number on current line
-- vim.opt.relativenumber = true -- Show relative line numbers for fast jumping

-- Solid block in Normal/Visual mode, blinking block in Insert mode
vim.opt.guicursor = "n-v-c-sm:block,i-ci-ve:block-blinkwait300-blinkon200-blinkoff150"

-- Show live diagnostic errors while typing in Insert mode
vim.diagnostic.config({
	update_in_insert = true,
	virtual_text = true, -- Show inline error messages at the end of the line
})
