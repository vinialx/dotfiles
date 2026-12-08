local executable = require("util.executable")

return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        jdtls = {
          mason = false,
          enabled = executable.has("jdtls"),

          root_markers = {
            {
              "pom.xml",
              "build.gradle",
              "build.gradle.kts",
              "mvnw",
              "gradlew",
            },
            ".git",
          },

          settings = {
            java = {
              signatureHelp = {
                enabled = true,
              },

              completion = {
                enabled = true,
              },

              inlayHints = {
                parameterNames = {
                  enabled = "all",
                },
              },
            },
          },
        },
      },
    },
  },

  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        java = { "google-java-format" },
      },

      formatters = {
        ["google-java-format"] = {
          condition = function()
            return executable.has("google-java-format")
          end,
        },
      },
    },
  },
}
