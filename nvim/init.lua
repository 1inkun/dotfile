-- 前缀键和插件
vim.g.mapleader = " "
require('config.vimpack')

-- treesitter
require('nvim-treesitter').setup {
  -- Directory to install parsers and queries to (prepended to `runtimepath` to have priority)
  install_dir = vim.fn.stdpath('data') .. '/site'
}
require('nvim-treesitter').install { 'go', 'javascript', 'zig', 'typescript', 'html', 'css' }
-- file
require('telescope').setup()
require('oil').setup()
-- themes
require('onedark').setup({
	style = "warmer"
}) 
require('onedark').load()
-- keymaps
require('config.keymaps')
-- options
require('config.options')
-- lsp
require('config.lsp')
