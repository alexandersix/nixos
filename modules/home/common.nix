# Portable settings used by both hosts. Linux-only services, shell aliases,
# graphical environment, and project-specific toolchains stay with Linux.
{
  lib,
  pkgs,
  ...
}: {
  home.packages = with pkgs; [
    curl
    fd
    jq
    ripgrep
    unzip
    wget
    neovim
  ];
  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };

  programs = {
    bat.enable = true;
    eza.enable = true;
    git = {
      enable = true;
      lfs.enable = true;
      settings = {
        user = {
          name = "Alexander Six";
          email = "alexanderhsix@gmail.com";
        };
        init.defaultBranch = "main";
        pull.rebase = true;
        push.autoSetupRemote = true;
        core.editor = "nvim";
      };
    };

    zsh = {
      enable = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;
      # Keep the existing Linux ordering after the direnv hook.
      initContent = lib.mkOrder 1050 ''
        export PATH="$HOME/.local/bin:$PATH"
        bindkey -M viins '^R' history-incremental-search-backward
      '';
      shellAliases = {
        c = "clear";
        cat = "bat";
        ga = "git add";
        gl = "git pull";
        glog = "git log --oneline --graph";
        gp = "git push";
        ll = "eza -la";
        ls = "eza";
        gs = "git status";
        gst = "git status";
        vi = "nvim";
        vim = "nvim";
      };
    };

    zoxide = {
      enable = true;
      enableZshIntegration = true;
      options = ["--cmd" "cd"];
    };
  };
}
