return {
	"neovim/nvim-lspconfig",
	config = function()
		local completion_engine = vim.g.completion_engine or "native"
		local servers = {
			"vtsls",
			"eslint",
			"html",
			"cssls",
			"emmet_language_server",
			"pyright",
			"ruff",
			"omnisharp",
			"clangd",
		}

		vim.lsp.config.vtsls = {
			filetypes = { "typescript", "typescriptreact", "javascript", "javascriptreact" },
		}
		vim.lsp.config.eslint = {
			filetypes = { "typescript", "typescriptreact", "javascript", "javascriptreact", "vue", "svelte" },
		}

		vim.lsp.config.emmet_language_server = {
			filetypes = { "html", "css", "scss", "less", "javascriptreact", "typescriptreact" },
		}
		vim.lsp.config.ruff = {
			on_attach = function(client)
				client.server_capabilities.hoverProvider = false
			end,
		}
		vim.lsp.config.clangd = {
			filetypes = { "c", "cpp", "objc", "objcpp", "cuda", "proto" },
		}

		if completion_engine == "native" then
			local group = vim.api.nvim_create_augroup("native_lsp_completion", { clear = true })
			vim.api.nvim_create_autocmd("LspAttach", {
				group = group,
				callback = function(event)
					vim.lsp.completion.enable(true, event.data.client_id, event.buf, { autotrigger = true })
				end,
			})
		elseif completion_engine == "cmp" then
			local capabilities = require("cmp_nvim_lsp").default_capabilities()
			for _, server in ipairs(servers) do
				local config = vim.lsp.config[server] or {}
				config.capabilities = capabilities
				vim.lsp.config[server] = config
			end
		else
			error('completion_engine must be either "native" or "cmp"')
		end

		vim.lsp.enable(servers)

		vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "LSP code action" })
	end,
}
