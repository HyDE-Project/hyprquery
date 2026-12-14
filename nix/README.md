# Nix

`flake.nix` only loads the inputs and imports every file in this directory as a
flake-parts module (import-tree). Files starting with `_` are skipped.

| File           | Provides                                               |
|----------------|--------------------------------------------------------|
| `parts.nix`    | supported systems                                      |
| `package.nix`  | `packages`, `checks`, `overlays.default`               |
| `modules.nix`  | `programs.hyprquery.enable` for NixOS and Home Manager |
| `devshell.nix` | `devShells.default`                                    |
| `formatter.nix`| `nix fmt`                                              |
| `_package.nix` | the derivation                                         |
| `_shell.nix`   | `nix-shell nix/_shell.nix`, for use without flakes     |

## Inputs

They are pinned by tack in `.tack/pins.toml`, so there is no `flake.lock`, and a
flake depending on hyprquery cannot override them with `follows`. To build with
your own nixpkgs, use `overlays.default`, which adds `hyprquery` and `hyq`.

## Tests

    nix build && ./test/run_tests.sh ./result/bin/hyq
