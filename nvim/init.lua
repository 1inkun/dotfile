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
require('telescope').setup({
    pickers = {
        find_files = {
            theme = "cursor",
        }
    },
})
require('oil').setup()
-- appearance
require('onedark').setup({
	style = "warmer"
}) 
require('onedark').load()
require('lualine').setup({
    options = {
        theme = 'onedark',
    }
})
require('mini.cursorword').setup()
require('neoscroll').setup()
require('smear_cursor').setup({
    stiffness = 0.8,                      -- 0.6      [0, 1]ini
    trailing_stiffness = 0.6,             -- 0.45     [0, 1]
    stiffness_insert_mode = 0.7,          -- 0.5      [0, 1]
    trailing_stiffness_insert_mode = 0.7, -- 0.5      [0, 1]
    damping = 0.95,                       -- 0.85     [0, 1]
    damping_insert_mode = 0.95,           -- 0.9      [0, 1]
    distance_stop_animating = 0.5,
})
require('gitsigns').setup()
-- keymaps
require('config.keymaps')
-- options
require('config.options')
-- lsp
require('config.lsp')
require('go').setup()
-- utils
require('mini.pairs').setup()
