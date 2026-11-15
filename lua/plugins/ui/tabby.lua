return {
  'nanozuki/tabby.nvim',
  dependencies = {
    "nvim-mini/mini.icons"
  },
  config = function()
    require("tabby").setup({
      tabline = require("tabby.presets").tab_only,
    })
  end,
}

