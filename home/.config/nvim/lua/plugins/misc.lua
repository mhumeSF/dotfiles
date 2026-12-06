return {
  'tpope/vim-fugitive',
  'darfink/vim-plist',
  'LnL7/vim-nix',
  'hashivim/vim-terraform',
  'godlygeek/tabular',

  -- {
  --   'mrcjkb/rustaceanvim',
  --   version = '^6', -- Recommended
  --   lazy = false, -- This plugin is already lazy
  -- },

  -- better vim.ui (input via snacks.input, select via snacks.picker)
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
      input = { enabled = true },
      picker = { enabled = true },
    },
  },

  -- Active indent guide and indent text objects. When you're browsing
  -- code, this highlights the current level of indentation, and animates
  -- the highlighting.
  {
    "echasnovski/mini.indentscope",
    config = function()
      require("mini.indentscope").setup({
        draw = {
          delay = 100
        },
        -- symbol = '',
        symbol = '+',
      })
    end
  },

  -- indent-blankline
  {
    'lukas-reineke/indent-blankline.nvim',
    config = function ()
      -- Enable `lukas-reineke/indent-blankline.nvim`
      -- See `:help ibl`

      require('ibl').setup {
        indent = {
          char = '·',
          tab_char = '│',
        },
        -- scope highlighting is handled by mini.indentscope
        scope = { enabled = false },
      }
    end
  },

  -- github copilot
  {
    'github/copilot.vim',
    config = function()
      vim.g.copilot_filetypes = {
        ["*"] = true,  -- Enable for all filetypes including empty filetype
      }
      vim.cmd([[
      imap <silent><script><expr> <C-L> copilot#Accept("")
      let g:copilot_no_tab_map = v:true
      ]])
    end,
  }
}
