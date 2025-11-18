-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Copilot AI Assistant mappings under <space>a
local wk = require("which-key")

wk.add({
  { "<leader>a", group = "AI Assistant" },
  { "<leader>ad", "<cmd>CopilotChatDebugInfo<cr>", desc = "Debug Info" },
  { "<leader>ae", "<cmd>CopilotChatExplain<cr>", desc = "Explain code" },
  { "<leader>af", "<cmd>CopilotChatFixDiagnostic<cr>", desc = "Fix Diagnostic" },
  { "<leader>ah", function()
    local actions = require("CopilotChat.actions")
    require("CopilotChat.integrations.telescope").pick(actions.help_actions())
  end, desc = "Help actions" },
  { "<leader>ai", function()
    local input = vim.fn.input("Ask Copilot: ")
    if input ~= "" then
      vim.cmd("CopilotChat " .. input)
    end
  end, desc = "Ask input" },
  { "<leader>al", "<cmd>CopilotChatReset<cr>", desc = "Clear buffer and chat history" },
  { "<leader>am", "<cmd>CopilotChatCommit<cr>", desc = "Generate commit message for all changes" },
  { "<leader>aM", "<cmd>CopilotChatCommitStaged<cr>", desc = "Generate commit message for staged changes" },
  { "<leader>an", "<cmd>CopilotChatBetterNamings<cr>", desc = "Better Naming" },
  { "<leader>ap", function()
    local actions = require("CopilotChat.actions")
    require("CopilotChat.integrations.telescope").pick(actions.prompt_actions())
  end, desc = "Prompt actions" },
  { "<leader>aq", function()
    local input = vim.fn.input("Quick Chat: ")
    if input ~= "" then
      vim.cmd("CopilotChatBuffer " .. input)
    end
  end, desc = "Quick chat" },
  { "<leader>ar", "<cmd>CopilotChatReview<cr>", desc = "Review code" },
  { "<leader>aR", "<cmd>CopilotChatRefactor<cr>", desc = "Refactor code" },
  { "<leader>at", "<cmd>CopilotChatTests<cr>", desc = "Generate tests" },
  { "<leader>av", "<cmd>CopilotChatToggle<cr>", desc = "Toggle" },
})

-- Visual mode mappings for Copilot
wk.add({
  { "<leader>ap", ":lua require('CopilotChat.integrations.telescope').pick(require('CopilotChat.actions').prompt_actions({selection = require('CopilotChat.select').visual}))<CR>", desc = "Prompt actions", mode = "x" },
  { "<leader>av", ":CopilotChatVisual", desc = "Open in vertical split", mode = "x" },
  { "<leader>ax", ":CopilotChatInline<cr>", desc = "Inline chat", mode = "x" },
})
