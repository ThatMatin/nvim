local trouble = require("trouble")

-- Trouble v3: the v2 mode names (document_diagnostics, workspace_diagnostics) are gone.
-- One "diagnostics" mode; the current buffer is a filter on it.
vim.keymap.set("n", "<leader>xx", function() trouble.toggle("diagnostics") end)
vim.keymap.set("n", "<leader>xw", function() trouble.toggle("diagnostics") end)
vim.keymap.set("n", "<leader>xd", function() trouble.toggle({ mode = "diagnostics", filter = { buf = 0 } }) end)
vim.keymap.set("n", "<leader>xq", function() trouble.toggle("qflist") end)
vim.keymap.set("n", "<leader>xl", function() trouble.toggle("loclist") end)
vim.keymap.set("n", "gR", function() trouble.toggle("lsp_references") end)
