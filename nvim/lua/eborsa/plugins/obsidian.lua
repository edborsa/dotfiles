-- The vault lives in the Johnny Decimal tree; the plugin only loads on machines that have it.
local vault = vim.fn.expand('~/Documents/00-09_System/04_Notes')

local M = {
  'epwalsh/obsidian.nvim',
  version = '*', -- recommended, use latest release instead of latest commit
  ft = 'markdown',
  -- Load on these commands too, so they work outside Markdown buffers.
  cmd = {
    'ObsidianToday',
    'ObsidianYesterday',
    'ObsidianTomorrow',
    'ObsidianDailies',
    'ObsidianNew',
    'ObsidianNewFromTemplate',
    'ObsidianTemplate',
    'ObsidianQuickSwitch',
    'ObsidianSearch',
  },
  cond = function()
    return vim.uv.fs_stat(vault) ~= nil
  end,
  -- Replace the above line with this if you only want to load obsidian.nvim for markdown files in your vault:
  -- event = {
  --   -- If you want to use the home shortcut '~' here you need to call 'vim.fn.expand'.
  --   -- E.g. "BufReadPre " .. vim.fn.expand "~" .. "/my-vault/*.md"
  --   -- refer to `:h file-pattern` for more examples
  --   "BufReadPre path/to/my-vault/*.md",
  --   "BufNewFile path/to/my-vault/*.md",
  -- },
  dependencies = {
    -- Required.
    'nvim-lua/plenary.nvim',

    -- see below for full list of optional dependencies 👇
  },
  opts = {
    workspaces = {
      {
        name = 'Notes',
        path = vault,
      },
    },
    completion = {
      nvim_cmp = true,
      min_chars = 2,
    },
    notes_subdir = '0_Inbox',
    -- Daily notes (:ObsidianToday) go to the inbox too, next to the existing ones.
    daily_notes = {
      folder = '0_Inbox',
    },
    new_notes_location = 'notes_subdir',
    wiki_link_func = function(opts)
      if opts.id == nil then
        return string.format('[[%s]]', opts.label)
      elseif opts.label ~= opts.id then
        return string.format('[[%s|%s]]', opts.id, opts.label)
      else
        return string.format('[[%s]]', opts.id)
      end
    end,

    note_frontmatter_func = function(note)
      -- This is equivalent to the default frontmatter function.
      local out = { tags = note.tags }

      -- `note.metadata` contains any manually added fields in the frontmatter.
      -- So here we just make sure those fields are kept in the frontmatter.
      if note.metadata ~= nil and not vim.tbl_isempty(note.metadata) then
        for k, v in pairs(note.metadata) do
          out[k] = v
        end
      end
      return out
    end,

    note_id_func = function(title)
      -- Zettelkasten IDs like the rest of the vault: '202611291430-my-new-note'.
      -- Without a title, 4 random uppercase letters take the place of the slug.
      local suffix = ''
      if title ~= nil then
        suffix = title:gsub(' ', '-'):gsub('[^A-Za-z0-9-]', ''):lower()
      else
        for _ = 1, 4 do
          suffix = suffix .. string.char(math.random(65, 90))
        end
      end
      return os.date('%Y%m%d%H%M') .. '-' .. suffix
    end,

    callbacks = {
      -- obsidian.nvim 3.9 has no default template, so new notes get Templates/note.md here.
      -- The hooks act only when a note's file doesn't exist yet, and never on daily notes (ID = date).
      post_setup = function(client)
        local function is_new(note)
          return note.path ~= nil and not note:exists() and not tostring(note.id):match('^%d%d%d%d%-%d%d%-%d%d$')
        end

        -- Writes to disk: picking "[[…]] (create)" from completion, :ObsidianLinkNew, :ObsidianExtractNote.
        local write_note = client.write_note
        client.write_note = function(self, note, opts)
          opts = opts or {}
          if opts.template == nil and is_new(note) then
            opts.template = 'note'
          end
          return write_note(self, note, opts)
        end

        -- Empty buffers for notes not on disk yet: following a [[link]] to a missing note, :ObsidianNew.
        -- Write the note from the template, then load it into the buffer.
        local write_note_to_buffer = client.write_note_to_buffer
        client.write_note_to_buffer = function(self, note, opts)
          opts = opts or {}
          local bufnr = opts.bufnr or 0
          if opts.template == nil and is_new(note) and require('obsidian.util').buffer_is_empty(bufnr) then
            note = self:write_note(note, { template = 'note' })
            vim.api.nvim_buf_call(bufnr, function()
              vim.cmd('silent edit!')
            end)
            return note
          end
          return write_note_to_buffer(self, note, opts)
        end
      end,
    },

    templates = {
      subdir = 'Templates',
      date_format = '%Y-%m-%d',
      time_format = '%H:%M',
      tags = '',
    },
  },
}

-- New note in 0_Inbox (asks for a title); the template comes from the post_setup callback above.
vim.keymap.set('n', '<leader>obn', '<cmd>ObsidianNew<CR>', { desc = 'Obsidian New Note' })
vim.keymap.set('n', '<leader>obfl', '<cmd>ObsidianFollowLink<CR>', { desc = 'Obsidian Follow Link' })

return M
