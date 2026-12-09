# Remote development readiness — Nocturne (2026-12-01)

## Verified

| Check | Result |
|-------|--------|
| Tailscale | Online `nocturne` / `100.73.228.9` |
| SSH | `ken@nocturne` publickey from Hades; sshd active/enabled |
| Admin path | `nyx-system` present; sudo requires password; polkit GUI required for system changes over SSH |
| OS / generation | NyxOS 0.1.0 Nightfall; profile **system-41-link** (system-40 rollback) |
| GitHub | `gh` as `design-nexus`; remotes point at `design-nexus/*`; fetch works |
| Nix | Nix 2.34.9; machine flake at `/etc/nyxos/flake` (path inputs to `~/Projects`) |
| Logs | `journalctl -b` / `--user` readable over SSH |
| Sunshine | User nix profile `sunshine-2026.914.233613`; `sunshine.service` enabled/active; `capture=wlr`, `origin_web_ui_allowed=wan` |
| Moonlight (Hades) | Paired; lists Desktop / Low Res Desktop / Steam Big Picture |
| Stream | `moonlight stream 100.73.228.9 Desktop` — CLIENT CONNECTED, HEVC + audio over Tailscale |
| Pair helper | `sunshine-pair-helper.service` enabled (opens web UI; tray PIN popup broken on Hyprland) |

## Partial

| Check | Status |
|-------|--------|
| Lid closed + AC | Overrides set (`HandleLidSwitchExternalPower` / `Docked` = `ignore`) in `/etc/nyxos/overrides/system.json`; need rebuild/switch to apply to logind. Runtime bridge: `systemd-inhibit --what=handle-lid-switch --mode=block`. |
| Firewall Sunshine ports | Listed in overrides (`tcp` 47984/47989/47990/48010, `udp` 47998–48000/48010/48100). Live nft rules inserted; rebuild makes them permanent. Tailscale path works. |
| LAN `192.168.1.69` | Route from Hades hijacked via `tailscale0` (table 52); use Tailscale IP, not LAN IP. |
| Web UI password | Still default temp (`nyx-temp-change-me`); rotate via Sunshine UI/API when convenient. |
| Reboot survival | Not exercised yet. |

## Rollback / recovery

```bash
ssh ken@nocturne 'ls -1 /nix/var/nix/profiles | rg "^system-" | sort -V | tail'
# Or boot previous from Limine if network lost
```

Known-good: **system-41** live; **system-40** rollback.

## Rebuild path

On Nocturne (writable copy — `/etc/nyxos/flake` is root-owned):

```bash
cp -a /etc/nyxos/flake /tmp/nocturne-flake && chmod -R u+w /tmp/nocturne-flake
cd /tmp/nocturne-flake
nix build ".#nixosConfigurations.Nocturne.config.system.build.toplevel" -L -o /tmp/nocturne-toplevel
# Activate via pkexec + session polkit agent (see nyxos memory notes)
```

Do not invent a Hades→Nocturne deploy stack; path flake already uses local checkouts.
