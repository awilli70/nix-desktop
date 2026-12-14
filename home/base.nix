{ config, pkgs, name, ...}:

{
  home.username = name;
  home.homeDirectory = "/home/${name}";
  
  fonts.fontconfig.enable = true;
  
  home.packages = with pkgs; [
    # tools
    fastfetch
    fzf
    lsd
    neovim
    lazygit
    btop
    ripgrep

    # fonts
    meslo-lgs-nf

    # graphical apps
    gnome-tweaks
    gnome-browser-connector
    lutris
  ];

  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "Alex Williams";
        email = "alexanderwilliams52@gmail.com";
      };
      init.defaultBranch = "main";
    };
  };

  programs.bash = {
    enable = true;
    enableCompletion = true;
    bashrcExtra = ''
      export PATH="$PATH:$HOME/.local/bin"
    '';
    shellAliases = {
      ls = "lsd";
      ll = "lsd -l";
      la = "lsd -la";
    };
  };

  programs.ghostty = {
    enable = true;
    settings = {
      theme = "iTerm2 Light Background";
      window-padding-balance = true;
      font-family = "MesloLGS Nerd Font Mono";
      font-feature = "-liga";
      font-size = 10;
      bold-is-bright = true;
      bell-features = "no-audio";
    };
  };

  home.stateVersion = "26.05";
}
