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
      configureFirewall = true;
      httpSupport = true;
  
      udpSupport = true;
      udpPorts = [ "443" "50000:50100" "49152:65535" ];
  
      params = [
        # HTTP (80)
        "--filter-tcp=80"
        "--dpi-desync=multisplit"
        "--dpi-desync-split-pos=method+2"

        "--new"

        # HTTPS / TLS (443)
        "--filter-tcp=443"
        "--dpi-desync=multisplit"
        "--dpi-desync-split-pos=2"

        "--new"

        # UDP (Discord ses + Roblox RakNet)
        "--filter-udp=443,50000-50100,49152-65535"
        "--dpi-desync=fake"
        "--dpi-desync-any-protocol=1"
        "--dpi-desync-cutoff=d2"
        "--dpi-desync-repeats=6"
      ];
    };
  };

  programs = {
    hyprlock.enable = true;
    localsend.enable = true;
    kdeconnect.enable = true;
    steam.enable = true;
  };
}
