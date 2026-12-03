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
-- appearance
require('ayu').setup({
	mirage = true,
    terminal = false,
    overrides = {
        Comment = { italic = false },
        Normal = { bg = "None" },
        NormalFloat = { bg = "none" },
        Folded = { bg = "None" },
        FoldColumn = { bg = "None" },
        -- CursorLine = { bg = "None" },
        -- CursorColumn = { bg = "None" },
        VertSplit = { bg = "None" },
    },
})
require('ayu').colorscheme()
-- require('nordic').load()
vim.api.nvim_set_hl(0, 'StatusLine', { bg = 'NONE', ctermbg = 'NONE' })
vim.api.nvim_set_hl(0, 'StatusLineNC', { bg = 'NONE', ctermbg = 'NONE' })
require("slimline").setup({
    style = 'fg',
    hl = {
        primary = 'StatusLine',
        secondary = 'StatusLineNC',
        base = 'StatusLine',
        base_inactive = 'StatusLineNC',
    },
    configs = {
        progress = {
            follow = false,
        },
    },
    -- spaces = {
    --     components = '',
    --     left = '',
    --     right = ''
    -- },
})
require('mini.cursorword').setup()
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
local format_sync_grp = vim.api.nvim_create_augroup("GoFormat", {})
vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*.go",
  callback = function()
   require('go.format').goimports()
  end,
  group = format_sync_grp,
})
-- utils
require('mini.pairs').setup()
