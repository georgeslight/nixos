{ pkgs, ... }:

{
  programs.nvf = {
    enable = true;
    # Your settings need to go into the settings attribute set
    # most settings are documented in the appendix
    settings = {
      vim.theme = {
        enable = true;
        name = "tokyonight";
        style = "night";
      };
      vim.viAlias = false;
      vim.vimAlias = true;
      vim.lsp = {
        enable = true;
      };

      vim.languages = {
        nix.enable = true;
        go.enable = true;
      };

      vim.mini = {
        align.enable = true;
        jump.enable = true;
        statusline.enable = true;
        pairs.enable = true;
        icons.enable = true;
        surround.enable = true;
        bracketed.enable = true;
        pick.enable = true;
      };

      # Popup helper
      vim.binds.whichKey = {
        enable = true;
        setupOpts = {
          preset = "helix";
        };
      };

      vim.keymaps = [
        {
          key = "<leader>f";
          action = "<cmd>Pick files<CR>";
          mode = "n";
          desc = "Find file";
        }
        {
          key = "<leader>/";
          action = "<cmd>Pick grep<CR>";
          mode = "n";
          desc = "Live grep";
        }
        {
          key = "<leader>b";
          action = "<cmd>Pick buffers<CR>";
          mode = "n";
          desc = "Buffers";
        }
        # {
        #   key = "<leader>j";
        #   action = "<cmd>Pick jumplist<CR>";
        #   mode = "n";
        #   desc = "Jumplist";
        # }
        # {
        #   key = "<leader>fr";
        #   action = "<cmd>Pick oldfiles<CR>";
        #   mode = "n";
        #   desc = "Recent files";
        # }
      ];
      # vim.telescope = {
      #   enable = true;
      #   keymaps = {
      #     "<leader>ff" = "find_files";
      #     "<leader>fg" = "live_grep";
      #     "<leader>fb" = "buffers";
      #     "<leader>fr" = "oldfiles";
      #   };
      # };
    };
  };
}
