# NyxOS system components and background services

## Distribution wiring and migration work

| Component | Source/default evidence | Observed host | Fedora requirements |
| --- | --- | --- | --- |
| Shell Core, Quickshell, bar, dock, control center, Glimpse, switcher, widgets and OSD | Base shell and services in [modules/nixos/apps.nix](https://github.com/nyxos-project/nyxos/blob/86fab8dee4df7bce760b213850125052e7283a50/modules/nixos/apps.nix) and [pkgs/nyx-shell.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-shell.nix) | Both shell services running; Quickshell 0.3.0 in ExecStart | Package shell, theme import paths, QML plugins, component manifests and stable executable identities. Keep IPC, focus restoration and trusted overlays. |
| Nyx System Manager and Nyx Config | System application, D-Bus/polkit, typed TOML settings and override layers. [apps/system-manager/src/main.rs](https://github.com/nyxos-project/nyx-system/blob/305d4bdc1cfdf6132848fd07e8797d972490e804/apps/system-manager/src/main.rs), [crates/nyx-config/README.md](https://github.com/nyxos-project/nyx-system/blob/305d4bdc1cfdf6132848fd07e8797d972490e804/crates/nyx-config/README.md) | System Manager loaded, linked and inactive at capture. Theme service running | Keep the configuration contract. Change package/generation backend, policy and update signaling. |
| Greeter, lock, prompt and biometrics | greetd + separate Hyprland session, PAM, user idle/lock, conditional biometric policy. [modules/nixos/desktop.nix](https://github.com/nyxos-project/nyxos/blob/86fab8dee4df7bce760b213850125052e7283a50/modules/nixos/desktop.nix), [modules/home/lock.nix](https://github.com/nyxos-project/nyxos/blob/86fab8dee4df7bce760b213850125052e7283a50/modules/home/lock.nix), [modules/nixos/biometrics.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/modules/nixos/biometrics.nix) | greetd and prompt running. Biometrics key socket listening. Key daemon and fprintd service checks returned not-found | Preserve fallback password and isolation. Validate face, fingerprint and security key per device under Fedora PAM, polkit and SELinux. |
| Audio, Bluetooth and multimedia | PipeWire/Pulse, WirePlumber, ALSA, rtkit. Bluetooth conditional. [modules/nixos/audio.nix](https://github.com/nyxos-project/nyxos/blob/86fab8dee4df7bce760b213850125052e7283a50/modules/nixos/audio.nix), [modules/nixos/hardware.nix](https://github.com/nyxos-project/nyxos/blob/86fab8dee4df7bce760b213850125052e7283a50/modules/nixos/hardware.nix) | PipeWire, WirePlumber and Bluetooth running | Preserve transport, controls, screen sharing and device hotplug. |
| Network and devices | NetworkManager, firewall, conditional VPN, UDisks/GVfs and Flux-backed Nyx Connect. [modules/nixos/network.nix](https://github.com/nyxos-project/nyxos/blob/86fab8dee4df7bce760b213850125052e7283a50/modules/nixos/network.nix), [modules/nixos/desktop.nix](https://github.com/nyxos-project/nyxos/blob/86fab8dee4df7bce760b213850125052e7283a50/modules/nixos/desktop.nix), [pkgs/flux.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/flux.nix) | NetworkManager running; Tailscale and Incus running on this host | Verify firewall and discovery policy, permissions, VPN plugin and device interoperability. Owner decisions for optional services. |
| Firmware and power | Conditional fwupd, CPU microcode, graphics drivers and Bluetooth. PPD, UPower, fstrim and zram. [modules/nixos/hardware.nix](https://github.com/nyxos-project/nyxos/blob/86fab8dee4df7bce760b213850125052e7283a50/modules/nixos/hardware.nix), [modules/nixos/base.nix](https://github.com/nyxos-project/nyxos/blob/86fab8dee4df7bce760b213850125052e7283a50/modules/nixos/base.nix) | fwupd, PPD, UPower and fstrim timer active. ASUS utilities observed in active profile | Validate Radeon, MediaTek, battery/AC switching, suspend/hibernate and conditional NVIDIA packaging. Firmware updates remain hardware-mediated. |
| Portal, accessibility and location | Hyprland/GTK portals, AT-SPI, Orca and GeoClue. [modules/nixos/desktop.nix](https://github.com/nyxos-project/nyxos/blob/86fab8dee4df7bce760b213850125052e7283a50/modules/nixos/desktop.nix) | GTK and Hyprland portals and broker running | Verify screen selection, capture permission, file chooser routing and login accessibility. |
| Clipboard, notifications and search | Nyx Clipboard daemon, Notification Center / notify daemon, Glimpse backend and app plugins. [pkgs/nyx-clipboard.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-clipboard.nix), [pkgs/nyx-notification-center.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-notification-center.nix), [pkgs/nyx-glimpse.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-glimpse.nix) | Clipboard, notify daemon, Notification Center and Glimpse backend running | Preserve history/exclusions, notification actions and index policy. Test codeless profiles and optional app index sources. |
| Nyx AI, Voice, Agents and Assistant | AI and Voice enabled by default with first-use sockets. Agents and Assistant require independent catalog/override evidence. [modules/nixos/apps.nix](https://github.com/nyxos-project/nyxos/blob/86fab8dee4df7bce760b213850125052e7283a50/modules/nixos/apps.nix), [pkgs/nyx-ai.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-ai.nix), [pkgs/nyx-voice.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-voice.nix), [pkgs/nyx-agents.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-agents.nix) | AI, Voice, Agents and Assistant processes active as user units/socket | Preserve GGUF storage, model updates and inference policy; verify Prism CPU/Vulkan/CUDA, ONNX/sherpa voice and agent approval boundaries. Host model list and downloaded model versions unverified. |
| Sync, reminders, cloud, accounts | Nyx app units and D-Bus activation. [pkgs/nyx-cloud.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-cloud.nix), [pkgs/nyx-accounts.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-accounts.nix), [pkgs/nyx-calendar.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-calendar.nix), [crates/nyx-catalog/catalog.toml](https://github.com/nyxos-project/nyx-system/blob/305d4bdc1cfdf6132848fd07e8797d972490e804/crates/nyx-catalog/catalog.toml) | Cloud, Mail, Calendar, Reminders and Accounts Preview running | Preserve offline state and OAuth/keyring paths. Test calendar/reminder delivery and service activation on per-user install. |
| Backup, recovery, update and scheduled jobs | Nyx Backup/restic, Snapper, Recovery specialization, system and tool update machinery. [pkgs/nyx-backup.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-backup.nix), [modules/nixos/recovery.nix](https://github.com/nyxos-project/nyxos/blob/86fab8dee4df7bce760b213850125052e7283a50/modules/nixos/recovery.nix), [modules/nixos/snapshots.nix](https://github.com/nyxos-project/nyxos/blob/86fab8dee4df7bce760b213850125052e7283a50/modules/nixos/snapshots.nix), [docs/updates.md](https://github.com/nyxos-project/nyx-system/blob/305d4bdc1cfdf6132848fd07e8797d972490e804/docs/updates.md) | Backup background service running, update-check and Snapper timers waiting | Preserve Restic restore and backup interoperability. Integrate snapshot coordination and recovery with Fedora transactions and labels. |

Driver defaults are conditional on the install-generated hardware inventory. The observed host uses an AMD platform and MediaTek MT7925 wireless. Firmware source is the Nix generation's firmware closure. Exact firmware revisions, vendor packages and biometric devices require device-specific validation. No global assumption is made about locally enabled Incus, Tailscale, ASUS utilities or optional daemons.

## Observed unit register

Captured from `systemctl list-unit-files` and `systemctl list-units --all`, system and current user scopes, November 20, 2026. This includes installed, enabled, generated, D-Bus or socket activated and host-specific units. `active/exited` identifies a completed service. Timers in `waiting` are scheduled. Unit availability does not establish distribution inclusion.

| Scope | Unit | Unit-file state | Load / active / substate | Purpose as reported |
| --- | --- | --- | --- | --- |
| system | ModemManager.service | enabled | — | — |
| system | NetworkManager-config-initrd.service | linked | — | — |
| system | NetworkManager-dispatcher.service | enabled | loaded/inactive/dead | Network Manager Script Dispatcher Service |
| system | NetworkManager-initrd.service | linked | — | — |
| system | NetworkManager-wait-online-initrd.service | linked | — | — |
| system | NetworkManager-wait-online.service | enabled | loaded/active/exited | Network Manager Wait Online |
| system | NetworkManager.service | enabled | loaded/active/running | Network Manager |
| system | asus-shutdown.service | linked | loaded/inactive/dead | ASUS Deferred Shutdown Handler |
| system | asusd.service | linked | loaded/active/running | ASUS Notebook Control |
| system | avahi-daemon.service | enabled | loaded/active/running | Avahi mDNS/DNS-SD Stack |
| system | avahi-daemon.socket | enabled | loaded/active/running | Avahi mDNS/DNS-SD Stack Activation Socket |
| system | bluetooth-logger.service | linked | — | — |
| system | bluetooth-mesh.service | linked | — | — |
| system | bluetooth.service | enabled | loaded/active/running | Bluetooth service |
| system | dbus-broker.service | enabled | loaded/active/running | D-Bus System Message Bus |
| system | dbus-org.bluez.service | alias | — | — |
| system | dbus-org.freedesktop.ModemManager1.service | alias | — | — |
| system | dbus-org.freedesktop.NetworkManager.service | alias | — | — |
| system | dbus-org.freedesktop.hostname1.service | alias | — | — |
| system | dbus-org.freedesktop.import1.service | alias | — | — |
| system | dbus-org.freedesktop.locale1.service | alias | — | — |
| system | dbus-org.freedesktop.login1.service | alias | — | — |
| system | dbus-org.freedesktop.machine1.service | alias | — | — |
| system | dbus-org.freedesktop.nm-dispatcher.service | alias | — | — |
| system | dbus-org.freedesktop.portable1.service | alias | — | — |
| system | dbus-org.freedesktop.timedate1.service | alias | — | — |
| system | dbus-org.freedesktop.timesync1.service | alias | — | — |
| system | dbus.service | alias | — | — |
| system | dbus.socket | linked | loaded/active/running | D-Bus System Message Bus Socket |
| system | firewalld.service | — | not-found/inactive/dead | firewalld.service |
| system | flatpak-system-helper.service | linked | — | — |
| system | fstrim.service | linked | loaded/inactive/dead | Discard unused blocks on filesystems from /etc/fstab |
| system | fstrim.timer | enabled | loaded/active/waiting | Discard unused filesystem blocks once a week |
| system | fwupd-refresh.service | linked | loaded/inactive/dead | Refresh fwupd metadata and update motd |
| system | fwupd-refresh.timer | enabled | loaded/active/waiting | Refresh fwupd metadata regularly |
| system | fwupd.service | linked | loaded/active/running | Firmware update daemon |
| system | geoclue.service | linked | — | — |
| system | greetd.service | enabled | loaded/active/running | greetd.service |
| system | incus-startup.service | enabled | loaded/active/exited | Incus Instances Startup/Shutdown |
| system | incus-user.service | linked | loaded/inactive/dead | Incus Container and Virtual Machine Management User Daemon |
| system | incus-user.socket | enabled | loaded/active/listening | Incus user UNIX socket |
| system | incus.service | enabled | loaded/active/running | Incus Container and Virtual Machine Management Daemon |
| system | incus.socket | enabled | loaded/active/running | Incus UNIX socket |
| system | logrotate.timer | enabled | loaded/active/waiting | logrotate.timer |
| system | nftables.service | enabled | loaded/active/exited | nftables firewall |
| system | nix-daemon.service | linked | loaded/active/running | Nix Daemon |
| system | nix-daemon.socket | enabled | loaded/active/running | Nix Daemon Socket |
| system | nix-gc.service | linked | loaded/inactive/dead | Nix Garbage Collector |
| system | nix-gc.timer | enabled | loaded/active/waiting | nix-gc.timer |
| system | nix-optimise.service | linked | — | — |
| system | nm-cloud-setup.timer | linked | — | — |
| system | nyx-auth-keyd.socket | enabled | loaded/active/listening | Nyx Biometrics key service |
| system | nyx-auth-keyd@.service | linked | — | — |
| system | nyx-snapshot-subvolumes.service | enabled | loaded/active/exited | Subvolumes for Btrfs snapshots |
| system | nyx-system-manager.service | linked | loaded/inactive/dead | Nyx System Manager |
| system | nyx-trusted-net.service | enabled | loaded/inactive/dead | Trusted-network ports: the interfaces in a trusted zone |
| system | pipewire-manager.socket | linked | — | — |
| system | pipewire-pulse.service | masked | — | — |
| system | pipewire-pulse.socket | masked | — | — |
| system | pipewire.service | masked | — | — |
| system | pipewire.socket | masked | — | — |
| system | polkit-agent-helper.socket | enabled | loaded/active/listening | Authorization Manager Agent Helper |
| system | polkit-agent-helper@.service | linked | — | — |
| system | polkit.service | linked | loaded/active/running | Authorization Manager |
| system | power-profiles-daemon.service | linked | loaded/active/running | Power Profiles daemon |
| system | rtkit-daemon.service | linked | loaded/active/running | RealtimeKit Scheduling Policy Service |
| system | snapper-cleanup.service | linked | loaded/inactive/dead | Cleanup of Snapper Snapshots |
| system | snapper-cleanup.timer | enabled | loaded/active/waiting | Cleanup of Snapper Snapshots |
| system | snapper-timeline.service | linked | loaded/inactive/dead | Timeline of Snapper Snapshots |
| system | snapper-timeline.timer | enabled | loaded/active/waiting | snapper-timeline.timer |
| system | snapperd.service | linked | — | — |
| system | speech-dispatcherd.service | linked | — | — |
| system | sshd-unix-local.socket | generated | loaded/active/listening | OpenSSH Server Socket (systemd-ssh-generator, AF_UNIX Local) |
| system | sshd-unix-local@.service | alias | — | — |
| system | systemd-backlight@leds:asus::kbd_backlight.service | — | loaded/active/exited | Load/Save Screen Backlight Brightness of leds:asus::kbd_backlight |
| system | systemd-logind.service | enabled | loaded/active/running | User Login Management |
| system | systemd-oomd.service | enabled | loaded/active/running | Userspace Out-Of-Memory (OOM) Killer |
| system | systemd-oomd.socket | linked | loaded/active/running | Userspace Out-Of-Memory (OOM) Killer Socket |
| system | systemd-resolved.service | — | not-found/inactive/dead | systemd-resolved.service |
| system | systemd-tmpfiles-clean.timer | enabled | loaded/active/waiting | Daily Cleanup of Temporary Directories |
| system | tailscale-wait-online.service | linked | — | — |
| system | tailscaled.service | enabled | loaded/active/running | Tailscale node agent |
| system | udisks2.service | linked | loaded/active/running | Disk Manager |
| system | upower.service | linked | loaded/active/running | Daemon for power management |
| system | wireplumber.service | masked | — | — |
| system | wireplumber@.service | linked | — | — |
| user | app-geoclue\x2ddemo\x2dagent@autostart.service | generated | loaded/inactive/dead | Geoclue Demo agent |
| user | at-spi-dbus-bus.service | linked-runtime | loaded/active/running | Accessibility services bus |
| user | dbus-:1.4-io.github.design_nexus.nyx.Accounts.Preview@0.service | transient | loaded/active/running | dbus-:1.4-io.github.design_nexus.nyx.Accounts.Preview@0.service |
| user | dbus-:1.4-org.freedesktop.secrets@0.service | transient | loaded/active/running | dbus-:1.4-org.freedesktop.secrets@0.service |
| user | dbus-:1.47-org.a11y.atspi.Registry@0.service | transient | loaded/active/running | dbus-:1.47-org.a11y.atspi.Registry@0.service |
| user | dbus-broker.service | enabled | loaded/active/running | D-Bus User Message Bus |
| user | dbus-org.bluez.obex.service | alias | — | — |
| user | dbus.service | alias | — | — |
| user | dbus.socket | enabled | loaded/active/running | D-Bus User Message Bus Socket |
| user | flatpak-oci-authenticator.service | linked-runtime | — | — |
| user | flatpak-portal.service | linked-runtime | — | — |
| user | flatpak-session-helper.service | linked-runtime | — | — |
| user | fluxd.service | enabled | loaded/inactive/dead | Flux daemon that connects this computer to your phone |
| user | gcr-ssh-agent.service | enabled | loaded/active/running | GCR ssh-agent wrapper |
| user | gcr-ssh-agent.socket | enabled | loaded/active/running | GCR ssh-agent wrapper |
| user | geoclue-agent.service | enabled | loaded/active/running | Geoclue agent |
| user | gvfs-afc-volume-monitor.service | linked-runtime | loaded/active/running | Virtual filesystem service - Apple File Conduit monitor |
| user | gvfs-daemon.service | linked-runtime | loaded/active/running | Virtual filesystem service |
| user | gvfs-goa-volume-monitor.service | linked-runtime | loaded/active/running | Virtual filesystem service - GNOME Online Accounts monitor |
| user | gvfs-gphoto2-volume-monitor.service | linked-runtime | loaded/active/running | Virtual filesystem service - digital camera monitor |
| user | gvfs-metadata.service | linked-runtime | loaded/active/running | Virtual filesystem metadata service |
| user | gvfs-mtp-volume-monitor.service | linked-runtime | loaded/active/running | Virtual filesystem service - Media Transfer Protocol monitor |
| user | gvfs-udisks2-volume-monitor.service | linked-runtime | loaded/active/running | Virtual filesystem service - disk device monitor |
| user | hypridle.service | enabled | loaded/active/running | Locks the screen and turns it off when you're away |
| user | hyprsunset.service | linked-runtime | — | — |
| user | nyx-agentd.service | linked-runtime | loaded/active/running | Nyx Agent Manager (coding-agent sessions) |
| user | nyx-agentd.socket | enabled | loaded/active/running | Nyx Agent Manager socket (starts the manager on first use) |
| user | nyx-aid-openai.socket | linked-runtime | — | — |
| user | nyx-aid.service | linked-runtime | loaded/active/running | Nyx AI Core (shared local models) |
| user | nyx-aid.socket | enabled | loaded/active/running | Nyx AI Core socket (starts the shared model runtime on first use) |
| user | nyx-assistant-failed.service | linked-runtime | loaded/inactive/dead | Record a failed Assistant service event |
| user | nyx-assistant-hud.service | enabled | loaded/active/running | Assistant approval overlay |
| user | nyx-assistant-setup.service | enabled | loaded/inactive/dead | Set up Nyx Assistant's settings and abilities |
| user | nyx-assistant-visual.service | enabled | loaded/active/running | Assistant Aura and Canvas |
| user | nyx-assistantd.service | linked-runtime | loaded/active/running | Nyx Assistant voice daemon |
| user | nyx-backup.service | enabled | loaded/active/running | Nyx Backup background service |
| user | nyx-bar-backend.service | enabled | loaded/active/running | Nyx Bar services (for its Quickshell interface) |
| user | nyx-bar.service | linked-runtime | — | — |
| user | nyx-calendard.service | enabled-runtime | loaded/active/running | Nyx Calendar reminders |
| user | nyx-clipboard.service | enabled | loaded/inactive/dead | Nyx Clipboard popup |
| user | nyx-clipboardd.service | enabled | loaded/active/running | Nyx Clipboard service (clipboard history and verification codes) |
| user | nyx-cloud.service | enabled-runtime | loaded/active/running | Cloud storage for Nyx applications |
| user | nyx-control-center-backend.service | enabled | loaded/active/running | Nyx Control Center services (for its Quickshell interface) |
| user | nyx-control-center.service | linked-runtime | — | — |
| user | nyx-dock-backend.service | enabled | loaded/active/running | Nyx Dock services (for its Quickshell interface) |
| user | nyx-dock.service | linked-runtime | — | — |
| user | nyx-glimpse-backend.service | enabled | loaded/active/running | Glimpse search for its Quickshell interface |
| user | nyx-glimpsed.service | linked-runtime | — | — |
| user | nyx-homed.service | enabled-runtime | loaded/active/running | Home desktop automations |
| user | nyx-icons.service | static | loaded/inactive/dead | Recolour Nyx icons for the current theme |
| user | nyx-lock.service | linked | — | — |
| user | nyx-maild.service | enabled-runtime | loaded/active/running | Nyx Mail engine |
| user | nyx-notification-center.service | enabled | loaded/active/running | Nyx Notification Center |
| user | nyx-notifyd.service | enabled | loaded/active/running | Nyx notification service (keeps every notification in Nyx's history) |
| user | nyx-passwords.service | enabled-runtime | loaded/active/running | Nyx Passwords vault |
| user | nyx-power-profiles.service | enabled | loaded/active/running | The power profile for being plugged in or on battery |
| user | nyx-profile-mime-cache.service | static | loaded/inactive/dead | Update file associations for per-user Nix apps |
| user | nyx-prompt.service | enabled | loaded/active/running | Nyx Administrator Prompt (polkit agent) |
| user | nyx-remindersd.service | enabled-runtime | loaded/active/running | Nyx Reminders alerts |
| user | nyx-share.service | linked-runtime | — | — |
| user | nyx-shell-core.service | enabled | loaded/active/running | Nyx Shell Core |
| user | nyx-shell-failed.service | static | loaded/inactive/dead | Offer to restart Nyx Shell after it stopped |
| user | nyx-shell-qs.service | enabled | loaded/active/running | Nyx Shell surfaces (Quickshell) |
| user | nyx-switcher.service | enabled | loaded/active/running | Nyx Switcher |
| user | nyx-themed.service | enabled | loaded/active/running | Nyx theme service (io.github.design_nexus.nyx.Theme) |
| user | nyx-trust-apps.service | enabled | loaded/inactive/dead | Trust the Nyx apps in your Nix profile |
| user | nyx-update-check.service | static | loaded/inactive/dead | Check for NyxOS updates and install your own |
| user | nyx-update-check.timer | enabled | loaded/active/waiting | Check for NyxOS updates daily |
| user | nyx-voiced.service | linked-runtime | loaded/active/running | Nyx Voice (dictation, listening and speaking) |
| user | nyx-voiced.socket | enabled | loaded/active/running | Nyx Voice socket (starts Nyx Voice on first use) |
| user | nyx-wallpaper.service | enabled | loaded/active/running | Nyx wallpaper |
| user | nyx-welcome.service | enabled | loaded/inactive/dead | Nyx Welcome at the first sign-in |
| user | pipewire-media-session.service | — | not-found/inactive/dead | pipewire-media-session.service |
| user | pipewire-pulse.service | linked-runtime | loaded/active/running | PipeWire PulseAudio |
| user | pipewire-pulse.socket | enabled | loaded/active/running | PipeWire PulseAudio |
| user | pipewire-session-manager.service | — | not-found/inactive/dead | pipewire-session-manager.service |
| user | pipewire.service | linked-runtime | loaded/active/running | PipeWire Multimedia Service |
| user | pipewire.socket | enabled | loaded/active/running | PipeWire Multimedia System Sockets |
| user | speech-dispatcher.service | linked-runtime | loaded/inactive/dead | Common interface to speech synthesizers |
| user | speech-dispatcher.socket | enabled | loaded/active/listening | Speech Dispatcher Socket |
| user | systemd-tmpfiles-clean.timer | enabled | loaded/active/waiting | Daily Cleanup of User's Temporary Directories |
| user | wayland-wm-env@hyprland.desktop.service | — | loaded/active/exited | Environment preloader for Hyprland, An intelligent dynamic tiling Wayland compositor |
| user | wayland-wm@hyprland.desktop.service | — | loaded/active/running | Main service for Hyprland, An intelligent dynamic tiling Wayland compositor |
| user | wireplumber.service | enabled | loaded/active/running | Multimedia Service Session Manager |
| user | wireplumber@.service | linked-runtime | — | — |
| user | xdg-desktop-portal-gtk.service | linked-runtime | loaded/active/running | Portal service (GTK/GNOME implementation) |
| user | xdg-desktop-portal-hyprland.service | linked-runtime | loaded/active/running | Portal service (Hyprland implementation) |
| user | xdg-desktop-portal-rewrite-launchers.service | linked-runtime | — | — |
| user | xdg-desktop-portal.service | linked-runtime | loaded/active/running | Portal service |
| user | xdg-document-portal.service | linked-runtime | loaded/active/running | flatpak document portal service |
