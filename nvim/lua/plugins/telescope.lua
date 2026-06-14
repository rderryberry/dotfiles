local telescope = require("telescope")
local builtin = require("telescope.builtin")

telescope.setup()
telescope.load_extension("git_grep")
telescope.load_extension("live_grep_args")

local map = vim.keymap.set
map('n', '<leader>ff', builtin.find_files)
map('n', '<leader>fg', builtin.live_grep)
map('n', '<leader>fb', builtin.buffers)
map('n', '<leader>fh', builtin.help_tags)
map('n', '<leader>fr', builtin.resume)
map('n', '<leader>fG', telescope.extensions.git_grep.git_grep)
