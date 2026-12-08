{ config, pkgs, ... }:

{
  home.username = "joseph";
  home.homeDirectory = "/home/joseph";
  home.stateVersion = "26.05";

  programs.home-manager.enable = true;

  programs.firefox = {
    enable = true;
  };

  programs.git = {
    enable = true;

    settings = {
      user = {
        name = "Joseph Makin";
        email = "joseph@josephmakin.com";
        signingkey = "BC4FAD3EB35E7713F206D587D3D8466E64F94407";
      };

      commit.gpgsign = true;
      gpg.format = "openpgp";
    };
  };

  programs.thunderbird = {
    enable = true;
  };

  home.packages = with pkgs; [
    gnupg

    spotdl
  ];
}
