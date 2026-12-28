return {
	"nanozuki/tabby.nvim",
	dependencies = {
		"nvim-mini/mini.icons",
	},
	config = function()
		-- vim.api.nvim_set_hl(0, "TabLine", { bg = "NONE" })
		-- vim.api.nvim_set_hl(0, "TabLineSel", { bg = "NONE" })
		-- vim.api.nvim_set_hl(0, "TabLineFill", { bg = "NONE" })
		require("tabby").setup({
			tabline = require("tabby.presets").tab_only,
			opt = {
				show_at_least = 2,
			},
		})
	end,
}
