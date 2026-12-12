-- Example: make "dark blue" brighter in terminal
require("core.options")
require("core.keymaps")
-- [[ Install `lazy.nvim` plugin manager ]]
--    See `:help lazy.nvim.txt` or https://github.com/folke/lazy.nvim for more info
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		error("Error cloning lazy.nvim:\n" .. out)
	end
end

---@type vim.Option
local rtp = vim.opt.rtp
rtp:prepend(lazypath)

-- EVA colorscheme (lua/eva/init.lua), loaded before plugins like a priority-1000 spec.
-- To go back: delete this line and uncomment the everforest spec below.
require("eva").load()

require("lazy").setup({
    require("plugins.str_highlight"),
	require("plugins.bufferline"),
	-- require("plugins.colortheme.everforest_colorscheme"),  -- swapped for EVA (lua/eva), loaded below
	require("plugins.wakatime"),
	require("plugins.neotree"),
	require("plugins.lualine"),
	require("plugins.treesitter"),
	require("plugins.treesitter_context"),
	require("plugins.telescope"),
	require("plugins.autocompletion"),
	require("plugins.lazydev"),
	require("plugins.lsp"),
	require("plugins.comment"),
	require("plugins.nonels"),
	require("plugins.gitsigns"),
	require("plugins.misc"),
	require("plugins.indentblackline"),
	require("plugins.alpha"),
	require("plugins.markdown"),
	require("plugins.obsidian"),
	require("plugins.emoji"),
	require("plugins.vimbegood"),
	require("plugins.transparent"),
require("plugins.trouble"),
	require("plugins.lazygit"),
	require("plugins.flash"),
	require("plugins.mermaid"),
	require("plugins.live-preview"),
	require("plugins.autotag"),
	require("plugins.tailwind"),
	require("plugins.eca"),
})

