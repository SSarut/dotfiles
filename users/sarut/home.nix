{
  config,
  pkgs,
  inputs,
  ...
}: {
  home = {
    username = "sarut";
    homeDirectory = "/home/sarut";
    stateVersion = "25.11";
  };

  imports = [
    ./programs/zsh.nix
    ./programs/neovim.nix
    ./programs/kitty.nix
    ./programs/rofi.nix
    ./programs/hyprland.nix
    ./programs/waybar.nix
  ];

  nixpkgs.config.allowUnfree = true;

  home.packages = with pkgs; [
    libreoffice
    inkscape
    zip
    unzip
    btop
    tree
    jq
    xclip
    wl-clipboard
    copyq
    hyprshot
    tealdeer
    bat
    inputs.zen-browser.packages."${pkgs.system}".default
    discord
    steam
    protonup-qt
    gamescope
    mangohud
    python311
    uv
    vscode
    nautilus
    yazi
    waybar
    nerd-fonts.jetbrains-mono
    imv
    unrar
    vial
    evtest
    protonplus
    sshfs
    winboat
    lens
    kubernetes-helm
    kubectl
    screentest
    dbeaver-bin

    antigravity
    pwvucontrol
    iotop
    pv
    timg
    neofetch
    xorg.xauth
    xorg.xclock
  ];

  # Session variables
  home.sessionVariables = {
    EDITOR = "nvim";
  };


  # Let Home Manager install and manage itself
  programs.home-manager.enable = true;
}
