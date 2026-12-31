{pkgs, ...}: let
  username = import ./username.nix;
in {
  imports = [
    ../../modules/darwin/apps.nix
    ../../modules/darwin/dev.nix
    ../../modules/darwin/creative.nix
    ../../modules/darwin/app-store.nix
    # ../../modules/darwin/production.nix
  ];

  nixpkgs.hostPlatform = "aarch64-darwin";
  # Determinate Nix owns the daemon and Nix configuration.
  nix.enable = false;
  system.primaryUser = username;
  users.users.${username}.home = "/Users/${username}";
  system.stateVersion = 7;
  programs.zsh.enable = true;

  # Match the desktop's Alacritty font, with a Nerd Font fallback.
  fonts.packages = [
    (pkgs.iosevka-bin.override {variant = "SGr-IosevkaFixed";})
    pkgs.nerd-fonts.jetbrains-mono
  ];

  homebrew = {
    enable = true;
    onActivation = {
      cleanup = "none";
      autoUpdate = false;
      upgrade = false;
    };
  };

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    users.${username} = import ./home.nix;
  };
}
