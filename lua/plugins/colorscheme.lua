return {
	{
		"catppuccin/nvim",
		lazy = false,
		name = "catppuccin",
		priority = 1000,
		opts = {
			flavour = "macchiato",
			transparent_background = false,
			float = {
				transparent = true,
				solid = true,
				border = "single",
			},
			show_end_of_buffer = false,
			term_colors = true,
			dim_inactive = {
				enabled = false,
				shade = "dark",
				percentage = 0.15,
			},
			no_italic = true,
			styles = {
				functions = { "bold" },
			},
			color_overrides = {
				mocha = {
					-- base = "#16161e",
					-- mantle = "#13131a",
				},
			},
			lsp_styles = {
				underlines = {
					errors = { "undercurl" },
					hints = { "undercurl" },
					warnings = { "undercurl" },
					information = { "undercurl" },
				},
			},
			integrations = {
				cmp = false,
				gitsigns = false,
				lsp_trouble = false,
				mason = false,
				lualine = false,
				navic = { enabled = false, custom_bg = "lualine" },
				telescope = false,
				snacks = false,
				which_key = false,
				neotree = false,
				noice = false,
				flash = false,
				treesitter_context = false,
				aerial = false,
				alpha = false,
				dashboard = false,
				fzf = false,
				grug_far = false,
				headlines = false,
				illuminate = false,
				indent_blankline = { enabled = false },
				leap = false,
				mini = false,
				neotest = false,
				notify = false,
			},
		},
		config = function(_, opts)
			require("catppuccin").setup(opts)
			vim.cmd.colorscheme("catppuccin-mocha")
			vim.api.nvim_set_hl(0, "SnacksDashboardKey", { fg = "#89dceb", bold = true })
			vim.api.nvim_set_hl(0, "SnacksDashboardDesc", { fg = "#45475a", italic = true })
			vim.api.nvim_set_hl(0, "SnacksDashboardIcon", { fg = "#6c7086" })
			vim.api.nvim_set_hl(0, "SnacksDashboardSpecial", { fg = "#b4befe", bold = true })
			vim.api.nvim_set_hl(0, "SnacksDashboardFooter", { fg = "#585b70", bold = false })
		end,
	},
}

-- return {
--   {
--     'sainnhe/gruvbox-material',
--     lazy = false,
--     priority = 1000,
--     config = function()
--       vim.g.gruvbox_material_enable_italic = false
--
--       vim.g.gruvbox_material_background = 'medium'
--
--       vim.g.gruvbox_material_transparent_background = 2
--
--       vim.cmd.colorscheme('gruvbox-material')
--     end,
--   },
-- }
--
