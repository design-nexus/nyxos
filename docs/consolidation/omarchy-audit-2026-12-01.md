# Omarchy dependency audit — NyxOS active repos (2026-12-01)

Source of truth: local clones under `/home/ken/Projects` matching `nyx-packages` flake inputs + `nyxos`.
Historical `docs/audit*` matches are counted but Phase 4 should not treat them as runtime deps.

**Gate:** Phase 4 conversion proceeds only after approval of these findings. This document is the audit deliverable.

## Summary

- **high:** 47 — nyx, nyx-activity, nyx-agents, nyx-archive, nyx-assistant, nyx-backup, nyx-bar, nyx-biometrics, nyx-calendar, nyx-capture, nyx-chat, nyx-clipboard, nyx-contacts, nyx-containers, nyx-control-center, nyx-core, nyx-design, nyx-dock, nyx-files, nyx-fonts, nyx-git, nyx-glimpse, nyx-hyprland, nyx-lyra, nyx-mail, nyx-media-player, nyx-music, nyx-news, nyx-notepad, nyx-notes…
- **medium:** 12 — nyx-accounts, nyx-ai, nyx-calculator, nyx-cloud, nyx-desktop-widgets, nyx-greeter, nyx-home, nyx-maps, nyx-share, nyx-system, nyx-transfer, nyx-voice
- **low:** 1 — nyx-plymouth
- **none:** 3 — nyx-installer, nyx-wallpapers, nyx-welcome
- **missing:** 0 — 

## Priority hotspots (high)

### `nyx-settings`

- **Purpose:** # Settings A native control panel for NyxOS and [Omarchy](https://omarchy.org). One clean, searchable
- **Counts:** {"omarchy": 851, "pacman": 64, "aur": 38, "omarchy_path": 9, "distro_detect": 30}
- **Omarchy-specific findings:** code/config hits in: uninstall.sh, install.sh, apps/settings/Cargo.toml, apps/settings/src/paths.rs, apps/settings/src/prefs.rs, apps/settings/src/capability.rs, apps/settings/src/main.rs, apps/settings/src/widgets.rs, apps/settings/src/cmd.rs, apps/settings/src/backend/audio.rs, apps/settings/src/backend/backup.rs, apps/settings/src/backend/chroma.rs
- **Sample paths:** {"omarchy": ["uninstall.sh", "install.sh", "README.md", "apps/settings/README.md", "apps/settings/Cargo.toml", "apps/settings/src/paths.rs", "apps/settings/src/prefs.rs", "apps/settings/src/capability.rs"], "pacman": ["uninstall.sh", "install.sh", "README.md", "apps/settings/README.md", "apps/settings/src/backend/mounts.rs", "apps/settings/src/backend/pkgupdates.rs", "apps/settings/src/backend/sysinfo.rs", "apps/settings/src/backend/cleanup.rs"], "aur": ["README.md", "apps/settings/README.md", "apps/settings/src/backend/pkgupdates.rs", "apps/settings/src/backend/sysinfo.rs", "apps/settings/src/sections/home.rs", "apps/settings/src/sections/software.rs", "apps/settings/src/sections/sign_in.rs", "apps/settings/src/sections/mod.rs"], "omarchy_path": ["README.md", "apps/settings/README.md", "apps/settings/src/backend/shell.rs", "apps/settings/src/sections/keybindings.rs", "apps/settings/src/sections/apps.rs", "apps/settings/src/sections/theme.rs", "extensions/common/src/sys.rs", "extensions/streamdeck/galleon_draw.py"], "distro_detect": ["README.md", "apps/settings/Cargo.toml", "apps/settings/src/cmd.rs", "apps/settings/src/backend/hypr.rs", "apps/settings/src/backend/gestures.rs", "apps/settings/src/sections/home.rs", "apps/settings/src/sections/workspace_rules.rs", "apps/settings/src/sections/workspaces.rs"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-files`

- **Purpose:** # Files A Rust/GTK4 file manager for the Nyx desktop, with integrated cloud navigation
- **Counts:** {"pacman": 111, "omarchy": 724, "distro_detect": 6, "aur": 334, "omarchy_path": 1}
- **Omarchy-specific findings:** code/config hits in: install.sh, typos.toml, src/portal_setup.rs, src/portal_setup/omarchy.rs, src/portal_setup/udiskie.rs, src/portal_setup/omarchy/tests.rs, src/services/package_manager.rs, src/services/package_manager/tests.rs, src/ui/udiskie_preferences.rs, src/ui/portal_preferences.rs, src/ui/preview.rs, src/ui/settings/search.rs
- **Sample paths:** {"pacman": ["CONTRIBUTING.md", "install.sh", ".github/workflows/build.yml", ".github/workflows/release.yml", "data/locales/de.json", "data/locales/en.json", "data/locales/es.json", "data/locales/fr.json"], "omarchy": ["install.sh", "typos.toml", "README.md", "data/locales/de.json", "data/locales/en.json", "data/locales/es.json", "data/locales/fr.json", "data/locales/it.json"], "distro_detect": ["README.md", "src/sandbox.rs", "src/services/package_manager/tests.rs"], "aur": [".github/ISSUE_TEMPLATE/bug_report.yml", "data/locales/de.json", "data/locales/en.json", "data/locales/es.json", "data/locales/fr.json", "data/locales/it.json", "data/locales/ja.json", "data/locales/ko.json"], "omarchy_path": ["src/portal_setup/omarchy.rs"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyxos`

- **Purpose:** # NyxOS NyxOS is a NixOS distribution built around the Nyx desktop and applications. This
- **Counts:** {"omarchy": 686, "distro_detect": 145, "pacman": 79, "aur": 18, "omarchy_path": 10}
- **Omarchy-specific findings:** code/config hits in: modules/nixos/apps.nix, modules/nixos/desktop.nix, modules/home/hyprland.nix, pkgs/chatgpt-desktop/default.nix
- **Sample paths:** {"omarchy": ["docs/agent-skills.md", "docs/handoff.md", "docs/dev-vm.md", "docs/audit-2026-11.md", "docs/audit/repository-audit.md", "docs/audit/settings-audit.md", "docs/audit/desktop-defaults.md", "docs/audit/release-readiness/inventory.md"], "distro_detect": ["docs/agent-skills.md", "docs/audit-2026-11.md", "docs/audit/repository-audit.md", "docs/audit/settings-audit.md", "docs/audit/desktop-defaults.md", "docs/audit/release-readiness/inventory.md", "docs/audit/release-readiness/architecture.md", "docs/audit/release-readiness/shell.md"], "pacman": ["docs/handoff.md", "docs/dev-vm.md", "docs/audit/repository-audit.md", "docs/audit/settings-audit.md", "docs/audit/release-readiness/docs-review.md", "docs/audit/release-readiness/packaging-ci.md", "docs/audit/release-readiness/issues.md", "docs/audit/release-readiness/hyprland-patches.md"], "aur": ["docs/handoff.md", "docs/audit-2026-11.md", "docs/audit/repository-audit.md", "docs/audit/settings-audit.md", "docs/audit/release-readiness/docs-review.md", "docs/audit/release-readiness/packaging-ci.md", "docs/audit/release-readiness/remediation.md", "docs/audit/release-readiness/apps/settings.md"], "omarchy_path": ["docs/audit/repository-audit.md", "docs/audit/desktop-defaults.md", "docs/audit/release-readiness/architecture.md", "docs/audit/release-readiness/apps/TEMPLATE.md", "docs/audit/release-readiness/apps/files.md", "docs/audit/release-readiness/apps/activity.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-design`

- **Purpose:** # Design Canonical [STYLE.md](STYLE.md), GTK widgets, themes/CSS, icons, and shared playback.
- **Counts:** {"omarchy": 510, "omarchy_path": 6, "pacman": 7, "aur": 37, "distro_detect": 6}
- **Omarchy-specific findings:** code/config hits in: crates/nyx-theme/src/lib.rs, crates/nyx-ui/src/chrome.rs, crates/nyx-ui/src/widgets.rs, crates/nyx-ui/src/settings_card.rs, crates/nyx-theme-core/src/schema.rs, crates/nyx-theme-core/src/v1.rs, crates/nyx-theme-core/src/config.rs, crates/nyx-theme-core/src/dbus.rs, crates/nyx-theme-core/src/installer.rs, crates/nyx-theme-core/src/paths.rs, crates/nyx-theme-core/src/registry.rs, crates/nyx-theme-core/src/lib.rs
- **Sample paths:** {"omarchy": ["AGENTS.md", "STYLE.md", "crates/nyx-theme/src/lib.rs", "crates/nyx-ui/src/chrome.rs", "crates/nyx-ui/src/widgets.rs", "crates/nyx-ui/src/settings_card.rs", "crates/nyx-theme-core/src/schema.rs", "crates/nyx-theme-core/src/v1.rs"], "omarchy_path": ["crates/nyx-theme-core/src/omarchy.rs", "crates/nyx-theme-core/previews/render.sh", "docs/theme-engine/audit.md", "mockups/icon-sets/render.py", "mockups/ascendant-icons/render.py"], "pacman": [".github/workflows/check.yml", ".github/workflows/release.yml", "tools/ci-bootstrap.sh", "mockups/revamp/apps/store.js"], "aur": ["mockups/revamp/apps/settings.js", "mockups/revamp/apps/store.js", "mockups/settings-pages/pages/software.js", "mockups/settings-pages/pages/home.js", "mockups/settings-pages/pages/styles.js", "mockups/settings-pages/pages/checkboxes.js"], "distro_detect": ["mockups/settings-pages/pages/nyxos-frame.js", "mockups/ai-lens-review/REVIEW.md", "mockups/notes-review/REVIEW.md", "mockups/ai-lens-review-v2/REVIEW.md", "mockups/notes-review-v2/REVIEW.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-hyprland`

- **Purpose:** # nyx-hyprland The patches NyxOS and the Nyx desktop apply to Hyprland, kept as one series per Hyprland
- **Counts:** {"pacman": 14, "omarchy": 483, "omarchy_path": 473, "distro_detect": 1}
- **Omarchy-specific findings:** code/config hits in: mostly docs
- **Sample paths:** {"pacman": ["update.sh", "arch/src/hyprland-source/subprojects/tracy/.github/workflows/emscripten.yml", "arch/src/hyprland-source/subprojects/tracy/.github/workflows/linux.yml", ".deps/hyprutils-0.14.3/.github/workflows/arch.yml"], "omarchy": ["arch/src/hyprland-source/build/CMakeFiles/CMakeConfigureLog.yaml", ".deps/hyprutils-0.14.3/build/CMakeFiles/CMakeConfigureLog.yaml", ".deps/aquamarine-0.16.0/build/CMakeFiles/CMakeConfigureLog.yaml", "docs/audit.md", "docs/testing.md", "docs/future-enhancements.md", "docs/virtual-monitors.md"], "omarchy_path": ["arch/src/hyprland-source/build/CMakeFiles/CMakeConfigureLog.yaml", ".deps/hyprutils-0.14.3/build/CMakeFiles/CMakeConfigureLog.yaml", ".deps/aquamarine-0.16.0/build/CMakeFiles/CMakeConfigureLog.yaml"], "distro_detect": ["docs/testing.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-assistant`

- **Purpose:** # Nyx Assistant — Local Voice Assistant Resident voice assistant for NyxOS and Omarchy.
- **Counts:** {"omarchy": 404, "pacman": 47, "distro_detect": 9, "omarchy_path": 21, "aur": 1}
- **Omarchy-specific findings:** code/config hits in: uninstall.sh, install.sh, apps/assistant/Cargo.toml, apps/assistant/config/apps.toml, apps/assistant/config/commands.toml, apps/assistant/config/config.toml, apps/assistant/crates/assistant-agent/src/router.rs, apps/assistant/crates/assistant-core/src/config.rs, apps/assistant/crates/assistant-core/src/commands.rs, apps/assistant/crates/assistant-core/src/diagnostics.rs, apps/assistant/crates/assistant-core/src/routing.rs, apps/assistant/crates/assistant-core/src/apps.rs
- **Sample paths:** {"omarchy": ["uninstall.sh", "install.sh", "README.md", "apps/assistant/README.md", "apps/assistant/Cargo.toml", "apps/assistant/config/apps.toml", "apps/assistant/config/commands.toml", "apps/assistant/config/config.toml"], "pacman": ["uninstall.sh", "install.sh", "apps/assistant/crates/assistant-privileged/src/lib.rs", "apps/assistant/crates/assistant-privileged/src/bin/nyx-assistant-helper.rs", "apps/assistant/crates/assistant-tools/src/admin.rs", "apps/assistant/docs/AUDIT.md", "apps/assistant/docs/SETUP.md", ".github/workflows/check.yml"], "distro_detect": ["README.md", "apps/assistant/crates/assistant-agent/src/router.rs", "apps/assistant/crates/assistant-omarchy/src/lib.rs", "apps/assistant/crates/assistant-visual/src/main.rs", "apps/assistant/daemon/nyx-assistantd/src/interaction.rs"], "omarchy_path": ["apps/assistant/crates/assistant-tools/src/fs.rs", "apps/assistant/crates/assistant-tui/src/theme/omarchy.rs", "apps/assistant/docs/plan.md", "apps/assistant/docs/SETUP.md", "apps/assistant/scripts/install-plugin.sh", "apps/assistant/scripts/install.sh", "apps/assistant/scripts/migrate-from-omarchy.sh"], "aur": ["apps/assistant/docs/AUDIT.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-notification-center`

- **Purpose:** # Notification Center Notifications for NyxOS and [Omarchy](https://omarchy.org) that stay around: a panel on
- **Counts:** {"omarchy": 253, "pacman": 5, "distro_detect": 2}
- **Omarchy-specific findings:** code/config hits in: install.sh, uninstall.sh, crates/nyx-notify-store/Cargo.toml, crates/nyx-notify-store/src/omarchy.rs, crates/nyx-notify-store/src/lib.rs, crates/nyx-notify-store/src/detect.rs, apps/notifyd/src/quiet.rs, apps/notifyd/src/launch.rs, apps/notifyd/src/fdo.rs, apps/notifyd/src/service.rs, apps/notifyd/src/main.rs, apps/notifyd/src/state.rs
- **Sample paths:** {"omarchy": ["install.sh", "uninstall.sh", "AGENTS.md", "README.md", "crates/nyx-notify-store/Cargo.toml", "crates/nyx-notify-store/src/omarchy.rs", "crates/nyx-notify-store/src/lib.rs", "crates/nyx-notify-store/src/detect.rs"], "pacman": ["install.sh"], "distro_detect": ["README.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx`

- **Purpose:** # Nyx Desktop apps for NyxOS and [Omarchy](https://omarchy.org), built with GTK 4 and Rust. They
- **Counts:** {"pacman": 16, "omarchy": 219, "aur": 2, "omarchy_path": 4, "distro_detect": 7}
- **Omarchy-specific findings:** code/config hits in: uninstall.sh, suite.toml, docs/desktop/bench/services.sh
- **Sample paths:** {"pacman": ["MULTIREPO_MIGRATION.md", "uninstall.sh", ".github/workflows/release.yml", ".github/workflows/suite.yml", "docs/online-accounts/GOA_RESEARCH.md", "docs/migration/VALIDATION.md", "tools/ci-bootstrap.sh", "tools/migrate_desktop.py"], "omarchy": ["uninstall.sh", "README.md", "suite.toml", "docs/RENAME_NYX.md", "docs/AGENTS_COMMON.md", "docs/online-accounts/ARCHITECTURE.md", "docs/online-accounts/GOA_RESEARCH.md", "docs/online-accounts/PLAN.md"], "aur": ["README.md", "docs/desktop/ARCHITECTURE.md"], "omarchy_path": ["README.md", "docs/desktop/HANDOFF-05.md", "docs/desktop/ARCHITECTURE.md"], "distro_detect": ["README.md", "docs/desktop/HANDOFF-05.md", "docs/desktop/WINDOW-CONTROLS.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-biometrics`

- **Purpose:** # Nyx Biometrics Local sign-in with your face, fingerprint or security key for NyxOS, Omarchy and the Nyx apps,
- **Counts:** {"omarchy": 192, "distro_detect": 1, "pacman": 2, "omarchy_path": 3, "aur": 2}
- **Omarchy-specific findings:** code/config hits in: crates/nyx-auth-helper/src/fsx.rs, crates/nyx-auth-helper/src/keys.rs, crates/nyx-auth-helper/src/pam_cmd.rs, crates/nyx-auth-helper/src/lib.rs, crates/nyx-auth-helper/src/login_theme.rs, crates/nyx-auth-helper/src/main.rs, crates/nyx-auth-helper/src/pam.rs, crates/nyx-auth-hw/src/report.rs, crates/nyx-auth-hw/src/u2f.rs, crates/nyx-auth-pam/src/block.rs, crates/nyx-auth-pam/src/check.rs, crates/nyx-auth-pam/src/generate.rs
- **Sample paths:** {"omarchy": ["AGENTS.md", "README.md", "crates/nyx-auth-helper/data/io.github.design_nexus.nyx.auth.policy", "crates/nyx-auth-helper/src/fsx.rs", "crates/nyx-auth-helper/src/keys.rs", "crates/nyx-auth-helper/src/pam_cmd.rs", "crates/nyx-auth-helper/src/lib.rs", "crates/nyx-auth-helper/src/login_theme.rs"], "distro_detect": ["README.md"], "pacman": [".github/workflows/check.yml"], "omarchy_path": ["crates/nyx-auth-pam/src/notify.rs", "docs/AUDIT.md", "scripts/install-shell.sh"], "aur": ["docs/HARDWARE.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-control-center`

- **Purpose:** # Control Center Quick settings for NyxOS and [Omarchy](https://omarchy.org): a panel on the right
- **Counts:** {"omarchy": 192, "pacman": 5, "distro_detect": 10}
- **Omarchy-specific findings:** code/config hits in: uninstall.sh, install.sh, apps/control-center/Cargo.toml, apps/control-center/src/ui.rs, apps/control-center/src/theme.rs, apps/control-center/src/route_tiles.rs, apps/control-center/src/main.rs, apps/control-center/src/panel.rs, apps/control-center/src/tiles.rs, apps/control-center/src/details.rs, apps/control-center/status/BarWidget.qml, apps/control-center-backend/src/theme.rs
- **Sample paths:** {"omarchy": ["uninstall.sh", "AGENTS.md", "install.sh", "README.md", "apps/control-center/Cargo.toml", "apps/control-center/src/ui.rs", "apps/control-center/src/theme.rs", "apps/control-center/src/route_tiles.rs"], "pacman": ["install.sh"], "distro_detect": ["README.md", "apps/control-center/src/details.rs", "crates/nyx-providers/Cargo.toml", "crates/nyx-providers/src/tailscale.rs", "crates/nyx-providers/src/dns.rs", "crates/nyx-providers/src/toggles.rs", "crates/nyx-providers/src/lib.rs"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-glimpse`

- **Purpose:** # Glimpse Nyx’s local universal search panel. Apps, filenames, arithmetic, conversions,
- **Counts:** {"omarchy": 156, "pacman": 21, "distro_detect": 1, "omarchy_path": 1}
- **Omarchy-specific findings:** code/config hits in: uninstall.sh, install.sh, apps/glimpse/src/integration.rs, apps/glimpse/src/plugins.rs, apps/glimpse/src/omarchy.rs, apps/glimpse/src/cli.rs, apps/glimpse/src/lib.rs, apps/glimpse/src/config.rs, apps/glimpse/src/learning.rs, apps/glimpse/src/providers.rs, apps/glimpse/src/ui.rs, apps/glimpse/src/backend.rs
- **Sample paths:** {"omarchy": ["uninstall.sh", "install.sh", "README.md", "apps/glimpse/IMPLEMENTATION.md", "apps/glimpse/README.md", "apps/glimpse/src/integration.rs", "apps/glimpse/src/plugins.rs", "apps/glimpse/src/omarchy.rs"], "pacman": ["uninstall.sh", "install.sh", ".github/workflows/check.yml", ".github/workflows/release.yml", "tools/ci-bootstrap.sh"], "distro_detect": ["README.md"], "omarchy_path": ["apps/glimpse/src/omarchy.rs"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-core`

- **Purpose:** # Core Shared Rust workspace: nyx-core (identity, paths, preferences, control),
- **Counts:** {"omarchy": 128, "distro_detect": 7, "pacman": 12}
- **Omarchy-specific findings:** code/config hits in: crates/nyx-core/src/cmd.rs, crates/nyx-core/src/paths.rs, crates/nyx-desktop/Cargo.toml, crates/nyx-desktop/examples/watch.rs, crates/nyx-desktop/src/omarchy.rs, crates/nyx-desktop/src/apps.rs, crates/nyx-desktop/src/actions.rs, crates/nyx-desktop/src/profiles.rs, crates/nyx-desktop/src/virtual_monitors.rs, crates/nyx-desktop/src/lib.rs, crates/nyx-desktop/src/model.rs, crates/nyx-peer/src/lib.rs
- **Sample paths:** {"omarchy": ["README.md", "AGENTS.md", "crates/nyx-core/src/cmd.rs", "crates/nyx-core/src/paths.rs", "crates/nyx-desktop/Cargo.toml", "crates/nyx-desktop/examples/watch.rs", "crates/nyx-desktop/src/omarchy.rs", "crates/nyx-desktop/src/apps.rs"], "distro_detect": ["crates/nyx-desktop/src/omarchy.rs", "crates/nyx-desktop/src/virtual_monitors.rs", "crates/nyx-desktop/src/model.rs", "crates/nyx-actions/docs/CONTRACT.md", "crates/nyx-platform/Cargo.toml", "crates/nyx-platform/src/lib.rs", "crates/nyx-platform/src/cli/mod.rs"], "pacman": ["docs/online-accounts/GOA_RESEARCH.md", ".github/workflows/check.yml", ".github/workflows/release.yml", "tools/gen-eds.sh", "tools/ci-bootstrap.sh", "packaging/evolution-ews-backends/README.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-shell`

- **Purpose:** # Nyx Shell The coordination layer of the NyxOS shell: **Nyx Shell Core**, a small Rust daemon that
- **Counts:** {"omarchy": 101, "distro_detect": 7}
- **Omarchy-specific findings:** code/config hits in: crates/nyx-shell-proto/src/frame.rs, crates/nyx-shell-proto/src/theme.rs, crates/nyx-shell-core/src/state.rs, crates/nyx-shell-core/src/theme.rs, crates/nyx-shell-core/src/compositor.rs, crates/nyx-shell-core/src/core.rs, crates/nyx-shell-core/src/server.rs, crates/nyx-shell-core/src/window.rs, crates/nyx-shell-core/src/core/tests.rs, crates/nyx-shell-core/tests/fake_hyprland.rs, crates/nyx-shell-core/tests/burst.rs, qml/Nyx/Shell/ShellCore.qml
- **Sample paths:** {"omarchy": ["README.md", "docs/AUDIT.md", "docs/ARCHITECTURE.md", "docs/PROTOCOL.md", "docs/SECURITY.md", "docs/PERFORMANCE.md", "docs/NYXOS.md", "docs/MIGRATION.md"], "distro_detect": ["README.md", "docs/AUDIT.md", "docs/ARCHITECTURE.md", "docs/PROTOCOL.md", "docs/MIGRATION.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-dock`

- **Purpose:** # Dock A floating app dock for NyxOS and [Omarchy](https://omarchy.org). It sits at the
- **Counts:** {"omarchy": 89, "pacman": 5, "distro_detect": 2, "omarchy_path": 2}
- **Omarchy-specific findings:** code/config hits in: install.sh, uninstall.sh, apps/dock/Cargo.toml, apps/dock/src/main.rs, apps/dock/src/handover.rs, apps/dock/src/theme.rs, apps/dock/src/launch.rs, apps/dock/src/controls.rs, apps/dock/src/dock.rs, apps/dock-backend/src/main.rs, crates/nyx-dock-core/src/items.rs, crates/nyx-dock-core/src/config.rs
- **Sample paths:** {"omarchy": ["install.sh", "uninstall.sh", "AGENTS.md", "README.md", "apps/dock/Cargo.toml", "apps/dock/src/main.rs", "apps/dock/src/handover.rs", "apps/dock/src/theme.rs"], "pacman": ["install.sh"], "distro_detect": ["README.md"], "omarchy_path": ["apps/dock/src/handover.rs", "apps/dock/src/dock.rs"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-clipboard`

- **Purpose:** # Nyx Clipboard A fast floating clipboard for NyxOS, Omarchy and the Nyx suite: everything you copied,
- **Counts:** {"omarchy": 62, "pacman": 5, "distro_detect": 2}
- **Omarchy-specific findings:** code/config hits in: install.sh, uninstall.sh, crates/nyx-clipboard-core/src/lib.rs, crates/nyx-clipboard-core/src/paths.rs, crates/nyx-clipboard-core/src/omarchy.rs, crates/nyx-clipboard-core/src/prefs.rs, apps/daemon/src/main.rs, apps/daemon/src/clip.rs, apps/popup/src/theme.rs, apps/popup/src/integration.rs, apps/popup/src/main.rs, apps/settings/src/main.rs
- **Sample paths:** {"omarchy": ["install.sh", "uninstall.sh", "README.md", "crates/nyx-clipboard-core/src/lib.rs", "crates/nyx-clipboard-core/src/paths.rs", "crates/nyx-clipboard-core/src/omarchy.rs", "crates/nyx-clipboard-core/src/prefs.rs", "apps/daemon/src/main.rs"], "pacman": ["install.sh"], "distro_detect": ["README.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-store`

- **Purpose:** # Store A native software store for NyxOS and Omarchy, part of Nyx. Browse and search apps,
- **Counts:** {"omarchy": 52, "pacman": 104, "aur": 79, "distro_detect": 3}
- **Omarchy-specific findings:** code/config hits in: uninstall.sh, install.sh, apps/store/Cargo.toml, apps/store/src/blackarch.rs, apps/store/src/blackarch_dialog.rs, apps/store/src/catalog.rs, apps/store/src/prefs.rs, apps/store/src/repositories.rs, apps/store/src/transaction.rs, apps/store/src/model.rs, apps/store/src/window.rs, apps/store/src/app_page.rs
- **Sample paths:** {"omarchy": ["uninstall.sh", "README.md", "install.sh", "apps/store/README.md", "apps/store/Cargo.toml", "apps/store/src/blackarch.rs", "apps/store/src/blackarch_dialog.rs", "apps/store/src/catalog.rs"], "pacman": ["uninstall.sh", "README.md", "install.sh", "apps/store/README.md", "apps/store/Cargo.toml", "apps/store/src/blackarch.rs", "apps/store/src/catalog.rs", "apps/store/src/packages.rs"], "aur": ["README.md", "apps/store/README.md", "apps/store/src/aur.rs", "apps/store/src/catalog.rs", "apps/store/src/home.rs", "apps/store/src/transaction.rs", "apps/store/src/window.rs", "apps/store/src/app_page.rs"], "distro_detect": ["README.md", "apps/store/src/suite.rs"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-capture`

- **Purpose:** # Capture Screenshots, annotation, text and QR code reading, a colour picker and screen recording
- **Counts:** {"omarchy": 46, "pacman": 21, "distro_detect": 3, "omarchy_path": 1}
- **Omarchy-specific findings:** code/config hits in: uninstall.sh, install.sh, apps/capture/Cargo.toml, apps/capture/src/prefs.rs, apps/capture/src/settings_page.rs, apps/capture/src/window.rs, apps/capture/src/main.rs, crates/nyx-capture-core/src/webcam.rs, crates/nyx-capture-core/src/capture/grim.rs
- **Sample paths:** {"omarchy": ["uninstall.sh", "install.sh", "README.md", "apps/capture/BENCHMARKS.md", "apps/capture/README.md", "apps/capture/Cargo.toml", "apps/capture/PLAN.md", "apps/capture/src/prefs.rs"], "pacman": ["uninstall.sh", "install.sh", ".github/workflows/check.yml", ".github/workflows/release.yml", "tools/ci-bootstrap.sh"], "distro_detect": ["README.md", "crates/nyx-capture-core/src/webcam.rs"], "omarchy_path": ["apps/capture/PLAN.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-switcher`

- **Purpose:** # Switcher Window and app switching for NyxOS and [Omarchy](https://omarchy.org). Hold a key, tap
- **Counts:** {"omarchy": 45, "pacman": 5, "distro_detect": 2}
- **Omarchy-specific findings:** code/config hits in: install.sh, uninstall.sh, crates/nyx-switcher-core/src/config.rs, crates/nyx-switcher-core/src/model.rs, crates/nyx-switcher-core/src/binds.rs, apps/switcher/Cargo.toml, apps/switcher/src/integration.rs, apps/switcher/src/theme.rs, apps/switcher/src/overview.rs, apps/switcher/src/main.rs, qml/runtime/qml/Nyx/Shell/ShellCore.qml, qml/runtime/qml/Nyx/Shell/Standalone.qml
- **Sample paths:** {"omarchy": ["install.sh", "uninstall.sh", "AGENTS.md", "README.md", "crates/nyx-switcher-core/src/config.rs", "crates/nyx-switcher-core/src/model.rs", "crates/nyx-switcher-core/src/binds.rs", "apps/switcher/Cargo.toml"], "pacman": ["install.sh"], "distro_detect": ["README.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-activity`

- **Purpose:** # Activity A task manager for NyxOS and [Omarchy](https://omarchy.org). It takes its colors from the
- **Counts:** {"omarchy": 43, "pacman": 21, "distro_detect": 3, "omarchy_path": 1}
- **Omarchy-specific findings:** code/config hits in: uninstall.sh, install.sh, apps/activity/Cargo.toml, apps/activity/src/prefs.rs, apps/activity/src/startup.rs, apps/activity/src/theme.rs, apps/activity/src/paths.rs, apps/activity/src/main.rs, apps/activity/src/sampler/procs.rs, apps/activity/src/sections/startup.rs, apps/activity/src/sections/mod.rs, apps/activity/src/sections/dashboard.rs
- **Sample paths:** {"omarchy": ["uninstall.sh", "install.sh", "README.md", "apps/activity/README.md", "apps/activity/Cargo.toml", "apps/activity/src/prefs.rs", "apps/activity/src/startup.rs", "apps/activity/src/theme.rs"], "pacman": ["uninstall.sh", "install.sh", ".github/workflows/check.yml", ".github/workflows/release.yml", "tools/ci-bootstrap.sh"], "distro_detect": ["README.md", "apps/activity/src/startup.rs"], "omarchy_path": ["apps/activity/src/paths.rs"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-bar`

- **Purpose:** # Nyx Bar A full-width top bar for Hyprland, on every monitor, following the Nyx theme. It hides
- **Counts:** {"pacman": 11, "omarchy": 32, "distro_detect": 1}
- **Omarchy-specific findings:** code/config hits in: apps/bar/src/theme.rs, apps/plugin/src/main.rs, plugins/workspaces/src/main.rs, plugins/panels/src/main.rs, plugins/tray/src/main.rs, plugins/updates/plugin.toml, plugins/updates/src/main.rs, plugins/keepawake/src/main.rs
- **Sample paths:** {"pacman": ["install.sh", "plugins/updates/plugin.toml", "plugins/updates/src/main.rs", ".github/workflows/check.yml", "tools/ci-bootstrap.sh"], "omarchy": ["README.md", "apps/bar/src/theme.rs", "apps/plugin/src/main.rs", "plugins/workspaces/style.css", "plugins/workspaces/src/main.rs", "plugins/panels/src/main.rs", "plugins/tray/src/main.rs", "plugins/updates/plugin.toml"], "distro_detect": ["README.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-weather`

- **Purpose:** # Weather Forecasts, hourly conditions, radar, air quality and severe-weather alerts for the places
- **Counts:** {"omarchy": 30, "pacman": 21, "distro_detect": 3}
- **Omarchy-specific findings:** code/config hits in: uninstall.sh, install.sh, apps/weather/Cargo.toml, apps/weather/src/prefs.rs, apps/weather/src/theme.rs, apps/weather/src/charts.rs, apps/weather/src/main.rs
- **Sample paths:** {"omarchy": ["uninstall.sh", "install.sh", "README.md", "apps/weather/CLAUDE.md", "apps/weather/README.md", "apps/weather/Cargo.toml", "apps/weather/src/prefs.rs", "apps/weather/src/theme.rs"], "pacman": ["uninstall.sh", "install.sh", ".github/workflows/check.yml", ".github/workflows/release.yml", "tools/ci-bootstrap.sh"], "distro_detect": ["README.md", "apps/weather/src/prefs.rs", "apps/weather/src/main.rs"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-pulse`

- **Purpose:** # Pulse Native Telegram client for the Nyx suite, using Rust, GTK4, TDLib, shared Nyx widgets, and Media Player's playback engine and controls.
- **Counts:** {"omarchy": 29, "pacman": 21, "distro_detect": 1}
- **Omarchy-specific findings:** code/config hits in: uninstall.sh, install.sh, apps/pulse/src/theme.rs, apps/pulse/src/prefs.rs, crates/nyx-telegram-core/src/ffi.rs
- **Sample paths:** {"omarchy": ["uninstall.sh", "install.sh", "README.md", "apps/pulse/ARCHITECTURE.md", "apps/pulse/FEATURES.md", "apps/pulse/PLAN.md", "apps/pulse/src/theme.rs", "apps/pulse/src/prefs.rs"], "pacman": ["uninstall.sh", "install.sh", ".github/workflows/check.yml", ".github/workflows/release.yml", "tools/ci-bootstrap.sh"], "distro_detect": ["README.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `umbra-icons`

- **Purpose:** # Umbra A complete icon theme for Linux desktops, drawn in the colours of your theme. Folders,
- **Counts:** {"omarchy": 29, "distro_detect": 1}
- **Omarchy-specific findings:** code/config hits in: install.sh
- **Sample paths:** {"omarchy": ["install.sh", "README.md", "umbra/palette.py", "umbra/build.py", "umbra/cli.py", "tests/test_umbra.py"], "distro_detect": ["README.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-photos`

- **Purpose:** # Photos A fast, keyboard-first photo gallery for NyxOS and Omarchy, built with GTK4 and Rust. It follows the
- **Counts:** {"omarchy": 28, "pacman": 23, "distro_detect": 2}
- **Omarchy-specific findings:** code/config hits in: uninstall.sh, install.sh, apps/gallery/Cargo.toml, apps/gallery/src/actions.rs, apps/gallery/src/main.rs, apps/gallery/src/prefs.rs, apps/gallery/src/theme.rs
- **Sample paths:** {"omarchy": ["uninstall.sh", "install.sh", "README.md", "apps/gallery/README.md", "apps/gallery/Cargo.toml", "apps/gallery/src/actions.rs", "apps/gallery/src/main.rs", "apps/gallery/src/prefs.rs"], "pacman": ["uninstall.sh", "install.sh", "README.md", "apps/gallery/README.md", ".github/workflows/check.yml", ".github/workflows/release.yml", "tools/ci-bootstrap.sh"], "distro_detect": ["README.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-agents`

- **Purpose:** # Nyx Agents A native NyxOS workspace for AI coding agents: Claude Code, Codex, oh-my-pi,
- **Counts:** {"omarchy": 26, "pacman": 2, "omarchy_path": 1, "distro_detect": 2}
- **Omarchy-specific findings:** code/config hits in: install-ai-lens.sh, apps/nyx-agents/src/ui/prefs.rs, apps/nyx-agents/src/ui/theme.rs, apps/ai-lens/src/main.rs, apps/ai-lens/qml/nyx/Theme/NyxTheme.qml, tools/aihub-mockup/src/live.rs, tools/aihub-mockup/src/main.rs
- **Sample paths:** {"omarchy": ["README.md", "install-ai-lens.sh", "apps/nyx-agents/src/ui/prefs.rs", "apps/nyx-agents/src/ui/theme.rs", "apps/ai-lens/README.md", "apps/ai-lens/src/main.rs", "apps/ai-lens/qml/nyx/vendor.json", "apps/ai-lens/qml/nyx/Theme/NyxTheme.qml"], "pacman": ["install.sh", ".github/workflows/test.yml"], "omarchy_path": ["install-ai-lens.sh"], "distro_detect": ["apps/ai-lens/README.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-archive`

- **Purpose:** # Archive An archive manager for NyxOS and [Omarchy](https://omarchy.org), built on 7-Zip. Open an archive to
- **Counts:** {"omarchy": 26, "pacman": 22, "distro_detect": 2}
- **Omarchy-specific findings:** code/config hits in: uninstall.sh, install.sh, apps/archive/Cargo.toml, apps/archive/src/prefs.rs, apps/archive/src/theme.rs, apps/archive/src/main.rs
- **Sample paths:** {"omarchy": ["uninstall.sh", "install.sh", "README.md", "apps/archive/CLAUDE.md", "apps/archive/README.md", "apps/archive/Cargo.toml", "apps/archive/src/prefs.rs", "apps/archive/src/theme.rs"], "pacman": ["uninstall.sh", "install.sh", "apps/archive/src/views/home.rs", ".github/workflows/check.yml", ".github/workflows/release.yml", "tools/ci-bootstrap.sh"], "distro_detect": ["README.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-notes`

- **Purpose:** # Notes A native Rust/GTK4 Markdown workspace for Linux and the Nyx suite. Notes opens ordinary Markdown directories and existing Obsidian vaults directly. MIT licensed. Phases 1–5 writing, knowledge,
- **Counts:** {"omarchy": 26, "distro_detect": 2, "omarchy_path": 1, "pacman": 6}
- **Omarchy-specific findings:** code/config hits in: install-panel.sh, crates/notes-app/src/prefs.rs, crates/notes-panel/src/main.rs, qml/panel/nyx/Theme/NyxTheme.qml
- **Sample paths:** {"omarchy": ["STYLE.md", "PLAN.md", "install-panel.sh", "README.md", "crates/notes-app/src/prefs.rs", "crates/notes-panel/README.md", "crates/notes-panel/src/main.rs", "qml/panel/nyx/vendor.json"], "distro_detect": ["PLAN.md", "README.md"], "omarchy_path": ["install-panel.sh"], "pacman": [".github/workflows/check.yml", ".github/workflows/release.yml", "tools/ci-bootstrap.sh"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-packages`

- **Purpose:** # nyx-packages Nix packages for the Nyx applications, built for [NyxOS](https://github.com/design-nexus/nyxos).
- **Counts:** {"omarchy": 26, "pacman": 32, "distro_detect": 4, "aur": 2}
- **Omarchy-specific findings:** code/config hits in: pkgs/nyx-capture.nix, pkgs/nyx-notification-center.nix, pkgs/nyx-control-center.nix, pkgs/nyx-settings.nix, pkgs/nyx-weather.nix, pkgs/flux.nix, pkgs/nyx-platform.nix, modules/nixos/default.nix
- **Sample paths:** {"omarchy": ["README.md", "pkgs/nyx-capture.nix", "pkgs/nyx-notification-center.nix", "pkgs/nyx-control-center.nix", "pkgs/nyx-settings.nix", "pkgs/nyx-weather.nix", "pkgs/flux.nix", "pkgs/nyx-platform.nix"], "pacman": ["lib/overrides.nix", "pkgs/nyx-store.nix", "pkgs/pacman_7_1.nix", "pkgs/nyx-assistant.nix", "pkgs/flux.nix", "docs/forks.md", "docs/compatibility.md"], "distro_detect": ["pkgs/nyx-notification-center.nix", "pkgs/nyx-platform.nix", "docs/compatibility.md"], "aur": ["pkgs/flux.nix", "docs/compatibility.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-backup`

- **Purpose:** # Nyx Backup A Rust/GTK4 desktop app for encrypted Restic backups of **selected user data and readable system metadata**. Standard Restic tools can read its repositories. The desktop app is unprivileg
- **Counts:** {"omarchy": 25, "distro_detect": 1, "pacman": 16, "omarchy_path": 1, "aur": 2}
- **Omarchy-specific findings:** code/config hits in: apps/backup/src/backups.rs, apps/backup/src/main.rs, crates/backup-system/src/lib.rs, crates/backup-system/src/migration_inventory.rs, crates/backup-migrate/src/lib.rs
- **Sample paths:** {"omarchy": ["README.md", "apps/backup/src/style.css", "apps/backup/src/backups.rs", "apps/backup/src/main.rs", "crates/backup-system/src/lib.rs", "crates/backup-system/src/migration_inventory.rs", "crates/backup-migrate/src/lib.rs", "tools/migration-smoke.py"], "distro_detect": ["README.md"], "pacman": ["crates/backup-system/src/migration_inventory.rs", "crates/backup-migrate/src/lib.rs", "tools/migration-smoke.py", "docs/SECURITY.md", "docs/MIGRATION.md"], "omarchy_path": ["crates/backup-system/src/migration_inventory.rs"], "aur": ["crates/backup-migrate/src/lib.rs", "docs/MIGRATION.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-news`

- **Purpose:** # News A local news reader for NyxOS and [Omarchy](https://omarchy.org). It subscribes to RSS, Atom,
- **Counts:** {"omarchy": 24, "pacman": 21, "distro_detect": 2}
- **Omarchy-specific findings:** code/config hits in: uninstall.sh, install.sh, apps/news/Cargo.toml, apps/news/src/prefs.rs, apps/news/src/main.rs
- **Sample paths:** {"omarchy": ["uninstall.sh", "install.sh", "README.md", "apps/news/PLAN.md", "apps/news/README.md", "apps/news/Cargo.toml", "apps/news/src/prefs.rs", "apps/news/src/main.rs"], "pacman": ["uninstall.sh", "install.sh", ".github/workflows/check.yml", ".github/workflows/release.yml", "tools/ci-bootstrap.sh"], "distro_detect": ["README.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-notepad`

- **Purpose:** # Notepad A plain-text notepad for NyxOS and [Omarchy](https://omarchy.org), with tabs. It takes its colors
- **Counts:** {"omarchy": 24, "pacman": 23, "distro_detect": 2}
- **Omarchy-specific findings:** code/config hits in: uninstall.sh, install.sh, apps/notepad/Cargo.toml, apps/notepad/src/prefs.rs, apps/notepad/src/theme.rs, apps/notepad/src/main.rs
- **Sample paths:** {"omarchy": ["uninstall.sh", "install.sh", "README.md", "apps/notepad/README.md", "apps/notepad/Cargo.toml", "apps/notepad/src/prefs.rs", "apps/notepad/src/theme.rs", "apps/notepad/src/main.rs"], "pacman": ["uninstall.sh", "install.sh", "README.md", "apps/notepad/README.md", ".github/workflows/check.yml", ".github/workflows/release.yml", "tools/ci-bootstrap.sh"], "distro_detect": ["README.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-passwords`

- **Purpose:** # Passwords A password manager for a self-hosted [Vaultwarden](https://github.com/dani-garcia/vaultwarden)
- **Counts:** {"omarchy": 24, "pacman": 23, "distro_detect": 1}
- **Omarchy-specific findings:** code/config hits in: uninstall.sh, install.sh, apps/passwords/src/app/prefs.rs, apps/passwords/src/app/settings.rs, apps/passwords/src/daemon/watch.rs
- **Sample paths:** {"omarchy": ["uninstall.sh", "install.sh", "README.md", "apps/passwords/docs/PLAN.md", "apps/passwords/docs/SECURITY.md", "apps/passwords/src/app/prefs.rs", "apps/passwords/src/app/settings.rs", "apps/passwords/src/daemon/watch.rs"], "pacman": ["uninstall.sh", "install.sh", ".github/workflows/release.yml", ".github/workflows/check.yml", "tools/ci-bootstrap.sh"], "distro_detect": ["README.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-torrents`

- **Purpose:** # Torrents A BitTorrent client for NyxOS and [Omarchy](https://omarchy.org). It follows the
- **Counts:** {"omarchy": 24, "pacman": 24, "distro_detect": 3}
- **Omarchy-specific findings:** code/config hits in: uninstall.sh, install.sh, apps/torrents/Cargo.toml, apps/torrents/src/main.rs, apps/torrents/src/theme.rs, apps/torrents/src/prefs.rs, apps/torrents/src/sections/mod.rs
- **Sample paths:** {"omarchy": ["uninstall.sh", "install.sh", "README.md", "apps/torrents/README.md", "apps/torrents/Cargo.toml", "apps/torrents/src/main.rs", "apps/torrents/src/theme.rs", "apps/torrents/src/prefs.rs"], "pacman": ["uninstall.sh", "install.sh", "apps/torrents/build.rs", "apps/torrents/src/sections/search.rs", ".github/workflows/check.yml", ".github/workflows/release.yml", "tools/ci-bootstrap.sh"], "distro_detect": ["README.md", "apps/torrents/src/main.rs"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-git`

- **Purpose:** # Git A native Rust + GTK4 Git client in the Nyx Suite. The foundation, core workflow,
- **Counts:** {"omarchy": 23, "pacman": 34, "aur": 2, "distro_detect": 1}
- **Omarchy-specific findings:** code/config hits in: uninstall.sh, install.sh, apps/git/src/prefs.rs, apps/git/src/ui/workspace.rs
- **Sample paths:** {"omarchy": ["uninstall.sh", "install.sh", "README.md", "apps/git/README.md", "apps/git/PLAN.md", "apps/git/src/prefs.rs", "apps/git/src/ui/workspace.rs"], "pacman": ["uninstall.sh", "install.sh", "README.md", "apps/git/README.md", "apps/git/PLAN.md", "apps/git/packaging/build.sh", ".github/workflows/check.yml", ".github/workflows/release.yml"], "aur": ["README.md", "apps/git/README.md"], "distro_detect": ["README.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-media-player`

- **Purpose:** # Media Player A video player for NyxOS and [Omarchy](https://omarchy.org). It keeps your movies and TV shows in
- **Counts:** {"omarchy": 23, "pacman": 21, "distro_detect": 4}
- **Omarchy-specific findings:** code/config hits in: uninstall.sh, install.sh, apps/media-player/Cargo.toml, apps/media-player/src/prefs.rs, apps/media-player/src/theme.rs, apps/media-player/src/main.rs
- **Sample paths:** {"omarchy": ["uninstall.sh", "install.sh", "README.md", "apps/media-player/README.md", "apps/media-player/Cargo.toml", "apps/media-player/src/prefs.rs", "apps/media-player/src/theme.rs", "apps/media-player/src/main.rs"], "pacman": ["uninstall.sh", "install.sh", ".github/workflows/check.yml", ".github/workflows/release.yml", "tools/ci-bootstrap.sh"], "distro_detect": ["README.md", "apps/media-player/Cargo.toml", "apps/media-player/src/main.rs"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-music`

- **Purpose:** # Music A music player for NyxOS and [Omarchy](https://omarchy.org). It plays your music library and
- **Counts:** {"omarchy": 23, "pacman": 21, "distro_detect": 4}
- **Omarchy-specific findings:** code/config hits in: uninstall.sh, install.sh, apps/music/Cargo.toml, apps/music/src/theme.rs, apps/music/src/prefs.rs, apps/music/src/main.rs
- **Sample paths:** {"omarchy": ["uninstall.sh", "install.sh", "README.md", "apps/music/README.md", "apps/music/Cargo.toml", "apps/music/src/theme.rs", "apps/music/src/prefs.rs", "apps/music/src/main.rs"], "pacman": ["uninstall.sh", "install.sh", ".github/workflows/check.yml", ".github/workflows/release.yml", "tools/ci-bootstrap.sh"], "distro_detect": ["README.md", "apps/music/Cargo.toml", "apps/music/src/main.rs"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-pdf`

- **Purpose:** # PDF A PDF viewer and editor for NyxOS and [Omarchy](https://omarchy.org). It opens a file quickly,
- **Counts:** {"omarchy": 23, "pacman": 23, "distro_detect": 2}
- **Omarchy-specific findings:** code/config hits in: uninstall.sh, install.sh, apps/pdf/Cargo.toml, apps/pdf/src/prefs.rs, apps/pdf/src/theme.rs, apps/pdf/src/main.rs
- **Sample paths:** {"omarchy": ["uninstall.sh", "install.sh", "README.md", "apps/pdf/README.md", "apps/pdf/Cargo.toml", "apps/pdf/src/prefs.rs", "apps/pdf/src/theme.rs", "apps/pdf/src/main.rs"], "pacman": ["uninstall.sh", "install.sh", "README.md", "apps/pdf/README.md", ".github/workflows/check.yml", ".github/workflows/release.yml", "tools/ci-bootstrap.sh"], "distro_detect": ["README.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-office`

- **Purpose:** # Office Suite Three home office apps for NyxOS and [Omarchy](https://omarchy.org): **Write** for
- **Counts:** {"omarchy": 22, "pacman": 23, "distro_detect": 2}
- **Omarchy-specific findings:** code/config hits in: install.sh, uninstall.sh, apps/office/Cargo.toml, apps/office/src/prefs.rs, apps/office/src/theme.rs
- **Sample paths:** {"omarchy": ["install.sh", "uninstall.sh", "README.md", "apps/office/README.md", "apps/office/Cargo.toml", "apps/office/src/prefs.rs", "apps/office/src/theme.rs"], "pacman": ["install.sh", "uninstall.sh", "README.md", "apps/office/README.md", ".github/workflows/check.yml", ".github/workflows/release.yml", "tools/ci-bootstrap.sh"], "distro_detect": ["README.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-calendar`

- **Purpose:** # Calendar A calendar for NyxOS and Omarchy: the calendars from your iCloud, Fastmail,
- **Counts:** {"omarchy": 21, "pacman": 21, "distro_detect": 2}
- **Omarchy-specific findings:** code/config hits in: uninstall.sh, install.sh, apps/calendar/Cargo.toml, apps/calendar/src/prefs.rs, apps/calendar/src/main.rs
- **Sample paths:** {"omarchy": ["uninstall.sh", "install.sh", "README.md", "docs/TESTING.md", "apps/calendar/CLAUDE.md", "apps/calendar/Cargo.toml", "apps/calendar/src/prefs.rs", "apps/calendar/src/main.rs"], "pacman": ["uninstall.sh", "install.sh", "tools/ci-bootstrap.sh", ".github/workflows/check.yml", ".github/workflows/release.yml"], "distro_detect": ["README.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-fonts`

- **Purpose:** # Fonts A font manager for NyxOS and [Omarchy](https://omarchy.org). Search every family on
- **Counts:** {"omarchy": 21, "pacman": 21, "distro_detect": 2}
- **Omarchy-specific findings:** code/config hits in: uninstall.sh, install.sh, apps/fonts/src/prefs.rs, apps/fonts/src/theme.rs
- **Sample paths:** {"omarchy": ["uninstall.sh", "install.sh", "README.md", "apps/fonts/README.md", "apps/fonts/src/prefs.rs", "apps/fonts/src/theme.rs"], "pacman": ["uninstall.sh", "install.sh", ".github/workflows/check.yml", ".github/workflows/release.yml", "tools/ci-bootstrap.sh"], "distro_detect": ["README.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-chat`

- **Purpose:** # Chat A desktop chat client for [Nyx AI Core](https://github.com/design-nexus/nyx-ai) (the suite's shared llama.cpp runtime) and optional [Ollama](https://ollama.com), built with GTK 4. It chats with
- **Counts:** {"omarchy": 20, "pacman": 21, "distro_detect": 3}
- **Omarchy-specific findings:** code/config hits in: uninstall.sh, install.sh, apps/chat/src/prefs.rs, apps/chat/src/theme.rs
- **Sample paths:** {"omarchy": ["uninstall.sh", "install.sh", "README.md", "apps/chat/README.md", "apps/chat/src/prefs.rs", "apps/chat/src/theme.rs"], "pacman": ["uninstall.sh", "install.sh", ".github/workflows/check.yml", ".github/workflows/release.yml", "tools/ci-bootstrap.sh"], "distro_detect": ["README.md", "apps/chat/README.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-reminders`

- **Purpose:** # Reminders Your task lists from Google Tasks, Microsoft To Do, Nextcloud, compatible CalDAV servers and this
- **Counts:** {"omarchy": 20, "pacman": 21, "distro_detect": 2}
- **Omarchy-specific findings:** code/config hits in: uninstall.sh, install.sh, apps/reminders/Cargo.toml, apps/reminders/src/prefs.rs, apps/reminders/src/main.rs
- **Sample paths:** {"omarchy": ["uninstall.sh", "install.sh", "README.md", "docs/TESTING.md", "apps/reminders/Cargo.toml", "apps/reminders/src/prefs.rs", "apps/reminders/src/main.rs"], "pacman": ["uninstall.sh", "install.sh", ".github/workflows/check.yml", ".github/workflows/release.yml", "tools/ci-bootstrap.sh"], "distro_detect": ["README.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-mail`

- **Purpose:** # Mail Mail for NyxOS and Omarchy: your Gmail, iCloud, Fastmail and other IMAP mail accounts in one inbox,
- **Counts:** {"omarchy": 19, "pacman": 21, "distro_detect": 2}
- **Omarchy-specific findings:** code/config hits in: uninstall.sh, install.sh, apps/mail/Cargo.toml, apps/mail/src/prefs.rs, apps/mail/src/main.rs
- **Sample paths:** {"omarchy": ["uninstall.sh", "install.sh", "README.md", "docs/TESTING.md", "apps/mail/Cargo.toml", "apps/mail/src/prefs.rs", "apps/mail/src/main.rs"], "pacman": ["uninstall.sh", "install.sh", ".github/workflows/check.yml", ".github/workflows/release.yml", "tools/ci-bootstrap.sh"], "distro_detect": ["README.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-theater`

- **Purpose:** # Theater Your Plex and Jellyfin movies and shows in one GTK 4 window: browse them together,
- **Counts:** {"omarchy": 16, "pacman": 21, "distro_detect": 1}
- **Omarchy-specific findings:** code/config hits in: uninstall.sh, install.sh, apps/theater/src/prefs.rs, apps/theater/src/theme.rs
- **Sample paths:** {"omarchy": ["uninstall.sh", "install.sh", "README.md", "apps/theater/src/prefs.rs", "apps/theater/src/theme.rs"], "pacman": ["uninstall.sh", "install.sh", ".github/workflows/check.yml", ".github/workflows/release.yml", "tools/ci-bootstrap.sh"], "distro_detect": ["README.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-contacts`

- **Purpose:** # Contacts A local address book: contacts, favorites, lists, upcoming birthdays, duplicates, and
- **Counts:** {"omarchy": 15, "pacman": 21, "distro_detect": 1}
- **Omarchy-specific findings:** code/config hits in: uninstall.sh, install.sh, apps/contacts/src/prefs.rs
- **Sample paths:** {"omarchy": ["uninstall.sh", "install.sh", "README.md", "apps/contacts/src/prefs.rs"], "pacman": ["uninstall.sh", "install.sh", ".github/workflows/check.yml", ".github/workflows/release.yml", "tools/ci-bootstrap.sh"], "distro_detect": ["README.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-lyra`

- **Purpose:** # Lyra An unofficial YouTube Music app for NyxOS, in GTK4 and Nyx Design 2.0. Lyra plays through
- **Counts:** {"omarchy": 15, "pacman": 19, "distro_detect": 1}
- **Omarchy-specific findings:** code/config hits in: uninstall.sh, install.sh, apps/lyra/src/prefs.rs
- **Sample paths:** {"omarchy": ["uninstall.sh", "install.sh", "README.md", "apps/lyra/src/prefs.rs"], "pacman": ["uninstall.sh", "install.sh", "tools/ci-bootstrap.sh", ".github/workflows/check.yml"], "distro_detect": ["README.md"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

### `nyx-containers`

- **Purpose:** # Nyx Containers A native GTK4 app for your VMs, Linux containers and Docker on this computer and
- **Counts:** {"pacman": 15, "omarchy": 5, "distro_detect": 2}
- **Omarchy-specific findings:** code/config hits in: apps/containers/src/prefs.rs, apps/containers/src/main.rs, apps/containers/src/engines/incus.rs
- **Sample paths:** {"pacman": ["install.sh", "apps/containers/src/services/diagnose.rs", "tools/ci-bootstrap.sh", ".github/workflows/check.yml", ".github/workflows/release.yml"], "omarchy": ["README.md", "apps/containers/src/prefs.rs", "apps/containers/src/main.rs", "apps/containers/src/engines/incus.rs"], "distro_detect": ["README.md", "apps/containers/src/main.rs"]}
- **Proposed removals:** Omarchy command prefer-paths; Arch/AUR/pacman install helpers; Omarchy config paths; dual-distro branches; docs claiming Omarchy support (non-historical).
- **Required NyxOS replacements:** `nyx-platform` jobs / System Manager / Nix packaging / native Settings pages already on NyxOS.
- **Affected functionality:** Settings/software/theme/extensions; Store; Control Center tiles that shell out to `omarchy-*`; packaging helpers.
- **Cross-repo implications:** Callers of `omarchy-*` and `nyx_desktop::omarchy`; flake packaging of pacman/libalpm.
- **Risks:** Removing prefer-`omarchy-*` before every job exists in `nyx-platform` breaks desktop actions on Omarchy hosts (acceptable: NyxOS-only) and may break NyxOS if a job is missing.
- **Validation tests:** On Nocturne — exercise Settings pages, Control Center tiles, Store updates, theme switch, Wi-Fi/VPN/power; `rg omarchy` clean in runtime crates; rebuild system.

## Medium

### `nyx-accounts`
- Purpose: # Nyx Online Accounts Native Rust account authentication service and shared client/protocol adapters, developed on `feature/nyx-online-accounts`.
- Counts: `{"omarchy": 5}`
- Code files: n/a
- Proposed: remove Omarchy/Arch-only branches; keep generic Hyprland/Wayland/systemd.
- Validation: build package; launch app on Nocturne if shipped.

### `nyx-ai`
- Purpose: # Nyx AI Core The shared local model runtime for NyxOS. One daemon, `nyx-aid`, runs llama.cpp
- Counts: `{"pacman": 2, "omarchy": 1}`
- Code files: n/a
- Proposed: remove Omarchy/Arch-only branches; keep generic Hyprland/Wayland/systemd.
- Validation: build package; launch app on Nocturne if shipped.

### `nyx-calculator`
- Purpose: # Nyx Calculator A fast, lightweight desktop calculator for NyxOS and Omarchy, part of the Nyx application suite.
- Counts: `{"omarchy": 19, "distro_detect": 2, "pacman": 4}`
- Code files: crates/calculator-app/Cargo.toml, crates/calculator-app/src/prefs.rs, crates/calculator-app/src/main.rs
- Proposed: remove Omarchy/Arch-only branches; keep generic Hyprland/Wayland/systemd.
- Validation: build package; launch app on Nocturne if shipped.

### `nyx-cloud`
- Purpose: # Cloud Shared, user-scoped rclone storage for Files and Settings. This repository builds
- Counts: `{"omarchy": 1, "distro_detect": 1, "pacman": 4}`
- Code files: n/a
- Proposed: remove Omarchy/Arch-only branches; keep generic Hyprland/Wayland/systemd.
- Validation: build package; launch app on Nocturne if shipped.

### `nyx-desktop-widgets`
- Purpose: # Nyx Desktop Widgets Widgets on the NyxOS desktop, behind windows, on every monitor. Every widget is a
- Counts: `{"omarchy": 7, "pacman": 4}`
- Code files: apps/desktop-widgets/src/theme.rs, apps/desktop-widgets/src/screens.rs, apps/desktop-widgets-backend/src/screens.rs
- Proposed: remove Omarchy/Arch-only branches; keep generic Hyprland/Wayland/systemd.
- Validation: build package; launch app on Nocturne if shipped.

### `nyx-greeter`
- Purpose: # Nyx Greeter The NyxOS login screen: a [greetd](https://sr.ht/~kennylevinsen/greetd/) greeter in
- Counts: `{"pacman": 4}`
- Code files: n/a
- Proposed: remove Omarchy/Arch-only branches; keep generic Hyprland/Wayland/systemd.
- Validation: build package; launch app on Nocturne if shipped.

### `nyx-home`
- Purpose: # Home Nyx Home is a native Linux frontend for an existing Home Assistant instance, with a
- Counts: `{"omarchy": 3, "distro_detect": 1, "pacman": 4}`
- Code files: src/prefs.rs, src/kind_colors.rs
- Proposed: remove Omarchy/Arch-only branches; keep generic Hyprland/Wayland/systemd.
- Validation: build package; launch app on Nocturne if shipped.

### `nyx-maps`
- Purpose: # Nyx Maps A lightweight, native Linux desktop mapping application built with Rust and GTK4. Part of the Nyx desktop suite, for NyxOS and Omarchy.
- Counts: `{"omarchy": 7, "pacman": 5, "distro_detect": 2}`
- Code files: Cargo.toml, src/settings.rs
- Proposed: remove Omarchy/Arch-only branches; keep generic Hyprland/Wayland/systemd.
- Validation: build package; launch app on Nocturne if shipped.

### `nyx-share`
- Purpose: # Share One Share Sheet for the Nyx suite and any Linux app: send files, images, text and
- Counts: `{"omarchy": 3, "distro_detect": 1}`
- Code files: apps/share-sheet/src/prefs.rs
- Proposed: remove Omarchy/Arch-only branches; keep generic Hyprland/Wayland/systemd.
- Validation: build package; launch app on Nocturne if shipped.

### `nyx-system`
- Purpose: # Nyx System NyxOS's system services: the layer Nyx Settings, Welcome, Store, the `nyx` command
- Counts: `{"omarchy": 7}`
- Code files: apps/themed/src/main.rs, apps/themed/src/outputs.rs, apps/themed/src/service.rs
- Proposed: remove Omarchy/Arch-only branches; keep generic Hyprland/Wayland/systemd.
- Validation: build package; launch app on Nocturne if shipped.

### `nyx-transfer`
- Purpose: # Transfer Transfer is Nyx's standalone local and remote file-transfer application. The
- Counts: `{"omarchy": 2, "distro_detect": 1, "pacman": 4}`
- Code files: apps/nyx-transfer/src/settings.rs
- Proposed: remove Omarchy/Arch-only branches; keep generic Hyprland/Wayland/systemd.
- Validation: build package; launch app on Nocturne if shipped.

### `nyx-voice`
- Purpose: # Nyx Voice The Nyx desktop's speech service: dictation into any window, listening and speaking for
- Counts: `{"pacman": 3, "omarchy": 9, "distro_detect": 2}`
- Code files: n/a
- Proposed: remove Omarchy/Arch-only branches; keep generic Hyprland/Wayland/systemd.
- Validation: build package; launch app on Nocturne if shipped.

## Low / none

| Repo | Severity | Counts |
|------|----------|--------|
| `nyx-installer` | none | `{}` |
| `nyx-plymouth` | low | `{"pacman": 1}` |
| `nyx-wallpapers` | none | `{}` |
| `nyx-welcome` | none | `{}` |

## Cross-cutting findings

1. **`nyx-platform` (in `nyx-core`)** prefers `omarchy-JOB` then `nyx-platform JOB` — central compatibility layer to remove/simplify for NyxOS-only.
2. **`nyx-settings`** is the densest remaining Omarchy surface (software/AUR/theme/extensions).
3. **`nyx-store` / `pacman_7_1`** in `nyx-packages` — Arch packaging leftover for Store/libalpm.
4. **Installer/welcome** — little/no Omarchy code; mostly clean.
5. **Generic keep:** Hyprland, Wayland, systemd, NetworkManager, PipeWire, greetd — not Omarchy-specific.
6. **Polkit/D-Bus IDs** `io.github.nyxos_project.*` intentionally retained (ABI); only vendor URLs moved to design-nexus.

## Recommended Phase 4 waves

1. `nyx-core`/`nyx-platform`: drop omarchy prefer-path; NyxOS-only command resolution.
2. `nyx-settings` + control-center/bar callers: remove Omarchy branches; wire to nyx-platform/System Manager.
3. `nyx-store` + `nyx-packages` pacman/AUR packaging: Nix/System Manager only.
4. Remaining medium/low app leftovers + docs.
5. CI: drop Arch-container app CI where NyxOS nix CI already covers (careful, incremental).

## STOP

Audit complete. Await explicit approval before Phase 4 code removals beyond repository URL consolidation already done in Phase 1.
