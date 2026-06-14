local opt = vim.opt

opt.modelines = 0
opt.mouse = 'a'

-- Text Width
opt.textwidth = 80
opt.colorcolumn = '80,120'

-- Tabs
local tabwidth = 2
opt.softtabstop = tabwidth
opt.shiftwidth = tabwidth
opt.tabstop = tabwidth
opt.expandtab = true

-- Python defaults
local pythontabwidth = 4
vim.api.nvim_create_autocmd({ 'BufNewFile', 'BufRead' }, {
    pattern = '*.py',
    callback = function()
        vim.opt_local.softtabstop = pythontabwidth
        vim.opt_local.shiftwidth = pythontabwidth
        vim.opt_local.tabstop = pythontabwidth
        vim.opt_local.textwidth = 120
        vim.opt_local.fileformat = 'unix'
    end,
})

-- Indents
opt.smartindent = true

-- Line Numbers
opt.number = true
opt.relativenumber = true
opt.signcolumn = 'yes'

-- Searching
opt.ignorecase = true
opt.gdefault = true
opt.smartcase = true
opt.showmatch = true

-- Menus
opt.cmdheight = 2
opt.shortmess:append 'c'
opt.wildmode = 'list:longest,full'

-- Undos
opt.undofile = true
opt.undodir = vim.fn.stdpath("data") .. "/undo"

-- Theme
opt.background = 'dark'

-- Behaviours
opt.wrap = false
opt.scrolloff = 3
opt.sidescrolloff = 5
opt.formatoptions:append 'j'
opt.updatetime = 300
opt.confirm = true
opt.swapfile = false
opt.splitright = true
opt.splitbelow = true
opt.linebreak = true

-- Clipboard - use OSC52 so yanks reach the local terminal even through nested
-- SSH and tmux sessions
vim.g.clipboard = {
    name = 'OSC 52',
    copy = {
        ['+'] = require('vim.ui.clipboard.osc52').copy('+'),
        ['*'] = require('vim.ui.clipboard.osc52').copy('*'),
    },
    paste = {
        ['+'] = require('vim.ui.clipboard.osc52').paste('+'),
        ['*'] = require('vim.ui.clipboard.osc52').paste('*'),
    },
}

-- Folding options
opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldlevel = 99

