{
  pkgs,
  inputs,
  ...
}: {
  catppuccin = {
    enable = true;
    # Explicit: as of 27.05 `enable` becomes a global off-switch and port
    # auto-enrolment moves to `autoEnable`. Pinning it to our current
    # `enable` value keeps today's behaviour across that change.
    autoEnable = true;
    flavor = "mocha";
    cursors = {
      enable = true;
    };
  };

  # catppuccin's cursors module sets `home.pointerCursor.{name,package}` but
  # not `.enable`; relying on that implicit enablement is deprecated.
  home.pointerCursor.enable = true;

  imports = [
    ./programs
    ./hyprland
    ./waybar
    ./hypridle
    ./hyprlock
  ];

  gtk.enable = true;

  # nixpkgs.config.allowUnfree = true;

  # TODO please change the username & home directory to your own
  home.username = "kit";
  home.homeDirectory = "/home/kit";

  # Packages that should be installed to the user profile.
  home.packages = with pkgs; [
    # here is some command line tools I use frequently
    # feel free to add your own or remove some of them

    fastfetch

    # archives
    zip
    xz
    unzip
    p7zip

    # utils
    ripgrep # recursively searches directories for a regex pattern
    jq # A lightweight and flexible command-line JSON processor
    yq-go # yaml processor https://github.com/mikefarah/yq
    eza # A modern replacement for ‘ls’
    fzf # A command-line fuzzy finder
    glow # a cli markdown renderer
    pandoc # universal document converter
    yazi # terminal file manager
    wl-clipboard # wl-copy / wl-paste: Wayland clipboard from the terminal
    gh # GitHub CLI

    # networking tools
    mtr # A network diagnostic tool
    iperf3
    dnsutils # `dig` + `nslookup`
    ldns # replacement of `dig`, it provide the command `drill`
    aria2 # A lightweight multi-protocol & multi-source command-line download utility
    socat # replacement of openbsd-netcat
    nmap # A utility for network discovery and security auditing
    ipcalc # it is a calculator for the IPv4/v6 addresses

    # misc
    file
    which
    tree
    gnused
    gnutar
    gawk
    zstd
    gnupg

    # nix related
    #
    # it provides the command `nom` works just like `nix`
    # with more details log output
    nix-output-monitor

    # productivity

    btop # replacement of htop/nmon
    iotop # io monitoring
    iftop # network monitoring

    # system call monitoring
    strace # system call monitoring
    ltrace # library call monitoring
    lsof # list open files

    brightnessctl

    # system tools
    sysstat
    lm_sensors # for `sensors` command
    ethtool
    pciutils # lspci
    usbutils # lsusb

    # languages
    # Provides `python`, `python3` and `python3.14` (stdlib only; use a
    # per-project nix shell or python3.withPackages for libraries).
    python3

    zsh
    vscode
    telegram-desktop
    google-chrome
    brave
    tor-browser
    ladybird # independent-engine browser (LibWeb), pre-alpha snapshot
    zotero
    gopeed # GUI multi-protocol download manager (HTTP/BitTorrent/magnet)

    inputs.claude-desktop.packages.${pkgs.stdenv.hostPlatform.system}.claude-desktop
  ];

  xdg.configFile."google-chrome/NativeMessagingHosts/com.anthropic.claude_browser_extension.json".text = builtins.toJSON {
    name = "com.anthropic.claude_browser_extension";
    description = "Claude Browser Extension Native Host";
    path = "${inputs.claude-desktop.packages.${pkgs.stdenv.hostPlatform.system}.claude-desktop}/lib/claude-desktop/resources/chrome-native-host";
    type = "stdio";
    allowed_origins = [
      "chrome-extension://dihbgbndebgnbjfmelmegjepbnkhlgni/"
      "chrome-extension://fcoeoabgfenejglbffodgkkbkcdhcgfn/"
      "chrome-extension://dngcpimnedloihjnnfngkgjoidhnaolf/"
    ];
  };

  # basic configuration of git, please change to your own
  programs.git = {
    enable = true;
    settings = {
      user.name = "Kitonick79";
      user.email = "myagkov.dv@gmail.com";
    };
  };

  # starship - an customizable prompt for any shell
  programs.starship = {
    enable = true;
    # custom settings
    settings = {
      add_newline = false;
      aws.disabled = true;
      gcloud.disabled = true;
      line_break.disabled = true;
    };
  };

  home.sessionVariables = {
    FLAKE = "/home/kit/nixos";
    WLR_DRM_DEVICES = "/dev/dri/card1"; # force Hyprland to use Intel iGPU, avoids AMD cross-GPU instability
    EDITOR = "nvim";
    VISUAL = "nvim";
    NIXOS_OZONE_WL = "1";
    XDG_SCREENSHOTS_DIR = "$HOME/Pictures/Screenshots"; # where grimblast saves screenshots
  };

  # This value determines the home Manager release that your
  # configuration is compatible with. This helps avoid breakage
  # when a new home Manager release introduces backwards
  # incompatible changes.
  #
  # You can update home Manager without changing this value. See
  # the home Manager release notes for a list of state version
  # changes in each release.
  home.stateVersion = "24.11";

  # Let home Manager install and manage itself.
  programs.home-manager.enable = true;
}
