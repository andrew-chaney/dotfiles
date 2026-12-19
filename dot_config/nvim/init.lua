if vim.loader then
	vim.loader.enable()
end

-- _G.dd = function(...)
--     require("util.debug").dump(...)
-- end
-- vim.print = _G.dd

_G.AndrewChaney = require("andrew-chaney.utils")
require("andrew-chaney.config.options")
require("andrew-chaney.config.keymaps")
require("andrew-chaney.config.autocmds")
require("andrew-chaney.config.commands")
require("andrew-chaney.config.workarounds")
require("andrew-chaney.plugins")
