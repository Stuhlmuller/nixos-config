{ pkgs, ... }:
{
  environment.systemPackages = import ../../packages/cli.nix { inherit pkgs; };
  environment.systemPath = [ "/opt/podman/bin" ];

  fonts.packages = [ pkgs.nerd-fonts.meslo-lg ];
}
