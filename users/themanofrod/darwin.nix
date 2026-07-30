{ user, ... }:
{
  imports = [
    ./aliases
    ./programs
  ];

  environment.variables.OCTELIUM_DOMAIN = "stinkyboi.com";

  system.primaryUser = user.name;
}
