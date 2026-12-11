return {
	"Bekaboo/dropbar.nvim",
	dependencies = {
		"nvim-treesitter/nvim-treesitter",
		"nvim-tree/nvim-web-devicons",
	},
	event = { "BufReadPost", "BufNewFile" },
	config = function()
		local opts = {}
		if vim.fn.exists("##BufModifiedSet") == 0 then
			-- このバージョンでは Markdown 用にバッファローカルのイベントも必要。
			opts.bar = {
				update_events = {
					buf = { "BufWritePost", "FileChangedShellPost", "TextChanged", "ModeChanged" },
				},
			}
		end
		require("dropbar").setup(opts)
		vim.keymap.set("n", "<leader>db", function()
			pcall(require("dropbar.api").pick)
		end, { desc = "Dropbar: pick" })
		vim.api.nvim_create_autocmd("FileType", {
			pattern = { "dashboard", "neo-tree", "help", "lazy", "mason", "gitcommit", "toggleterm" },
			callback = function()
				-- 端末や特殊バッファでは winbar を空にする
				pcall(function()
					vim.opt_local.winbar = ""
				end)
			end,
		})
	end,
}
