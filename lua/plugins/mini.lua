local cfg=require("config").get_config
return { "nvim-mini/mini.nvim",  event = { "BufReadPre", "BufNewFile" }, version = false , config=cfg("mini")}
