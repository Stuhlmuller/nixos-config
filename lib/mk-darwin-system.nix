{ self, nix-darwin, home-manager, ... }:
{
  hostName,
  system,
  user,
  ...
}:
nix-darwin.lib.darwinSystem {
  specialArgs = {
    inherit self hostName user home-manager;
  };

  modules = [
    { nixpkgs.hostPlatform = system; }

    home-manager.darwinModules.home-manager
    {
      home-manager.useGlobalPkgs = true;
      home-manager.useUserPackages = true;
      users.users.${user.name}.home = "/Users/${user.name}";
      home-manager.backupFileExtension = "before-home-manager";
      home-manager.users.${user.name} = ./../users/${user.name}/home.nix;
    }

    ../hosts/darwin/${hostName}
  ];
}
