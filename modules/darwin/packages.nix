{ pkgs, ... }:
{
  environment.systemPackages = (import ../../packages/cli.nix { inherit pkgs; }) ++ [
    pkgs.docker-compose
  ];
  environment.systemPath = [ "/opt/podman/bin" ];

  fonts.packages = [ pkgs.nerd-fonts.meslo-lg ];
}
