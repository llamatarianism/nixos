{ pkgs, lib, inputs, ... }:
{
  imports = [ inputs.nvf.nixosModules.default ];
  programs.nvf = {
    enable = true;
    settings = {
      vim = {
        extraPlugins = with pkgs.vimPlugins; {
          vim-racket = {
            package = vim-racket;
          };
          conjure = {
            package = conjure;
            setup = ''
              vim.g["conjure#log#hud#width"] = 0.2
              vim.g["conjure#log#hud#height"] = 0.1
            '';
          };
          fterm = {
            package = FTerm-nvim;
            setup = "require('FTerm').setup({ border = 'rounded', })";
          };
          gruvbox-material = {
            package = gruvbox-material;
            setup = "vim.cmd(\"colorscheme gruvbox-material\")";
          };
          tidal-nvim = {
            package = pkgs.vimUtils.buildVimPlugin {
              pname = "tidal-nvim";
              version = "unstable";
              src = inputs.tidal-nvim;
            };
            setup = ''
              require("tidal").setup({
                boot = {
                  tidal = {
                    cmd = "tidal-cycles",
                    args = {
                      "-v0",
                    },
                    file = vim.api.nvim_get_runtime_file("bootfiles/BootTidal.hs", false)[1],
                    enabled = true,
                  },
                  sclang = {
                    cmd = "sclang",
                    args = {},
                    file = vim.api.nvim_get_runtime_file("bootfiles/BootSuperDirt.scd", false)[1],
                    enabled = false,
                  },
                  split = "v",
                },
                mappings = {
                  send_line = { mode = { "i", "n" }, key = "<S-CR>" },
                  send_visual = { mode = { "x" }, key = "<S-CR>" },
                  send_block = { mode = { "i", "n", "x" }, key = "<M-CR>" },
                  send_node = { mode = "n", key = "<leader><CR>" },
                  send_silence = { mode = "n", key = "<leader>d" },
                  send_hush = { mode = "n", key = "<leader><Esc>" },
                },
                selection_highlight = {
                  highlight = { link = "IncSearch" },
                  timeout = 150,
                },
              })
            '';
          };
        };

        globals = {
          mapLeader = " ";
          gruvbox_material_better_performance = 1;
          gruvbox_material_background = "hard";
          gruvbox_material_foreground = "mix";
        };

        opts = {
          termguicolors = true;
          tabstop = 4;
          softtabstop = 4;
          shiftwidth = 4;
          expandtab = true;
          clipboard = "unnamedplus";
        };

        autocmds = [
          {
            event = [ "FileType" ];
            pattern = [ "nix" ];
            callback = lib.generators.mkLuaInline ''
              function()
                vim.opt_local.tabstop = 2
                vim.opt_local.shiftwidth = 2
                vim.opt_local.softtabstop = 2
                vim.opt_local.expandtab = true
              end
            '';
          }
          {
            event = [ "VimEnter" ];
            callback = lib.generators.mkLuaInline ''
               function(data)
                 if vim.fn.isdirectory(data.file) == 1 then
                   vim.cmd.cd(data.file)
                   require("nvim-tree.api").tree.open()
                 end
               end
            '';
          }
        ];

        visuals = {
          rainbow-delimiters.enable = true;
        };

        filetree.nvimTree = {
          enable = true;
          openOnSetup = false;
          setupOpts = {
            disable_netrw = true;
            hijack_netrw = true;
          };
        };

        telescope = {
          enable = true;
          extensions = [
            {
              name = "fzf";
              packages = [ pkgs.vimPlugins.telescope-fzf-native-nvim ];
              setup = { fzf = { fuzzy = true; }; };
            }
          ];
        };

        ui.nvim-highlight-colors.enable = true;
        autopairs.nvim-autopairs.enable = true;

        visuals.nvim-web-devicons.enable = true;
        visuals.nvim-web-devicons.setupOpts.color_icons = false;
        statusline.lualine = {
          enable = true;
          setupOpts = {
            sections = {
              lualine_a = [ "mode" ];
              lualine_b = [ "branch" "diff" "diagnostics" ];
              lualine_c = [ "filename" ];
              lualine_x = [ "filetype" ];
              lualine_y = [ "progress" ];
              lualine_z = [ "location" ];
            };
            options = {
              component_separators = {
                left = "";
                right = "";
              };
              section_separators = {
                left = "";
                right = "";
              };
            };
          };
        };

        treesitter = {
          enable = true;
          highlight.enable = true;
          indent.enable = false;
          grammars = with pkgs.vimPlugins.nvim-treesitter.builtGrammars; [
            ron
            racket
          ];
        };

        languages = {
          nix = {
            enable = true;
            treesitter.enable = true;
          };
          
          clang = {
            enable = true;
            treesitter.enable = true;
            lsp.enable = true;
          };

          clojure = {
            enable = true;
            treesitter.enable = true;
            lsp.enable = true;
          };
        };

        lsp = {
          enable = true;
          servers.racket_langserver = {
            enable = true;
            cmd = [ "${lib.getExe pkgs.racket}" "--lib" "racket-langserver" ];
            filetypes = [ "racket" ];
          };
        };

        lineNumberMode = "relNumber";

        keymaps = [
          {
            key = "<leader>e";
            mode = "n";
            silent = true;
            action = ":NvimTreeToggle<CR>";
          }
          {
            key = "<leader>q";
            mode = "n";
            silent = true;
            action = "<CMD>lua require('FTerm').toggle()<CR>";
          }
        ];
      };
    };
  };
}
