{pkgs, ...}: {
  # Use Nix on both hosts. The Homebrew Alacritty cask has been disabled
  # because it fails Gatekeeper checks; do not bypass macOS security.
  home.packages = [pkgs.alacritty];

  # Preserve Linux’s existing force-managed file; do not overwrite an
  # existing conflicting local file on the Mac automatically.
  xdg.configFile."alacritty/alacritty.toml" = {
    force = pkgs.stdenv.hostPlatform.isLinux;
    source = ../../home/alacritty/alacritty.toml;
  };
}
