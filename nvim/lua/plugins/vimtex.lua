return {
  "lervag/vimtex",
  lazy = false, -- importante para carregar corretamente
  init = function()
    vim.g.vimtex_compiler_method = "latexmk"

    vim.g.vimtex_compiler_latexmk = {
      build_dir = "build",
      options = {
        "-pdf",
        "-interaction=nonstopmode",
        "-synctex=1",
        "-file-line-error",
      },
    }

    vim.g.vimtex_view_method = "zathura"

    vim.g.vimtex_quickfix_ignore_filters = {
      "LaTeX Warning: Label(s) may have changed",
    }

    vim.g.vimtex_complete_enabled = 1

    vim.opt.conceallevel = 1
  end,
}
