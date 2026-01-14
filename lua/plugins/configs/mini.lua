return function()
  local get_opts = require("config").get_opts

  local modules = {
    "surround",
    "pairs",
    "indentscope",
  }

  for _, name in ipairs(modules) do
    local opts = get_opts("mini." .. name)
    require("mini." .. name).setup(opts)
  end
end

