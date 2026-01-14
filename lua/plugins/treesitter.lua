local cfg = require("config").get_config
return {
    "nvim-treesitter/nvim-treesitter",
    event = { "BufReadPost", "BufNewFile" },
    opts = cfg("treesitter"),
}
