# Shared development conveniences; full local toolchains stay in the
# Linux configuration and project-specific devShells.
{pkgs, ...}: {
  home.packages = with pkgs; [
    gh
    lazygit
    alejandra
  ];
  programs = {
    direnv = {
      enable = true;
      nix-direnv.enable = true;
    };
  };
}
