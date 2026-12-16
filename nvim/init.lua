require "options"
require "mappings"
require "commands"

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    local lazyrepo = "https://github.com/folke/lazy.nvim.git"
    local out = vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "--branch=stable", -- latest stable release
        lazyrepo,
        lazypath,
    })
    if vim.v.shell_error > 0 then
        vim.api.nvim_echo({
            { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
            { out, "WarningMsg" },
            { "\nPress any key to exit..." },
        }, true, {})
        vim.fn.getchar()
        os.exit(1)
    end
    -- Use the locked version, or lazy.nvim rewrites its own lockfile entry
    local lockfile = vim.fn.stdpath("config") .. "/lazy-lock.json"
    local lock = vim.json.decode(table.concat(vim.fn.readfile(lockfile), "\n"))
    vim.fn.system({ "git", "-C", lazypath, "checkout", lock["lazy.nvim"].commit })
end
vim.opt.rtp:prepend(lazypath)

-- Setup lazy.nvim
require("lazy").setup {
    spec = {
        -- Search
        { "nvim-telescope/telescope.nvim", dependencies = {
            'nvim-lua/plenary.nvim',
            'davvid/telescope-git-grep.nvim',
            { "nvim-telescope/telescope-live-grep-args.nvim", version = "^1.0.0" },
        }
        },

        -- NVIM LSP + Goodies
        "neovim/nvim-lspconfig",

        -- Parsers, which folding relies on
        { "nvim-treesitter/nvim-treesitter", branch = "main", lazy = false, build = ":TSUpdate" },

        -- Learn
        "folke/which-key.nvim",

        -- Colours
        "vague-theme/vague.nvim",

        -- Git
        "tpope/vim-fugitive",
        "tpope/vim-rhubarb",
    },
    hererocks = { enabled = false, },
    rocks = { enabled = false, },
}

require "plugins"

vim.cmd.colorscheme('vague')
