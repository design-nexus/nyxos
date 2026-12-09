# Secret Service provider: oo7 (replacing gnome-keyring completely).
# - oo7-server provides org.freedesktop.secrets (oo7-daemon).
# - oo7-portal provides org.freedesktop.impl.portal.Secret for sandboxed apps.
# - pam_oo7 unlocks the user's keyring on login (greetd, login) and updates it on
#   password change (passwd, chpasswd).
{
  config,
  lib,
  ...
}:
let
  pamOo7 = "${config.nyx.packages.pam-oo7}/lib/security/pam_oo7.so";
  loginUnlock = service: {
    rules.auth.unix-oo7-early = {
      order = config.security.pam.services.${service}.rules.auth.unix.order - 20;
      control = "optional";
      modulePath = "${config.security.pam.package}/lib/security/pam_unix.so";
      settings = {
        likeauth = true;
        nullok = true;
      };
    };
    rules.auth.oo7 = {
      order = config.security.pam.services.${service}.rules.auth.unix.order - 10;
      control = "optional";
      modulePath = pamOo7;
    };
    rules.session.oo7 = {
      order = (config.security.pam.services.${service}.rules.session.systemd.order or 12000) + 10;
      control = "optional";
      modulePath = pamOo7;
      args = [ "auto_start" ];
    };
  };
  passwordUpdate = service: {
    rules.password.unix.control = lib.mkForce "required";
    rules.password.oo7 = {
      order = config.security.pam.services.${service}.rules.password.unix.order + 10;
      control = "optional";
      modulePath = pamOo7;
    };
  };
in
{
  services.gnome.gnome-keyring.enable = lib.mkForce false;
  nyx.secrets.enable = lib.mkDefault true;

  security.pam.services = {
    greetd = loginUnlock "greetd";
    login = loginUnlock "login";
    passwd = passwordUpdate "passwd";
    chpasswd = passwordUpdate "chpasswd";
  };
}
