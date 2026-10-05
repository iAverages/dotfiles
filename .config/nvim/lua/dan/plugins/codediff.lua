-- return {
--
--
-- }

return {
    {
        "esmuellert/codediff.nvim",
        cmd = "CodeDiff",
        keys = {
            { "<leader>gd", "<cmd>CodeDiff<cr>", desc = "open git diff" },
        },
        opts = {
            explorer = {
                initial_focus = "explorer",
            },
            keymaps = {
                view = {
                    toggle_explorer = "<leader>e",
                    focus_explorer = "<leader>E",
                    next_hunk = "<C-n>",
                    prev_hunk = "<C-p>",
                    next_file = "]f",
                    prev_file = "[f",
                },
            },
        },
    },
    {

        "nicolasgb/jj.nvim",
        version = "*",
        config = function()
            require("jj").setup({
                diff = {
                    -- "native" - Built-in split diff using Neovim's diff mode (default)
                    -- "diffview" - Use diffview.nvim plugin (requires diffview.nvim)
                    -- "codediff" - Use codediff.nvim plugin (requires codediff.nvim)
                    backend = "codediff",
                },
            })
        end,
    },
}
