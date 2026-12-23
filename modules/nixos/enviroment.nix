{
  pkgs,
  inputs,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    ############
    # custom utility
    ############
    (btop.override { rocmSupport = true; }) # Resource monitor with GPU support

    ############
    # Nix tools Expanded
    ############
    nix-prefetch-git # Prefetch git repositories for Nix
    nix-tree # app for trouble shooting dependency issue
    nix-init # Generate Nix packages from URLs
    tack # proper nix pins
    rom

    ############
    # dependency for NH
    ############
    nix-output-monitor # Monitor Nix builds with progress bars


    #####
    # cli tools & general tools
    #####
    inputs.nixos-stable.legacyPackages.${pkgs.stdenv.hostPlatform.system}.qbittorrent # BitTorrent stable version client with CLI and GUI
    unzip # Extract ZIP archives
    unrar # Extract RAR archives
    zip # Create ZIP archives
    trash-cli # cli tool for trashcan
    cava # Console-based audio visualizer
    ani-cli
    microfetch # System information fetch tool
    proton-vpn # ProtonVPN client
    fzf # Fuzzy finder for command-line
    ripgrep # Fast line-oriented search tool
    tree # Display directory structure
    lazygit # simple terminal UI for git commands
    bat # Cat clone with syntax highlighting
    git # Distributed version control system
    piper # GUI for configuring gaming mice

    ############
    ## neovim deps
    ############
    (import ./wifi-menu.nix { inherit pkgs; }) # Custom WiFi network menu
    inputs.analytics-developer-toolkit.packages.${pkgs.stdenv.hostPlatform.system}.nvf_raf

    ############
    # utility
    ############
    gh # github cli
    wl-clipboard # copy paste utility
    pgcli # Postgres CLI with autocompletion
    dbeaver-bin # Universal database client

    ############
    # apps
    ############
    shadps4-qtlauncher # emulator for gay station 4
    chromium # Web browser
    zathura # Lightweight PDF viewer
    signal-desktop # Encrypted messaging app
    obsidian # Markdown knowledge base
    vlc # Media player
    bitwarden-desktop # Password manager
  ];
}
