local cfg=require("config").get_opts
return  {
    "folke/lazydev.nvim",
    ft = "lua", -- only load on lua files
    opts = cfg("lazydev"),
}

