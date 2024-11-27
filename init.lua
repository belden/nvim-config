--- set options I like
vim.opt.number = true
vim.opt.tabstop = 4
vim.opt.softtabstop = 2

-- Plugin Manager (vim-plug setup)
vim.cmd [[
  call plug#begin()

  " Sensible settings
  Plug 'tpope/vim-sensible'

  " Syntax Highlighting
  Plug 'nvim-treesitter/nvim-treesitter'

  " Color theme
  Plug 'morhetz/gruvbox'

  " Copilot
  Plug 'github/copilot.vim'

  " LSP Configuration
  Plug 'neovim/nvim-lspconfig'

  " Git integration
  Plug 'NeogitOrg/neogit' "this is a full-featured git client for nvim; run `:Neogit` to open
  Plug 'sindrets/diffview.nvim' "optional diff integration for neogit
  Plug 'lewis6991/gitsigns.nvim' "optional git signs in the sign column

  " Autocompletion
  Plug 'hrsh7th/nvim-cmp'
  Plug 'hrsh7th/cmp-nvim-lsp'
  Plug 'L3MON4D3/LuaSnip'

  " Debugging
  Plug 'mfussenegger/nvim-dap'
  Plug 'leoluz/nvim-dap-go'

  " File Explorer
  Plug 'nvim-tree/nvim-tree.lua'

  " Testing
  Plug 'vim-test/vim-test'

  " Statusline
  Plug 'nvim-lualine/lualine.nvim'

  " Fuzzy Finder
  Plug 'nvim-telescope/telescope.nvim'

  " Dependencies
  Plug 'nvim-lua/plenary.nvim' "Required for Telescope and Neogit

  call plug#end()
]]

-- Color Theme
vim.cmd [[
  colorscheme gruvbox
]]

-- Treesitter Configuration
require'nvim-treesitter.configs'.setup {
  ensure_installed = { " go" }, -- ensure Go is installed
  highlight = {
		enable = true, -- enable treesitter highlighting
		additional_vim_regex_highlighting = false, -- disable vim regex highlighting
  },
}

-- LSP Configuration
local lspconfig = require'lspconfig'
lspconfig.gopls.setup{
  on_attach = function(client, bufnr)
    local opts = { noremap = true, silent = true }
    vim.api.nvim_buf_set_keymap(bufnr, 'n', 'gd', '<Cmd>lua vim.lsp.buf.definition()<CR>', opts)
    vim.api.nvim_buf_set_keymap(bufnr, 'n', 'gr', '<Cmd>lua vim.lsp.buf.references()<CR>', opts)
    vim.api.nvim_buf_set_keymap(bufnr, 'n', 'K', '<Cmd>lua vim.lsp.buf.hover()<CR>', opts)
    vim.api.nvim_buf_set_keymap(bufnr, 'n', '<leader>rn', '<Cmd>lua vim.lsp.buf.rename()<CR>', opts)
  end
}

-- Autocompletion
local cmp = require'cmp'

cmp.setup({
  mapping = {
    ['<C-Space>'] = cmp.mapping.complete(),
    ['<CR>'] = cmp.mapping.confirm({ select = true }),
  },
  sources = {
    { name = 'nvim_lsp' },
  },
})

-- Git Integration
require('gitsigns').setup({})
require('neogit').setup({})
vim.cmd [[
  nnoremap <leader>gs :Neogit<CR>
]]

-- Debugging with nvim-dap and nvim-dap-go
require('dap-go').setup()
vim.keymap.set('n', '<F5>', require('dap').continue)
vim.keymap.set('n', '<F10>', require('dap').step_over)
vim.keymap.set('n', '<F11>', require('dap').step_into)
vim.keymap.set('n', '<F12>', require('dap').step_out)

-- Testing with vim-test
vim.cmd [[
  let test#strategy = 'neovim'
  let test#go#runner = 'gotest'
  nnoremap <leader>tn :TestNearest<CR>
  nnoremap <leader>tf :TestFile<CR>
  nnoremap <leader>tA :TestSuite<CR>
  nnoremap <leader>tl :TestLast<CR>
]]

-- Autoformat on save for Go files
vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*.go",
  callback = function()
    vim.lsp.buf.format()
  end
})

-- Telescope Configuration
require('telescope').setup{}
vim.api.nvim_set_keymap('n', '<leader>f', ':Telescope find_files<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<leader>g', ':Telescope live_grep<CR>', { noremap = true, silent = true })

-- Lualine Statusline
require('lualine').setup{
  options = { theme = 'gruvbox' }
}
