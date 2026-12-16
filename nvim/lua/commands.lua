local strip_suffix = function(str, suffixes)
    for _, suffix in ipairs(suffixes) do
        if str:sub(-#suffix) == suffix then
            return str:sub(1, -#suffix - 1)
        end
    end
    error("input string " .. str .. " did not end with any of " .. vim.inspect(suffixes))
end

local set_suffix = function(str, suffixes, suffix)
    local stripped = strip_suffix(str, suffixes)
    return stripped .. suffix
end

-- it's important that more specific (_impl.h) comes before more general (.h)
local cpp_suffixes = { "_impl.h", ".cpp", ".h", }

local cpp_toggle = function(suffix)
    vim.cmd.edit(set_suffix(vim.api.nvim_buf_get_name(0), cpp_suffixes, suffix))
end

vim.keymap.set("n", "<Leader>oh", function() cpp_toggle(".h") end)
vim.keymap.set("n", "<Leader>oc", function() cpp_toggle(".cpp") end)
vim.keymap.set("n", "<Leader>oi", function() cpp_toggle("_impl.h") end)

-- cppreference docs via cppman (installed by the Brewfile, see README)
vim.api.nvim_create_user_command("Cppman", function(opts)
    local word = opts.args ~= "" and opts.args or vim.fn.expand("<cword>")
    vim.cmd.vsplit()
    vim.cmd.terminal("cppman " .. vim.fn.shellescape(word))
    vim.cmd.startinsert()
end, { nargs = "?", desc = "Open the cppreference page for a word in a split" })

vim.api.nvim_create_autocmd("FileType", {
    pattern = "cpp",
    callback = function()
        vim.keymap.set("n", "<Leader>k", "<cmd>Cppman<CR>",
            { buffer = true, desc = "cppreference for word under cursor" })
    end,
})
