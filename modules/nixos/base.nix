{
  config,
  lib,
  inputs,
  ...
}:
let
  user = config.nyxos.user;
in
{
  nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      stalled-download-timeout = lib.mkDefault 60;
      connect-timeout = lib.mkDefault 10;
      min-free = lib.mkDefault (5 * 1024 * 1024 * 1024);
      max-free = lib.mkDefault (15 * 1024 * 1024 * 1024);
      # Nyx packages built by CI.
      extra-substituters = [ "https://nyxos.cachix.org" ];
      extra-trusted-public-keys = [ "nyxos.cachix.org-1:Kq51mQ7B9BhkeatzFfCiIkz6FoeaRFkLFtpkK2iJMPQ=" ];
    };
    optimise.automatic = lib.mkDefault true;
    daemonCPUSchedPolicy = lib.mkDefault "idle";
    daemonIOSchedClass = lib.mkDefault "idle";
    registry.nixpkgs.flake = inputs.nixpkgs;
    nixPath = [ "nixpkgs=${inputs.nixpkgs}" ];
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 30d";
    };
  };

  services.journald.extraConfig = lib.mkDefault "SystemMaxUse=500M";

  systemd.oomd = {
    enable = lib.mkDefault true;
    enableRootSlice = lib.mkDefault true;
    enableUserSlices = lib.mkDefault true;
  };

  # Compressed swap in RAM, so a memory spike slows things down instead of
  # triggering the OOM killer.
  zramSwap.enable = lib.mkDefault true;
  boot.kernel.sysctl = {
    "vm.swappiness" = lib.mkDefault 180;
    "vm.page-cluster" = lib.mkDefault 0;
    "vm.watermark_boost_factor" = lib.mkDefault 0;
    "vm.watermark_scale_factor" = lib.mkDefault 125;
  };

  # Freed blocks go back to the SSD (and to a VM's host) every week; the installer's
  # host.nix lets them through LUKS (allowDiscards).
  services.fstrim.enable = lib.mkDefault true;

  time.timeZone = lib.mkDefault "America/Chicago";
  i18n.defaultLocale = lib.mkDefault "en_US.UTF-8";
  # The installer's languages, on every machine: choosing one then needs no locale
  # archive of its own (built from glibc's source).
  i18n.supportedLocales = lib.mkDefault (
    map (l: "${l}/UTF-8") [
      "C.UTF-8"
      "en_US.UTF-8"
      "en_GB.UTF-8"
      "de_DE.UTF-8"
      "es_ES.UTF-8"
      "fr_FR.UTF-8"
      "it_IT.UTF-8"
      "nl_NL.UTF-8"
      "pt_BR.UTF-8"
      "sv_SE.UTF-8"
      "pl_PL.UTF-8"
      "ja_JP.UTF-8"
      "zh_CN.UTF-8"
    ]
  );

  users.users.${user.name} = {
    isNormalUser = true;
    inherit (user) description initialPassword;
    # Not `input`: it reads every keyboard directly, passwords included. The compositor
    # gets input devices through logind.
    extraGroups = [
      "wheel"
      "networkmanager"
      "video"
      "audio"
    ];
    openssh.authorizedKeys.keys = user.authorizedKeys;
  };
}
