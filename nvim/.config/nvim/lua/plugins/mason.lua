return {

	-- =========================================
	-- MASON CORE
	-- =========================================
	{
		"williamboman/mason.nvim",
		cmd = "Mason",
		build = ":MasonUpdate",
		opts = {
			ui = {
				border = "rounded",
				icons = {
					package_installed = "✓",
					package_pending = "➜",
					package_uninstalled = "✗",
				},
			},
		},
	},


	-- =========================================
	-- TOOL INSTALLER
	-- =========================================
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = { "williamboman/mason.nvim" },
		opts = {
			ensure_installed = {

				-- LSPs
				"clangd",
				"asm-lsp",
				"pyright",
				"marksman",
				"lua-language-server",
				"bash-language-server",

				-- C/C++
				"clang-format",

				-- Rust
				"rust-analyzer",
				
				-- Python
				"black",
				"isort",
				"ruff",
				"debugpy",

				-- PowerShell
				"powershell-editor-services",

				-- Bash
				"shellcheck",
				"shfmt",

				-- Lua
				"stylua",

				-- Misc
				"prettierd",
				"biome",
			},
			auto_update = true,
			run_on_start = true,
		},
	}


}
