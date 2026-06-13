require("which-key").setup()

require("which-key").add({
    { "<leader>f", group = "find" },
    { "<leader>g", group = "lsp symbols" },
    { "<leader>a", group = "lsp actions" },
    { "<leader>e", group = "diagnostics" },
    { "<leader>o", group = "cpp toggle" },
})
