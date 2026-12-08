{ config, pkgs, ... }:

{
  home.username = "joseph";
  home.homeDirectory = "/home/joseph";
  home.stateVersion = "26.05";

  programs.home-manager.enable = true;

  programs.git = {
    enable = true;

    settings = {
      user = {
        name = "Joseph Makin";
        email = "joseph@josephmakin.com";
      };
    };
  };

  home.packages = with pkgs; [
    gnupg

    spotdl
  ];
}
