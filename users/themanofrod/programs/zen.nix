{
  pkgs,
  user,
  ...
}:
let
  zenRoot = "Library/Application Support/zen";
  zenProfile = "Profiles/at0bjued.Default (release)";
  zenRegistry = pkgs.writeText "zen-profiles.ini" ''
    [Install6ED35B3CA1B5D3AF]
    Default=${zenProfile}
    Locked=1

    [Profile0]
    Name=Default (release)
    IsRelative=1
    Path=${zenProfile}
    Default=1

    [General]
    StartWithLastProfile=1
    Version=2
  '';
in
{
  home-manager.users.${user.name} = { lib, ... }: {
    home.file."${zenRoot}/${zenProfile}/user.js".text = ''
      user_pref("identity.sync.tokenserver.uri", "https://sync.stinkyboi.com/1.0/sync/1.5");
    '';

    # Seed a fresh install once. Zen owns the registry and any additional profiles.
    home.activation.zenProfile = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
      if [[ ! -e "$HOME/${zenRoot}/profiles.ini" && ! -e "$HOME/${zenRoot}/installs.ini" ]]; then
        run /usr/bin/install -m 600 "${zenRegistry}" "$HOME/${zenRoot}/profiles.ini"
      fi
    '';
  };
}
