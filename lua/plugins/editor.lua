return {
	{
		"folke/trouble.nvim",
		opts = {},
		cmd = "Trouble",
		keys = {
			{
				"<leader>xx",
				"<cmd>Trouble diagnostics toggle<cr>",
				desc = "Diagnostics (Trouble)",
			},
			{
				"<leader>xX",
				"<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
				desc = "Buffer Diagnostics (Trouble)",
			},
			{
				"<leader>cs",
				"<cmd>Trouble symbols toggle focus=false<cr>",
				desc = "Symbols (Trouble)",
			},
			{
				"<leader>cl",
				"<cmd>Trouble lsp toggle focus=false win.position=right<cr>",
				desc = "LSP Definitions / references / ... (Trouble)",
			},
			{
				"<leader>xL",
				"<cmd>Trouble loclist toggle<cr>",
				desc = "Location List (Trouble)",
			},
			{
				"<leader>xQ",
				"<cmd>Trouble qflist toggle<cr>",
				desc = "Quickfix List (Trouble)",
			},
		},
	},
	{
		"lewis6991/gitsigns.nvim",
		event = { "BufReadPre", "BufNewFile" },
	},
	{
		"nvim-telescope/telescope.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-tree/nvim-web-devicons",
			{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
		},
		config = function()
			local telescope = require("telescope")
			local actions = require("telescope.actions")
			local transform_mod = require("telescope.actions.mt").transform_mod
			local trouble = require("trouble")
			local trouble_telescope = require("trouble.sources.telescope")
			local keymap = vim.keymap
			local custom_actions = transform_mod({
				open_trouble_qflist = function()
					trouble.toggle("quickfix")
				end,
			})

			telescope.setup({
				defaults = {
					file_ignore_patterns = {
						"node_modules",
						"%.git",
						"%.cache",
						"%.o",
						"%.a",
						"%.out",
						"%.class",
						"%.pdf",
						"%.zip",
					},
					extensions = {
						fzf = {
							fuzzy = true,
							override_generic_sorter = true,
							override_file_sorter = true,
							case_mode = "smart_case",
						},
					},
					mappings = {
						i = {
							["<C-k>"] = actions.move_selection_previous,
							["<C-j>"] = actions.move_selection_next,
							["<C-q>"] = actions.send_selected_to_qflist + custom_actions.open_trouble_qflist,
							["<C-t>"] = trouble_telescope.open,
						},
					},
				},
			})

			telescope.load_extension("fzf")

			keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Fuzzy find files in cwd" })
			keymap.set("n", "<leader>fr", "<cmd>Telescope oldfiles<cr>", { desc = "Fuzzy find recent files" })
			keymap.set("n", "<leader>fs", "<cmd>Telescope live_grep<cr>", { desc = "Find string in cwd" })
			keymap.set(
				"n",
				"<leader>fc",
				"<cmd>Telescope grep_string<cr>",
				{ desc = "Find string under cursor in cwd" }
			)
		end,
	},
	{
		"nvim-treesitter/nvim-treesitter",
		build = ":TSUpdate",
		config = function()
			local treesitter = require("nvim-treesitter")

			treesitter.setup({
				ensure_installed = {
					"json",
					"html",
					"css",
					"javascript",
					"typescript",
					"tsx",
					"lua",
					"markdown",
					"markdown_inline",
					"prisma",
					"graphql",
					"lua",
					"yaml",
					"dockerfile",
					"gitignore",
					"regex",
					"query",
				},
				highlight = { enable = true },
				indent = { enable = true },
			})
		end,
	},
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {},
		keys = {
			{
				"<leader>?",
				function()
					require("which-key").show({ global = false })
				end,
				desc = "Buffer Local Keymaps (which-key)",
			},
		},
	},
	{
		"lukas-reineke/indent-blankline.nvim",
		main = "ibl",
		---@module "ibl"
	},
	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"MunifTanjim/nui.nvim",
			"nvim-tree/nvim-web-devicons",
		},
		lazy = false,
		config = function()
			local neotree = require("neo-tree")
			neotree.setup({
				close_if_last_window = true, -- fecha se for a última janela abertapopup_border_style
				popup_border_style = "rounded",
				enable_git_status = true,
				enable_diagnostics = true,
				default_component_configs = {
					indent = {
						with_markers = true,
						indent_size = 2,
					},
				},
				filesystem = {
					window = {
						position = "left",
						mappings = {
							["<cr>"] = "open",
							["l"] = "open",
							["h"] = "close_node",
							["o"] = "open",
							["v"] = "open_vsplit",
							["s"] = "open_split",
							["t"] = "open_tabnew",
							["C"] = "close_node",
							["R"] = "refresh",
						},
					},
					filtered_items = {
						visible = false, -- se true, mostra arquivos ocultoshide_dotfiles
						hide_dotfiles = true,
						hide_gitignored = true,
						hide_by_name = { ".DS_Store", "thumbs.db" },
					},
					follow_current_file = {
						enabled = true, -- foca no arquivo attribute_payload
					},
					group_empty_dirs = true,
					bind_to_cwd = false,
					use_libuv_file_watcher = true,
				},
				buffers = {
					group_empty_dirs = true,
					show_unloaded = true,
				},
				git_status = {
					window = {
						position = "float",
					},
				},
			})
			vim.keymap.set("n", "<leader>e", "<cmd>Neotree toggle<CR>", { desc = "Toggle NeoTree" })
			vim.keymap.set("n", "<leader>o", "<cmd>Neotree focus<CR>", { desc = "Focus NeoTree" })
		end,
	},
	{
		"windwp/nvim-ts-autotag",
		config = function()
			local autotag = require("nvim-ts-autotag")

			autotag.setup({
				opts = {
					enable_close = true,
					enable_rename = true,
					enable_close_on_slash = false,
				},
			})
		end,
	},
	{
		"brenoprata10/nvim-highlight-colors",
		config = function()
			local highlight_colors = require("nvim-highlight-colors")
			highlight_colors.setup({
				---@usage 'background'|'foreground'|'virtual'
				render = "background",
				virtual_symbol = "■",
				virtual_symbol_prefix = "",
				virtual_symbol_suffix = " ",
				---@usage 'inline'|'eol'|'eow'
				virtual_symbol_position = "inline",
				enable_hex = true,
				enable_short_hex = true,
				enable_rgb = true,
				enable_hsl = true,
				enable_ansi = true,
				enable_hsl_without_function = true,
				enable_var_usage = true,
				enable_named_colors = true,
				enable_tailwind = false,
				custom_colors = {
					{ label = "%-%-theme%-primary%-color", color = "#0f1219" },
					{ label = "%-%-theme%-secondary%-color", color = "#5a5d64" },
				},
				exclude_filetypes = {},
				exclude_buftypes = {},
				exclude_buffer = function(bufnr) end,
			})
		end,
	},
}
