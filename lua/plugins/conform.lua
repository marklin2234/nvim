-- clang-format only auto-discovers a .clang-format by walking up from the file,
-- so ~/.clang-format applies to files under $HOME and nowhere else. Point at it
-- explicitly to make it global, but only when the file has no project style of
-- its own -- a project .clang-format still wins.
local function clang_format_style(_, ctx)
    local project_style = vim.fs.find(".clang-format", {
        path = vim.fs.dirname(ctx.filename),
        upward = true,
    })[1]
    if project_style then
        return {}
    end
    return { "--style=file:" .. vim.fn.expand("~/.clang-format") }
end

return {
    {
        "stevearc/conform.nvim",
        opts = {
            formatters_by_ft = {
                c = { "clang_format" },
                cpp = { "clang_format" },
                h = { "clang_format" },
                hpp = { "clang_format" },
                python = { "black" }
            },

            formatters = {
                clang_format = {
                    prepend_args = clang_format_style,
                },
            },
        },
    },
}
