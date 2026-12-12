-- EVA — Neovim colorscheme from the "Original" tokens of ff.bio/ui/evangelion
-- (palette shared with ~/.config/alacritty/eva.toml).
-- Semantics follow the source: amber = live values, mint = nominal, vermilion = alarm only.
-- Load with require("eva").load(); lualine theme is require("eva").lualine().

local M = {}

M.c = {
	bg = "#060405",
	surface = "#0b0607",
	surface2 = "#12090a",
	surface3 = "#1d100c",
	amber = "#f08724",
	amber_hi = "#ffa64d",
	amber_dim = "#a85e19",
	ink = "#f4e8dc",
	ink_dim = "#c9bdb1",
	muted = "#99918a",
	dim = "#6e5f55",
	border = "#7b4514",
	border_soft = "#3e230c",
	mint = "#5ee39b",
	alert = "#e31c18",
	alert_lift = "#4a0700",
	blue = "#4c96ff",
	purple = "#a35cf0",
	cyan = "#4fc8d6",
}

function M.load()
	local c = M.c
	vim.cmd("highlight clear")
	if vim.fn.exists("syntax_on") == 1 then
		vim.cmd("syntax reset")
	end
	vim.o.termguicolors = true
	vim.o.background = "dark"
	vim.g.colors_name = "eva"

	local hl = function(group, spec)
		vim.api.nvim_set_hl(0, group, spec)
	end
	local groups = {
		-- editor chrome
		Normal = { fg = c.ink, bg = c.bg },
		NormalNC = { fg = c.ink, bg = c.bg },
		NormalFloat = { fg = c.ink, bg = c.surface },
		FloatBorder = { fg = c.border, bg = c.surface },
		FloatTitle = { fg = c.bg, bg = c.amber, bold = true },
		WinSeparator = { fg = c.border_soft },
		Cursor = { fg = c.bg, bg = c.amber },
		CursorLine = { bg = c.surface2 },
		CursorColumn = { bg = c.surface2 },
		ColorColumn = { bg = c.surface2 },
		CursorLineNr = { fg = c.amber, bold = true },
		LineNr = { fg = c.dim },
		SignColumn = { fg = c.dim },
		FoldColumn = { fg = c.dim },
		Folded = { fg = c.muted, bg = c.surface2 },
		Visual = { bg = c.surface3 },
		VisualNOS = { bg = c.surface3 },
		Search = { fg = c.bg, bg = c.mint },
		IncSearch = { fg = c.bg, bg = c.amber, bold = true },
		CurSearch = { fg = c.bg, bg = c.amber, bold = true },
		Substitute = { fg = c.bg, bg = c.alert },
		MatchParen = { fg = c.amber_hi, bold = true, underline = true },
		NonText = { fg = c.border_soft },
		Whitespace = { fg = c.border_soft },
		SpecialKey = { fg = c.border_soft },
		EndOfBuffer = { fg = c.bg },
		Pmenu = { fg = c.ink_dim, bg = c.surface },
		PmenuSel = { fg = c.bg, bg = c.amber, bold = true },
		PmenuSbar = { bg = c.surface2 },
		PmenuThumb = { bg = c.border },
		StatusLine = { fg = c.ink_dim, bg = c.surface },
		StatusLineNC = { fg = c.dim, bg = c.surface },
		TabLine = { fg = c.muted, bg = c.surface },
		TabLineFill = { bg = c.bg },
		TabLineSel = { fg = c.bg, bg = c.amber, bold = true },
		WinBar = { fg = c.amber, bold = true },
		WinBarNC = { fg = c.dim },
		Title = { fg = c.amber, bold = true },
		Directory = { fg = c.amber },
		Question = { fg = c.mint },
		MoreMsg = { fg = c.mint },
		ModeMsg = { fg = c.amber, bold = true },
		ErrorMsg = { fg = c.alert, bold = true },
		WarningMsg = { fg = c.amber },
		WildMenu = { fg = c.bg, bg = c.amber },
		Conceal = { fg = c.dim },
		SpellBad = { sp = c.alert, undercurl = true },
		SpellCap = { sp = c.amber, undercurl = true },
		SpellRare = { sp = c.purple, undercurl = true },
		SpellLocal = { sp = c.cyan, undercurl = true },
		QuickFixLine = { bg = c.surface3 },

		-- syntax
		Comment = { fg = c.dim, italic = true },
		Constant = { fg = c.purple },
		String = { fg = c.mint },
		Character = { fg = c.mint },
		Number = { fg = c.amber_hi },
		Float = { fg = c.amber_hi },
		Boolean = { fg = c.amber_hi, bold = true },
		Identifier = { fg = c.ink },
		Function = { fg = c.ink, bold = true },
		Statement = { fg = c.amber },
		Keyword = { fg = c.amber },
		Conditional = { fg = c.amber },
		Repeat = { fg = c.amber },
		Exception = { fg = c.alert },
		Operator = { fg = c.muted },
		PreProc = { fg = c.amber_dim },
		Include = { fg = c.amber_dim },
		Type = { fg = c.cyan },
		StorageClass = { fg = c.amber },
		Structure = { fg = c.cyan },
		Special = { fg = c.blue },
		SpecialChar = { fg = c.blue },
		Tag = { fg = c.amber },
		Delimiter = { fg = c.muted },
		Underlined = { fg = c.blue, underline = true },
		Todo = { fg = c.bg, bg = c.amber, bold = true },
		Error = { fg = c.alert },

		-- treesitter
		["@variable"] = { fg = c.ink },
		["@variable.builtin"] = { fg = c.purple, italic = true },
		["@variable.parameter"] = { fg = c.ink_dim, italic = true },
		["@variable.member"] = { fg = c.ink_dim },
		["@property"] = { fg = c.ink_dim },
		["@constant.builtin"] = { fg = c.purple, bold = true },
		["@function.builtin"] = { fg = c.blue },
		["@function.method"] = { fg = c.ink, bold = true },
		["@constructor"] = { fg = c.cyan },
		["@keyword.return"] = { fg = c.amber, bold = true },
		["@keyword.function"] = { fg = c.amber },
		["@type.builtin"] = { fg = c.cyan, italic = true },
		["@string.escape"] = { fg = c.blue },
		["@string.special.url"] = { fg = c.blue, underline = true },
		["@punctuation.bracket"] = { fg = c.muted },
		["@tag"] = { fg = c.amber },
		["@tag.attribute"] = { fg = c.ink_dim },
		["@tag.delimiter"] = { fg = c.dim },
		["@markup.heading"] = { fg = c.amber, bold = true },
		["@markup.strong"] = { bold = true },
		["@markup.italic"] = { italic = true },
		["@markup.link"] = { fg = c.blue },
		["@markup.link.url"] = { fg = c.blue, underline = true },
		["@markup.raw"] = { fg = c.mint },
		["@markup.list"] = { fg = c.amber },
		["@markup.quote"] = { fg = c.muted, italic = true },

		-- diagnostics: only errors get vermilion
		DiagnosticError = { fg = c.alert },
		DiagnosticWarn = { fg = c.amber },
		DiagnosticInfo = { fg = c.blue },
		DiagnosticHint = { fg = c.mint },
		DiagnosticOk = { fg = c.mint },
		DiagnosticVirtualTextError = { fg = c.alert, bg = c.alert_lift },
		DiagnosticVirtualTextWarn = { fg = c.amber, bg = c.surface2 },
		DiagnosticVirtualTextInfo = { fg = c.blue, bg = c.surface2 },
		DiagnosticVirtualTextHint = { fg = c.mint, bg = c.surface2 },
		DiagnosticUnderlineError = { sp = c.alert, undercurl = true },
		DiagnosticUnderlineWarn = { sp = c.amber, undercurl = true },
		DiagnosticUnderlineInfo = { sp = c.blue, undercurl = true },
		DiagnosticUnderlineHint = { sp = c.mint, undercurl = true },
		LspReferenceText = { bg = c.surface3 },
		LspReferenceRead = { bg = c.surface3 },
		LspReferenceWrite = { bg = c.surface3, underline = true },
		LspInlayHint = { fg = c.dim, italic = true },

		-- diff / git
		DiffAdd = { bg = "#0f2a1c" },
		DiffChange = { bg = "#2a1a08" },
		DiffDelete = { fg = c.alert, bg = c.alert_lift },
		DiffText = { bg = "#4a2a0d", bold = true },
		Added = { fg = c.mint },
		Changed = { fg = c.amber },
		Removed = { fg = c.alert },
		GitSignsAdd = { fg = c.mint },
		GitSignsChange = { fg = c.amber },
		GitSignsDelete = { fg = c.alert },

		-- plugins
		TelescopeBorder = { fg = c.border, bg = c.surface },
		TelescopeNormal = { fg = c.ink, bg = c.surface },
		TelescopeTitle = { fg = c.bg, bg = c.amber, bold = true },
		TelescopePromptPrefix = { fg = c.amber },
		TelescopeSelection = { fg = c.ink, bg = c.surface3, bold = true },
		TelescopeMatching = { fg = c.amber, bold = true },
		NeoTreeNormal = { fg = c.ink_dim, bg = c.bg },
		NeoTreeNormalNC = { fg = c.ink_dim, bg = c.bg },
		NeoTreeDirectoryName = { fg = c.ink_dim },
		NeoTreeDirectoryIcon = { fg = c.amber },
		NeoTreeRootName = { fg = c.amber, bold = true },
		NeoTreeGitModified = { fg = c.amber },
		NeoTreeGitAdded = { fg = c.mint },
		NeoTreeGitUntracked = { fg = c.blue },
		NeoTreeIndentMarker = { fg = c.border_soft },
		IblIndent = { fg = c.surface3 },
		IblScope = { fg = c.border },
		WhichKey = { fg = c.amber },
		WhichKeyGroup = { fg = c.cyan },
		WhichKeyDesc = { fg = c.ink_dim },
		FlashLabel = { fg = c.bg, bg = c.alert, bold = true },
		FlashMatch = { fg = c.amber },
		FlashCurrent = { fg = c.bg, bg = c.mint },
		CmpItemAbbrMatch = { fg = c.amber, bold = true },
		CmpItemAbbrMatchFuzzy = { fg = c.amber },
		CmpItemKind = { fg = c.cyan },
		CmpItemMenu = { fg = c.dim },
		AlphaHeader = { fg = c.amber },
		AlphaButtons = { fg = c.ink_dim },
		AlphaShortcut = { fg = c.amber, bold = true },
		AlphaFooter = { fg = c.dim, italic = true },
		TodoBgTODO = { fg = c.bg, bg = c.amber, bold = true },
		TodoFgTODO = { fg = c.amber },
		NoiceCmdlinePopupBorder = { fg = c.amber },
	}
	for group, spec in pairs(groups) do
		hl(group, spec)
	end

	local term = {
		"#12090a", c.alert, c.mint, c.amber, c.blue, c.purple, c.cyan, c.ink_dim,
		c.dim, "#ff4b3e", "#8ff0b8", c.amber_hi, "#7fb3ff", "#c48bff", "#86e0ea", c.ink,
	}
	for i, col in ipairs(term) do
		vim.g["terminal_color_" .. (i - 1)] = col
	end
	-- let plugins (transparent.nvim, bufferline, lualine) re-apply on top
	vim.api.nvim_exec_autocmds("ColorScheme", { pattern = "eva" })
end

-- lualine: amber plate for normal, mint insert, blue visual, vermilion replace
function M.lualine()
	local c = M.c
	local function mode(color)
		return {
			a = { fg = c.bg, bg = color, gui = "bold" },
			b = { fg = color, bg = c.surface2 },
			c = { fg = c.muted, bg = c.surface },
		}
	end
	return {
		normal = mode(c.amber),
		insert = mode(c.mint),
		visual = mode(c.blue),
		replace = mode(c.alert),
		command = mode(c.purple),
		terminal = mode(c.cyan),
		inactive = {
			a = { fg = c.dim, bg = c.surface },
			b = { fg = c.dim, bg = c.surface },
			c = { fg = c.dim, bg = c.surface },
		},
	}
end

return M
