{
  pkgs,
  lib,
  config,
  modulesPath,
  username,
  ...
}:
{
  imports = [ (modulesPath + "/profiles/qemu-guest.nix") ];

  users.users.${username} = {
    isNormalUser = true;
    description = username;
    extraGroups = [
      "i2c"
      "wheel"
    ];
  };

  modules.configurations.xyz = {
    user = username;
    stateVersion = "25.11";
    scheme = "amber";
    hardware = "xyz-vps";
    modules = with config.modules.features; [
      sudolessReboot
      noman
    ];
  };

  # Use your username instead of `myuser`
  networking = {
    hostName = "fec-vps";
    networkmanager.enable = false;
    useDHCP = false;
    defaultGateway = "147.93.176.1";
    enableIPv6 = false;

    interfaces."eth0" = {
      useDHCP = false;
      ipv4.addresses = [
        {
          address = "147.93.189.239";
          prefixLength = 20;
        }
      ];
    };
  };

  security.rtkit.enable = true;

  # hardware-configuration.nix
  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

  boot = {
    loader.systemd-boot.enable = true;
    loader.efi.canTouchEfiVariables = true;
    initrd.availableKernelModules = [
      "ata_piix"
      "uhci_hcd"
      "virtio_pci"
      "virtio_scsi"
      "sd_mod"
    ];
    kernelModules = [ "kvm-amd" ];
    kernelPackages = pkgs.linuxPackages_latest;
    extraModulePackages = [ ];
  };

  services.goaccess = {
    enable = true;
    logFile = "/var/log/nginx/goaccess.log";
  };

  modules.features.desktop =
    { pkgs, constants, ... }:
    {
      environment.systemPackages = [ pkgs.ddcutil ];

      services.udev.extraRules = ''KERNEL=="i2c-[0-9]*", GROUP="i2c", MODE="0660"'';
      users.groups.i2c = { };
      users.users.${constants.username}.extraGroups = [ "i2c" ];

      boot.kernelModules = [ "i2c-dev" ];
    };

  fileSystems = {
    "/" = {
      device = "dev/disk/by-uuid/c2b7867b-e20f-421d-9039-c02947dd2f88";
      fsType = "ext4";
    };
    "/boot" = {
      device = "/dev/disk/by-uuid/115A-DACB";
      fsType = "vfat";
      options = [
        "fmask=0077"
        "dmask=0077"
      ];
    };
  };

  swapDevices = [ ];

  hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
