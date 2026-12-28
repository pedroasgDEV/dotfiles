return {
  "hat0uma/csvview.nvim",
  cmd = { "CsvViewEnable", "CsvViewDisable", "CsvViewToggle" },
  keys = {
    -- Atalho prático para ativar/desativar a visualização em tabela
    { "<leader>t", "<cmd>CsvViewToggle<cr>", desc = "Toggle CSV View" },
  },
  opts = {
    parser = {
      -- Ignora linhas que começam com # (útil para anotações no topo do arquivo)
      comments = { "#" },
    },
    view = {
      -- Define o modo de exibição. "border" adiciona linhas divisórias virtuais
      display_mode = "border",
      
      -- Tenta detectar a linha do cabeçalho automaticamente.
      -- (Também é possível passar um número inteiro, ex: 1, se o cabeçalho for sempre a primeira linha)
      header_lnum = true, 
      
      -- Configura o cabeçalho fixo no topo da janela
      sticky_header = {
        enabled = true,
        separator = "─", -- Define a linha que separa o cabeçalho fixo do restante dos dados
      },
    },
  },
}
