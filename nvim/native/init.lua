vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.pack.add({
	"https://github.com/neovim/nvim-lspconfig",
	"https://github.com/nvim-treesitter/nvim-treesitter",
})
require("config.lsp")
-- require("lazy_setup")
-- require("polish")

-- vim.pack.update()
--

vim.pack.add({
	"https://github.com/folke/which-key.nvim",
})

require("which-key").setup({})

vim.pack.add({
	"https://github.com/ccntrq/autoreload.nvim",
})

require("autoreload").setup({
	autoread = true,
	events = { "BufEnter", "FocusGained" },
	timer = {
		enabled = true,
		interval_ms = 3000,
		start_delay_ms = 0,
	},
	conflict = {
		-- How to handle a disk change that collides with unsaved buffer edits:
		--   "prompt" - blocking modal dialog you must answer to proceed
		--   "notify" - non-blocking warning notification (default)
		--   "none"   - keep the buffer silently, do nothing
		strategy = "notify",
		-- Actions offered (and their order) in the "prompt" dialog.
		actions = { "reload", "keep", "diff" },
		-- Action used when the dialog is dismissed with <Esc>.
		default = "keep",
	},
	notify = {
		on_conflict = true,
		on_reload = true,
	},
})

vim.pack.add({
	"https://github.com/jeangiraldoo/codedocs.nvim",
})

require("codedocs").setup({
	default_styles = {
		python = "Google",
	},
	styles = {
		python = {
			Google = {
				func = {
					general = {
						item_gap = false,
						section_gap = true,
					},
					params = {
						include_type = false,
						type_wrapper = { "", ":" },
					},
					return_type = {
						type_wrapper = { "", "" },
					},
				},
			},
		},
	},
})

vim.keymap.set("n", "<leader>k", "<cmd>Codedocs<CR>", { desc = "Insert annotation" })

vim.pack.add({ { src = "https://github.com/catppuccin/nvim", name = "catppuccin" } })
vim.cmd.colorscheme("catppuccin-nvim")

vim.pack.add({ "https://github.com/catgoose/nvim-colorizer.lua" })
require("colorizer").setup({
	options = {
		-- base options applied to every filetype unless overridden below
		parsers = {
			hex = { default = false },
			names = { enable = false },
			tailwind = { enable = false },
		},
	},
})

vim.pack.add({ "https://github.com/hat0uma/csvview.nvim" })
require("csvview").setup({
	parser = { comments = { "#", "//" } },
	keymaps = {
		-- Text objects for selecting fields
		textobject_field_inner = { "if", mode = { "o", "x" } },
		textobject_field_outer = { "af", mode = { "o", "x" } },
		-- Excel-like navigation:
		-- Use <Tab> and <S-Tab> to move horizontally between fields.
		-- Use <Enter> and <S-Enter> to move vertically between rows and place the cursor at the end of the field.
		-- Note: In terminals, you may need to enable CSI-u mode to use <S-Tab> and <S-Enter>.
		jump_next_field_end = { "<Tab>", mode = { "n", "v" } },
		jump_prev_field_end = { "<S-Tab>", mode = { "n", "v" } },
		jump_next_row = { "<Enter>", mode = { "n", "v" } },
		jump_prev_row = { "<S-Enter>", mode = { "n", "v" } },
	},
})

vim.pack.add({
	{
		src = "https://github.com/nvim-neo-tree/neo-tree.nvim",
		version = vim.version.range("3"),
	},
	-- dependencies
	"https://github.com/nvim-lua/plenary.nvim",
	"https://github.com/MunifTanjim/nui.nvim",
	-- optional, but recommended
	"https://github.com/nvim-tree/nvim-web-devicons",
})

require("neo-tree").setup({
	filesystem = {
		follow_current_file = {
			enabled = true,
		},
	},
})

vim.keymap.set("n", "<leader>e", "<cmd>Neotree toggle<cr>", { desc = "Toggle Neo-tree" })
vim.keymap.set("n", "<leader>o", "<cmd>Neotree focus<cr>", { desc = "Focus Neo-tree" })

vim.pack.add({
	{ src = "https://github.com/skanehira/github-actions.nvim" },
	--- dependencies
	"https://github.com/nvim-treesitter/nvim-treesitter",
	"https://github.com/nvim-telescope/telescope.nvim",
})
require("github-actions").setup()

vim.pack.add({
	"https://github.com/nvim-tree/nvim-web-devicons",
	"https://github.com/nvim-lualine/lualine.nvim",
})
require("lualine").setup()

vim.pack.add({ "https://github.com/stevearc/conform.nvim" })
require("conform").setup({
	formatters_by_ft = {
		lua = { "stylua" },
		-- Conform will run multiple formatters sequentially
		python = {
			-- To fix auto-fixable lint errors.
			"ruff_fix",
			-- To run the Ruff formatter.
			"ruff_format",
			-- To organize the imports.
			"ruff_organize_imports",
		},
		-- You can customize some of the format options for the filetype (:help conform.format)
		rust = { "rustfmt", lsp_format = "fallback" },
		-- Conform will run the first available formatter
		javascript = { "prettierd", "prettier", stop_after_first = true },
		sql = { "sqlfmt" },
	},
	format_on_save = {
		-- These options will be passed to conform.format()
		timeout_ms = 500,
		lsp_format = "fallback",
	},
})

require("polish")

