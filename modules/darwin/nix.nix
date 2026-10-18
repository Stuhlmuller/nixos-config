{ self, user, ... }:
{
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  nix.settings.trusted-users = [ user.name ];

  system.configurationRevision = self.rev or self.dirtyRev or null;
  system.stateVersion = 6;
}
