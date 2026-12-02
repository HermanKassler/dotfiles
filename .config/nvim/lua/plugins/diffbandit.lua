return {
  {
    'CoreyKaylor/diffbandit.nvim',
    cmd = {
      'DiffBandit',
      'DiffBanditBuffers',
      'DiffBanditFolderDiff',
      'DiffBanditGit',
      'DiffBanditGitCurrent',
      'DiffBanditCommitPanel',
      'DiffBanditGitMenu',
      'DiffBanditGitLog',
      'DiffBanditGitCommit',
      'DiffBanditGitCompare',
      'DiffBanditGitCheckout',
      'DiffBanditMerge',
    },
    opts = {},
    config = function()
      require('diffbandit').setup {
        diff = {
          ignore_whitespace = false,
        },
        git = {
          panel = {
            keys = {
              toggle_stage = '<leader>hs',
            },
          },
        },
        actions = {
          keys = {
            toggle_stage = '<leader>hs',
          },
          staged_indicator = {
            unstaged = '□',
            staged = '▣',
          },
        },
      }
    end,
  },
}
