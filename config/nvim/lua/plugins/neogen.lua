return {
    "danymat/neogen",
    version = "*",
    opts = {
        languages = {
            cpp = {
                template = {
                    annotation_convention = "doxygen",
                },
            },
            rust = {
                template = {
                    annotation_convention = "doxygen",
                }
            }
        },
    },
    keys = {
        { "<leader>cn",  function() require("neogen").generate() end,                   desc = "Annotate [C]ode ([N]eogen)" },
        { "<leader>cnc", function() require("neogen").generate({ type = "class" }) end, desc = "Annotate [C]ode ([N]eogen) [C]lass" },
        { "<leader>cnf", function() require("neogen").generate({ type = "func" }) end,  desc = "Annotate [C]ode ([N]eogen) [F]unction" },
        { "<leader>cnF", function() require("neogen").generate({ type = "file" }) end,  desc = "Annotate [C]ode ([N]eogen) [F]ile" },
        { "<leader>cnt", function() require("neogen").generate({ type = "type" }) end,  desc = "Annotate [C]ode ([N]eogen) [T]ype" }
    },
}
