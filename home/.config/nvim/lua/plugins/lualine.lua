return {
  -- Set lualine as statusline
  -- See `:help lualine.txt`
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
  config = function()
    local lualine = require("lualine")
    lualine.setup({
      options = {
        icons_enabled = true,
        theme = 'horizon',
        component_separators = '|',
        section_separators = '',
      },
    })
  end
}
