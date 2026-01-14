require("options")
require("lazy-nvim")

-- vim.api.nvim_create_autocmd("BufEnter",{
--     callback=function()
--         vim.lsp.start({
--             name = "clangd",
--             cmd = {"clangd"},
--             root_dir = vim.fn.getcwd(),
--         })
--
--     end,
-- })
vim.g.python3_host_prog = "/usr/bin/python3"
vim.diagnostic.config({
    virtual_text = true,
    --virtual_lines=true,
    update_in_insert = false,
    underline = true,
    severity_sort = true,
    float = {
        focusable = true,
        style = "minimal",
        border = "rounded",
        source = true,
        header = "",
        prefix = "",
    },
    signs = {
        text = {
            [vim.diagnostic.severity.HINT] = " ",
            [vim.diagnostic.severity.INFO] = " ",
            [vim.diagnostic.severity.WARN] = " ",
            [vim.diagnostic.severity.ERROR] = " ",
        },
    },
})
vim.api.nvim_create_autocmd("FileType", {
    callback = function()
        -- Check if a parser exists for the current filetype to avoid errors
        local lang = vim.treesitter.language.get_lang(vim.bo.filetype)
        if lang then
            pcall(vim.treesitter.start)
        end
    end,
})

vim.opt.clipboard = "" -- Disable temporarily to test

local M = {}

function M.getconfig(name)
    local ok, cfg = pcall(require, "plugins.configs." .. name)
    return ok and cfg or {}
end

return M
