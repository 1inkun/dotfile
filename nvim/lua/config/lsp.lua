vim.lsp.enable('gopls', 'clangd', 'tsgo')

vim.keymap.set('n', 'gl', vim.diagnostic.open_float)

vim.o.autocomplete = true

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(ev)
    local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))
    if client:supports_method('textDocument/completion') then
      vim.lsp.completion.enable(true, client.id, ev.buf, {autotrigger = true})
    end
  end,
})

vim.api.nvim_create_autocmd("BufEnter", {
    group = vim.api.nvim_create_augroup("autocompletion-sanitizer", { clear = true }),
    callback = function(ev)
        if vim.bo[ev.buf].buftype ~= "" then vim.bo[ev.buf].autocomplete = false end
    end,
})

vim.opt.complete:append('o')

vim.opt.completeopt = { 'menuone', 'noselect' }

-- 外观
vim.o.pumheight = 6 
vim.o.pumblend = 10
vim.o.pummaxwidth = 32
vim.o.pumborder = "double"

