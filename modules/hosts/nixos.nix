{ inputs, config, ... }:
{
  flake.nixosConfigurations.nixos = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    modules = [
      config.flake.modules.nixos.boot
      config.flake.modules.nixos.networking
      config.flake.modules.nixos.swap
      config.flake.modules.nixos.localisation
      config.flake.modules.nixos.nix-settings
      config.flake.modules.nixos.audio
      config.flake.modules.nixos.desktop
      config.flake.modules.nixos.graphics-nvidia
      config.flake.modules.nixos.neovim
      config.flake.modules.nixos.shell-zsh
      config.flake.modules.nixos.users
      config.flake.modules.nixos.fonts
      config.flake.modules.nixos.hardware
#      config.flake.modules.nixos.printer
      config.flake.modules.nixos.mergerfs
      config.flake.modules.nixos.steam
#      config.flake.modules.nixos.ollama
      config.flake.modules.nixos.thrustmaster-mfd
      config.flake.modules.nixos.driftwm
      config.flake.modules.nixos.appimage
      config.flake.modules.nixos.nix-ld
#      config.flake.modules.nixos.dwl
      inputs.home-manager.nixosModules.home-manager
      {
        home-manager = {
          useGlobalPkgs = true;
          useUserPackages = true;
          extraSpecialArgs = { inherit inputs; };
          backupFileExtension = "backup";
          users.dexter.imports = [
            config.flake.modules.homeManager.git
            config.flake.modules.homeManager.shell-zsh
            config.flake.modules.homeManager.dotfiles
            config.flake.modules.homeManager.packages
            config.flake.modules.homeManager.ani-cli
#            config.flake.modules.homeManager.steam-openxr
            config.flake.modules.homeManager.hstat
            config.flake.modules.homeManager.folder-handler
            config.flake.modules.homeManager.waybar
            { myModules.ani-cli-latest.enable = true; }
          ];
        };
      }
    ];
  };
}
