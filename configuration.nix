# My NixOS Configuration. (chomusuke)

{ config, lib, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./portable.nix
    ./services.nix
    ./packages.nix
    ./spotify.nix
  ];

  # --- Use the GRUB boot loader --- #
  boot.loader = {
    grub = {
      enable = true;
      device = "nodev";
      efiSupport = true;
    };
    efi.canTouchEfiVariables = true;
  };

  boot.kernel.sysctl = {
    "vm.dirty_background_bytes" = 33554432; # 32 mb
    "vm.dirty_bytes" = 67108864;            # 64 mb
  };

  # --- Allow unfree packages --- #
  nixpkgs.config.allowUnfree = true;

  # --- Kernel settings --- #
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking = {
    hostName = "chomu-owo";
    networkmanager.enable = true;
    firewall = {
      allowedTCPPorts = [ 11434 ];
      allowedUDPPorts = [ 5353 ];
    };
  };

  # --- Enable bluetooth --- #
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  # --- Enable flakes and nix-command --- #
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # --- Set your time zone --- #
  time.timeZone = "Europe/Istanbul";

  # --- Select internationalisation properties --- #
  console = {
    font = "Lat2-Terminus16";
    keyMap = "trq";
  };

  # --- Enable sound --- #
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  users.defaultUserShell = pkgs.zsh;
  users.users.chomu = {
    isNormalUser = true;
    description = "chomusuke";
    extraGroups = [ "wheel" ];
  };

  # --- Run unpatched dynamic binaries on NixOS --- #
  programs.nix-ld.enable = true;

  # --- Configure Qt --- #
  qt = {
    enable = true;
    style = "kvantum";
    platformTheme = "qt5ct";
  };

  # --- Install fonts --- #
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    nerd-fonts.caskaydia-mono
    inter ibm-plex rubik
  ];

  # --- Enable Polkit --- #
  security.polkit.enable = true;

  # --- Enable niri and greetd --- #
  programs.niri.enable = true;
  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${lib.getExe pkgs.tuigreet} --time --remember --remember-session --asterisks --cmd niri-session";
        user = "greeter";
      };
    };
  };
  
  # --- Add fingerprint sensor things --- #
  services.fprintd.enable = true;
  security.pam.services = {
    sudo.fprintAuth = true;
    hyprlock.fprintAuth = false;
    greetd.fprintAuth = true;
  };

  # --- Auto-optimize disk usage --- #
  nix.settings.auto-optimise-store = true;
  nix.gc = {
    automatic = true;
    dates = "daily";
    options = "--delete-older-than 7d";
  };

  # --- Enable Flatpak --- #
  services.flatpak.enable = true;

  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
    ];
    config.common = {
      default = [ "gtk" ];
    };
  };

  # --- Enable and configure zsh --- #
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestions.enable = true;
    ohMyZsh = {
      enable = true;
      theme = "bira";
    };
    shellAliases = {
      ls = "eza --icons always";
      shx = "EDITOR=hx sudoedit";
      cat = "bat";

      aria = "aria2c -s8 -x8";

      start-ollama="pkill -9 ollama 2>/dev/null; pkill -9 llama-server 2>/dev/null; OLLAMA_VULKAN=1 OLLAMA_IGPU_ENABLE=1 OLLAMA_CONTEXT_LENGTH=8192 OLLAMA_HOST=0.0.0.0 ollama serve";
      
      turbo-on = "echo 1 | sudo tee /sys/devices/system/cpu/cpufreq/boost";
      turbo-off = "echo 0 | sudo tee /sys/devices/system/cpu/cpufreq/boost";
      turbo-mode = "cat /sys/devices/system/cpu/cpufreq/boost";
    };
  };

  # --- Environment variables --- #
  environment.variables = {
    EDITOR = "hx";
    VISUAL = "hx";
  }; 

  system.stateVersion = "26.11"; # Do NOT change this!
}

