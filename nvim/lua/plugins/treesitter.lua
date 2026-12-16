-- Neovim only bundles parsers for a few languages. Building more needs the
-- tree-sitter CLI. Parsers that are already installed are skipped.
if vim.fn.executable("tree-sitter") == 1 then
    require("nvim-treesitter").install { "cpp", "python" }
end
