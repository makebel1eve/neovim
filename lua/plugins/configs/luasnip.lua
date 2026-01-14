return function()
	require("luasnip.loaders.from_lua").lazy_load({ paths = { vim.fn.stdpath("config") .. "/lua/snippets" } })
	local ls = require("luasnip")
	vim.keymap.set({ "i", "s" }, "<C-e>", function()
		if ls.choice_active() then
			ls.change_choice(1)
		end
	end, { silent = true })
end
