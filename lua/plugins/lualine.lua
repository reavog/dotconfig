return {
  'nvim-lualine/lualine.nvim',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  config = function()
    require('lualine').setup({
      sections = {
        lualine_a = { 'mode' },
        lualine_b = { 'branch', 'diff' },
        lualine_c = {
          { 'filename', path = 1 },
        },
        lualine_x = {
          {
            function()
              local venv = os.getenv('VIRTUAL_ENV')
              if venv then
                return '🐍 ' .. venv:match('([^/]+)$')
              end
              local pyenv = os.getenv('PYENV_VERSION')
              if pyenv then
                return '🐍 ' .. pyenv
              end
              return ''
            end,
          },
          'filetype',
        },
        lualine_y = { 'progress' },
        lualine_z = { 'location' },
      },
    })
  end,
}
