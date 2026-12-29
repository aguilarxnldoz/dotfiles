return {
	"nvimtools/none-ls.nvim",
	dependencies = { "nvim-lua/plenary.nvim" },
	config = function()
		local null_ls = require("null-ls")

		null_ls.setup({
			sources = {
				null_ls.builtins.formatting.stylua,
				null_ls.builtins.formatting.prettier.with({
					extra_args = {
						"--use-tabs",
						"--tab-width",
						"4",
						"--print-width",
						"250",
						"--no-bracket-spacing",
						"--single-attribute-per-line",
						"--embedded-language-formatting",
						"off",
					},
				}),
				null_ls.builtins.formatting.clang_format,
			},
		})

		-- Prefer Ruff for Python; otherwise use none-ls if available, or do nothing.
		-- Both the manual mapping and BufWritePre use this same selection policy.
		local function format_buffer(bufnr)
			bufnr = bufnr or vim.api.nvim_get_current_buf()
			local filetype = vim.bo[bufnr].filetype

			local has_none_ls = false
			local has_ruff = false
			for _, client in ipairs(vim.lsp.get_clients({ bufnr = bufnr })) do
				if
					(client.name == "null-ls" or client.name == "none-ls")
					and client.supports_method("textDocument/formatting")
				then
					has_none_ls = true
				end

				if client.name == "ruff" and client.supports_method("textDocument/formatting") then
					has_ruff = true
				end
			end

			if filetype == "python" and has_ruff then
				vim.lsp.buf.format({
					bufnr = bufnr,
					timeout_ms = 2000,
					filter = function(client)
						return client.name == "ruff"
					end,
				})
				return
			end

			if not has_none_ls then
				return
			end

			vim.lsp.buf.format({
				bufnr = bufnr,
				timeout_ms = 2000,
				filter = function(client)
					return client.name == "null-ls" or client.name == "none-ls"
				end,
			})
		end

		vim.keymap.set("n", "<leader>fm", function()
			format_buffer()
		end, { desc = "Format" })

		vim.api.nvim_create_autocmd("BufWritePre", {
			callback = function(args)
				format_buffer(args.buf)
			end,
		})
	end,
}
