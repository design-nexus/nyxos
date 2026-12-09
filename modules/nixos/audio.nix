{ lib, ... }:
let
  # Not for system accounts: the login screen's session socket-activated PipeWire, which
  # crashed there (its X11 bell module, with no X server) at every boot.
  people = {
    unitConfig.ConditionUser = "!@system";
  };
in
{
  security.rtkit.enable = true;
  services.pulseaudio.enable = false;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
    wireplumber.enable = true;
    # Disable X11 bell module: it segfaults in pipewire when XWayland tears down on logout.
    extraConfig.pipewire."99-disable-x11-bell"."context.properties"."module.x11.bell" = false;
  };

  systemd.user.services = lib.genAttrs [ "pipewire" "pipewire-pulse" "wireplumber" ] (_: people);
  systemd.user.sockets = lib.genAttrs [ "pipewire" "pipewire-pulse" ] (_: people);
}
