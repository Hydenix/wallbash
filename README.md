<p align="center">
  <img alt="header" src="https://shieldcn.dev/header/glow.svg?title=wallbash&amp;subtitle=wallbash+theme+extensions&amp;logo=https%3A%2F%2Fraw.githubusercontent.com%2FHydenix%2F.github%2Fmain%2Fimg%2Fhydenix-icon-snowflake-hex-dark.svg&amp;mode=dark" />
</p>

<p align="center">
  <a href="https://github.com/Hydenix/wallbash"><img alt="GitHub stars" src="https://shieldcn.dev/github/Hydenix/wallbash/stars.svg" /></a>
  <a href="https://github.com/Hydenix/wallbash/commits"><img alt="Last commit" src="https://shieldcn.dev/github/Hydenix/wallbash/last-commit.svg" /></a>
  <a href="https://github.com/Hydenix/wallbash/actions/workflows/check.yml"><img alt="CI status" src="https://github.com/Hydenix/wallbash/actions/workflows/check.yml/badge.svg" /></a>
</p>

## Overview

All the HyDE [wallbash](https://github.com/HyDE-Project) theme extensions for [hydenix](https://github.com/Hydenix/shell) in one repo. It replaces the separate `obsidian`, `telegram`, `terminal-emulators`, `spicetify` and `zed` repos.

- 🎨 Apps follow your wallpaper colors
- 🧩 Import every module or only the ones you want
- 🔌 Off until you enable it

## Modules

| Module | Upstream | Options (`hydenix.extensions.<name>`) | What it does |
| --- | --- | --- | --- |
| `obsidian` | [obsidian](https://github.com/HyDE-Project/obsidian) | `enable`, `vault` | wallbash template and theme manifest |
| `telegram` | [telegram](https://github.com/HyDE-Project/telegram) | `enable` | wallbash template and generator script |
| `terminal-emulators` | [terminal-emulators](https://github.com/HyDE-Project/terminal-emulators) | `enable`, `terminals` | templates for alacritty, foot, ghostty, kitty, warp-terminal, wezterm |
| `spicetify` | [wallbash-spotify](https://github.com/HyDE-Project/wallbash-spotify) | `enable`, `colorScheme` | Spicetify Sleek theme, Spotify via [spicetify-nix](https://gerg-l.github.io/spicetify-nix/) |
| `zed` | [zed](https://github.com/HyDE-Project/zed) | `enable` | wallbash template |

Every module also has `package` and `installApps` (default `true`, installs the app being themed). All except `spicetify` have `wallbashDir` (`"always"` or `"theme"`). Unfree apps are only installed when `allowUnfree` is set.

## Usage

### With flakes (`flake.lock`)

No tack needed. Add the input to your `flake.nix`:

```nix
inputs = {
  hydenix.url = "github:Hydenix/shell";
  wallbash.url = "github:Hydenix/wallbash";
};
```

```sh
nix flake lock            # records the version in flake.lock
nix flake update wallbash   # later: move to the newest commit
```

### With tack (`.tack/pins.toml`)

```toml
[inputs.wallbash]
url = "github:Hydenix/wallbash"
```

```sh
tack update wallbash
```

### Enable it

In your Home Manager config:

```nix
{ inputs, ... }:
{
  # all modules at once...
  imports = [ inputs.wallbash.homeModules.default ];
  # ...or only some
  # imports = [ inputs.wallbash.homeModules.zed inputs.wallbash.homeModules.obsidian ];

  hydenix.extensions.zed.enable = true;
  hydenix.extensions.obsidian.enable = true;
  hydenix.extensions.terminal-emulators = {
    enable = true;
    terminals = [ "kitty" "foot" ]; # default: [ "kitty" ]
  };
}
```

Your module needs `inputs` passed in through `home-manager.extraSpecialArgs = { inherit inputs; };`, which the hydenix template already does.

Packages are exposed as `packages.<system>.<name>`, and `default` joins them all. `overlays.default` adds them under `pkgs.wallbash.<name>`, so they never shadow nixpkgs apps.

## Development

```sh
nix build                  # everything into ./result
nix build .#zed            # one module's package
nix develop                # dev shell (or `direnv allow`)
tack update src-zed        # move one upstream to its newest commit
```

To add a theme, copy a folder under `nix/`, add its name to `names` in `nix/default.nix`, add a `src-<name>` pin in `.tack/pins.toml`, then run `tack update src-<name>`.

## License

No upstream source is copied here. Each upstream's own license applies.

## Contributing

1. Fork this repository.
2. Create a branch and make your change in your fork.
3. Open a pull request against this repository.

<p align="center">
  <a href="https://github.com/Hydenix/wallbash/graphs/contributors"><img alt="contributors" src="https://shieldcn.dev/contributors/Hydenix/wallbash.svg?mode=dark" /></a>
</p>
