return {
  'stevearc/conform.nvim',
  event = 'BufWritePre',
  config = function()
    require('conform').setup({
      formatters_by_ft = {
        python = { 'black' },
        javascript = { 'prettier' },
        typescript = { 'prettier' },
        java = { 'google-java-format' },
        lua = { 'stylua' },
        html = { 'prettier' },
        css = { 'prettier' },
        json = { 'prettier' },
      },
      format_on_save = {
        timeout_ms = 500,
        lsp_format = 'fallback',
      },
    })
  end,
}
