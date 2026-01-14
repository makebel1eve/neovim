return function()
    require("nvim-treesitter").setup({
        install_dir = vim.fn.stdpath("data") .. "/site",
    })

    -- Explicitly install your preferred parsers
    require("nvim-treesitter").install({
        "c",
        "lua",
        "vim",
        "vimdoc",
        "query",
        "python",
        "cpp",
    })
end
