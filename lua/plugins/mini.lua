return {
  {
    'nvim-mini/mini.nvim',
    version = false,
    config = function()
      -- Enable the modules you want
      require('mini.comment').setup()
      require('mini.diff').setup()
      require('mini.git').setup()
      require('mini.icons').setup()
      require('mini.statusline').setup()
      -- ... add more modules as needed
    end,
  },
}
