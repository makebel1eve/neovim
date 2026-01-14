local ls = require("luasnip")
-- some shorthands...
local s = ls.snippet
local sn = ls.snippet_node
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node
local c = ls.choice_node
local d = ls.dynamic_node
local r = ls.restore_node
local l = require("luasnip.extras").lambda
local rep = require("luasnip.extras").rep
local p = require("luasnip.extras").partial
local m = require("luasnip.extras").match
local n = require("luasnip.extras").nonempty
local dl = require("luasnip.extras").dynamic_lambda
local fmt = require("luasnip.extras.fmt").fmt
local fmta = require("luasnip.extras.fmt").fmta
local types = require("luasnip.util.types")
local conds = require("luasnip.extras.conditions")
local conds_expand = require("luasnip.extras.conditions.expand")

ls.add_snippets("cpp", {
    s(
        "main",
        fmt(
            [[
#include <bits/stdc++.h>
using namespace std;

void solve() {{
    {}
}}
int main() {{
    {}
    return 0;
}}

auto fast_io = []() {{
    std::ios::sync_with_stdio(false);
    std::cin.tie(nullptr);
    return 0;
}}();
]],
            {
                i(2, "//code"),
                c(1, {
                    sn(
                        nil,
                        fmt(
                            [[
int _;
cin >> _;
while (_--) {{
    solve()
}}
]],
                            {}
                        )
                    ),
                    t("solve()"),
                }),
            }
        )
    ),

    s(
        "read_list",
        fmt(
            [[
			int {};
			cin >> {};
			vector<int> {}({});
			for (int i = 0; i < {}; i++) {{
				cin >> {}[i];
			}}
			]],
            { i(1, "n"), rep(1), i(2, "l"), rep(1), rep(1), rep(2) }
        )
    ),

    s(
        "read_graph",
        fmt(
            [[
			int {}, {};
			cin >> {} >> {};
			vector<vector<int>> adj({});
			for (int i = 0; i < {}; i++) {{
				int u, v;
				cin >> u >> v;
				u -= 1;
				v -= 1;
				adj[u].push_back(v);
				{}
			}}
			]],
            { i(1, "n"), i(2, "m"), rep(1), rep(2), rep(1), rep(2), c(3, { t("adj[v].push_back(u);"), t("") }) }
        )
    ),

    s(
        "preset_tc",
        fmt(
            [[
            #include <bits/stdc++.h>
            using namespace std;

            void solve() {{
                {}
            }}

            int main() {{
                {}   
            }}

            auto fast_io = []() {{
                std::ios::sync_with_stdio(false);
                std::cin.tie(nullptr);
                return 0;
            }}();
            ]],
            {
                i(1, "//code"),
                c(2, {
                    t({
                        "int _;",
                        "cin >> _;",

                        "while(_--) {",
                        " solve();",
                        "}",
                    }),
                    t("solve();"),
                }),
            }
        )
    ),
})
