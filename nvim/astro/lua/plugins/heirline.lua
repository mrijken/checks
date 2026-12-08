---@type LazySpec
return {
	"rebelot/heirline.nvim",
	opts = function(_, opts)
		local status = require("astroui.status")

		local OpencodeStatus = status.component.builder({
			{
				provider = function()
					return package.loaded["opencode"] and require("opencode").statusline() or ""
				end,
			},
			condition = function()
				return package.loaded["opencode"] ~= nil
			end,
			surround = { separator = "right", color = "section_bg" },
			hl = status.hl.get_attributes("lsp"),
			update = {
				"User",
				pattern = "OpencodeEvent:*",
				callback = function()
					vim.cmd.redrawstatus()
				end,
			},
		})

		-- Insert right before the LSP component (index 9 in the default AstroNvim statusline)
		if opts.statusline then
			table.insert(opts.statusline, 9, OpencodeStatus)
		end
	end,
}
