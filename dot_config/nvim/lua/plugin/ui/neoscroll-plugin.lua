return {
	"karb94/neoscroll.nvim",
	event = "VeryLazy",
	config = function()
		local neoscroll = require("neoscroll")

		neoscroll.setup({
			duration = 50,
			hide_cursor = true,
			easing = "quadratic",
			respect_scrolloff = true,
			post_hook = function(info)
				if info == "center" then
					vim.cmd("normal! zz")
				end
			end,
		})
	end,
}
