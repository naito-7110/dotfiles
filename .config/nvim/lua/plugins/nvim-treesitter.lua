-- main ブランチ（旧 master はアーカイブ済みで nvim 0.12 の treesitter API に非対応）。
-- master と違い `nvim-treesitter.configs` は無く、ハイライト/インデントは自前で有効化する。
-- パーサーのビルドに tree-sitter CLI と C コンパイラが要る（どちらも nix 管理）。
local languages = {
	"html",
	"vue",
	"javascript",
	"typescript",
	"tsx",
	"lua",
	"rust",
	"markdown",
	"markdown_inline",
	"json",
	"typst",
	"python",
	"toml",
}

return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	-- main は遅延読み込み非対応
	lazy = false,
	build = ":TSUpdate",
	config = function()
		local ts = require("nvim-treesitter")
		ts.setup({})
		ts.install(languages)

		vim.api.nvim_create_autocmd("FileType", {
			callback = function(args)
				local lang = vim.treesitter.language.get_lang(args.match)
				if not lang or not pcall(vim.treesitter.start, args.buf, lang) then
					return
				end
				vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
			end,
		})
	end,
}
