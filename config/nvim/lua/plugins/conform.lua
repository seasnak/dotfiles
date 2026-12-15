return {
    "stevearc/conform.nvim",
    opts = {
        formatters_by_ft = {
            lua = { "stylua" },
            c = { "clang-format" },
            cpp = { "clang-format" },
            rust = { "rustfmt", lsp_format = "fallback" },
            cs = { "csharpier" },
        },
        formatters = {
            ["clang-format"] = {
                prepend_args = function(_, ctx)
                    local clang_format_found = vim.fs.find({ ".clang-format", "_clang-format" }, {
                        path = ctx.filename,
                        upward = true,
                    })[1]
                    if clang_format_found then
                        return {}
                    else
                        return { "--style={BasedOnStyle: LLVM, ColumnLimit: 0}" }
                    end
                end,
            },
        },
    },
}
