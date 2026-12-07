{ hostName, user, ... }:
{
  imports = [
    ../../../profiles/darwin/workstation.nix
    user.darwinModule
  ];

  networking.hostName = hostName;

  users.users.${user.name} = {
    home = "/Users/${user.name}";
  };
}
