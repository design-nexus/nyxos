# Functional validation — 2026-12-01

## Hades (dev)

### Repo ownership (sample)
- design-nexus/nyxos -> MISSING
- design-nexus/nyx-packages -> design-nexus
- design-nexus/nyx-system -> design-nexus
- design-nexus/nyx-shell -> design-nexus
- design-nexus/nyx-core -> design-nexus
- design-nexus/Hyprland -> design-nexus
- design-nexus/umbra-icons -> design-nexus
- design-nexus/vellum-icons -> design-nexus

### nyxos main SHA: caebb76
### nyx-packages main SHA: 7817315
### nyx-core main SHA: fdd8378

### nyx-platform unit tests
15:test result: ok. 9 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
21:test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
27:test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

## Nocturne

### Reachability / generation
Nocturne
tailscale to hades: ok
system=/nix/store/g73qww3p5ahpgjs1v7bc0x5x8zrvqlzx-nyxos-system-Nocturne-0.1.0
profile=system-40-link

### Flake metadata (refreshed)
unpacking 'github:design-nexus/nyxos/caebb76bec4467c08f1db4270b83e31b7c8be4bc' into the Git cache...
[1mResolved URL:[0m  github:design-nexus/nyxos/main
[1mLocked URL:[0m    github:design-nexus/nyxos/caebb76bec4467c08f1db4270b83e31b7c8be4bc?narHash=sha256-LmBvxbqp00CpC07XmSRa41y0lbS0eVkS/OlsqTLQKCI%3D
[1mDescription:[0m   NyxOS: a NixOS distribution built around the Nyx desktop
[1mPath:[0m          /nix/store/c6h9idkcz2jn1axl5z5rwi8qz87c8vny-source
[1mRevision:[0m      caebb76bec4467c08f1db4270b83e31b7c8be4bc
[1mLast modified:[0m 2026-12-01 14:08:28
[1mFingerprint:[0m   d897c07ae829aa1937c9a23ff194422a3eb65c815ee577a4cc2453d647ea3b61
[1mInputs:[0m
├───[1mhome-manager[0m: github:nix-community/home-manager/6eb2d33d1d0c95a37ef6443c88e6c1686012ee8b?narHash=sha256-R2sZBXiOJo3HAnvTiVkbbHDJy//JMlAwUKEiPbfqPXk%3D (2026-11-09 19:06:22)
│   └───[1mnixpkgs[0m follows input 'nixpkgs'
├───[1mnixpkgs[0m: github:NixOS/nixpkgs/ac588ef1c914865dad517b337ea0eb9694a4021c?narHash=sha256-XuAV2cUwaod3Bt4XFVqiXz3v1w2ex16W6Sv4S7EWres%3D (2026-11-08 19:26:10)
├───[1mnyx-packages[0m: github:design-nexus/nyx-packages/2097b06fff8133836193c081d336f4d807460993?narHash=sha256-5RjmveEZP3Jfv8VOAFxop0%2BAzpKfVFPfgtt8RR2NvNk%3D (2026-11-18 20:38:00)
│   ├───[1mflux[0m: github:bjarneo/flux/c0c831b929c04f12603a622c98d734274fbc8e7f?narHash=sha256-AfxC%2BnopWKjnVPNJ5%2Bk7RdmwPfqMTKrWo9A0FuIXihc%3D (2026-10-29 09:10:15)
│   ├───[1mgaze[0m: github:GunduLabs/gaze/459386686e83807fb3520dfc0ad77b77c8ccb647?narHash=sha256-woH11N8p8vcw/WvRWdCMQityc9lprNFk8yJuAw2fcBY%3D (2026-11-17 03:28:24)

### Redirect
[1mResolved URL:[0m  github:nyxos-project/nyxos/main
[1mLocked URL:[0m    github:nyxos-project/nyxos/caebb76bec4467c08f1db4270b83e31b7c8be4bc?narHash=sha256-LmBvxbqp00CpC07XmSRa41y0lbS0eVkS/OlsqTLQKCI%3D
[1mDescription:[0m   NyxOS: a NixOS distribution built around the Nyx desktop
[1mPath:[0m          /nix/store/c6h9idkcz2jn1axl5z5rwi8qz87c8vny-source
[1mRevision:[0m      caebb76bec4467c08f1db4270b83e31b7c8be4bc
[1mLast modified:[0m 2026-12-01 14:08:28
[1mFingerprint:[0m   d897c07ae829aa1937c9a23ff194422a3eb65c815ee577a4cc2453d647ea3b61
[1mInputs:[0m

### Tools
nix (Nix) 2.34.9
/run/current-system/sw/bin/nyx-system
nyx-system:ok
/run/current-system/sw/bin/nyx-platform
26

### Services
sshd=active tailscaled=active
sunshine=active

### Logs
journal_system:ok
journal_user:ok

### Machine flake eval
error:
       … while evaluating the attribute 'nyxos.result'
         at «flakes-internal»/call-flake.nix:94:7:
           93|     {
           94|       result =
             |       ^
           95|         if node.flake or true then

       … in the condition of the assert statement
         at «flakes-internal»/call-flake.nix:96:11:
           95|         if node.flake or true then
           96|           assert builtins.isFunction flake.outputs;
             |           ^
           97|           result

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: NAR hash mismatch in input 'path:/home/ken/Projects/nyxos?lastModified=1795063844&narHash=sha256-w865j%2Bz7WiC6TzhBFyr8E8VrF0TBzvaoIsoPaHt5H4c%3D', expected 'sha256-iwFwZkOImsZGAaJx+KjGm9mP4EBLJyMjBnjzGH0VpwM=' but got 'sha256-w865j+z7WiC6TzhBFyr8E8VrF0TBzvaoIsoPaHt5H4c='


## Not fully validated (documented gaps)

- System rebuild/deploy of Phase 4 `nyx-core` on Nocturne (needs path checkout update + polkit-authorized rebuild).
- Boot/login/desktop after rebuild (no switch performed).
- Lid-closed AC (`nyx-system power` needs interactive polkit on the desktop).
- Controlled reboot survival test.
- Sunshine/Moonlight pairing (Sunshine lacks RemoteDesktop portal; no listen ports).
- Full Settings/Store Omarchy surface removal (platform prefer-path + docs/About done; large code surface remains — see audit).
- Exhaustive app launch matrix.

## Rollback

Generation **system-40-link** / `nyxos-system-Nocturne-0.1.0` unchanged (no `nixos-rebuild switch` in this milestone).
