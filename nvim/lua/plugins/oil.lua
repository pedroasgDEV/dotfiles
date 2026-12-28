return {
  'stevearc/oil.nvim',
  opts = {
    delete_to_trash = true,
    
    view_options = {
      show_hidden = true,
    },
  },
  dependencies = { 
    { "nvim-mini/mini.icons", opts = {} },
    { "malewicz1337/oil-git.nvim" },
  },
  lazy = false,
}
