{ config, pkgs, ... }:
{
  nixpkgs.config.allowUnfree = true;

  programs.firefox.enable = true;

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = false;
  };

  virtualisation.docker.enable = true;

  environment.systemPackages = with pkgs; [
    vim
    wget
    git
    fastfetch
    kitty
    alacritty

    kdePackages.polkit-kde-agent-1
    libsForQt5.qt5ct
    kdePackages.qt6ct
    nwg-look
    papirus-icon-theme

    nerd-fonts.jetbrains-mono
    noto-fonts-cjk-sans

    kdePackages.dolphin
    wl-clipboard

    fcitx5
    fcitx5-rime
    qt6Packages.fcitx5-chinese-addons
    fcitx5-gtk

    pamixer
    brightnessctl
    swaylock-effects
    libnotify

    vscode
    python314
    jdk21

    wineWow64Packages.stable
    winetricks

    telegram-desktop
    sqlitestudio
    motrix
    libreoffice

    htop
    unzip
    p7zip
    ripgrep
    fd
    tree
    kdePackages.kcalc
    kdePackages.spectacle
    kdePackages.ark
    nodejs
    docker-compose
    obsidian
    vlc
    gimp
    flameshot
    keepassxc
    obs-studio
    wechat
    splayer
  ];
}
