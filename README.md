# hydenix-wallbash

All the HyDE [wallbash](https://github.com/HyDE-Project) theme extensions for
[hydenix](https://github.com/Hydenix/shell) in one repo. It replaces the seven
separate repos `-obsidian`, `-telegram`, `-terminal-emulators`, `-spicetify` and `-zed`.

No upstream source is copied here. Each one is downloaded at the revision pinned in
`.tack/pins.lock.json` (inputs `src-<name>`) and packaged by Nix. Upstream's own licenses apply.

| Module | Upstream | Options (`hydenix.extensions.<name>`) | What it does |
| `obsidian` | [HyDE-Project/obsidian](https://github.com/HyDE-Project/obsidian) | `obsidian.enable`, `.vault` | wallbash template + theme manifest |
| `telegram` | [HyDE-Project/telegram](https://github.com/HyDE-Project/telegram) | `telegram.enable` | wallbash template + generator script |
| `terminal-emulators` | [HyDE-Project/terminal-emulators](https://github.com/HyDE-Project/terminal-emulators) | `terminal-emulators.enable`, `.terminals` | templates for the terminals you list (alacritty, foot, ghostty, kitty, warp-terminal, wezterm) |
| `spicetify` | [HyDE-Project/wallbash-spotify](https://github.com/HyDE-Project/wallbash-spotify) | `spicetify.enable` | Spicetify Sleek theme, Spotify installed through [spicetify-nix](https://gerg-l.github.io/spicetify-nix/) |
| `zed` | [HyDE-Project/zed](https://github.com/HyDE-Project/zed) | `zed.enable` | wallbash template |

Option names are unchanged from the separate repos. Nothing is enabled by default.

## Use

```nix
# .tack/pins.toml of your config
[inputs.hydenix-wallbash]
url = "github:Hydenix/wallbash"

# in your Home Manager config: all modules at once...
imports = [ inputs.wallbash.homeModules.default ];
# ...or only the ones you want
# imports = [ inputs.wallbash.homeModules.zed inputs.wallbash.homeModules.obsidian ];

hydenix.extensions.zed.enable = true;
hydenix.extensions.obsidian.enable = true;
hydenix.extensions.terminal-emulators = {
  enable = true;
  terminals = [ "kitty" "foot" ]; # none by default
};
```

Packages: `packages.<system>.<name>` for each module, and `default` which joins them all.
To build with your own nixpkgs, use `overlays.default` and set `package = pkgs.wallbash.<name>`
(the overlay is namespaced so it never shadows nixpkgs' own `obsidian`, `telegram` or `zed`).

## Develop

```sh
nix build                  # everything into ./result
nix build .#zed            # one module's package
nix develop                # dev shell (or `direnv allow`)
tack update src-zed        # move one upstream to its newest commit, then commit the lock
```

Adding a theme: copy one folder under `nix/`, add its name to `names` in `nix/default.nix`
and a `src-<name>` pin in `.tack/pins.toml`, then run `tack update src-<name>`.
