{ user, ... }:
{
  environment.etc."jj/conf.d/${user.name}.toml".text = ''
    --when.environments = ["USER=${user.name}"]

    [user]
    name = "Rodman"
    email = "rodman@stuhlmuller.net"

    [signing]
    behavior = "own"
    backend = "gpg"
    key = "2E0AE9393F24306F26A9AEB5A86F8F76C83C03EC"
  '';
}
