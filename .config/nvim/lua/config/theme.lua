require("tokyonight").setup({
	style = "night",
	transparent = false,
	terminal_colors = true,
	styles = {
		functions = {},
	},

	-- Change the "hint" color to orange and error color bright red
	on_colors = function(colors)
		colors.hint = colors.orange
		colors.error = "#ff0000"
	end,
})

vim.cmd("colorscheme tokyonight")

-- Add this to your init.lua
vim.opt.tabline = "%!v:lua.SimpleTabLine()"

function _G.SimpleTabLine()
  local line = ""
  local tab_count = vim.fn.tabpagenr("$")
  
  for i = 1, tab_count do
    local is_current = i == vim.fn.tabpagenr()
    local hl = is_current and "%#TabLineSel#" or "%#TabLine#"
    
    -- Get filename
    local bufname = vim.fn.fnamemodify(
      vim.fn.bufname(vim.fn.winbufnr(vim.fn.gettabinfo(i)[1].windows[1])),
      ":t"  -- Filename only
    )
    
    -- Shorten long names
    if #bufname > 12 then
      bufname = bufname:sub(1, 9) .. "…"
    end
    
    line = line .. hl .. (" %d: %s "):format(i, bufname or "[No Name]")
  end
  
  return line .. "%#TabLineFill#"
end
