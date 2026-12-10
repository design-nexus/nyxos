# The boot menu and splash: Limine, plain and quiet (the boot theme's background and
# text, no wallpaper or help, three seconds; every generation and its NyxOS Recovery entry,
# Windows when it's beside NyxOS, Secure Boot when asked for), then Nyx Plymouth in the
# boot theme with the kernel and udev quiet.
{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
let
  cfg = config.nyxos.boot;
  nyxPkgs = config.nyx.packages;
  bootTheme = import ../../themes {
    inherit lib;
    inherit (inputs.nyx-packages.inputs) nyx-design;
  } config.nyxos.theme.boot;
  c = bootTheme.colors;
  s = bootTheme.swatches;
  wallpaper =
    nyxPkgs.nyx-wallpapers.passthru.locks.${config.nyxos.theme.boot}
      or nyxPkgs.nyx-wallpapers.passthru.locks.catppuccin-mocha;
  palette = lib.concatStringsSep ";";
in
{
  options.nyxos.boot = {
    loader = lib.mkOption {
      type = lib.types.enum [
        "limine"
        "systemd-boot"
      ];
      default = "limine";
      description = "The boot menu.";
    };
    windows = lib.mkOption {
      type = lib.types.nullOr (
        lib.types.strMatching "[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}"
      );
      default = null;
      description = ''
        Windows Boot Manager's EFI partition (its GPT partition GUID), to offer Windows
        in the boot menu. NyxOS has its own EFI partition beside it; the installer sets
        this when it installs beside Windows.
      '';
    };
    secureBoot = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = ''
        Sign the boot menu and kernels with this machine's own keys (sbctl). The keys
        are made and enrolled when the firmware is in Setup Mode; Microsoft's stay, so
        Windows and firmware updates still boot.
      '';
    };
  };

  config = lib.mkMerge [
    {
      boot.plymouth = {
        enable = lib.mkDefault true;
        # The system logo, in each theme's colours, when one is set.
        themePackages = [
          (
            if config.nyxos.logo == null then
              nyxPkgs.nyx-plymouth
            else
              nyxPkgs.nyx-plymouth.override { logo = config.nyxos.logo; }
          )
        ];
        theme = config.nyxos.theme.boot;
      };
      boot.consoleLogLevel = lib.mkDefault 0;
      boot.initrd.verbose = lib.mkDefault false;
      boot.initrd.systemd.enable = lib.mkDefault true;
      boot.kernelParams = [
        "quiet"
        "splash"
        "rd.udev.log_level=0"
        "udev.log_level=0"
        "udev.log_priority=0"
        "rd.systemd.show_status=false"
        "systemd.show_status=false"
        "vt.global_cursor_default=0"
        "systemd.tty.term.console=dumb"
        "initramfs_async=0"
      ];
      boot.initrd.systemd.services.initrd-nixos-activation.serviceConfig = {
        StandardOutput = lib.mkForce "journal";
        StandardError = lib.mkForce "journal";
      };
      # Keep Plymouth's last frame on KMS until Hyprland modesets its first frame.
      systemd.services.plymouth-quit = lib.mkIf config.boot.plymouth.enable {
        serviceConfig.ExecStart = lib.mkForce [
          ""
          "-${config.boot.plymouth.package}/bin/plymouth quit --retain-splash"
        ];
      };
    }

    (lib.mkIf (cfg.loader == "limine") {
      boot.loader.systemd-boot.enable = lib.mkForce false;
      boot.loader.timeout = lib.mkDefault 3;
      boot.loader.limine = {
        enable = true;
        efiSupport = true;
        package = lib.mkDefault (
          pkgs.limine.overrideAttrs (_: {
            version = "12.9.4";
            src = pkgs.fetchurl {
              url = "https://codeberg.org/Limine/Limine/releases/download/v12.9.4/limine-12.9.4.tar.xz";
              hash = "sha256-C1dkY+yBjQnfXf0n0GzzAovlS9lbEgBwU8wIGMBB9MM=";
            };
          })
        );
        extraConfig = ''
          terse: yes
          verbose: no
        '';
        maxGenerations = lib.mkDefault 20;
        # As on the live USB (iso/boot-menu.nix): the lock screen's stacked NYX behind the
        # entries, and nothing else but the countdown.
        style = {
          wallpapers = [ wallpaper ];
          wallpaperStyle = "stretched";
          # The splash's background, so the menu and the splash are one colour.
          backdrop = c.backdrop;
          interface = {
            branding = "";
            helpColor = c.dimText;
            helpColorBright = c.accent;
            helpHidden = true;
          };
          graphicalTerminal = {
            # TT = ff: the text has no background of its own, so the wallpaper shows.
            background = "ff${c.backdrop}";
            margin = 0;
            marginGradient = 0;
            font.scale = "2x2";
            foreground = c.text;
            brightBackground = c.card;
            brightForeground = c.text;
            palette = palette [
              c.bg
              s.red
              s.green
              s.amber
              s.blue
              s.violet
              s.teal
              c.dimText
            ];
            brightPalette = palette [
              c.border
              s.red
              s.green
              s.amber
              s.blue
              s.violet
              s.teal
              c.text
            ];
          };
        };
        extraEntries = lib.mkIf (cfg.windows != null) ''
          /Windows
            protocol: efi
            path: guid(${cfg.windows}):/EFI/Microsoft/Boot/bootmgfw.efi
        '';
        secureBoot = lib.mkIf cfg.secureBoot {
          enable = true;
          autoGenerateKeys = true;
          autoEnrollKeys.enable = true;
        };
      };
      # limine-install.py writes every generation expanded; tidy it after each install so only
      # the newest Default and Recovery show, with older generations in a collapsed folder.
      system.activationScripts.nyxLimineMenu = ''
        ${pkgs.python3}/bin/python3 ${./limine-menu.py} ${config.boot.loader.efi.efiSysMountPoint}/limine/limine.conf
      '';
    })

    (lib.mkIf (cfg.loader == "systemd-boot") {
      boot.loader.systemd-boot.configurationLimit = lib.mkDefault 20;
    })
  ];
}
