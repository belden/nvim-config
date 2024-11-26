-- set options I like
vim.opt.number = true
vim.opt.tabstop = 4
vim.opt.softtabstop = 2

-- initialize plugins
vim.cmd [[
  call plug#begin()
  Plug 'github/copilot.vim'
  Plug 'neovim/nvim-lspconfig'
  call plug#end()
]]

-- set up the lsp server
local lspconfig = require'lspconfig'

-- set up the gopls server
lspconfig.gopls.setup{}

-- Automatically start gopls for all .go files
-- default keybindings:
--
--     C-]  => Jump to definition
--     C-o  => Jump back
--     C-i  => Jump forward
--     K    => Hover
vim.api.nvim_create_autocmd("FileType", {
	pattern = "go",
	callback = function()
		vim.lsp.start_client({
			cmd = { "gopls" },
			root_dir = lspconfig.util.root_pattern("go.mod"),
		})
	end,
})
