local M = {}

local function move_cursor(direction)
  -- vim.fn.reg_recording() 返回当前正在录制的寄存器名称,为空表示没在录制
  -- vim.fn.reg_executing() 返回当前正在执行的寄存器名称,为空表示没在执行
  if vim.fn.reg_recording() == '' and vim.fn.reg_executing() == '' then
    return 'g' .. direction
  else
    return direction
  end
end

-- local function scroll_move(key)
--   -- 检查是否在录制或执行宏
--   if vim.fn.reg_recording() == '' and vim.fn.reg_executing() == '' then
--     return key .. 'zz'
--   else
--     return key
--   end
-- end

-- local function scroll_down_and_center()
--     vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<C-d>zz", true, false, true), "n", true)
-- end
--
-- local function scroll_up_and_center()
--     vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<C-u>zz", true, false, true), "n", true)
-- end

M.general = {
  n = {
    ["<Esc>"] = { ":noh <CR>", "clear highlights" },

    ["r"] = { "<cmd> redo <CR>", "redo" },

    ["j"] = { function() return move_cursor('j') end, "move cursor j", opts = {expr = true, remap = true, nowait = true} },
    ["k"] = { function() return move_cursor('k') end, "move cursor j", opts = {expr = true, remap = true, nowait = true} },
    ["<Down>"] = { function() return move_cursor('j') end, "move cursor j", opts = {expr = true, remap = true, nowait = true} },
    ["<Up>"] = { function() return move_cursor('k') end, "move cursor j", opts = {expr = true, remap = true, nowait = true} },

    [";"] = { ":", "enter command mode", opts = { nowait = true } },

    -- ["<C-d>"] = {function () scroll_down_and_center() end, "center", opts = { nowait = true, noremap = true, silent = true } },
    -- ["<C-u>"] = {function () scroll_up_and_center() end , "center", opts = { nowait = true, noremap=true, silent=true } },


    ["<leader>cy"] = { "<cmd> %y+ <CR>", "copy whole file" },

    ["zc"] = { ":call VSCodeNotify('editor.fold')<CR>", "fold", opts = { silent = true} },

    ["zo"] = { ":call VSCodeNotify('editor.unfold')<CR>", "fold", opts = { silent = true} },

    ["H"] = { ":call VSCodeNotify('workbench.action.previousEditor')<CR>", "previousEditor", opts = { silent = true} },

    ["L"] = { ":call VSCodeNotify('workbench.action.nextEditor')<CR>", "nextEditor", opts = { silent = true} },

    ["<leader>x"] = { ":call VSCodeNotify('workbench.action.closeActiveEditor')<CR>", "closeActiveEditor", opts = { silent = true} },

    ["<leader>cx"] = { ":call VSCodeNotify('workbench.action.closeAllEditors')<CR>", "closeAllEditor", opts = { silent = true} },

    ["<leader>e"] = { ":call VSCodeNotify('workbench.view.explorer')<CR>", "showExplorer", opts = { silent = true } },
  },

  v = {
    ["j"] = { function() return move_cursor('j') end, "move cursor j", opts = {expr = true, remap = true, nowait = true} },
    ["k"] = { function() return move_cursor('k') end, "move cursor j", opts = {expr = true, remap = true, nowait = true} },
    ["<Down>"] = { function() return move_cursor('j') end, "move cursor j", opts = {expr = true, remap = true, nowait = true} },
    ["<Up>"] = { function() return move_cursor('k') end, "move cursor j", opts = {expr = true, remap = true, nowait = true} },
  },

  x = {
    ["j"] = { function() return move_cursor('j') end, "move cursor j", opts = {expr = true, remap = true, nowait = true} },
    ["k"] = { function() return move_cursor('k') end, "move cursor j", opts = {expr = true, remap = true, nowait = true} },
    ["<Down>"] = { function() return move_cursor('j') end, "move cursor j", opts = {expr = true, remap = true, nowait = true} },
    ["<Up>"] = { function() return move_cursor('k') end, "move cursor j", opts = {expr = true, remap = true, nowait = true} },
    -- Don't copy the replaced text after pasting in visual mode
    -- https://vim.fandom.com/wiki/Replace_a_word_with_yanked_text#Alternative_mapping_for_paste
    ["p"] = { 'p:let @+=@0<CR>:let @"=@0<CR>', "dont copy replaced text", opts = { silent = true } },
  },
}

M.hop = {
  plugin = true,
  n = {
    ["<leader>s"] = {
      function()
        require('hop').hint_patterns()
      end,
      "HopPattern",
      opts = { silent = true, nowait = true }
    },
    ["<leader>j"] = {
      function()
        require('hop').hint_lines_skip_whitespace({
          -- direction = require'hop.hint'.HintDirection.AFTER_CURSOR,
        })
      end,
      "HopLineStart",
      opts = { silent = true, nowait = true }
    },
    ["<leader>l"] = {
      function()
        require('hop').hint_lines({
          -- direction = require'hop.hint'.HintDirection.AFTER_CURSOR,
        })
      end,
      "HopLine",
      opts = { silent = true, nowait = true }
    },
    ["<leader>m"] = {
      function()
        require('hop').hint_words()
      end,
      "HopWord",
      opts = { silent = true, nowait = true }
    },
    ["<leader>k"] = {
      function()
        require('hop').hint_words({
          hint_position = require'hop.hint'.HintPosition.END
        })
      end,
      "HopWordEnd",
      opts = { silent = true, nowait = true }
    },
  },
}

-- M.easymotion = {
--   n = {
--       ["<leader>j"] = { '<Plug>(easymotion-bd-jk)', 'easymotion-j', opts = {noremap = true, nowait = true} },
--       ["<leader>k"] = { '<Plug>(easymotion-bd-e)', 'easymotion-k', opts = {noremap = true, nowait = true} },
--       ["<leader>m"] = { '<Plug>(easymotion-bd-w)', 'easymotion-w', opts = {noremap = true, nowait = true} },
--       ["<leader>s"] = { '<Plug>(easymotion-s)', 'easymotion-s', opts = {noremap = true, nowait = true} },
--       ["<leader>n"] = { '<Plug>(easymotion-next)', 'easymotion-next', opts = {noremap = true, nowait = true} },
--       ["<leader>N"] = { '<Plug>(easymotion-prev)', 'easymotion-prev', opts = {noremap = true, nowait = true} },
--   }
-- }


return M
