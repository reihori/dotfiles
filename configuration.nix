# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nixpkgs.config.allowUnfree = true;

  # Bootloader.
  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
  };

  # Networking
  networking = {
    hostName = "macbook";
    networkmanager.enable = true;
    #wireless.enable = true; # Enables wireless support via wpa_supplicant.
    # Configure a network proxy if necessary.
    #proxy.default = "http://user:password@proxy:port/";
    #proxy.noProxy = "127.0.0.1,localhost,internal.domain";
    # Open ports in the firewall as needed.
    #firewall.allowedTCPPorts = [ ];
    #firewall.allowedUDPPorts = [ ];
    #firewall.enable = false;
  };

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = false;
  };

  # Set your time zone.
  time.timeZone = "Asia/Tokyo";

  # Internationalisation and input method.
  i18n = {
    defaultLocale = "en_US.UTF-8";
    extraLocaleSettings = {
      LC_ADDRESS = "ja_JP.UTF-8";
      LC_IDENTIFICATION = "ja_JP.UTF-8";
      LC_MEASUREMENT = "ja_JP.UTF-8";
      LC_MONETARY = "ja_JP.UTF-8";
      LC_NAME = "ja_JP.UTF-8";
      LC_NUMERIC = "ja_JP.UTF-8";
      LC_PAPER = "ja_JP.UTF-8";
      LC_TELEPHONE = "ja_JP.UTF-8";
      LC_TIME = "ja_JP.UTF-8";
    };
    inputMethod = {
      enable = true;
      type = "fcitx5";
      fcitx5.addons = with pkgs; [
        fcitx5-mozc
      ];
    };
  };

  # Desktop environment and input devices.
  # Enable X11 if needed; this configuration uses Wayland.
  #services.xserver.enable = true;
  services = {
    desktopManager.plasma6.enable = true;
    displayManager = {
      plasma-login-manager.enable = true;
      autoLogin.user = "reihori";
    };
  };
  services.xserver.xkb = {
    layout = "jp";
    variant = "";
    options = "ctrl:nocaps,altwin:menu_win";
  };
  services.printing.enable = true;
  # Touchpad support is enabled by the desktop manager by default.
  #services.xserver.libinput.enable = true;

  # Audio.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;
    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # User accounts and SSH access.
  users.users."reihori" = {
    isNormalUser = true;
    description = "reihori";
    extraGroups = [
      "networkmanager"
      "wheel"
      "docker"
      "wireshark"
    ];
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHvsy05g8ba6WusAb1H/W2X8oMPj1Bdum0J5awquejUq reiho@thinkcentre"
    ];
  };

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    # GUI
    audacity
    brave
    mpv
    proton-vpn
    simplenote
    zed-editor
    # CLI
    bat
    chezmoi
    curl
    eza
    fastfetch
    fd
    ffmpeg
    fzf
    gh
    git
    neovim
    ripgrep
    starship
    uv
    vim
    wget
    wl-clipboard
    zoxide
  ];

  # Programs and tools enabled through NixOS modules.
  programs = {
    nix-ld.enable = true;
    fish.enable = true;
    tmux.enable = true;
    wireshark.enable = true;
  };

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  #programs.mtr.enable = true;
  #programs.gnupg.agent = {
  #  enable = true;
  #  enableSSHSupport = true;
  #};

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
    };
  };

  # Samba share and its dedicated account.
  services.samba = {
    enable = true;
    openFirewall = true;
    settings = {
      global = {
        "workgroup" = "WORKGROUP";
        "server string" = "NixOS";
        "security" = "user";
        "map to guest" = "Never";
      };
      share = {
        "path" = "/srv/samba/share";
        "browseable" = "yes";
        "read only" = "no";
        "guest ok" = "no";
        "valid users" = "smbuser";
      };
    };
  };
  users = {
    users.smbuser = {
      isSystemUser = true;
      group = "smbuser";
    };
    groups.smbuser = { };
  };
  systemd.tmpfiles.rules = [
    "d /srv/samba/share 0770 smbuser smbuser -"
  ];

  virtualisation.docker = {
    enable = true;
  };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.05"; # Did you read the comment?
}
