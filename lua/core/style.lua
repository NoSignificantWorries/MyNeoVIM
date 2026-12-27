-- Specofic Cursorline Number
local use_spec_number_color = true
local spec_number_color = "#b8bb26"
local spec_number_bg = "#313244"

if use_spec_number_color then
	vim.opt.cursorline = true

	vim.api.nvim_set_hl(0, "CursorLineNr", {
		fg = spec_number_color,
		bg = spec_number_bg,
		bold = true,
	})
end

-- Borderline styles
-- ┌ ─ ┐ └ ─ ┘
-- ┏ ━ ┓ ┗ ━ ┛

local border_styles = {
	slim = {
		horiz = "─",
		horizup = "┴",
		horizdown = "┬",
		vert = "│",
		vertleft = "┤",
		vertright = "├",
		verthoriz = "┼",
	},
	bold = {
		horiz = "━",
		horizup = "┻",
		horizdown = "┳",
		vert = "┃",
		vertleft = "┫",
		vertright = "┣",
		verthoriz = "╋",
	},
	double = {
		horiz = "═",
		horizup = "╩",
		horizdown = "╦",
		vert = "║",
		vertleft = "╣",
		vertright = "╠",
		verthoriz = "╬",
	},
}

vim.opt.fillchars = border_styles.slim

local use_spec_border_color = true
local spec_border_color = "#313244"
if use_spec_border_color then
	vim.api.nvim_set_hl(0, "WinSeparator", {
		fg = spec_border_color,
		bg = "NONE",
	})
end

local signs = { Error = " ", Warn = " ", Hint = "󰛩 ", Info = " " }
for type, icon in pairs(signs) do
	local hl = "DiagnosticSign" .. type
	vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = hl })
end

vim.diagnostic.config({
	virtual_text = {
		source = "always",
		prefix = "●",
	},
	signs = true,
	underline = true,
	update_in_insert = false,
})

vim.o.winborder = "none"

vim.opt.fillchars = { eob = " " }

vim.ui.select = require("dropbar.utils.menu").select

vim.diagnostic.config({
	virtual_text = false,
	virtual_lines = { current_line = true },
})
