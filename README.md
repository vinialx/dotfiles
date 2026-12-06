<div align="center">
  <picture>
    <source media="(prefers-color-scheme: light)" srcset="assets/dotfiles-header-light.svg" />
    <img src="assets/dotfiles-header-dark.svg" alt="vinialx dotfiles — everything is a config file" width="860" />
  </picture>
  <p><code>personal nixos configuration &amp; development environment</code></p>
  <p><a href="#01--preview">preview</a> · <a href="#02--environment">environment</a> · <a href="#03--structure">structure</a> · <a href="#04--theming">theming</a> · <a href="#05--devshells">devshells</a> · <a href="#06--setup">setup</a></p>
</div>

---

### `01 / preview`

<div align="center">
  <img src="assets/screenshots/desktop.png" alt="Hyprland desktop with Dux" width="100%" />
  <p><code>desktop / hyprland + dux</code></p>
  <img src="assets/screenshots/neovim.png" alt="Neovim development environment" width="100%" />
  <p><code>editor / neovim + lazyvim</code></p>
</div>

### `02 / environment`

| component | configuration |
| :--- | :--- |
| system | [NixOS · unstable](nix/flake.nix) |
| user environment | [Home Manager](nix/home.nix) |
| compositor | [Hyprland](hyprland/) |
| desktop shell | [Dux](dux/) |
| terminal | [Ghostty](ghostty/) |
| shell | [Zsh](shell/zsh/) |
| multiplexer | [tmux](shell/tmux/) |
| prompt | [Starship](shell/starship/) |
| editor | [Neovim / LazyVim](nvim/) |
| file manager | [Dux Files](nix/home.nix) · [Superfile](superfile/) |
| text expansion | [Espanso](espanso/) |
| screenshot editor | [Swappy](swappy/) |
| formatting | [Prettier](prettier/) |

### `03 / structure`

```text
dotfiles/
├── assets/       # screenshots, wallpapers and profile pictures
├── dux/          # desktop shell settings and session
├── espanso/      # text expansion
├── ghostty/      # terminal
├── hyprland/     # wayland compositor
├── nix/          # system, home manager and development shells
│   ├── modules/
│   ├── devshells/
│   ├── flake.nix
│   └── home.nix
├── matugen/      # theme templates rendered from the wallpaper
├── nvim/         # modular lazyvim configuration
├── prettier/     # formatting
├── shell/        # terminal workflow
│   ├── starship/
│   ├── tmux/
│   └── zsh/
├── superfile/    # terminal file manager
└── swappy/       # screenshot editor
```

### `04 / theming`

A shared visual identity across the desktop and terminal, built around wallpaper-driven colors, transparent backgrounds and rounded Powerline segments.

```text
wallpaper → dux / matugen → application palettes
                                 ├── ghostty
                                 ├── starship
                                 ├── tmux
                                 ├── neovim
                                 ├── superfile
                                 └── obsidian · opencode · obs · fastfetch
```

Shell settings live in [`dux/`](dux/) and are symlinked into `~/.config/dms`, so they can be edited without a rebuild. App palettes are rendered by [matugen templates](matugen/templates/) and the [Starship template](matugen/templates/starship.toml).

The terminal workflow combines Zsh, Starship's transient prompt, tmux and LazyVim. Neovim uses modular language configurations and project-provided tooling.

### `05 / devshells`

Development environments are exposed through the [Nix flake](nix/flake.nix), keeping project tooling separate from the global system.

| environment | command |
| :--- | :--- |
| TypeScript | `nix develop ./nix#typescript` |
| NestJS | `nix develop ./nix#nestjs` |
| Go | `nix develop ./nix#go` |
| Python | `nix develop ./nix#python` |
| Lua | `nix develop ./nix#lua` |
| C / C++ | `nix develop ./nix#c` |

Run these commands from the repository root. Open the editor inside the development shell to inherit its tooling.

### `06 / setup`

This is a personal, hardware-specific NixOS configuration, not a universal installer. Review the hardware configuration, user paths and system modules before applying it on another machine.

```bash
git clone https://github.com/vinialx/dotfiles.git
cd dotfiles
nix flake show ./nix
```

After adapting the configuration to your machine, build it without activating it:

```bash
nixos-rebuild build --flake ./nix#nixos
```

On the intended NixOS machine, after reviewing the build:

```bash
sudo nixos-rebuild switch --flake ./nix#nixos
```

Home Manager is integrated into the system flake. The committed lockfile pins the flake inputs.

---

<div align="center">
  <h3><code>❯ configure once, iterate forever.</code></h3>
  <p><a href="https://github.com/vinialx"><code>vinialx</code></a></p>
</div>
