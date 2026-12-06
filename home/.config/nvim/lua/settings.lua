-- Basic Settings
vim.wo.number = true -- show line number
vim.wo.relativenumber = true -- set relative number
vim.wo.cursorline = false -- Enable highlighting of the current line
vim.o.showmode = false -- We don't need to see things like -- INSERT -- anymore
vim.o.cmdheight = 1
vim.o.mouse = "a" -- Enable your mouse, line number not selectable by mouse
vim.o.splitbelow = true -- Horizontal splits will be automatily below
vim.o.updatetime = 300 -- faster code completion
vim.o.listchars = "tab:→ ,eol:↵,trail:~,extends:↷,precedes:↶" -- configure listchars and showbreak
vim.o.hlsearch = true -- Set highlight on search
vim.o.breakindent = true -- Enable break indent
vim.o.ignorecase = true -- Case insensitive searching UNLESS /C or capital in search
vim.o.smartcase = true
vim.g.editorconfig = true -- This is true by default, but I want to be explicit

vim.wo.signcolumn = 'yes'

-- Tabs and Intends
vim.o.tabstop = 2 -- Number of spaces a tab counts for
vim.o.shiftwidth = 2 -- Number of spaces used for indentation
vim.o.expandtab = true -- Converts tabs to spaces
vim.o.showtabline = 0 -- Never show the tabline
vim.o.smartindent = true -- Makes indenting smart

-- Custom undo and backup folder
vim.opt.backup= false
vim.opt.undofile = true
vim.opt.undodir = vim.fn.stdpath("data") .. '/tmp/undo/'

-- Disable unused providers
vim.g.loaded_python_provider = 0
vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_node_provider = 0

-- [[ Basic Keymaps ]]
-- Set <space> as the leader key
-- See `:help mapleader`
-- NOTE: Must happen before plugins are required (otherwise wrong leader will be used)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Keymaps for better default experience
-- See `:help vim.keymap.set()`
vim.keymap.set({ 'n', 'v' }, '<Space>', '<Nop>', { silent = true })

-- Remap for dealing with word wrap
vim.keymap.set('n', 'k', "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
vim.keymap.set('n', 'j', "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })

-- [[ Highlight on yank ]]
-- See `:help vim.highlight.on_yank()`
local highlight_group = vim.api.nvim_create_augroup('YankHighlight', { clear = true })
vim.api.nvim_create_autocmd('TextYankPost', {
  callback = function()
    vim.hl.on_yank()
  end,
  group = highlight_group,
  pattern = '*',
})

-- FileType detection
-- (Jenkinsfile -> groovy and *.ini -> dosini are already built-in)
-- yaml is only treated as Ansible in Ansible-shaped locations, so
-- docker-compose, CI configs etc. keep the plain yaml filetype (and yamlls).
vim.filetype.add({
  extension = {
    Jenkinsfile = "groovy",
  },
  filename = {
    inventory = "dosini",
  },
  pattern = {
    [".*/playbooks?/.*%.ya?ml"] = "yaml.ansible",
    [".*/roles/.*%.ya?ml"] = "yaml.ansible",
    [".*/group_vars/.*"] = "yaml.ansible",
    [".*/host_vars/.*"] = "yaml.ansible",
    [".*/.*playbook.*%.ya?ml"] = "yaml.ansible",
    [".*/site%.ya?ml"] = "yaml.ansible",
  },
})
