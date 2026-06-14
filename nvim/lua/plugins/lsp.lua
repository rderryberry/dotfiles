local map = function(type, key, value)
    vim.api.nvim_buf_set_keymap(0, type, key, value, { noremap = true, silent = true });
end

local custom_attach = function()
    map('n', 'gD', '<cmd>lua vim.lsp.buf.declaration()<CR>')
    map('n', 'gd', '<cmd>lua vim.lsp.buf.definition()<CR>')
    map('n', 'K', '<cmd>lua vim.lsp.buf.hover()<CR>')
    map('n', 'gi', '<cmd>lua vim.lsp.buf.implementation()<CR>')
    map('n', 'gr', '<cmd>lua vim.lsp.buf.references()<CR>')
    map('n', 'gs', '<cmd>lua vim.lsp.buf.signature_help()<CR>')
    map('n', 'gt', '<cmd>lua vim.lsp.buf.type_definition()<CR>')
    map('n', '<leader>gw', '<cmd>lua vim.lsp.buf.document_symbol()<CR>')
    map('n', '<leader>gW', '<cmd>lua vim.lsp.buf.workspace_symbol()<CR>')
    map('n', '<leader>af', '<cmd>lua vim.lsp.buf.code_action()<CR>')
    map('n', '<leader>ar', '<cmd>lua vim.lsp.buf.rename()<CR>')
    map('n', '<leader>=', '<cmd>lua vim.lsp.buf.format()<CR>')
    map('n', '<leader>ai', '<cmd>lua vim.lsp.buf.incoming_calls()<CR>')
    map('n', '<leader>ao', '<cmd>lua vim.lsp.buf.outgoing_calls()<CR>')
    map('n', '<leader>ee', '<cmd>lua vim.diagnostic.open_float()<CR>')
    map('n', '<leader>eq', '<cmd>lua vim.diagnostic.setloclist()<CR>')
end

-- Diagnostic navigation (global, not buffer-local)
vim.keymap.set('n', '[d', function() vim.diagnostic.jump({count = -1}) end)
vim.keymap.set('n', ']d', function() vim.diagnostic.jump({count = 1}) end)

vim.lsp.config('clangd', {
  cmd = { 'clangd' },
  on_attach = custom_attach,
})
vim.lsp.enable('clangd')

vim.lsp.config('ruff', {
  on_attach = custom_attach,
})
vim.lsp.enable('ruff')

vim.lsp.config('ty', {
  cmd = { 'ty', 'server' },
  on_attach = custom_attach,
})
vim.lsp.enable('ty')
