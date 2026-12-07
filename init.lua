require("set")
require("remap")

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    "folke/neodev.nvim",
    { "nvim-treesitter/nvim-treesitter", branch = "main", lazy = false, build = ":TSUpdate" },
    "tpope/vim-fugitive",
    "RRethy/vim-illuminate",
    "savq/melange-nvim",
    -- leap.nvim moved off GitHub to Codeberg
    { url = "https://codeberg.org/andyg/leap.nvim" },
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
    "neovim/nvim-lspconfig",
    "hrsh7th/nvim-cmp",
    "hrsh7th/cmp-nvim-lsp",
    "hrsh7th/cmp-buffer",
    "VonHeikemen/lsp-zero.nvim",
    "hrsh7th/cmp-nvim-lsp-signature-help",
    "L3MON4D3/LuaSnip",
    "saadparwaiz1/cmp_luasnip",
    "simrat39/symbols-outline.nvim",
    "onsails/lspkind.nvim",
    "rgroli/other.nvim",
    "elihunter173/dirbuf.nvim",
    "karb94/neoscroll.nvim",
    "unblevable/quick-scope",
    "lewis6991/gitsigns.nvim",
    "github/copilot.vim",
    {'romgrk/barbar.nvim',
    dependencies = {
        'lewis6991/gitsigns.nvim', -- OPTIONAL: for git status
        'nvim-tree/nvim-web-devicons', -- OPTIONAL: for file icons
    },
    init = function() vim.g.barbar_auto_setup = false end,
    opts = {
        animation = true,
        insert_at_start = true,
    },
},
{"kylechui/nvim-surround",
event = "VeryLazy",
-- v4 sets its default mappings when the plugin loads; the visual-mode ones are
-- disabled here and rebound to `ys` in after/plugin/surround.lua
init = function() vim.g.nvim_surround_no_visual_mappings = true end,
  },
  {
      'nvim-telescope/telescope.nvim',
      dependencies = { 'nvim-lua/plenary.nvim' }
  },
  {
      "nvim-tree/nvim-tree.lua",
      lazy=false,
      dependencies = {
          "nvim-tree/nvim-web-devicons",
      },
  },
  {
      'windwp/nvim-autopairs',
      event = "InsertEnter",
      config = true
  },
  {
      'nvim-lualine/lualine.nvim',
      dependencies = { 'nvim-tree/nvim-web-devicons' }
  },
  {
      'stevearc/aerial.nvim',
      opts = {},
      -- Optional dependencies
      dependencies = {
          "nvim-treesitter/nvim-treesitter",
          "nvim-tree/nvim-web-devicons"
      },
  },
  {
      "folke/which-key.nvim",
      event = "VeryLazy",
      init = function()
          vim.o.timeout = true
          vim.o.timeoutlen = 300
      end,
      opts = {
          -- your configuration comes here
          -- or leave it empty to use the default settings
          -- refer to the configuration section below
      }
  },
  {
      "lukas-reineke/headlines.nvim",
      dependencies = "nvim-treesitter/nvim-treesitter",
      config = true, -- or `opts = {}`
  },
  {
      'neanias/everforest-nvim',
      lazy = false,
      priority = 1000,
  },
  {
      "folke/trouble.nvim",
      dependencies = { "nvim-tree/nvim-web-devicons" },
      opts = {},
  },
  {
      "startup-nvim/startup.nvim",
      requires = {"nvim-telescope/telescope.nvim", "nvim-lua/plenary.nvim"},
  },
  {
      'numToStr/Comment.nvim',
      lazy = false,
  },
  {
      'mawkler/modicator.nvim',
      dependencies = 'folke/tokyonight.nvim', -- Add your colorscheme plugin here
      init = function()
          -- These are required for Modicator to work
          vim.o.cursorline = true
          vim.o.number = true
          vim.o.termguicolors = true
      end
  },
  {
      "christoomey/vim-tmux-navigator",
      cmd = {
          "TmuxNavigateLeft",
          "TmuxNavigateDown",
          "TmuxNavigateUp",
          "TmuxNavigateRight",
          -- "TmuxNavigatePrevious",
      },
      keys = {
          -- The <C-U> from upstream's README belongs with a `:` mapping, where it
          -- clears a count prefix; inside <cmd> it is a literal 0x15 and the ex
          -- command becomes `^UTmuxNavigateLeft` (E492). Harmless today only
          -- because the plugin's own plugin/tmux_navigator.vim mapping wins after
          -- load, but there is no reason to keep the landmine.
          { "<c-h>", "<cmd>TmuxNavigateLeft<cr>" },
          { "<c-j>", "<cmd>TmuxNavigateDown<cr>" },
          { "<c-k>", "<cmd>TmuxNavigateUp<cr>" },
          { "<c-l>", "<cmd>TmuxNavigateRight<cr>" },
          -- { "<c-\\>", "<cmd><C-U>TmuxNavigatePrevious<cr>" },
      },
  },
  {
      'akinsho/toggleterm.nvim',
      version = "*",
      config = true
  },
  {
      "folke/noice.nvim",
      event = "VeryLazy",
      dependencies = {
          -- if you lazy-load any plugin below, make sure to add proper `module="..."` entries
          "MunifTanjim/nui.nvim",
          -- OPTIONAL:
          --   `nvim-notify` is only needed, if you want to use the notification view.
          --   If not available, we use `mini` as the fallback
          "rcarriga/nvim-notify",
      }
  },
  {
      "folke/zen-mode.nvim",
      opts = {}
  },
  {
      "folke/todo-comments.nvim",
      dependencies = { "nvim-lua/plenary.nvim" },
      opts = {}
  },
  {
      "folke/tokyonight.nvim",
      lazy = false,
      priority = 1000,
      opts = {},
  },
  {
      "lervag/vimtex",
      lazy = false,
      init = function()
          vim.g.vimtex_view_method = "zathura"
      end
  }
})

vim.opt.termguicolors = true
vim.cmd('colorscheme tokyonight')
