{pkgs, ...}: {
  imports = [
    ../../modules/home/common.nix
    ../../modules/home/dev.nix
    ../../modules/home/alacritty.nix
  ];

  home.stateVersion = "26.11";
  home.sessionPath = ["$HOME/.local/bin"];
  home.packages = [pkgs.codex];

  # The desktop uses its own dynamic Noctalia theme and no Starship.
  # On macOS use a static copy of the existing palette and a familiar prompt.
  programs.starship.enable = true;
  xdg.enable = true;
  xdg.configFile."alacritty/themes/noctalia.toml".source = ../../home/alacritty/themes/noctalia.toml;
}
