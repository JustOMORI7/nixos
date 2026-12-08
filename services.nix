{ config, lib, ... }:

{
  services = {
    syncthing = {
      enable = true;
      user = "chomu";
      openDefaultPorts = true;
      dataDir = "/home/chomu/Sync";
      configDir = "/home/chomu/.config/syncthing";
    };
    gvfs.enable = true;
    printing.enable = true;
    qbittorrent = {
      enable = true;
      user = "chomu";
    };
    blueman.enable = true;
    tumbler.enable = true;
    zapret = {
      enable = true;
      
      httpSupport = true;
      
      udpSupport = true;
      udpPorts = [ "443" "50000" "50100" ];
      
      params = [
        "--dpi-desync=fake"
        "--dpi-desync-fooling=md5sig"
      ];
      
      configureFirewall = true;
    };
  };

  programs = {
    hyprlock.enable = true;
    localsend.enable = true;
    kdeconnect.enable = true;
    steam.enable = true;
  };
}
