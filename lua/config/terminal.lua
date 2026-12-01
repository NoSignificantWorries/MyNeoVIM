local M = {}

function M.horizontal()
  vim.cmd("botright 15split")
  vim.cmd("terminal")
end

vim.api.nvim_create_autocmd("TermOpen", {
  group = vim.api.nvim_create_augroup("MyTerminal", {
    clear = true,
  }),
  callback = function(ev)
    vim.bo[ev.buf].scrollback = 10000

    vim.opt_local.number = true
    vim.opt_local.relativenumber = true
    vim.opt_local.signcolumn = "no"
    vim.opt_local.wrap = false
    vim.opt_local.list = false
  end,
})

vim.keymap.set("n", "<leader>th", M.horizontal, {
  desc = "Terminal horizontal",
})

return M

