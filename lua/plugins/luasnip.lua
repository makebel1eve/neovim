local cfg = require("config").get_config
return {
    "L3MON4D3/LuaSnip",
    version = "2.*",
    event="InsertEnter",
    config = cfg("luasnip"),
    build = "make install_jsregexp",
}
