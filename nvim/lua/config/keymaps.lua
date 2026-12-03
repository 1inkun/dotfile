-- telescope
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })

-- lsp
vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { desc = '跳转到定义'} )
vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, { desc = '跳转到声明'} )
vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, { desc = '跳转到实现'} )
vim.keymap.set('n', 'gt', vim.lsp.buf.type_definition, { desc = '跳转到类型定义'})
vim.keymap.set('n', 'gr', vim.lsp.buf.references, { desc = '查找所有引用'} )

