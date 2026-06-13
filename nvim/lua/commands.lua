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
