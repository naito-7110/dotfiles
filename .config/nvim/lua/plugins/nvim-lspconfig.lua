return {
	{
		"neovim/nvim-lspconfig",
		-- 遅延読み込みにしない。config/init.lua が起動時に config.lsp を読んで vim.lsp.enable() するので、
		-- このプラグイン(各サーバーの root_dir・on_init を持つ lsp/*.lua)が rtp に無いうちに
		-- FileType が飛ぶと(例: `nvim .` で oil が一覧のアイコンを決める時)、cmd と filetypes だけの
		-- 設定で解決されて覚えられ、root が nil のまま起動する(roslyn_ls がソリューションを開かない)。
		lazy = false,
		dependencies = {
			"b0o/schemastore.nvim",
		},
		config = function()
			require("config.lsp")
		end,
	},
}
