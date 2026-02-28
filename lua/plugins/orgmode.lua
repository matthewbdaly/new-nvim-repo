return {
  {
    'nvim-orgmode/orgmode',
    event = 'VeryLazy',
    config = function()
      -- Setup orgmode
      require('orgmode').setup({
        org_agenda_files = '~/Dropbox/org/**/*',
        org_default_notes_file = '~/Dropbox/org/inbox.org',
        org_capture_templates = {
          l = {
            description = "Lecture note",
            template = "* %U %?\n",
            target = "~/Dropbox/org/inbox.org",
            headline = "Lectures"
          },
          r = {
            description = "Reading note",
            template = "* TODO %?\n %u",
            target = "~/Dropbox/org/inbox.org",
            headline = "Reading"
          },
          t = {
            description = "Task",
            template = "* TODO %?\nDEADLINE: %^t\n",
            target = "~/Dropbox/org/agenda.org",
            headline = "Tasks"
          }
        }
      })
      -- Experimental LSP support
      vim.lsp.enable('org')
    end,
  }
}
