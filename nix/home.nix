{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:
let
  spotifastPkg = inputs.spotifast.packages.${pkgs.stdenv.hostPlatform.system}.default;
in
{
  imports = [
    inputs.dms.homeModules.dank-material-shell
    inputs.dsearch.homeModules.dsearch
    inputs.dfiles.homeModules.dux-files
  ];

  home = {
    username = "vinicius";
    homeDirectory = "/home/vinicius";
    stateVersion = "26.05";

    enableNixpkgsReleaseCheck = false;

    pointerCursor = {
      enable = true;
      name = "Bibata-Modern-Ice";
      package = pkgs.bibata-cursors;
      size = 20;
      gtk.enable = true;
      x11.enable = true;
    };
  };

  #GTK configuration.
  gtk = {
    enable = true;

    iconTheme = {
      name = "Colloid-Dark";
      package = pkgs.colloid-icon-theme;
    };
  };

  #home packages.
  home.packages = with pkgs; [
    #system & hardware.
    dbeaver-bin
    font-manager
    proton-vpn-cli
    nautilus
    colloid-icon-theme
    sticky-notes

    #virtualization
    dosbox-x

    #shell & cli utilities.
    bat
    btop
    exiftool
    eza
    fd
    fzf
    mpv
    mpvpaper
    nix-search-tv
    procs
    ripgrep
    tealdeer
    tree
    unzip
    wl-clipboard
    zip

    #dev tools.
    claude-code
    codex
    gcc
    insomnia
    kiro-cli
    lazygit
    lunacy
    neovim
    ngrok
    nil
    nixfmt
    opencode
    openssl
    statix
    tree-sitter
    uv

    #database.
    rainfrog
    postgresql

    #browsers.
    ladybird
    chromium

    #games.
    osu-lazer

    #communication & productivity.
    anydesk
    rustdesk
    gnome-calculator
    libnotify
    libreoffice-stable
    gnome-text-editor
    remmina
    vesktop

    #security.
    bitwarden-cli
    bitwarden-desktop
    burpsuite
    ente-auth

    #media & graphics.
    ffmpeg
    image-roll
    imagemagick
    mpv
    mpvpaper
    obs-studio
    shotcut

    #capture tools (quick capture plugin: recording, ocr, qr, pdf export).
    img2pdf
    tesseract
    wf-recorder
    zbar

    #calculator plugin engine (units, currency, hex).
    libqalculate

    #audio & music.
    easyeffects
    pavucontrol
    playerctl
    spotifastPkg
    tenacity

    #theming.
    hyprshade

    #study.
    anki-bin
    calibre
    exercism
    leetcode-cli
    obsidian
    super-productivity

    qbittorrent

    #packaging & misc.
    flyctl
    iscc
    warehouse
  ];

  programs = {
    # shell. settings live in dotfiles/dux (symlinked below), so the nix
    # `settings` and `session` options stay unset on purpose.
    dank-material-shell = {
      enable = true;

      systemd = {
        enable = true;
        restartIfChanged = true;
      };

      enableSystemMonitoring = true;
      enableVPN = true;
      enableDynamicTheming = true;
      enableAudioWavelength = false;
      enableCalendarEvents = true;
    };

    dsearch.enable = true;

    dux-files = {
      enable = true;
      systemd.enable = false;
    };

    superfile = {
      enable = true;
      package = inputs.superfile.packages.${pkgs.stdenv.hostPlatform.system}.default;
    };

    firefox.enable = true;
    firefox.configPath = "${config.xdg.configHome}/mozilla/firefox";

    # terminal configuration.
    gh.enable = true;
    bat.enable = true;
    tmux.enable = true;
    zoxide.enable = true;
    ghostty.enable = true;

    git = {
      enable = true;

      settings = {
        user = {
          name = "vinicius";
          email = "vini.aloise.silva@gmail.com";
        };
      };
    };

    delta = {
      enable = true;
      enableGitIntegration = true;

      options = {
        navigate = true;
        side-by-side = false;
        line-numbers = true;
        syntax-theme = "base16";
      };
    };
    direnv = {
      enable = true;
      nix-direnv.enable = true;
    };
    starship = {
      enable = true;
      enableZshIntegration = true;
    };
    zsh = {
      enable = true;
      enableCompletion = true;

      syntaxHighlighting = {
        enable = true;
      };

      oh-my-zsh = {
        enable = true;
        plugins = [
          "git"
          "docker"
          "docker-compose"
          "fzf"
          "colored-man-pages"
          "command-not-found"
          "history-substring-search"
        ];
      };
      shellAliases = {
        ls = "eza --icons --group-directories-first";
      };
      initContent = lib.mkAfter ''
        bindkey '^[[A' history-substring-search-up
        bindkey '^[[B' history-substring-search-down
        bindkey '^[[1;5C' forward-word
        bindkey '^[[1;5D' backward-word

        source ${config.lib.file.mkOutOfStoreSymlink "/home/vinicius/dotfiles/shell/zsh/custom.zsh"}
      '';
    };
  };

  #hyprland configuration.
  wayland.windowManager.hyprland = {
    enable = true;
    package = null;
    portalPackage = null;
    configType = "lua";
    systemd.enable = false;
  };

  #symlinks.
  home.file.".tmux.conf".source = lib.mkForce (
    config.lib.file.mkOutOfStoreSymlink "/home/vinicius/dotfiles/shell/tmux/.tmux.conf"
  );

  ##agents (global guidelines: dotfiles/nix/agents/AGENTS.md).
  home.file.".claude/CLAUDE.md".source =
    config.lib.file.mkOutOfStoreSymlink "/home/vinicius/dotfiles/nix/agents/claude/CLAUDE.md";
  home.file.".codex/AGENTS.md".source =
    config.lib.file.mkOutOfStoreSymlink "/home/vinicius/dotfiles/nix/agents/AGENTS.md";
  home.file.".kiro/steering/AGENTS.md".source =
    config.lib.file.mkOutOfStoreSymlink "/home/vinicius/dotfiles/nix/agents/AGENTS.md";

  xdg = {
    stateFile = {
      ##dux shell (session.json: wallpaper, theme mode).
      "dms".source = config.lib.file.mkOutOfStoreSymlink "/home/vinicius/dotfiles/dux/state";
    };

    configFile = {
      ##hyprland.
      "hypr/hyprland.lua".source =
        config.lib.file.mkOutOfStoreSymlink "/home/vinicius/dotfiles/hyprland/hyprland.lua";

      ##superfile.
      "superfile/config.toml".source = lib.mkForce (
        config.lib.file.mkOutOfStoreSymlink "/home/vinicius/dotfiles/superfile/config.toml"
      );

      "superfile/hotkeys.toml".source = lib.mkForce (
        config.lib.file.mkOutOfStoreSymlink "/home/vinicius/dotfiles/superfile/hotkeys.toml"
      );

      ##ghostty.
      "ghostty/config".source =
        config.lib.file.mkOutOfStoreSymlink "/home/vinicius/dotfiles/ghostty/config";

      ##dux shell (settings.json, clsettings.json, plugins, themes).
      "dms".source = config.lib.file.mkOutOfStoreSymlink "/home/vinicius/dotfiles/dux/config";

      ##matugen (user templates merged into the dux dynamic theme).
      "matugen".source = config.lib.file.mkOutOfStoreSymlink "/home/vinicius/dotfiles/matugen";

      ##starship.
      "starship.toml".source = lib.mkForce (
        config.lib.file.mkOutOfStoreSymlink "/home/vinicius/dotfiles/shell/starship/starship.toml"
      );

      ##uwsm.
      "uwsm/env".text = ''
        export XDG_SESSION_CLASS=user
      '';
    };
  };
}
