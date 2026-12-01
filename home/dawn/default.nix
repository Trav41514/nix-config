{ inputs, config, pkgs, lib, ... }:
{
  home.stateVersion = "26.05";

  home.username = "dawn";
  home.homeDirectory = "/home/dawn";
  home.sessionPath = [
    "$HOME/.local/bin"
  ];

  # Packages to be installed no matter what system I am on
  home.packages = with pkgs; [
    vscodium.fhs
    sublime4
    sublime-merge
    kitty
    wireshark
    filezilla
    steam
    vlc
    ghidra
  ];

  imports = [
    inputs.nixdatifier.homeManagerModules.default
    inputs.nixcord.homeModules.nixcord
  ];

  programs.home-manager.enable = true;

  programs.zsh = {
    enable = true;

    autosuggestion.enable = false;
    enableCompletion = true;

    history = {
      path = "$XDG_STATE_HOME/zsh/history";
      size = 1000;
      save = 1000;
    };

    sessionVariables = {
      PAGER  = "less";
      VISUAL = "nvim";
      EDTIOR = "nvim";
    };

    shellAliases = {
      "cd"   = "z";
      "cdi"  = "zi";
      "ls"   = "eza --color=auto";
      "la"   = "eza --color=auto -la";
      "grep" = "rg --color=auto";
    }

    initContent = let
      zshKeyBindings = lib.mkOrder 1000 ''
        bindkey    "^[[H"   beginning-of-line   # [Home]
        bindkey    "^[[F"   end-of-line         # [End]
        bindkey    "^[[3~"  delete-char         # [Del]
        bindkey -s "^[[5~"  ""                  # [Pg Up] (do nothing)
        bindkey -s "^[[6~"  ""                  # [Pg Dn] (do nothing)
      '';
      zshShellAddons = lib.mkOrder 1500 ''
        eval "$(starship init zsh)"
        eval "$(zoxide init zsh)"
        eval "$(fzf --zsh)"
      '';
    in lib.mkMerge [
      zshKeyBindings
      zshShellAddons
    ];
  }

  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "Dawn";
        email = "waking_dawn@outlook.com";
      };
    };
  };

  programs.nixdatifier = {
    enable = true;
    autostart = true;
  };

  programs.nh = {
    enable = true;
    flake = "/home/dawn/Projects/nix-config";
    clean.enable = true;
    clean.extraArgs = "--keep 5 --keep-since 3d";
  };

  programs.neovim = {
    enable = true;
  };

  programs.firefox = {
    enable = true;
  };

  programs.nixcord = {
    enable = true;
    user = "dawn";
    discord = {
      enable = true;
      openASAR.enable = true;
      vencord.enable = true;
      krisp.enable = true;
    };
    config.plugins = {
      betterGifPicker.enable = true;
      betterYoutubeEmbeds.enable = true;
      characterCounter.enable = true;
      clearUrls.enable = true;
      crashHandler.enable = true;
      fixImagesQuality.enable = true;
      iLoveSpam.enable = true;
      memberCount.enable = true;
      messageLogger.enable = true;
      readAllNotificationsButton.enable = true;
      relationshipNotifier.enable = true;
      shikiCodeblocks.enable = true;
      showHiddenThings.enable = true;
      userMessagesPronouns.enable = true;
      usrbg.enable = true;
      volumeBooster.enable = true;
      webScreenShareFixes.enable = true;
    };
  };
}