local cfg = require("config").get_config
return {
    "mason-org/mason-lspconfig.nvim",
    event = "VeryLazy",
    opts = {},
    dependencies = {
        { "mason-org/mason.nvim", event = "VeryLazy", opts = {} },
        {
            "neovim/nvim-lspconfig",
            event = { "BufReadPre", "BufNewFile" },
            config = cfg("lspconfig"),
        },
    },
}
