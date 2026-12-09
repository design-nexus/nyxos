# Fedora 45 x86_64 package compatibility and gaps

## Verification scope

Checked Fedora 45 Everything [release metadata](https://download.fedoraproject.org/pub/fedora/linux/releases/45/Everything/x86_64/os/repodata/repomd.xml) and [updates metadata](https://download.fedoraproject.org/pub/fedora/linux/updates/45/Everything/x86_64/repodata/repomd.xml) on November 20, 2026. The downloaded primary data matched the checksums in both metadata indexes. The package index covers 67,732 exact names and filters out other architectures. An empty RPM cell means the corresponding metadata contained no exact name match. A binary may be shipped by a differently named RPM. Metadata establishes published versions and provides. It leaves package signatures, transitive solve results, runtime compatibility and third-party availability to their respective verification steps.

Sources for Nyx requirements include [lib/default.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/lib/default.nix), [lib/upstreams.json](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/lib/upstreams.json), [flake.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/flake.nix), [pkgs/nyx-shell.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-shell.nix), [pkgs/nyx-voice.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-voice.nix), [pkgs/nyx-pulse.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-pulse.nix), and [flake.lock](https://github.com/nyxos-project/nyxos/blob/86fab8dee4df7bce760b213850125052e7283a50/flake.lock). Both release and updates versions are shown where present. Preferred routes are official Fedora, signed Nyx RPMs, trusted external RPMs, Flatpak for suitable apps, then custom builds. The catalog’s current Flatpak IDs identify candidates. External checks below establish publication for selected cases. Proprietary redistribution, signed Nyx RPM metadata, CUDA driver policy, RPM co-install conflicts and complete per-app dependency solves remain open.

## Critical compatibility decisions

- Package the selected Nyx Hyprland revision and its ABI-coupled plugins together with matching portal and helper versions. Confirm dependency ownership and update coordination. Even nominally available upstream packages require patch and API comparison.
- Quickshell 0.2.1 snapshot is older than the host’s 0.3.0. Validate the actual imported QML modules and driver behavior with Fedora Qt before establishing minimum versions. Shell and companion components rely on QtMultimedia’s plugins, not merely the shared library.
- Preserve distinct versions for TDLib and libical until native APIs pass the pinned app tests. The checked libshumate provides the required 1.7 family. ONNX Runtime and stock llama.cpp can be scored on metadata, with sherpa and Prism-specific linkage and capabilities to verify.
- Resolve Limine, session manager, hardware tools and signer packaging before declaring a bootable or supportable Fedora build. Use the separately approved Secure Boot trust model and physical firmware validation.

## External package evidence

| Package or capability | Fedora 45 x86_64 evidence | Decision |
| --- | --- | --- |
| Hyprland, hypridle, hyprlock, hyprsunset and UWSM | The mineiro COPR primary metadata publishes Hyprland 0.56.2-4.fc45, hypridle 0.1.8-3.fc45, hyprlock 0.9.6-3.fc45, hyprsunset 0.4.0-3.fc45 and UWSM 0.27.0-1.fc45. The solopasha Fedora 45 x86_64 repomd endpoint returned HTTP 404. [Published mineiro metadata](https://download.copr.fedorainfracloud.org/results/mineiro/hyprland/fedora-45-x86_64/repodata/repomd.xml) | Hyprland is older than the Nyx 0.57.2 baseline and has unverified patch parity. Separate helper builds are candidates pending source provenance, trust and compatibility. |
| Conditional NVIDIA | RPM Fusion's Fedora 45 NVIDIA repository publishes 620.70.06-1.fc45 proprietary driver, CUDA userspace RPMs and matching akmods for x86_64. [Driver artifacts](https://archive.rpmfusion.org/Mirrors/rpmfusion.org/nonfree/fedora/nvidia-driver/45/x86_64/x/), [akmods](https://archive.rpmfusion.org/Mirrors/rpmfusion.org/nonfree/fedora/nvidia-driver/45/x86_64/a/) | External candidate. Check supported GPUs, kernel/module signing, NVIDIA/CUDA prerequisites and licensing. |
| Steam | Flathub AppStream lists 1.0.0.87 and the `app/com.valvesoftware.Steam/x86_64/stable` ref resolved. It is the pinned catalog's sole dedicated Flatpak item. [AppStream metadata](https://flathub.org/api/v2/appstream/com.valvesoftware.Steam), [stable ref](https://dl.flathub.org/repo/refs/heads/app/com.valvesoftware.Steam/x86_64/stable) | Optional candidate. Review Flatpak runtime, graphics and controller behavior. |
| Signed NyxOS RPMs | No repository URL, signed metadata or signing identity was established in the inspected project configuration. | Availability unknown. Keep dedicated Nyx RPM publication as Phase A work. |

Check concrete collision candidates during packaging. A Nyx Hyprland package and another compositor package could own the same binaries, session files and portal registrations. The higher libical and TDLib releases require confirming SONAME and devel/pkg-config ownership before replacing or co-installing system libraries. Quickshell must resolve the packaged Qt plugin tree and consistent QML paths. Confirm Steam's proprietary and 32-bit host/runtime boundary separately if an RPM route is considered.

## RPM provides

| Required capability or queried provide | Fedora 45 provider and version |
| --- | --- |
| pkgconfig(gtk4) | gtk4-devel 4.24.1-1.fc45.x86_64 |
| pkgconfig(libadwaita-1) | libadwaita-devel 1.10.0-2.fc45.x86_64 |
| pkgconfig(libshumate-1.0) | — |
| pkgconfig(libical) | libical-devel 3.0.20-11.fc45.x86_64 |
| pkgconfig(webkitgtk-6.0) | webkitgtk6.0-devel 2.54.2-1.fc45.x86_64 |
| pkgconfig(webkit2gtk-4.1) | webkit2gtk4.1-devel 2.54.2-1.fc45.x86_64 |
| pkgconfig(libtorrent-rasterbar) | rb_libtorrent-devel 2.0.11-9.fc45.x86_64 |
| pkgconfig(onnxruntime) | — |
| cmake(Qt6) | qt6-qtbase-devel 6.11.2-3.fc45.x86_64 |
| cmake(Qt6Multimedia) | qt6-qtmultimedia-devel 6.11.2-2.fc45.x86_64 |
| libtdjson.so.1()(64bit) | — |
| pkgconfig(aquamarine) | — |
| pkgconfig(hyprlang) | hyprlang-devel 0.6.4-5.fc45.x86_64 |

## Package register

Includes explicitly reviewed platform and component prerequisites, source package recipe arguments, catalog RPM candidates and exposed active-system packages. Recipe arguments used only by Nix packaging may need conventional equivalents. Entries mapped through RPM name aliases require validating the executable or ABI actually consumed.

| Nyx/package dependency | Fedora RPM queried | Fedora 45 release | Fedora 45 updates | Route / status | Requirement / evidence |
| --- | --- | --- | --- | --- | --- |
| acl | acl | 2.4.0-2.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| addDriverRunpath | addDriverRunpath | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| adw-gtk3 | adw-gtk3-theme | 6.4-4.fc45.noarch | 6.5-1.fc45.noarch | Official RPM evidence; compatibility review open | Theme install. Check namespace and file ownership |
| adwaita-fonts | adwaita-fonts | — | — | Provider, external source or packaging unresolved | Default/asset candidate |
| adwaita-icon-theme | adwaita-icon-theme | 51.0-1.fc45.noarch | — | Official RPM evidence; compatibility review open | Fallback cursor and symbols |
| alsa-lib | alsa-lib | 1.2.16.1-2.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| amd-gpu-firmware | amd-gpu-firmware | 20260916-1.fc45.noarch | 20261019-1.fc45.noarch | Official RPM evidence; compatibility review open | AMD GPU firmware |
| amd-ucode-firmware | amd-ucode-firmware | 20260916-1.fc45.noarch | 20261019-1.fc45.noarch | Official RPM evidence; compatibility review open | AMD microcode candidate |
| ansible | ansible | 15.0.0~a1-1.fc45.noarch | 15.0.0~b1-1.fc45.noarch | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| antigravity-app | antigravity-app | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| antigravity-cli | antigravity-cli | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| antigravity-ide | antigravity-ide | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| aquamarine | aquamarine | — | — | Provider, external source or packaging unresolved | Pinned graphics stack and Hyprland ABI |
| ardour | ardour | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| asusctl | asusctl | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| at-spi2-core | at-spi2-core | 2.62.0.1-1.fc45.x86_64 | 2.62.1-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Accessibility bus |
| attr | attr | 2.6.0-2.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| audacity | audacity | 3.7.9-2.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| autoPatchelfHook | autoPatchelfHook | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| avahi | avahi | 0.9~rc2-9.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| bash-interactive | bash-interactive | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| bat | bat | 0.26.1-4.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| bcache-tools | bcache-tools | 1.1-17.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| bind | bind | 32:9.18.50-35.fc45.x86_64 | 32:9.18.51^git20261102.973d8646-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| bluez | bluez | 5.87+1.git8750129efca8-1.fc45.x86_64 | 5.88-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Host 5.86; test Bluetooth audio and devices |
| boost | boost | 1.90.0-13.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| brave | brave | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| brightnessctl | brightnessctl | 0.5.1-17.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| btop | btop | 1.4.7-2.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| btrfs-progs | btrfs-progs | 7.1-1.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Btrfs subvolume, snapshot and swapfile tools |
| bubblewrap | bubblewrap | 0.12.0-1.fc45.x86_64 | 0.13.1-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| buildFHSEnv | buildFHSEnv | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| buildGoModule | buildGoModule | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| buildNpmPackage | buildNpmPackage | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| bzip2 | bzip2 | 1.0.8-24.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| cacert | cacert | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| cage | cage | 0.3.1-2.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Live installer compositor |
| cargo | cargo | 1.98.1-1.fc45.x86_64 | 1.100.0-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Vendoring/source policy and Cargo git dependencies |
| chatgpt-desktop | chatgpt-desktop | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| chromium | chromium | 154.0.8037.97-1.fc45.x86_64 | 157.0.8103.78-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| clang | clang | 23.1.2-2.fc45.x86_64 | 23.1.5-2.fc45.x86_64 | Official RPM evidence; compatibility review open | bindgen and Mozilla build requirements |
| clang-tools | clang-tools | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| claude-code | claude-code | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| cmake | cmake | 4.3.0-5.fc45.x86_64 | 4.3.0-7.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| code-cursor | code-cursor | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| codex | codex | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| copyDesktopItems | copyDesktopItems | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| coreutils | coreutils | 9.11-6.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| coreutils-full | coreutils | 9.11-6.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| cpio | cpio | 2.15-10.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| createrepo_c | createrepo_c | 1.2.1-11.fc45.x86_64 | 1.2.6-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Signed Nyx repository metadata |
| crush | crush | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| cryptsetup | cryptsetup | 2.8.8-1.fc45.x86_64 | — | Official RPM evidence; compatibility review open | LUKS2 |
| cudaPackages | cudaPackages | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| curl | curl | 8.21.0-6.fc45.x86_64 | 8.21.0-9.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| cursor-cli | cursor-cli | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| dbus | dbus | 1:1.16.2-6.fc45.x86_64 | 1:1.16.4-2.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| dbus-broker | dbus-broker | 37-9.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| dbus-glib | dbus-glib | 0.112-14.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| dconf | dconf | 51.0-1.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| design | design | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| desktop-file-utils | desktop-file-utils | 0.28-8.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| devenv | devenv | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| diffutils | diffutils | 3.12-6.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| direnv | direnv | 2.37.1-7.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| discord | discord | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| distrobox | distrobox | 1.8.2.5-2.fc45.noarch | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| dnf5 | dnf5 | 5.4.6.0-3.fc45.x86_64 | 5.4.8.0-2.fc45.x86_64 | Official RPM evidence; compatibility review open | Approved package management API |
| docker | docker | — | — | Provider, external source or packaging unresolved | Optional package name and distribution decision |
| docker-cli | docker-cli | 29.7.2-1.fc45.x86_64 | 29.9.3-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Optional package presence |
| docker-compose | docker-compose | 5.5.1-1.fc45.x86_64 | 5.7.1-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| dosfstools | dosfstools | 4.2-19.fc45.x86_64 | — | Official RPM evidence; compatibility review open | FAT formatting |
| dpkg | dpkg | 1.23.7-2.fc45.x86_64 | 1.23.11-2.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| dracut | dracut | 111-4.fc45.x86_64 | 111-5.fc45.x86_64 | Official RPM evidence; compatibility review open | Initramfs and LUKS/Fedora storage integration |
| efibootmgr | efibootmgr | 18-13.fc45.x86_64 | — | Official RPM evidence; compatibility review open | EFI entry management |
| eigen_5 | eigen_5 | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| eza | eza | 0.23.5-1.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| fd | fd-find | 10.4.2-6.fc45.x86_64 | 10.5.2-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| fetchFromGitLab | fetchFromGitLab | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| ffmpeg | ffmpeg | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| ffmpeg-headless | ffmpeg-headless | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| ffmpeg_8 | ffmpeg_8 | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| ffmpegthumbnailer | ffmpegthumbnailer | 2.3.0-4.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| file | file | 5.48-3.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| findutils | findutils | 1:4.11.0-2.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| firefox | firefox | 158.0.1-2.fc45.x86_64 | 160.0-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| flatpak | flatpak | 1.19.0^really1.18.4-1.fc45.x86_64 | — | Official RPM evidence; compatibility review open | External desktop apps and user-scoped workflows |
| flux | flux | — | — | Custom Nyx RPM candidate | Patched device connectivity service v0.19.1 |
| fontconfig | fontconfig | 2.18.3-2.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| foot | foot | 1.28.0-1.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| fprintd | fprintd | 1.94.5-6.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Conditional fingerprint support |
| freetype | freetype | 2.14.3-2.fc45.x86_64 | 2.14.3-3.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| fuse | fuse | 2.9.9-26.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| fwupd | fwupd | 2.1.8-1.fc45.x86_64 | 2.1.10-1.fc45.x86_64 | Official RPM evidence; compatibility review open | LVFS hardware support |
| fzf | fzf | 0.74.4-1.fc45.x86_64 | 0.74.5-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| gawk | gawk | 5.4.1-1.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| gaze | gaze | — | — | Provider, external source or packaging unresolved | Third-party source pin v0.5.2 |
| gcc | gcc | 16.2.1-2.fc45.1.x86_64 | 16.2.1-3.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| gdisk | gdisk | 1.0.10-6.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Installer sgdisk |
| geoclue2 | geoclue2 | 2.8.2-2.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Location provider policy |
| gh | gh | 2.97.0-1.fc45.x86_64 | 2.104.0-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| gimp | gimp | 2:3.2.6-2.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| git | git | 2.55.0-2.fc45.x86_64 | 2.56.1-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| git-lfs | git-lfs | 3.7.1-6.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| glib | glib | 1:1.2.10-78.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| glib-networking | glib-networking | 2.90.0-1.fc45.x86_64 | 2.90.1-1.fc45.x86_64 | Official RPM evidence; compatibility review open | GIO HTTPS |
| glib2 | glib2 | 2.90.0-1.fc45.x86_64 | 2.90.1-1.fc45.x86_64 | Official RPM evidence; compatibility review open | GIO, DBus and schemas |
| glibc | glibc | 2.44-1.fc45.x86_64 | 2.44-2.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| gnome-boxes | gnome-boxes | 50.0-8.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| gnome-keyring | gnome-keyring | 51.1-1.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| gnugrep | gnugrep | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| gnumake | gnumake | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| gnused | gnused | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| gnutar | gnutar | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| go | go | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| go_1_27 | go_1_27 | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| gobject-introspection | gobject-introspection | 1.86.0-11.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| google-noto-emoji-color-fonts | google-noto-emoji-color-fonts | — | — | Provider, external source or packaging unresolved | Default emoji fallback |
| gptfdisk | gptfdisk | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| greetd | greetd | 0.10.3-12.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Nyx Greeter frontend and PAM session contracts |
| grim | grim | 1.5.0-4.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| grok-build | grok-build | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| gst_all_1 | gst_all_1 | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| gtk+3 | gtk+3 | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| gtk-launch | gtk3 | 3.24.52-6.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| gtk3 | gtk3 | 3.24.52-6.fc45.x86_64 | — | Official RPM evidence; compatibility review open | gtk-launch and accessibility integration |
| gtk4 | gtk4 | 4.24.1-1.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Native Nyx GTK toolkit. Check hard version/features against manifests |
| gtk4-layer-shell | gtk4-layer-shell | 1.3.0-3.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| gtksourceview5 | gtksourceview5 | 5.21.0-3.fc45.x86_64 | 5.22.0-2.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| gvfs | gvfs | 1.62.0-2.fc45.x86_64 | 1.62.0-4.fc45.x86_64 | Official RPM evidence; compatibility review open | Files trash, devices and networking |
| gvfs-fuse | gvfs-fuse | 1.62.0-2.fc45.x86_64 | 1.62.0-4.fc45.x86_64 | Official RPM evidence; compatibility review open | Mount integration |
| gzip | gzip | 1.14-4.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| helix | helix | 25.07.1-12.fc45.x86_64 | 25.07.1-13.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| herdr | herdr | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| herdr-app | herdr-app | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| heroic | heroic | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| hostname-debian | hostname-debian | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| httpie | httpie | 3.2.4-14.fc45.noarch | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| hwdata | hwdata | 0.412-1.fc45.noarch | 0.413-1.fc45.noarch | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| hyprcursor | hyprcursor | 0.1.11-5.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Follow selected compositor source |
| hyprgraphics | hyprgraphics | 0.1.5-4.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Follow selected compositor source |
| hypridle | hypridle | — | — | Provider, external source or packaging unresolved | Idle functionality; check default source revision |
| hyprland | hyprland | — | — | Custom Nyx RPM candidate | Required Nyx-patched 0.57.2 plus matched plugin ABI. Official presence alone cannot preserve it |
| hyprland-guiutils | hyprland-guiutils | — | — | Provider, external source or packaging unresolved | Check exact source pin |
| hyprland-protocols | hyprland-protocols | — | — | Provider, external source or packaging unresolved | Wayland protocols required by selected compositor |
| hyprlang | hyprlang | 0.6.4-5.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Follow selected compositor source |
| hyprlock | hyprlock | — | — | Provider, external source or packaging unresolved | Host 0.9.5; check PAM/lock fallback |
| hyprsunset | hyprsunset | — | — | Provider, external source or packaging unresolved | Host 0.3.3; night light |
| hyprtoolkit | hyprtoolkit | — | — | Provider, external source or packaging unresolved | Check exact source pin |
| hyprutils | hyprutils | 0.7.1-4.fc43.x86_64 | — | Official RPM evidence; compatibility review open | Follow selected compositor source |
| hyprwayland-scanner | hyprwayland-scanner | — | — | Provider, external source or packaging unresolved | Build-time protocol generator |
| hyprwire | hyprwire | — | — | Provider, external source or packaging unresolved | Check exact source pin |
| importNpmLock | importNpmLock | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| incus | incus | 6.23-3.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Conditional containers, group/socket permissions |
| incus-lts-client | incus-lts-client | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| inkscape | inkscape | 1.4.4-5.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| inputs | inputs | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| inter-fonts | inter-fonts | — | — | Provider, external source or packaging unresolved | Default desktop font |
| iproute2 | iproute2 | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| iptables | iptables | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| iputils | iputils | 20250605-3.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| irlume | irlume | — | — | Provider, external source or packaging unresolved | Third-party source pin v0.16.0 |
| jdk | jdk | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| jetbrains-mono-fonts | jetbrains-mono-fonts | 2.304-11.fc45.noarch | — | Official RPM evidence; compatibility review open | Check Nerd Font variant separately |
| jq | jq | 1.8.2-5.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| just | just | 1.57.0-1.fc45.x86_64 | 1.59.0-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| k9s | k9s | 0.51.0-3.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| kbd | kbd | 2.10.0-3.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| kdePackages.kdenlive | kdePackages.kdenlive | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| kernel | kernel | 7.2.11-300.fc45.x86_64 | 7.3.4-300.fc45.x86_64 | Official RPM evidence; compatibility review open | Host 6.18.62. Verify driver, module signing and hibernation on Fedora kernel |
| kernel-core | kernel-core | 7.2.11-300.fc45.x86_64 | 7.3.4-300.fc45.x86_64 | Official RPM evidence; compatibility review open | Kernel image/initramfs transaction and previous kernel retention |
| kexec-tools | kexec-tools | 2.0.32-4.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| kmod | kmod | 34.2-6.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| krita | krita | 6.0.4-1.fc45.x86_64 | 6.0.4.1-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| kubectl | kubectl | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| kubernetes-helm | kubernetes-helm | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| lazydocker | lazydocker | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| lazygit | lazygit | — | 0.66.3-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| less | less | 704-4.fc45.x86_64 | 710-2.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| libadwaita | libadwaita | 1.10.0-2.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Native toolkit widgets and settings |
| libcanberra-gtk3 | libcanberra-gtk3 | 0.30-52.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| libcap | libcap | 2.78-2.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| libcap_ng | libcap_ng | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| libdnf5 | libdnf5 | 5.4.6.0-3.fc45.x86_64 | 5.4.8.0-2.fc45.x86_64 | Official RPM evidence; compatibility review open | DNF5 transaction integration candidate |
| libdrm | libdrm | 2.4.134-2.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Graphics routing |
| libfido2 | libfido2 | 1.17.0-5.fc45.x86_64 | 1.17.0-6.fc45.x86_64 | Official RPM evidence; compatibility review open | Security keys, optional |
| libghostty-vt | libghostty-vt | — | — | Custom Nyx RPM candidate | Nyx Agents native terminal, inspect library symbol and Zig ABI |
| libGL | libGL | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| libical | libical | 3.0.20-9.fc45.x86_64 | 3.0.20-11.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| libical_4 | libical | 3.0.20-9.fc45.x86_64 | 3.0.20-11.fc45.x86_64 | Version or fork delta; see requirement | Pinned 4.0.8. Fedora 3.0.20 does not satisfy it |
| libidn2 | libidn2 | 2.3.8-4.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| libinput | libinput | 1.32.0-1.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Compositor input |
| libnl | libnl | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| libnotify | libnotify | 0.8.8-8.fc45.x86_64 | 0.8.9-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| libraw | libraw | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| libreoffice-fresh | libreoffice-fresh | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| libressl | libressl | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| librsvg | librsvg | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| libsecret | libsecret | 0.21.8.2-2.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| libshumate | libshumate | 1.7.0-1.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| libshumate_1_7 | libshumate | 1.7.0-1.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Fedora 1.7.0 family match. Verify APIs and TLS/tiles |
| libspelling | libspelling | 0.4.10-3.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| libtorrent-rasterbar | rb_libtorrent | 2.0.11-9.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| libva | libva | 2.24.1-2.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| libxcrypt | libxcrypt | 4.5.2-4.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| libxslt | libxslt | 1.1.43-10.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| libXtst | libXtst | 1.2.5-5.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| limine | limine | — | — | Custom Nyx RPM candidate | Required bootloader. No exact match in downloaded trees |
| linux-firmware | linux-firmware | 20260916-1.fc45.noarch | 20261019-1.fc45.noarch | Official RPM evidence; compatibility review open | Firmware metapackage. Verify MediaTek MT7925 and AMD GPU blobs |
| linux-pam | linux-pam | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| llama | llama | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| llama-cpp | llama-cpp | b9840-2.fc45.x86_64 | — | Version or fork delta; see requirement | Fedora upstream release does not establish parity with Prism fork |
| llama-prism | llama-prism | — | — | Custom Nyx RPM candidate | Prism b12128-d7b2896; CPU/Vulkan/CUDA backends and model metadata |
| llama-prism-cuda | llama-prism-cuda | — | — | Custom Nyx RPM candidate | Conditional proprietary stack; verify CUDA versions and redistribution |
| llvm | llvm | 23.1.2-2.fc45.x86_64 | 23.1.5-2.fc45.x86_64 | Official RPM evidence; compatibility review open | Build requirements |
| lutris | lutris | 0.5.22-5.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| lvm2 | lvm2 | 2.03.43-2.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| makeDesktopItem | makeDesktopItem | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| makeFontsConf | makeFontsConf | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| man-db | man-db | 2.13.1-4.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| mesa-dri-drivers | mesa-dri-drivers | 26.2.3-1.fc45.x86_64 | 26.2.7-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Open GPU stack |
| mesa-vulkan-drivers | mesa-vulkan-drivers | 26.2.3-1.fc45.x86_64 | 26.2.7-1.fc45.x86_64 | Official RPM evidence; compatibility review open | AMD/Intel Vulkan |
| microcode_ctl | microcode_ctl | 2:2.1-76.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Intel hardware conditional |
| mise | mise | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| mkpasswd | mkpasswd | 5.6.6-2.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| moby | moby | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| moby-engine | moby-engine | 29.7.2-1.fc45.x86_64 | 29.9.3-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Optional Docker-compatible engine candidate |
| mock | mock | 6.9-1.fc45.noarch | — | Official RPM evidence; compatibility review open | Isolated package build tooling |
| modemmanager | ModemManager | 1.24.2-5.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| mpv | mpv | 0.41.0-10.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| mpv-unwrapped | mpv-unwrapped | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| mt7xxx-firmware | mt7xxx-firmware | 20260916-1.fc45.noarch | 20261019-1.fc45.noarch | Official RPM evidence; compatibility review open | MT7925 firmware candidate |
| mtools | mtools | 4.0.49-4.fc45.x86_64 | 4.0.50-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| nano | nano | 9.2-1.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| ncurses | ncurses | 6.6-3.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| neovim | neovim | 0.12.5-1.fc45.x86_64 | 0.12.6-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| networkmanager | NetworkManager | 1:1.58.1-3.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Case-sensitive RPM name is NetworkManager |
| NetworkManager | NetworkManager | 1:1.58.1-3.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Host 1.56.0; check nmcli, VPN and Wi-Fi flows |
| NetworkManager-openvpn | NetworkManager-openvpn | 1:1.12.5-5.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Conditional VPN UI integration |
| nftables | nftables | 1:1.1.6-4.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| nh | nh | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| nil | nil | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| ninja | ninja | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| nix | nix | 2.35.2-1.fc45.x86_64 | 2.35.6-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| nix-info | nix-info | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| nix-output-monitor | nix-output-monitor | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| nixd | nixd | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| nixfmt | nixfmt | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| nixos-build-vms | nixos-build-vms | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| nixos-enter | nixos-enter | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| nixos-firewall-tool | nixos-firewall-tool | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| nixos-generate-config | nixos-generate-config | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| nixos-install | nixos-install | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| nixos-install-tools | nixos-install-tools | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| nixos-option | nixos-option | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| nixos-rebuild-ng | nixos-rebuild-ng | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| nixos-version | nixos-version | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| nodejs | nodejs | 1:22.23.1-4.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Browser asset/build tools as required |
| nordvpn | nordvpn | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nordvpn.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nordvpn.nix) |
| nspr | nspr | 4.39.0-9.fc45.x86_64 | 4.39.0-10.fc45.x86_64 | Official RPM evidence; compatibility review open | Browser prerequisite |
| nss | nss | 3.131.0-1.fc45.x86_64 | 3.133.0-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Browser crypto/host integration |
| ntgcalls | ntgcalls | — | — | Custom Nyx RPM candidate | Pulse native calls; verify with TDLib and WebRTC linkage |
| nvidia-driver | nvidia-driver | — | — | Provider, external source or packaging unresolved | Proprietary conditional case. Verify trusted signed external RPM and kernel-module policy |
| nyx | nyx | 2.1.0-31.fc45.noarch | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| nyx-accounts | nyx-accounts | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-accounts.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-accounts.nix) |
| nyx-actions | nyx-actions | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-actions.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-actions.nix) |
| nyx-activity | nyx-activity | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-activity.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-activity.nix) |
| nyx-agents | nyx-agents | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-agents.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-agents.nix) |
| nyx-ai | nyx-ai | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-ai.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-ai.nix) |
| nyx-archive | nyx-archive | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-archive.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-archive.nix) |
| nyx-assistant | nyx-assistant | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-assistant.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-assistant.nix) |
| nyx-backup | nyx-backup | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-backup.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-backup.nix) |
| nyx-bar | nyx-bar | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-bar.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-bar.nix) |
| nyx-biometrics | nyx-biometrics | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-biometrics.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-biometrics.nix) |
| nyx-browser | nyx-browser | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-browser.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-browser.nix) |
| nyx-calculator | nyx-calculator | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-calculator.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-calculator.nix) |
| nyx-calendar | nyx-calendar | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-calendar.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-calendar.nix) |
| nyx-capture | nyx-capture | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-capture.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-capture.nix) |
| nyx-chat | nyx-chat | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-chat.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-chat.nix) |
| nyx-clipboard | nyx-clipboard | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-clipboard.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-clipboard.nix) |
| nyx-cloud | nyx-cloud | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-cloud.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-cloud.nix) |
| nyx-contacts | nyx-contacts | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-contacts.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-contacts.nix) |
| nyx-containers | nyx-containers | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-containers.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-containers.nix) |
| nyx-control-center | nyx-control-center | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-control-center.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-control-center.nix) |
| nyx-decor | nyx-decor | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-decor.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-decor.nix) |
| nyx-desktop-widgets | nyx-desktop-widgets | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-desktop-widgets.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-desktop-widgets.nix) |
| nyx-dock | nyx-dock | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-dock.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-dock.nix) |
| nyx-dock-swipe | nyx-dock-swipe | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-dock-swipe.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-dock-swipe.nix) |
| nyx-files | nyx-files | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-files.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-files.nix) |
| nyx-fonts | nyx-fonts | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-fonts.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-fonts.nix) |
| nyx-git | nyx-git | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-git.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-git.nix) |
| nyx-glimpse | nyx-glimpse | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-glimpse.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-glimpse.nix) |
| nyx-greeter | nyx-greeter | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-greeter.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-greeter.nix) |
| nyx-home | nyx-home | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-home.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-home.nix) |
| nyx-icon-tools | nyx-icon-tools | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-icon-tools.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-icon-tools.nix) |
| nyx-icons | nyx-icons | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-icons.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-icons.nix) |
| nyx-installer | nyx-installer | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-installer.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-installer.nix) |
| nyx-locker | nyx-locker | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-locker.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-locker.nix) |
| nyx-lyra | nyx-lyra | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-lyra.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-lyra.nix) |
| nyx-mail | nyx-mail | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-mail.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-mail.nix) |
| nyx-maps | nyx-maps | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-maps.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-maps.nix) |
| nyx-media-player | nyx-media-player | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-media-player.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-media-player.nix) |
| nyx-music | nyx-music | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-music.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-music.nix) |
| nyx-news | nyx-news | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-news.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-news.nix) |
| nyx-notepad | nyx-notepad | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-notepad.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-notepad.nix) |
| nyx-notes | nyx-notes | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-notes.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-notes.nix) |
| nyx-notification-center | nyx-notification-center | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-notification-center.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-notification-center.nix) |
| nyx-office | nyx-office | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-office.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-office.nix) |
| nyx-passwords | nyx-passwords | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-passwords.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-passwords.nix) |
| nyx-pdf | nyx-pdf | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-pdf.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-pdf.nix) |
| nyx-photos | nyx-photos | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-photos.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-photos.nix) |
| nyx-platform | nyx-platform | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-platform.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-platform.nix) |
| nyx-plymouth | nyx-plymouth | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-plymouth.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-plymouth.nix) |
| nyx-prompt | nyx-prompt | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-prompt.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-prompt.nix) |
| nyx-pulse | nyx-pulse | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-pulse.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-pulse.nix) |
| nyx-reminders | nyx-reminders | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-reminders.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-reminders.nix) |
| nyx-settings | nyx-settings | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-settings.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-settings.nix) |
| nyx-share | nyx-share | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-share.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-share.nix) |
| nyx-shell | nyx-shell | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-shell.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-shell.nix) |
| nyx-store | nyx-store | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-store.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-store.nix) |
| nyx-switcher | nyx-switcher | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-switcher.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-switcher.nix) |
| nyx-system | nyx-system | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-system.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-system.nix) |
| nyx-theater | nyx-theater | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-theater.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-theater.nix) |
| nyx-theme | nyx-theme | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-theme.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-theme.nix) |
| nyx-torrents | nyx-torrents | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-torrents.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-torrents.nix) |
| nyx-transfer | nyx-transfer | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-transfer.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-transfer.nix) |
| nyx-voice | nyx-voice | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-voice.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-voice.nix) |
| nyx-wallpapers | nyx-wallpapers | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-wallpapers.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-wallpapers.nix) |
| nyx-weather | nyx-weather | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-weather.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-weather.nix) |
| nyx-welcome | nyx-welcome | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/nyx-welcome.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/nyx-welcome.nix) |
| ollama | ollama | 0.24.0-4.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| onlyoffice-desktopeditors | onlyoffice-desktopeditors | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| onnxruntime | onnxruntime | 1.26.0-9.fc45.x86_64 | 1.26.0-13.fc45.x86_64 | Official RPM evidence; compatibility review open | Fedora RPM present; validate sherpa/rust ort linkage and provider behavior |
| opencode | opencode | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| openresolv | openresolv | 3.17.4-3.fc45.noarch | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| openssh | openssh | 10.5p1-1.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| openssl | openssl | 1:4.0.3-1.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| opentofu | opentofu | 1.12.3-1.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| orca | orca | 51.0-1.fc45.noarch | 51.1-1.fc45.noarch | Official RPM evidence; compatibility review open | Screen reader session and greeter integration |
| pacman | pacman | 7.1.0-4.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| pacman_7_1 | pacman_7_1 | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/pacman_7_1.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/pacman_7_1.nix) |
| pam | pam | 1.7.2-4.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Login, lock, recovery and privileged service boundaries |
| parted | parted | 3.7.13-1.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| patch | patch | 2.8-6.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| patchelfUnstable | patchelfUnstable | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| patchSeries | patchSeries | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| patchutils | patchutils | 0.4.5-2.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| pciutils | pciutils | 3.15.0-2.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| perl | perl | 4:5.44.0-527.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| pipewire | pipewire | 1.6.9-1.fc45.x86_64 | 1.6.11-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Host 1.6.6; test portal and audio nodes |
| pipewire-pulseaudio | pipewire-pulseaudio | 1.6.9-1.fc45.x86_64 | 1.6.11-1.fc45.x86_64 | Official RPM evidence; compatibility review open | PulseAudio compatibility |
| pipx | pipx | 1.17.10-1.fc45.noarch | 1.18.12-1.fc45.noarch | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| pkg-config | pkg-config | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| playerctl | playerctl | 2.4.1-13.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| plymouth | plymouth | 26.134.222-6.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Nyx splash assets and boot sequencing |
| pnpm | pnpm | 10.33.0-2.fc45.noarch | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| podman-compose | podman-compose | 1.6.0-2.fc45.noarch | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| policycoreutils | policycoreutils | 3.11-2.fc45.x86_64 | — | Official RPM evidence; compatibility review open | SELinux tools |
| polkit | polkit | 127-5.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Privileged APIs, greeter and transaction prompts |
| poppler | poppler | 26.08.0-1.fc45.x86_64 | 26.08.0-2.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| poppler-utils | poppler-utils | 26.08.0-1.fc45.x86_64 | 26.08.0-2.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| power-profiles-daemon | power-profiles-daemon | 0.30-4.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Probe equivalent D-Bus provider and package conflicts on Fedora |
| procps | procps | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| proton-vpn | proton-vpn | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| pulseaudio | pulseaudio | 17.0-11.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| python3 | python3 | 3.15.0-1.fc45.x86_64 | 3.15.2-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| qemu | qemu | 2:11.1.2-1.fc45.x86_64 | 2:11.1.3-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| qpdf | qpdf | 12.4.0-1.fc45.x86_64 | 12.4.2-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| qrencode | qrencode | 4.1.1-13.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| qt6 | qt6-qtbase | 6.11.2-3.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| qt6-qtbase | qt6-qtbase | 6.11.2-3.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Qt6 shared ABI |
| qt6-qtdeclarative | qt6-qtdeclarative | 6.11.2-2.fc45.x86_64 | 6.11.2-3.fc45.x86_64 | Official RPM evidence; compatibility review open | QML tooling and imports |
| qt6-qtmultimedia | qt6-qtmultimedia | 6.11.2-2.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Nyx Glimpse media previews; corresponding QML and plugins |
| qt6-qtwayland | qt6-qtwayland | 6.11.2-1.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Wayland support |
| quickshell | quickshell | 0.2.1^git20260209.dacfa9d-5.fc45.x86_64 | — | Version or fork delta; see requirement | Host 0.3.0. Fedora 0.2.1 snapshot is older. Validate or package 0.3.0+ against Fedora Qt and Nyx imports |
| rclone | rclone | 1.75.0-2.fc45.x86_64 | 1.75.2-2.fc45.x86_64 | Official RPM evidence; compatibility review open | Optional cloud workflows |
| remmina | remmina | 1.4.43-5.fc45.x86_64 | 1.4.43-6.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| restic | restic | 0.19.1-1.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Backup/recovery interoperability |
| ripgrep | ripgrep | 15.2.0-1.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| rpm | rpm | 6.1.0-1.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Database and package transactions |
| rpm-build | rpm-build | 6.1.0-1.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Build tooling |
| rsync | rsync | 3.5.0-2.fc45.x86_64 | 3.5.2-2.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| rtkit | rtkit | 0.14-2.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| runtimeShell | runtimeShell | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| rust | rust | 1.98.1-1.fc45.x86_64 | 1.100.0-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Check Rust workspace MSRV and pinned Rust overlay deltas |
| rustdesk-flutter | rustdesk-flutter | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| rustup | rustup | 1.29.0-7.fc45.x86_64 | 1.29.0-10.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| sbctl | sbctl | — | — | Custom Nyx RPM candidate | Current optional signing implementation. Target signing/enrollment design governs |
| sbsigntools | sbsigntools | 0.9.5-16.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Signing tooling candidate. Hardware validation pending |
| selinux-policy-targeted | selinux-policy-targeted | 45.23-1.fc45.noarch | 45.24-1.fc45.noarch | Official RPM evidence; compatibility review open | Enforcing labels/policy for Nyx services |
| shaderc | shaderc | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| shadow | shadow | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| shared-mime-info | shared-mime-info | 2.5.1-3.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| sherpa-onnx | sherpa-onnx | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| sherpa-onnx_1_13_8 | sherpa-onnx | — | — | Custom Nyx RPM candidate | Nyx Voice pins exact 1.13.8 shared linkage |
| shim-x64 | shim-x64 | 16.1-7.x86_64 | — | Official RPM evidence; compatibility review open | Record official package presence only. Target explicit Nyx signing remains approved |
| shotcut | shotcut | 26.9.27-1.fc45.x86_64 | 26.10.30-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| signal-desktop | signal-desktop | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| slurp | slurp | 1.5.0-7.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| snapper | snapper | 0.13.0-5.fc45.x86_64 | — | Version or fork delta; see requirement | Host 0.13.1 vs Fedora 0.13.0. Verify operations used by Nyx |
| speech-dispatcher | speech-dispatcher | 0.12.1-9.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Screen reader audio |
| spice-gtk | spice-gtk | 0.43-5.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| spirv-headers | spirv-headers | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| sqlite | sqlite | 3.53.4-1.fc45.x86_64 | 3.54.1-2.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| squashfs-tools | squashfs-tools | 4.7.4-2.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Live filesystem image tools |
| squashfsTools | squashfsTools | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| stdenvNoCC | stdenvNoCC | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| strace | strace | 7.2-1.fc45.x86_64 | 7.3-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| sudo | sudo | 1.9.17-16.p2.fc45.x86_64 | 1.9.17-18.p2.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| sway | sway | 1.12-2.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| syncthing | syncthing | 2.1.3-1.fc45.x86_64 | 2.1.7-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| systemd | systemd | 262-3.fc45.x86_64 | 262.1-1.fc45.x86_64 | Official RPM evidence; compatibility review open | System and user units, sockets, timers |
| tailscale | tailscale | 1.98.8-1.fc45.x86_64 | 1.102.5-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| tdlib | tdlib | 1.8.0-11.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| tdlib_1_8_70 | tdlib | 1.8.0-11.fc45.x86_64 | — | Version or fork delta; see requirement | Pulse requires 1.8.70; official 1.8.0 is insufficient |
| telegram-desktop | telegram-desktop | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| tesseract | tesseract | 5.5.3-2.fc45.x86_64 | 5.5.4-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| texinfo-interactive | texinfo-interactive | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| thermald | thermald | 2.5.13-2.fc45.x86_64 | 2.5.13-3.fc45.x86_64 | Official RPM evidence; compatibility review open | Conditional Intel hardware |
| time | time | 1.9-29.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| tlottie | tlottie | — | 1.0.6-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| tmux | tmux | 3.7c-1.fc45.x86_64 | 3.8-2.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| tuned-ppd | tuned-ppd | 2.28.0-1.fc45.noarch | — | Official RPM evidence; compatibility review open | Alternative provider in Fedora package index; design decides |
| tzdata | tzdata | 2026c-2.fc45.noarch | 2026f-1.fc45.noarch | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| udisks | udisks | 1.0.5-33.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| udisks2 | udisks2 | 2.11.2-1.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Removable devices and authorization |
| umbra-icons | umbra-icons | — | — | Custom Nyx RPM candidate | Nyx default icon theme |
| unzip | unzip | 6.0-71.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| upower | upower | 1.91.5-1.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Batteries |
| usbutils | usbutils | 019-3.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| util-linux | util-linux | 2.42.4-1.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Disk discovery, partition helpers, mount and wipe |
| uv | uv | 0.12.19-1.fc45.x86_64 | 0.13.7-3.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| uwsm | uwsm | — | — | Custom Nyx RPM candidate | Hyprland systemd user session and environment propagation |
| v4l-utils | v4l-utils | 1.32.0-4.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| virt-manager | virt-manager | 5.1.0-5.fc45.noarch | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| vivaldi | vivaldi | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| vscode | vscode | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| vscodium | vscodium | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| vte-gtk4 | vte-gtk4 | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| vulkan-headers | vulkan-headers | 1.4.350.0-4.fc45.noarch | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| vulkan-loader | vulkan-loader | 1.4.350.0-2.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Vulkan AI and graphics runtime |
| wayland | wayland | — | — | Provider, external source or packaging unresolved | Compositor clients |
| wayland-protocols | wayland-protocols | — | — | Provider, external source or packaging unresolved | Graphics protocol headers |
| webkit2gtk4.1 | webkit2gtk4.1 | 2.54.1-2.fc45.x86_64 | 2.54.2-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Separate GTK3 API used by Pulse; GNOME platform default cannot replace it |
| webkitgtk6.0 | webkitgtk6.0 | 2.54.1-2.fc45.x86_64 | 2.54.2-1.fc45.x86_64 | Official RPM evidence; compatibility review open | GTK4 WebKit runtime for Lyra and other web surfaces |
| webkitgtk_4_1 | webkit2gtk4.1 | 2.54.1-2.fc45.x86_64 | 2.54.2-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| webkitgtk_6_0 | webkitgtk6.0 | 2.54.1-2.fc45.x86_64 | 2.54.2-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| wf-recorder | wf-recorder | 0.6.0-5.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| wget | wget | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| which | which | 2.25-2.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| wireguard-tools | wireguard-tools | 1.0.20260223-2.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| wireplumber | wireplumber | 0.5.18-1.fc45.x86_64 | 0.5.19-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Session policy |
| wl-clipboard | wl-clipboard | 2.3.0-2.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| wpa_supplicant | wpa_supplicant | 1:2.11-13.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| wrapGAppsHook3 | wrapGAppsHook3 | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| writeShellScript | writeShellScript | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| writeText | writeText | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| wtype | wtype | 0.4-12.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| xdg-dbus-proxy | xdg-dbus-proxy | 0.1.9-1.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| xdg-desktop-portal | xdg-desktop-portal | 1.22.1-2.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Portal broker |
| xdg-desktop-portal-gtk | xdg-desktop-portal-gtk | 1.15.3-6.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Fallback portal |
| xdg-desktop-portal-hyprland | xdg-desktop-portal-hyprland | — | — | Provider, external source or packaging unresolved | Host 1.5.0 plus matched portal/compositor behaviors |
| xdg-terminal-exec | xdg-terminal-exec | 0.14.2-2.fc45.noarch | 0.14.3-1.fc45.noarch | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| xdg-user-dirs | xdg-user-dirs | 0.20-2.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| xdg-utils | xdg-utils | 1.2.1-6.fc45.noarch | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| xorg-x11-server-Xwayland | xorg-x11-server-Xwayland | 24.1.13-2.fc45.x86_64 | 24.1.15-1.fc45.x86_64 | Official RPM evidence; compatibility review open | X11 compatibility |
| xorriso | xorriso | 1.5.8-3.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Live ISO generation |
| xwayland | xorg-x11-server-Xwayland | 24.1.13-2.fc45.x86_64 | 24.1.15-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| xz | xz | 1:5.8.3-2.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| yazi | yazi | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| ydotool | ydotool | 1.0.4-8.fc44.x86_64 | — | Official RPM evidence; compatibility review open | Historical VM input tooling, optional |
| yt-dlp | yt-dlp | 2026.08.19-1.fc45.noarch | 2026.10.21-2.fc45.noarch | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| zbar | zbar | 0.23.93-13.fc45.x86_64 | 0.23.95-1.fc45.x86_64 | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| zed-editor | zed-editor | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| zellij | zellij | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| zig | zig | 0.16.0-2.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Separate pinned 0.17 recipe for supporting components |
| zig_0_17 | zig_0_17 | — | — | Custom Nyx RPM candidate | Nyx or third-party recipe; inspect wrappers and native linkage. [pkgs/zig_0_17.nix](https://github.com/nyxos-project/nyx-packages/blob/264c6881d75c23531eab2987e9f20b9042da6f25/pkgs/zig_0_17.nix) |
| zip | zip | 3.0-46.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| zlib | zlib | — | — | Provider, external source or packaging unresolved | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| zoxide | zoxide | 0.9.8-3.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| zsh | zsh | 5.9.2-3.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
| zstd | zstd | 1.5.7-6.fc45.x86_64 | — | Official RPM evidence; compatibility review open | Name check. Verify package mapping, feature/API floor and licensing as applicable |
