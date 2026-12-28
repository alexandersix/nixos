# Opt-in, import from darwin.nix only if you actually need content creation
# on this Mac. Licenses, privacy permissions, and assets require manual setup.
{
  homebrew.casks = [
    "obs"
    "elgato-camera-hub"
    "elgato-control-center"
    "loopback"
  ];
}
