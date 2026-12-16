-- Keyboard shortcuts
vim.g.mapleader = ' '
vim.g.maplocalleader = '\\'

local map = vim.keymap.set

map('n', '<leader><Space>', [[:noh<CR>]])
map('n', '<leader>s', [[:%s/\s\+$//e<CR>:nohl<CR>]])
map('n', '<leader>n', [[:set invrelativenumber<CR>]])
map('n', '<leader>N', [[:set invnumber<CR>:set invrelativenumber<CR>]])
map('n', '<leader>t', [[:'<,'>!column -s, -t<CR>]])

map('n', '<C-J>', '<C-W><C-J>')
map('n', '<C-K>', '<C-W><C-K>')
map('n', '<C-L>', '<C-W><C-L>')
map('n', '<C-H>', '<C-W><C-H>')

-- Terminal: move between splits without leaving terminal mode first
for _, key in ipairs({ 'h', 'j', 'k', 'l' }) do
    map('t', '<C-' .. key .. '>', '<Cmd>wincmd ' .. key .. '<CR>')
end

-- Shorter way into normal mode, for scrolling and yanking output
map('t', '<Esc><Esc>', [[<C-\><C-n>]])

-- Start typing straight away when entering a terminal
vim.api.nvim_create_autocmd({ 'TermOpen', 'BufEnter' }, {
    pattern = 'term://*',
    command = 'startinsert',
})
