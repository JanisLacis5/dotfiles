local function in_linux_kernel(bufnr)
    local root = vim.fs.root(bufnr, "MAINTAINERS")

    return root
        and vim.fn.filereadable(root .. "/Kbuild") == 1
        and vim.fn.filereadable(root .. "/scripts/checkpatch.pl") == 1
end

require("conform").setup({
    formatters_by_ft = {
        c = { "clang_format" },
        cpp = { "clang_format" },
    },

    format_on_save = function(bufnr)
        if in_linux_kernel(bufnr) then
            return
        end

        return { timeout_ms = 1000, lsp_format = "never" }
    end,

    formatters = {
        clang_format = {
            command = "clang-format-20",
            cwd = require("conform.util").root_file({
                ".clang-format",
                "_clang-format",
            }),
            require_cwd = true,
        },
    },
})

vim.api.nvim_create_autocmd("BufWritePost", {
    pattern = "*.cpp",
    callback = function(event)
        if not in_linux_kernel(event.buf) then
            vim.system({"make", "-C", "build", "format"})
        end
    end,
})
