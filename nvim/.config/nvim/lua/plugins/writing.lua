-- ============================================================================
-- Separate Neovim writing module (writing.lua)
-- Combines render-markdown.nvim with prose, focus, editing, outlining,
-- and Pandoc export plugins.
-- ============================================================================

local prose_ft = { "markdown", "pandoc", "text" }

-- Prose-friendly buffer/window defaults
vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.breakindent = true
vim.opt.spelllang = "en_us"

return {
  -- Existing Markdown rendering setup
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown", "pandoc" },
    opts = {
      heading = {
        enabled = true,
        backgrounds = {
          "none",
          "none",
          "none",
          "none",
          "none",
          "none",
        },
      },

      code = {
        enabled = true,
        highlight = "none",
        border = "none",
      },

      bullet = {
        enabled = false,
      },

      pipe_table = {
        enabled = false,
      },

      anti_conceal = {
        enabled = false,
      },

      sign = {
        enabled = false,
      },
    },
  },

  -- 1. Distraction-Free & Text Wrapping
  {
    "preservim/vim-pencil",
    ft = prose_ft,
    init = function()
      vim.g["pencil#wrapModeDefault"] = "soft" -- "soft" or "hard"
      vim.g["pencil#textwidth"] = 80
      vim.g["pencil#joinspaces"] = 0
    end,
    config = function()
      vim.api.nvim_create_autocmd("FileType", {
        pattern = prose_ft,
        callback = function()
          vim.cmd("PencilSoft")
        end,
      })
    end,
  },

  {
    "junegunn/goyo.vim",
    cmd = "Goyo",
    dependencies = { "junegunn/limelight.vim" },
    keys = {
      { "<leader>gz", "<cmd>Goyo<cr>", desc = "Toggle Goyo distraction-free mode" },
    },
    init = function()
      vim.g.goyo_width = 84
      vim.g.goyo_height = "90%"
    end,
    config = function()
      vim.api.nvim_create_autocmd("User", {
        pattern = "GoyoEnter",
        callback = function()
          vim.cmd("Limelight")
        end,
      })
      vim.api.nvim_create_autocmd("User", {
        pattern = "GoyoLeave",
        callback = function()
          vim.cmd("Limelight!")
        end,
      })
    end,
  },

  {
    "junegunn/limelight.vim",
    cmd = { "Limelight", "Limelight!" },
    keys = {
      { "<leader>gl", "<cmd>Limelight!!<cr>", desc = "Toggle Limelight paragraph focus" },
    },
    init = function()
      vim.g.limelight_conceal_ctermfg = 240
      vim.g.limelight_conceal_guifg = "#6c7086"
      vim.g.limelight_paragraph_span = 1
    end,
  },

  -- 2. Editing, Spelling & Style
  {
    "reedes/vim-lexical",
    ft = prose_ft,
    init = function()
      vim.g["lexical#spell"] = 1
      vim.g["lexical#thesaurus"] = 1
    end,
  },

  {
    "reedes/vim-litecorrect",
    ft = prose_ft,
    config = function()
      vim.api.nvim_create_autocmd("FileType", {
        pattern = prose_ft,
        callback = function()
          vim.cmd("LiteCorrect")
        end,
      })
    end,
  },

  {
    "reedes/vim-wordy",
    ft = prose_ft,
    cmd = { "Wordy", "NextWordy", "PrevWordy" },
    keys = {
      { "<leader>ww", "<cmd>Wordy<cr>", desc = "Cycle Wordy style check" },
      { "<leader>wn", "<cmd>NextWordy<cr>", desc = "Next Wordy match" },
    },
  },

  {
    "dbmrq/vim-ditto",
    ft = prose_ft,
    cmd = { "Ditto", "DittoOn", "DittoOff", "DittoToggle" },
    keys = {
      { "<leader>wd", "<cmd>DittoToggle<cr>", desc = "Toggle repeated-word highlighting" },
    },
  },

  {
    "dense-analysis/ale",
    ft = prose_ft,
    init = function()
      vim.g.ale_linters_explicit = 1
      vim.g.ale_linters = {
        markdown = { "proselint", "writegood" },
        pandoc = { "proselint", "writegood" },
        text = { "proselint" },
      }
      vim.g.ale_lint_on_text_changed = "never"
      vim.g.ale_lint_on_insert_leave = 1
    end,
  },

  {
    -- Optional alongside ALE: requires LanguageTool setup/server if used
    "dpelle/vim-LanguageTool",
    ft = prose_ft,
    cmd = { "LanguageToolCheck", "LanguageToolClear" },
    keys = {
      { "<leader>lt", "<cmd>LanguageToolCheck<cr>", desc = "Run LanguageTool check" },
      { "<leader>lc", "<cmd>LanguageToolClear<cr>", desc = "Clear LanguageTool highlights" },
    },
  },

  -- 3. Outlining & Markdown / Pandoc Export
  {
    "vim-pandoc/vim-pandoc",
    ft = prose_ft,
    dependencies = { "vim-pandoc/vim-pandoc-syntax" },
    init = function()
      vim.g["pandoc#modules#disabled"] = { "bibliographies" }
      vim.g["pandoc#command#autoexec_command"] = ""
    end,
    keys = {
      { "<leader>pp", "<cmd>Pandoc pdf<cr>", desc = "Export current document to PDF" },
      { "<leader>pd", "<cmd>Pandoc docx<cr>", desc = "Export current document to DOCX" },
      { "<leader>ph", "<cmd>Pandoc html5<cr>", desc = "Export current document to HTML5" },
    },
  },

  {
    "vim-pandoc/vim-pandoc-syntax",
    ft = prose_ft,
    init = function()
      vim.g["pandoc#syntax#conceal#use"] = 1
    end,
  },

  {
    "vim-scripts/VOoM",
    ft = prose_ft,
    cmd = { "Voom", "VoomToggle" },
    keys = {
      { "<leader>vo", "<cmd>VoomToggle<cr>", desc = "Toggle VOoM outline pane" },
    },
  },
}
