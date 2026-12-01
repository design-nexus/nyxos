# Remote development readiness — Nocturne (2026-12-01)

## Verified

| Check | Result |
|-------|--------|
| Tailscale | Online `nocturne` / `100.73.228.9` |
| SSH | `ken@nocturne` publickey from Hades; sshd active/enabled |
| Admin path | `nyx-system` present; sudo requires password; polkit GUI required for system changes over SSH |
| OS / generation | NyxOS 0.1.0 Nightfall; `/run/current-system` → `nyxos-system-Nocturne-0.1.0`; profile `system-40-link` |
| GitHub | `gh` as `design-nexus`; remotes point at `design-nexus/*`; fetch works |
| Nix | Nix 2.34.9; machine flake at `/etc/nyxos/flake` (path inputs to `~/Projects`) |
| Logs | `journalctl -b` / `--user` readable over SSH |
| Sunshine | Installed in user nix profile `sunshine-2026.914.233613`; `systemd --user` unit `sunshine.service` **enabled and active** |
| Moonlight (Hades) | `moonlight-qt` package present on Hades |

## Partial / needs desktop polkit

| Check | Status |
|-------|--------|
| Lid closed + AC | Current logind: `HandleLidSwitch=suspend`, `HandleLidSwitchExternalPower` empty (defaults). SSH `nyx-system power …` → **AccessDenied** without interactive polkit. Helper: `~/bin/nyxos-remote-dev-enable.sh` on Nocturne (run in GUI session). |
| Reboot survival | Not exercised yet (reboot needs auth). Procedure below. |
| Moonlight pairing | Sunshine running; complete pairing from Hades Moonlight to `nocturne` / `100.73.228.9` (web UI typically `https://nocturne:47990`). Portal RemoteDesktop interface missing — Wayland wlgrab path in use; verify stream quality after pairing. |
| System Sunshine module | No NyxOS module yet; user-service approach used to avoid root host.nix edits without polkit. |

## Rollback / recovery

```bash
# List generations on Nocturne
ssh ken@nocturne 'ls -1 /nix/var/nix/profiles | rg "^system-" | sort -V | tail'
# Roll back one generation (requires polkit/auth on Nocturne)
ssh ken@nocturne 'nyx-system generations'   # if available
# Or:
sudo nixos-rebuild --rollback switch
# Boot previous from Limine/menu if network lost
```

Current known-good pointer: **system-40-link** / store `g73qww3p5ahpgjs1v7bc0x5x8zrvqlzx-nyxos-system-Nocturne-0.1.0`.

## Rebuild path

Prefer on-box:

```bash
# After pulling ~/Projects/{nyxos,nyx-packages,...}
nyx-system update system --dry-run
# or nixos-rebuild against path:/etc/nyxos/flake#Nocturne with overrides
```

Do not invent a Hades→Nocturne deploy stack; path flake already uses local checkouts.
