return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    cmd = { "TSUpdateSync", "TSUpdate", "TSInstall" },
    dependencies = {
      { "nvim-treesitter/nvim-treesitter-textobjects", branch = "main" },
    },
    config = function()
      local ensure_installed = {
        "bash", "c", "css", "diff", "go", "groovy", "hcl", "html",
        "ini", "javascript", "jsdoc", "json", "json5", "lua",
        "luadoc", "luap", "make", "markdown", "markdown_inline", "nix",
        "python", "query", "regex", "rust", "toml", "tsx", "typescript",
        "vim", "vimdoc", "yaml",
      }

      -- jsonc parser was dropped from nvim-treesitter main; the json
      -- grammar handles comments, so use it for jsonc buffers
      vim.treesitter.language.register("json", "jsonc")

      -- Auto-install missing parsers
      vim.api.nvim_create_autocmd("VimEnter", {
        callback = function()
          local installed = require("nvim-treesitter").get_installed()
          for _, parser in ipairs(ensure_installed) do
            if not vim.tbl_contains(installed, parser) then
              vim.cmd("TSInstall! " .. parser)
            end
          end
        end,
        once = true,
      })

      -- Enable treesitter highlighting (Neovim 0.10+ built-in)
      vim.api.nvim_create_autocmd("FileType", {
        callback = function(args)
          pcall(vim.treesitter.start, args.buf)
        end,
      })

      -- Treesitter indentation (except yaml)
      vim.api.nvim_create_autocmd("FileType", {
        callback = function()
          if vim.bo.filetype ~= "yaml" then
            vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })

      -- Textobjects setup
      require("nvim-treesitter-textobjects").setup({
        move = { set_jumps = true },
      })

      -- Textobjects move keymaps
      local move = require("nvim-treesitter-textobjects.move")
      vim.keymap.set({ "n", "x", "o" }, "]f", function() move.goto_next_start("@function.outer") end, { desc = "Next function start" })
      vim.keymap.set({ "n", "x", "o" }, "]F", function() move.goto_next_end("@function.outer") end, { desc = "Next function end" })
      vim.keymap.set({ "n", "x", "o" }, "[f", function() move.goto_previous_start("@function.outer") end, { desc = "Prev function start" })
      vim.keymap.set({ "n", "x", "o" }, "[F", function() move.goto_previous_end("@function.outer") end, { desc = "Prev function end" })
      vim.keymap.set({ "n", "x", "o" }, "]c", function() move.goto_next_start("@class.outer") end, { desc = "Next class start" })
      vim.keymap.set({ "n", "x", "o" }, "]C", function() move.goto_next_end("@class.outer") end, { desc = "Next class end" })
      vim.keymap.set({ "n", "x", "o" }, "[c", function() move.goto_previous_start("@class.outer") end, { desc = "Prev class start" })
      vim.keymap.set({ "n", "x", "o" }, "[C", function() move.goto_previous_end("@class.outer") end, { desc = "Prev class end" })

      -- Incremental selection
      local select = require("nvim-treesitter-textobjects.select")
      vim.keymap.set("n", "<C-space>", function() select.select_textobject("@function.outer") end, { desc = "Init selection" })
      vim.keymap.set("x", "<C-space>", function() select.select_textobject("@function.outer") end, { desc = "Increment selection" })
      vim.keymap.set("x", "<bs>", "<esc>", { desc = "Decrement selection" })
    end,
  },
}
