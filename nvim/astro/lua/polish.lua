-- This will run last in the setup process.
-- This is just pure lua so anything that doesn't
-- fit in the normal config locations above can go here

-- WSL Clipboard support
local is_wsl = vim.fn.has("wsl") == 1
-- temp disable is_wsl
-- TODO: remove wsl part when it is not needed
is_wsl = false
if is_wsl then
	-- This is NeoVim's recommended way to solve clipboard sharing if you use WSL
	-- See: https://github.com/neovim/neovim/wiki/FAQ#how-to-use-the-windows-clipboard-from-wsl
	vim.g.clipboard = {
		name = "wsl-clip",
		copy = {
			["+"] = "clip.exe",
			["*"] = "clip.exe",
		},
		paste = {
			["+"] = 'powershell.exe -c [Console]::Out.Write($(Get-Clipboard -Raw).tostring().replace("`r", ""))',
			["*"] = 'powershell.exe -c [Console]::Out.Write($(Get-Clipboard -Raw).tostring().replace("`r", ""))',
		},
		cache_enabled = 0,
	}
else
	-- https://www.reddit.com/r/neovim/comments/1e9vllk/neovim_weird_issue_when_copypasting_using_osc_52/
	vim.o.clipboard = "unnamedplus"

	local function paste()
		return {
			vim.fn.split(vim.fn.getreg(""), "\n"),
			vim.fn.getregtype(""),
		}
	end

	vim.g.clipboard = {
		name = "OSC 52",
		copy = {
			["+"] = require("vim.ui.clipboard.osc52").copy("+"),
			["*"] = require("vim.ui.clipboard.osc52").copy("*"),
		},
		paste = {
			["+"] = paste,
			["*"] = paste,
		},
	}
end

-- do not use swapfile
vim.opt.swapfile = false

-- do not ue treesitter for large files
vim.cmd([[
  augroup DisableTreeSitterForLargeFiles
    autocmd!
    autocmd BufRead,BufNewFile * if getfsize(expand("%:p")) > 1000000 | exec "TSBufDisable highlight" | endif
  augroup END
]])

-- add zizmor lsp
vim.lsp.enable("zizmor")

-- zellij shows the terminal title as tab name: use "nvim: <cwd basename>"
vim.o.title = true
vim.o.titlestring = "nvim: %{fnamemodify(getcwd(),':t')}"
