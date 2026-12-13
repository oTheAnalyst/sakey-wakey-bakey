{

  description = "Minimal nixos configuration for data analysis and database work.";

  outputs =
     { self, ... }@args:
    let inputs = (import ./.tack) { overrides = args.tackOverrides or { }; };
      inherit (inputs)
      nix-flatpak;

      username = "pretender";
      sub = "atlas";
      user3 = "paperwall";
    in
    {
      nixosConfigurations = {
        faker = inputs.nixos-unstable.lib.nixosSystem {
          specialArgs = {
            inherit
              inputs
              username
              sub
              user3
              ;
          };
          system = "x86_64-linux";
          modules = [
            nix-flatpak.nixosModules.nix-flatpak
            ./modules/home/default.nix
            ./hosts/faker.nix # host file, hardware, unique stuff
            ./modules/nixos/system.nix # shared system (nixos) module
            ./modules/nixos/enviroment.nix
            ./modules/nixos/hyprland_deps.nix
            ./modules/nixos/services.nix
            ./modules/nixos/amdgpu.nix
            ./modules/nixos/postgres.nix
          ];
        };
        vps = inputs.nixos-unstable.lib.nixosSystem {
          specialArgs = {
            inherit
              username
              ;
          };
          system = "x86_64-linux";
          modules = [
            ./hosts/vps.nix
            ./modules/nixos/vps/disk.nix
            ./modules/nixos/vps/fail2ban.nix
            ./modules/nixos/vps/hardware.nix
            ./modules/nixos/vps/vps-env.nix
            ./modules/nixos/vps/attic.nix
            ./modules/nixos/vps/hardware.nix
          ];
        };
        underblade = inputs.nixos-unstable.lib.nixosSystem {
          specialArgs = {
            inherit
              inputs
              username
              sub
              user3
              ;
          };
          system = "x86_64-linux";
          modules = [
            nix-flatpak.nixosModules.nix-flatpak
            ./modules/home/default.nix
            ./hosts/underblade.nix # host file, hardware, unique stuff
            ./modules/nixos/system.nix # shared system (nixos) module
            ./modules/nixos/hyprland_deps.nix
            ./modules/nixos/enviroment.nix
            ./modules/nixos/services.nix
            ./modules/nixos/amdgpu.nix
            ./modules/nixos/discord-phoenix.nix
          ];
        };
        evilbunny = inputs.nixos-unstable.lib.nixosSystem {
          specialArgs = {
            inherit
              inputs
              user3
              username
              sub
              ;
          };
          system = "x86_64-linux";
          modules = [
            nix-flatpak.nixosModules.nix-flatpak
            ./hosts/paperwall.nix # host file, hardware, unique stuff
            ./modules/nixos/system.nix # shared system (nixos) module
            ./modules/home/bunny_home.nix
            ./modules/nixos/enviroment.nix
            ./modules/nixos/fang.nix
            ./modules/nixos/services.nix
            ./modules/nixos/intune.nix
            ./modules/nixos/amdgpu.nix
          ];
        };
      };
    };
}
