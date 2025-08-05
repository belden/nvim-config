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
  Plug 'AlexvZyl/nordic.nvim', { 'branch': 'main' }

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
  Plug 'rcarriga/nvim-dap-ui'

  " File Explorer
  Plug 'nvim-tree/nvim-tree.lua'

  " Testing
  Plug 'vim-test/vim-test'
  Plug 'nvim-neotest/nvim-nio'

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
  colorscheme nordic
]]

-- Override visual selection highlight to use blue background
vim.cmd [[
  highlight Visual guibg=#4C7BB0 ctermbg=4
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
-- Configure lspconfig for Go
lspconfig.gopls.setup{
  on_attach = function(client, bufnr)
    local opts = { noremap = true, silent = true }
    vim.api.nvim_buf_set_keymap(bufnr, 'n', 'gd', '<Cmd>lua vim.lsp.buf.definition()<CR>', opts)
    vim.api.nvim_buf_set_keymap(bufnr, 'n', 'gr', '<Cmd>lua vim.lsp.buf.references()<CR>', opts)
    vim.api.nvim_buf_set_keymap(bufnr, 'n', 'K', '<Cmd>lua vim.lsp.buf.hover()<CR>', opts)
    vim.api.nvim_buf_set_keymap(bufnr, 'n', '<leader>rn', '<Cmd>lua vim.lsp.buf.rename()<CR>', opts)
  end
}
-- Configure lspconfig to use clangd for C/C++
lspconfig.clangd.setup{
  on_attach = function(client, bufnr)
    local opts = { noremap = true, silent = true }
    vim.api.nvim_buf_set_keymap(bufnr, 'n', 'gd', '<Cmd>lua vim.lsp.buf.definition()<CR>', opts)
    vim.api.nvim_buf_set_keymap(bufnr, 'n', 'gr', '<Cmd>lua vim.lsp.buf.references()<CR>', opts)
    vim.api.nvim_buf_set_keymap(bufnr, 'n', 'K', '<Cmd>lua vim.lsp.buf.hover()<CR>', opts)
    vim.api.nvim_buf_set_keymap(bufnr, 'n', '<leader>rn', '<Cmd>lua vim.lsp.buf.rename()<CR>', opts)
  end,
  capabilities = require('cmp_nvim_lsp').default_capabilities(),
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
--    rather than having a bunch of `:lua require('foo').function()` bindings, we
--    stuff these all into a global object whose name is not likely to be used by
--    some other library. My name is pretty unique, so let's just use that.
belden = {
  dap = require('dap'),
  dapgo = require('dap-go'),
  dapui = require('dapui'),
}
for _, v in pairs(belden) do
  if v.setup then
    v.setup()
  end
end

vim.cmd [[
  " F5 continues, F10 steps over, F11 steps into, F12 steps out
  nnoremap <silent> <F5> :lua belden["dap"].continue()<CR>
  nnoremap <silent> <F10> :lua belden["dap"].step_over()<CR>
  nnoremap <silent> <F11> :lua belden["dap"].step_into()<CR>
  nnoremap <silent> <F12> :lua belden["dap"].step_out()<CR>

  " F9 starts a debugging session. A session is useless without a breakpoint, so we set one on the current line.
  " We open the DAP UI first, and then use :DapNew to start the session. The user has to interact with :DapNew
  " before the session can start.
  nnoremap <silent> <F9> :lua belden["dap"].set_breakpoint()<CR>:lua belden["dapui"].open()<CR>:DapNew<CR>

  " Not sure whether this is an Ubuntu thing, but <Shift-F5> is spelled <F21>
  " The intent here is to do the opposite of <F9>. Unfortunately I can't figure out how to clear the breakpoint
  " iff it was set by F9, so we just leave it in place.
  nnoremap <silent> <F21> :DapDisconnect<CR>:lua belden["dapui"].close()<CR>

  " Toggle a breakpoint with `\ b b`
  nnoremap <silent> <leader>bb :lua belden["dap"].toggle_breakpoint()<CR>

  " Clear all breakpoints with `\ b D`
  nnoremap <silent> <leader>bD :lua belden["dap"].clear_breakpoints()<CR>

  " Show the DAP UI with `\ d u`
  nnoremap <silent> <leader>du :lua belden["dapui"].toggle()<CR>

  " Disconnect from the current session with `\ d q`
  nnoremap <silent> <leader>dq :DapDisconnect<CR>:lua belden["dapui"].close()<CR>
]]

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
vim.api.nvim_set_keymap('n', '<leader>ff', ':Telescope find_files<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<leader>gg', ':Telescope live_grep<CR>', { noremap = true, silent = true })

-- Lualine Statusline
require('lualine').setup{
  options = { theme = 'nordic' }
}
