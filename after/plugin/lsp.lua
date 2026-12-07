local lsp_zero = require('lsp-zero')

-- Servers are started by vim.lsp.enable() (via mason-lspconfig's automatic_enable),
-- not by lspconfig.setup(), so lsp-zero's own on_attach hook never fires.
-- Attach the keymaps from the LspAttach event instead.
vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(event)
    -- see :help lsp-zero-keybindings
    lsp_zero.default_keymaps({
      buffer = event.buf,
      preserve_mappings = false
    })
  end,
})

lsp_zero.set_sign_icons({
  error = '✘',
  warn = '▲',
  hint = '⚑',
  info = '»'
})

-- basedpyright picks its interpreter from the `python` first on PATH, not from
-- $VIRTUAL_ENV, so a venv activated after nvim started (or a shell rc that
-- rebuilds PATH) leaves it on the system Python. Point it at the venv
-- explicitly: $VIRTUAL_ENV if set, else <project root>/.venv.
-- Settings are mutated in place: the client keeps a reference to this table.
vim.lsp.config('basedpyright', {
  before_init = function(_, config)
    local venv = vim.env.VIRTUAL_ENV
    if (not venv or venv == '') and config.root_dir then
      local candidate = config.root_dir .. '/.venv'
      if vim.uv.fs_stat(candidate .. '/bin/python') then
        venv = candidate
      end
    end
    if venv and venv ~= '' then
      config.settings = config.settings or {}
      config.settings.python = config.settings.python or {}
      config.settings.python.pythonPath = venv .. '/bin/python'
    end
  end,
})

require('mason').setup({})

-- mason-lspconfig v2 dropped the `handlers` option: installed servers are
-- enabled automatically with vim.lsp.enable().
require('mason-lspconfig').setup({
  ensure_installed = {},
})
