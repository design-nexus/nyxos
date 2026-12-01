# NyxOS consolidation milestone — final report (2026-12-01)

## Repository inventory

- **nyxos-project (before):** 13 repos (OS stack + Hyprland fork)
- **design-nexus:** ~54 `nyx-*` app/lib repos already present; now also owns transferred OS stack
- **nyx-legacy:** archived Omarchy/misc; `umbra-icons` / `vellum-icons` transferred to design-nexus
- **Active set:** `nyxos` + inputs of `nyx-packages` (see audit)
- Detail: [inventory-2026-12-01.md](inventory-2026-12-01.md)

## Repository transfers

Transferred via GitHub ownership transfer to **design-nexus** (user), preserving history/issues/PRs/releases; redirects left in place. **No deletes.**

| From | Repos |
|------|-------|
| nyxos-project | nyx-plymouth, nyx-wallpapers, nyx-hyprland, nyx-plugin-index, Hyprland, nyx-system, nyx-shell, nyx-desktop-widgets, nyx-greeter, nyx-installer, nyx-welcome, nyx-packages, nyxos |
| nyx-legacy | umbra-icons, vellum-icons |

Local remotes on Hades + Nocturne checkouts updated. Flake/CI/Cargo/homepage URLs rewritten and pushed. Polkit/D-Bus ABI `io.github.nyxos_project.*` **retained**.

## Remote development readiness

See [remote-readiness-2026-12-01.md](remote-readiness-2026-12-01.md).

| Item | Status |
|------|--------|
| Tailscale + SSH to Nocturne | Working |
| GitHub auth on Nocturne | Working (`design-nexus`) |
| Nix / machine flake | Present; path inputs to `~/Projects` |
| Generation recorded | system-40-link / Nightfall 0.1.0 |
| Rollback procedure | Documented; not exercised |
| Sunshine | Installed (user profile) but **not usable** without portal RemoteDesktop |
| Lid-closed AC | **Not applied** (polkit AccessDenied over SSH); helper script prepared |
| Reboot survival | **Not tested** (auth required) |

## Omarchy dependency audit

Full per-repo scan: [omarchy-audit-2026-12-01.md](omarchy-audit-2026-12-01.md).

Hotspots: **nyx-settings**, **nyx-files**, **nyx-core/nyx-platform**, **nyx-store/pacman**, **nyx-design** theme paths, assistant, control-center/notification-center. Installer/welcome largely clean.

## Changes by repository (this milestone)

- **Ownership + URL consolidation:** all transferred repos + many app CI workflows / Cargo repository fields
- **nyx-core:** `nyx-platform` no longer prefers or execs `omarchy-*`; always uses native jobs; tests green
- **nyx-packages:** packaging docs + nyx-platform meta NyxOS-only
- **nyx-settings:** README NyxOS-only
- **control-center / notification-center / switcher / dock:** README + GitHub About NyxOS-only
- **GitHub About:** biometrics, containers, maps, store, etc.

## Removed dependencies / replacements

| Removed / stopped preferring | Replacement |
|------------------------------|-------------|
| `omarchy-JOB` prefer/exec in `nyx-platform` | Always `nyx-platform JOB` |
| Dual-support README/About copy (selected repos) | NyxOS-only wording |
| Reliance on `nyxos-project` URLs | `design-nexus` + redirects |

**Not yet removed (debt):** Settings Arch/AUR/pacman UI paths; Store libalpm link; `nyx-files` portal omarchy module; assistant Omarchy crates; theme `omarchy` path helpers; Arch CI containers for many apps.

## Functional test results

See [validation-2026-12-01.md](validation-2026-12-01.md).

- SSH/Tailscale/logs/generation: **pass**
- `nyx-platform` unit tests on Hades: **pass**
- Flake resolve `github:design-nexus/nyxos`: **pass** (redirects also work)
- System rebuild / desktop / lid / reboot / Sunshine stream: **not completed** (documented blockers)

## Known issues

1. Sunshine user service hangs/crashes without `xdg-desktop-portal` RemoteDesktop on NyxOS.
2. System changes from Hades over SSH cannot pass polkit without a Nocturne GUI session.
3. Nocturne `~/Projects` path checkouts diverged from origin (dirty/diverging); machine flake still on pre-transfer pins until rebuilt.
4. Automated audit severity inflated by vendored/build trees and locales (treat code file lists as primary).

## Unresolved blockers

- Interactive polkit on Nocturne for lid policy, system Sunshine module, and rebuild of Phase 4 pins
- xdg-desktop-portal RemoteDesktop (or official `services.sunshine`) for Moonlight
- Large remaining Omarchy code surfaces in Settings/Store/Files/Assistant (needs dedicated waves + design approval for UI removals)

## Remaining technical debt

- Finish Settings NyxOS feature flag cleanup (remove Omarchy pages/helpers)
- Store: drop libalpm/pacman_7_1 when Nix-only Store is complete
- Theme engine: replace Omarchy theme paths with NyxOS theme service only
- CI: migrate Arch-container app checks to Nix-only where appropriate
- Sync Nocturne path checkouts; bump `nyx-packages` lock to new `nyx-core`; rebuild Nocturne
- Physical lid-closed + reboot verification checklist with Ken present

## Stop

Milestone work presented for review. No unrelated feature development started.
