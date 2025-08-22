return {
	{
		"catppuccin/nvim",
		name = "catppuccin",
		config = function()
			local catppuccin = require("catppuccin")

			catppuccin.setup({
				float = { transparent = true, solid = false },
				flavour = "mocha",
				transparent_background = true,
				integrations = {
					bufferline = true,
					cmp = true,
					flash = true,
					fzf = true,
					gitsigns = true,
					headlines = true,
					indent_blankline = { enabled = true },
					leap = true,
					lsp_trouble = true,
					trouble = true,
					mason = true,
					markdown = true,
					mini = true,
					native_lsp = {
						enabled = true,
						underlines = {
							errors = { "undercurl" },
							hints = { "undercurl" },
							warnings = { "undercurl" },
							information = { "undercurl" },
						},
						inlay_hints = {
							background = true,
						},
					},
					navic = { enabled = true, custom_bg = "lualine" },
					neotree = true,
					noice = true,
					notify = true,
					snacks = true,
					telescope = true,
					treesitter = true,
					treesitter_context = true,
					which_key = true,
				},
			})

			vim.cmd.colorscheme("catppuccin")
		end,
	},
}
