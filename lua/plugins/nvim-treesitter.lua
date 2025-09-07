return {
	"nvim-treesitter/nvim-treesitter",
	version = false,
	build = ":TSUpdate",
	opts = {
		install_dir = vim.fn.stdpath("data") .. "/site",
		highlight = {
			enable = true,
			additional_vim_regex_highlighting = false,
		},
		indent = { enable = true },
		sync_install = false,
		auto_install = true,
		ensure_installed = { "bash", "c", "diff", "jai", "lua", "luadoc", "query", "vim", "vimdoc" },
	},
	-- When treesitter is loaded, install the latest version of the jai treesitter parser
	config = function(_, opts)
		local parser_config = require("nvim-treesitter.parsers").get_parser_configs()
		parser_config.jai = {
			install_info = {
				url = "https://github.com/constantitus/tree-sitter-jai",
				files = { "src/parser.c", "src/scanner.c" },
				branch = "main",
				queries = "queries", -- also install queries from given directory
				requires_generate_from_grammar = false,
			},
			filetype = "jai",
			filetype_to_parsername = "jai",
		}
		vim.filetype.add({
			extension = {
				jai = "jai",
			},
		})
		require("nvim-treesitter.configs").setup(opts)
	end,
}
