# Git and SSH sign-in without a terminal (NYX-APP-GIT-001). Nyx Git, editors and other
# apps run git with terminal prompts off, so a fresh account needs somewhere to keep
# passwords and tokens and a window to ask for them:
# - HTTPS: git's libsecret helper keeps what was typed in the Secret Service (oo7),
#   so it's asked for once.
# - Prompts: SSH_ASKPASS, which git also uses for its own username and password
#   prompts, opens a Nyx Prompt card (`nyx-prompt --askpass`).
# - SSH keys: OpenSSH's ssh-agent holds them and asks for a key's passphrase through
#   SSH_ASKPASS (`nyx-askpass`).
{
  lib,
  config,
  pkgs,
  ...
}:
let
  # Only the helper, from git's own source: gitFull would bring Subversion and Perl.
  credentialHelper = pkgs.stdenv.mkDerivation {
    pname = "git-credential-libsecret";
    inherit (pkgs.git) version src;
    nativeBuildInputs = [ pkgs.pkg-config ];
    buildInputs = [
      pkgs.libsecret
      pkgs.glib
    ];
    dontConfigure = true;
    buildPhase = ''
      runHook preBuild
      $CC -O2 -o git-credential-libsecret contrib/credential/libsecret/git-credential-libsecret.c \
        $(pkg-config --cflags --libs libsecret-1 glib-2.0)
      runHook postBuild
    '';
    installPhase = ''
      runHook preInstall
      install -Dm755 git-credential-libsecret $out/bin/git-credential-libsecret
      runHook postInstall
    '';
  };

  askpass = pkgs.writeShellApplication {
    name = "nyx-askpass";
    runtimeInputs = [ config.nyx.packages.nyx-prompt ];
    text = ''
      # GL as the Nyx apps use (Vulkan in a VM fills stderr); the answer goes to stdout
      # and anything else would end up in git's error message.
      export GSK_RENDERER=gl
      exec 2>/dev/null
      exec nyx-prompt --askpass "$@"
    '';
  };
in
{
  programs.git = {
    enable = lib.mkDefault true;
    config.credential.helper = lib.mkDefault (lib.getExe credentialHelper);
  };

  environment.systemPackages = [ askpass ];

  programs.ssh = {
    startAgent = lib.mkDefault true;
    enableAskPassword = lib.mkDefault true;
    askPassword = lib.mkDefault "/run/current-system/sw/bin/nyx-askpass";
  };
}
