return {
	"stevearc/conform.nvim",
	event = { "BufReadPre", "BufNewFile" },
	config = function()
		local conform = require("conform")

		conform.setup({
			formatters_by_ft = {
				lua = { "stylua" },
				python = { "ruff" },
				json = { "prettier" },
				jsonc = { "prettier" },
				-- rust = { "rustfmt" },
				go = { "goimports" },
				-- kdl = { "kdlfmt" },
				-- nix = { "nixfmt" },
				javascript = { "prettierd" },
				typescript = { "prettierd" },
				javascriptreact = { "prettierd" },
				typescriptreact = { "prettierd" },
			},
			formatters = {
				ruff_format = {
					prepend_args = {
						-- "--fix",
					},
				},
			},
			format_on_save = {
				lsp_fallback = true,
				async = false,
				timeout_ms = 1000,
			},
		})
	end,
}

