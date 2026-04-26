-- Based on https://github.com/vossenwout/pookie-dotfiles/blob/main/neovim/.config/nvim/init.lua
-- Based on https://tduyng.com/blog/neovim-basic-setup/
 
-- Set leader = "space"
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Line numbers
vim.opt.relativenumber = true
vim.opt.number = true

-- Case-insensitive searching unless we use capital letters
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Auto-wrap at 80 characters and visualise where the position 80 is located 
vim.opt.textwidth = 80
vim.opt.colorcolumn = "80"

-- Current cursor position line highlight
vim.opt.cursorline = true

-- Show sign colomn
vim.opt.signcolumn = "yes"

-- filesnable 24-bit colours
vim.opt.termguicolors = true -- Enable 24-bit colors

-- Don't show mode in command line
vim.opt.showmode = false 

-- File encoding
vim.opt.fileencoding = "utf-8"

-- Font used
vim.o.guifont = "JetBrainsMono_Nerd_Font:h12"

-- Sync vim and system clipboards
vim.schedule(function() vim.o.clipboard = 'unnamedplus' end)

-- Raise dialog if you close unsaved buffer (prevent mistakes)
vim.o.confirm = true

-- Snappy escape
vim.o.ttimeoutlen = 1

-- Show diagnostics
vim.keymap.set('n', '<leader>d', vim.diagnostic.open_float, { desc = 'Show diagnostics' })

-- Easily move between windows
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

-- Highlight yanks
vim.api.nvim_create_autocmd('TextYankPost', {
	group = vim.api.nvim_create_augroup('highlight-yank', { clear = true }),
	callback = function() vim.highlight.on_yank() end,
})

-- Plugins
-- Pack guide: https://echasnovski.com/blog/2026-03-13-a-guide-to-vim-pack#update
vim.pack.add({
	"https://github.com/ibhagwan/fzf-lua.git",
	"https://github.com/stevearc/oil.nvim.git",
	"https://github.com/nvim-treesitter/nvim-treesitter.git",
	"https://github.com/nvim-mini/mini.icons.git",
	"https://github.com/MeanderingProgrammer/render-markdown.nvim.git",
	--"https://github.com/rebelot/kanagawa.nvim.git",
	"https://github.com/rose-pine/neovim.git",
	"https://github.com/neovim/nvim-lspconfig.git",
	{ src = 'https://github.com/saghen/blink.cmp.git', version = vim.version.range('1.x') },
	"https://github.com/karb94/neoscroll.nvim.git",
	"https://github.com/nvim-mini/mini.statusline.git",
})


-- Fzf-Lua Setup
require("fzf-lua").setup({
	keymap = {
		builtin = {
			["<C-d>"] = "preview-page-down", -- Better scrolling within the displays
			["<C-u>"] = "preview-page-up",
		},
	},
})

vim.keymap.set('n', "<leader><leader>", "<cmd>FzfLua files<cr>", { desc = "Find files" })
vim.keymap.set('n', "<leader>/", "<cmd>FzfLua live_grep<cr>", { desc = "Find live grep" })

-- Oil.nvim
require("oil").setup({
	view_options = {
		show_hidden = true,
	},
})
vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })

-- Treesitter
vim.cmd("syntax off") -- Make it obvious if treesitter is missing
vim.api.nvim_create_autocmd("FileType", {
	callback = function() pcall(vim.treesitter.start) end,
})
require("nvim-treesitter").install { "toml", "latex", "bibtex", "yaml", "html" }

-- Mini icons
require("mini.icons").setup({})

-- Markdown files renderer
require("render-markdown").setup({})

-- Kanagawa colour scheme
--require("kanagawa").setup({
--	colors = {
--		theme = {
--			all = {
--				ui = {
--					bg_gutter = "none"
--				}
--			}
--		}
--	}
--})
--vim.cmd("colorscheme kanagawa-wave") -- need to call after setup

-- Rosé Pine colour scheme
vim.cmd("colorscheme rose-pine")

-- LSP config
--vim.lsp.inlay_hint.enable(true)
vim.lsp.config("rust_analyzer", {
  flags = {
    async = true,
  },
  settings = {
    rust_analyzer = {
      inlayHints = {
        typeHints = { enable = true },
        parameterHints = { enable = true },
      },
    },
  },
})
-- Diagnostics configuration
vim.diagnostic.config({
  virtual_text = true,
  signs = true,
  underline = true,
  update_in_insert = false,
})
-- LSP Keybindings
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local bufnr = args.buf
    -- Enable inlay hints for the current buffer
    vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
    
    local opts = { buffer = bufnr, remap = false }
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
    vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
    vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts)
    vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, opts)
  end,
})
vim.lsp.enable("rust_analyzer")

-- Blink.cmp
require("blink.cmp").setup({})

-- Neoscroll plugin
require("neoscroll").setup({
	hide_cursor = false,
	stop_eof = true,
	easing = 'quadratic',
	duration_multiplier = 0.30,
})

--Mini Statusline plugin
require("mini.statusline").setup()
