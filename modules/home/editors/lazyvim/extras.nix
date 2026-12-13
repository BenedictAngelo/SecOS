{
  lazyvim,
  ...
}:
{

  programs.lazyvim = {
    extras = {
      lang = {
        nix.enable = true;
        python = {
          enable = true;
          installDependencies = true; # Install ruff (formatter/linter)
          installRuntimeDependencies = true; # Install python3, pip
          config = ''
            return {
              "neovim/nvim-lspconfig",
              opts = {
                servers = {
                  pyright = {
                    settings = {
                      python = {
                        analysis = {
                          typeCheckingMode = "basic",
                        },
                      },
                    },
                  },
                },
              },
            }
          '';
        };
        rust = {
          enable = true;
          installDependencies = true; # Install rust-analyzer, rustfmt
          installRuntimeDependencies = false; # Don't install rustc/cargo (assume already present)
          config = ''
            return {
              "neovim/nvim-lspconfig",
              opts = {
                servers = {
                  rust_analyzer = {
                    settings = {
                      ["rust-analyzer"] = {
                        cargo = { features = "all" },
                        procMacro = {
                          ignored = {
                            leptos_macro = { "server" },
                          },
                        },
                      },
                    },
                  },
                },
              },
            }
          '';
        };
        clangd = {
          enable = true;
          installDependencies = true;
          installRuntimeDependencies = true;
        };
        go = {
          enable = true;
          installDependencies = true;
          installRuntimeDependencies = true;
        };
        typescript = {
          enable = true;
          installDependencies = true;
          installRuntimeDependencies = true;
        };
        json = {
          enable = true;
          installDependencies = true;
          installRuntimeDependencies = true;
        };
        tailwind = {
          enable = true;
          installDependencies = true;
          installRuntimeDependencies = true;
        };
        toml = {
          enable = true;
          installDependencies = true;
          installRuntimeDependencies = true;
        };
        markdown = {
          enable = true;
          installDependencies = true;
          installRuntimeDependencies = true;
        };
        yaml = {
          enable = true;
          installDependencies = true;
          installRuntimeDependencies = true;
        };
        sql = {
          enable = true;
          installDependencies = true;
          installRuntimeDependencies = true;
        };
        git = {
          enable = true;
          installDependencies = true;
          installRuntimeDependencies = true;
        };
        docker = {
          enable = true;
          installDependencies = true;
          installRuntimeDependencies = true;
        };
      };

      ai = {
        claudecode.enable = true;
      };
      coding = {
        yanky.enable = true;
      };
      dap = {
        core.enable = true;
      };
      editor = {
        dial.enable = true;
        snacks-picker.enable = true;
        snacks-explorer.enable = true;
        inc-rename.enable = true;
      };
      formatting = {
        prettier.enable = true;
        black.enable = true;
      };
      test = {
        core.enable = true;
      };
      ui = {
        dashboard-nvim.enable = true;
        edgy.enable = true;
        smear-cursor.enable = true;
      };
      util = {
        dot.enable = true;
        gh.enable = true;
        gitui.enable = true;
        mini-hipatterns.enable = true;
        project.enable = true;
      };
    };
  };
}
