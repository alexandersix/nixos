# MacBook Pro • nix-darwin setup

Apple Silicon Mac (short username alexandersix), sharing the desktop’s existing 26.11 Nixpkgs and Home Manager lock. No system activation is performed by this PR.

## First boot

1. Confirm iCloud Photos and Obsidian Sync are complete, 1Password works on another device, and test opening an archive from your recovery folder before erasing.
2. Finish macOS Setup Assistant with short username alexandersix. Keep built-in zsh, normal administrator account, FileVault, and recovery credentials.
3. Install Apple's Command Line Tools if needed: xcode-select --install.
4. Install Determinate Nix using https://docs.determinate.systems/getting-started/individuals/. The flake intentionally sets nix.enable = false.
5. Install Homebrew via https://brew.sh/ (native Apple Silicon path /opt/homebrew). Sign into the Mac App Store before activation. FCP, Brother iPrint&Scan, and Okta Verify are declared with your previously installed App Store IDs. If the App Store step blocks activation, comment out the app-store.nix import and reinstall those manually from Purchased. Do not buy a new FCP subscription.
6. Install the official Mac Apple Silicon ARM64 Jagex Launcher from https://support.runescape.com/hc/en-gb/articles/360001313349-Recommended-specifications. Your old launcher 3.5.1 was native ARM64; the Homebrew cask still advertises the Intel installer. RuneLite is declared.
7. Install Corgi from https://github.com/tals/corgi. The Home Manager PATH includes ~/.local/bin. Your previous theme was animal_style; herdr remains an alternative.
8. Sign in to 1Password, Tailscale, Amp, Obsidian Sync, ChatGPT and other apps. Approve macOS permissions manually (DisplayLink screen recording, Logitech input/accessibility, Tailscale networking, Handy microphone, ChatGPT computer access). DisplayLink and Logi Options+ may require reboot. Open OrbStack to finish setup only when needed. Re-enroll Okta Verify through the approved organizational process, and re-add the Brother printer/scanner.

## Review and activate

From the repository root, test without applying:

    nix flake check --no-build
    nix build .#darwinConfigurations.macbook-pro.system --dry-run
    nix build .#darwinConfigurations.macbook-pro.system --no-link

When ready on the freshly installed Mac:

    sudo nix run nix-darwin/nix-darwin-26.11#darwin-rebuild -- switch --flake .#macbook-pro

Later updates:

    nix flake update
    darwin-rebuild build --flake .#macbook-pro
    sudo darwin-rebuild switch --flake .#macbook-pro

Rollback:

    darwin-rebuild --list-generations
    sudo darwin-rebuild --rollback

Nix rollback does not undo Homebrew installs, app updates, mutable files, or macOS permissions. Keep a known-good system generation. Do not set Homebrew cleanup to zap, enable automatic destructive GC, or change account/sudo/FileVault/SIP settings while experimenting.

## App and development modules

- modules/darwin/apps.nix: daily applications, communication, peripherals, and utilities, including DisplayLink for the Prompter and Alacritty instead of Ghostty (installed through Nix, not the disabled Homebrew cask). ChatGPT is the replacement for the discontinued Codex desktop cask; the CLI is separately installed via Nix.
- modules/darwin/dev.nix: Amp, OrbStack, TablePlus, Zed.
- modules/darwin/creative.nix: unified Affinity, Figma, ImageOptim, HandBrake.
- modules/darwin/app-store.nix: Final Cut Pro (existing purchased app), Brother iPrint&Scan, Okta Verify; needs Apple Account sign-in/entitlement. The Mac App Store may offer the latest compatible version.
- modules/darwin/production.nix: OPTIONAL OBS, Elgato Camera Hub, Elgato Control Center, Loopback. Uncomment its import in darwin.nix to enable.
- modules/home/common.nix: portable Zsh, Git, Neovim, core file/search CLI, editor settings, bat/eza and aliases; Starship is Mac-only.
- modules/home/dev.nix: portable GH CLI, lazygit, Alejandra, and direnv. Mac uses the pinned stable Codex CLI; Linux retains its existing unstable Codex.

No tmux, local Node/Go/Rust/PHP toolchains, Herd, database services, or destructive cleanup. OrbStack is present at your request; it need not run at startup. Project-specific runtimes belong in project devShells or remote environments. Restore data selectively from the verified Drive backup.

## Neovim config

The existing private Neovim repository is also usable on macOS. Once GitHub
authentication is ready, clone it to the same logical location and link it
without replacing any existing configuration:

    mkdir -p ~/dotfiles ~/.config
    gh repo clone alexandersix/nvim ~/dotfiles/nvim
    test -e ~/.config/nvim || test -L ~/.config/nvim || ln -s ~/dotfiles/nvim ~/.config/nvim

Do not run the Linux setup app on macOS; it manages Linux hardware and can
override the desktop host configuration.

## Shared configuration

Both machines are outputs of this flake. The desktop stays on its existing pinned
26.11 release (and retains its original 26.05 stateVersion). Mac shares those
same package and Home Manager inputs. No independent upgrade or downgrade is
required. Both hosts use the same Alacritty TOML and Iosevka Fixed font. The
desktop keeps its Noctalia-driven writable theme; the Mac uses a static copy of
the existing theme. Linux-only services, hardware, Mango, Noctalia, private
application setup and language runtimes remain isolated.

Build the desktop on the Framework with:
    nix build .#nixosConfigurations.desktop.config.system.build.toplevel --no-link

References: https://github.com/nix-darwin/nix-darwin • https://nix-community.github.io/home-manager/nix-flakes/nix-darwin.html • https://docs.determinate.systems/guides/nix-darwin/

## Validation

See the draft PR for exact validation results. A successful system build does not
test app logins, Homebrew and Mac App Store installation, or macOS permissions.
