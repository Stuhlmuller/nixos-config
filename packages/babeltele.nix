{
  lib,
  fetchFromGitHub,
  rustPlatform,
}:
rustPlatform.buildRustPackage {
  pname = "babeltele";
  version = "0.1.0";

  src = fetchFromGitHub {
    owner = "lukaszgryglicki";
    repo = "babeltele";
    rev = "a3ab18d434ccf07016a07675d8b8fdf063c5a900";
    hash = "sha256-YE6DoJPvSu8kJY3vYQZ0Iv7UNvozdjU0eomtVz6ywGo=";
  };

  cargoHash = "sha256-fgygIQKQHJkZ1bAQv7WuekbxHxKIB3qfjeKvg1VTBYk=";

  meta = {
    description = "Offline, token-aware text compression for language models";
    homepage = "https://github.com/lukaszgryglicki/babeltele";
    license = lib.licenses.agpl3Only;
    mainProgram = "babeltele";
  };
}
