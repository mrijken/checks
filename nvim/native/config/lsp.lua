vim.lsp.enable("ty")
vim.lsp.enable("pyrefly")
vim.lsp.enable("ruff")

vim.lsp.enable("lua_ls")
vim.lsp.enable("rust_analyzer")

vim.lsp.config("jscpd", { cmd = { "jscpd", "--lsp" }, root_markers = { ".jscpd.json", ".git" } })
vim.lsp.enable("jscpd")

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local bufnr = args.buf
		local map = function(mode, lhs, rhs, desc)
			vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
		end

		map("n", "K", vim.lsp.buf.hover, "LSP Hover")
		map("n", "gd", vim.lsp.buf.definition, "Go to definition")
		map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
		map("n", "gi", vim.lsp.buf.implementation, "Go to implementation")
		map("n", "gr", vim.lsp.buf.references, "References")
		map("n", "<leader>rn", vim.lsp.buf.rename, "Rename symbol")
		map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "Code action")
		map("n", "<leader>f", function()
			vim.lsp.buf.format({ async = true })
		end, "Format buffer")
	end,
})

vim.diagnostic.config({
	severity_sort = true,
	update_in_insert = false,
	float = {
		border = "rounded",
		source = "if_many",
	},
	underline = true,
	virtual_text = {
		spacing = 2,
		source = "if_many",
		prefix = "ÔùÅ",
	},
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = "E",
			[vim.diagnostic.severity.WARN] = "W",
			[vim.diagnostic.severity.INFO] = "I",
			[vim.diagnostic.severity.HINT] = "H",
		},
	},
})
--
-- open quicklist with python checks
vim.keymap.set("n", "<leader>lp", function()
	local root = vim.fs.root(0, { "pyproject.toml", ".git" }) or vim.fn.getcwd()
	local qf_items = {}

	-- 1. Run Ruff across the workspace
	local ruff_out = vim.fn.systemlist({ "ruff", "check", "--output-format=concise", root })
	for _, line in ipairs(ruff_out) do
		local file, lnum, col, text = line:match("^(.+):(%d+):(%d+):%s*(.+)$")
		if file then
			table.insert(qf_items, {
				filename = file,
				lnum = tonumber(lnum),
				col = tonumber(col),
				text = "[Ruff] " .. text,
				type = "W",
			})
		end
	end

	-- 2. Run Pyrefly across the workspace
	local pyrefly_out = vim.fn.systemlist({ "pyrefly", "check", "-p", "strict", root })
	for _, line in ipairs(pyrefly_out) do
		local file, lnum, col, text = line:match("^(.+):(%d+):(%d+):%s*(.+)$")
		if file then
			table.insert(qf_items, {
				filename = file,
				lnum = tonumber(lnum),
				col = tonumber(col),
				text = "[Pyrefly] " .. text,
				type = "E",
			})
		end
	end

	vim.fn.setqflist(qf_items, "r")
	if #qf_items > 0 then
		vim.cmd("copen")
	else
		vim.notify("No Ruff or Pyrefly issues found in workspace!", vim.log.levels.INFO)
	end
end, { desc = "Check entire workspace (Ruff + Pyrefly)" })

