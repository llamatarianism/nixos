{ pkgs, lib, ... }:
{
  programs.nvf = {
    enable = true;
    settings = {
      vim = {
        extraPlugins = with pkgs.vimPlugins; {
          fterm = {
            package = FTerm-nvim;
            setup = "require('FTerm').setup({ border = 'rounded', })";
          };
          gruvbox-material = {
            package = gruvbox-material;
            setup = "vim.cmd(\"colorscheme gruvbox-material\")";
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
        ];

        filetree.nvimTree = {
          enable = true;
          openOnSetup = false;
        };
        ui.nvim-highlight-colors.enable = true;
        autopairs.nvim-autopairs.enable = true;

        visuals.nvim-web-devicons.enable = true;
        visuals.nvim-web-devicons.setupOpts.color_icons = false;
        statusline.lualine = {
          enable = true;
          setupOpts.sections = {
            lualine_a = [
              {
                "@1" = "mode";
                icons_enabled = true;
                separator = {
                  left = "";
                  right = "";
                };
              }
            ];
            lualine_x = [ "" ]; # disable LSP indicator
          };
        };

        treesitter = {
          enable = true;
          highlight.enable = true;
          grammars = with pkgs.vimPlugins.nvim-treesitter.builtGrammars; [
            ron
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
        };

        lineNumberMode = "number";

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

        theme = {
          enable = true;
          style = "dark";
        };
      };
    };
  };
}
