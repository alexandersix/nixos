{
  lib,
  stdenvNoCC,
  fetchurl,
  makeBinaryWrapper,
  versionCheckHook,
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "laravel-cli";
  version = "0.4.2";

  src = fetchurl {
    url = "https://github.com/laravel/cli-releases/releases/download/v${finalAttrs.version}/laravel-cli-x86_64-unknown-linux-musl.tar.xz";
    hash = "sha256-Vpk5jLgR9tqBPqoYauiPEkgU254BY7w4QfpEWDQjhfs=";
  };

  nativeBuildInputs = [makeBinaryWrapper];
  dontBuild = true;

  installPhase = ''
    runHook preInstall
    install -Dm755 laravel "$out/bin/laravel"
    install -Dm644 LICENSE.md "$out/share/licenses/laravel-cli/LICENSE.md"
    # Use the CLI's update guard because the executable is managed by Nix.
    wrapProgram "$out/bin/laravel" --set LARAVEL_CLI_UPDATE_ATTEMPTED 1
    runHook postInstall
  '';

  nativeInstallCheckInputs = [versionCheckHook];
  doInstallCheck = true;

  meta = {
    description = "Laravel CLI for creating and running PHP, Rust, and Go applications";
    homepage = "https://github.com/laravel/cli-releases";
    license = lib.licenses.mit;
    mainProgram = "laravel";
    platforms = ["x86_64-linux"];
    sourceProvenance = [lib.sourceTypes.binaryNativeCode];
  };
})
