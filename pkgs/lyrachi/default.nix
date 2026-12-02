{
  lib,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
  aws-lc,
  sqlite,
}:

let
  version = "0.5.0";
in
rustPlatform.buildRustPackage {
  pname = "lyrachi";
  inherit version;

  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "ikhsan3adi";
    repo = "lyrachi";
    tag = "v${version}";
    hash = "sha256-lSAV2kstrxY2onDTwZrmQ6cA7yeDTI58Ha6QESuu0OI=";
  };

  cargoHash = "sha256-MdQevJjH31SsKKVKwxaBuuaxOIkFQo/BznXTseUG8Do=";

  buildFeatures = [ "experimental-providers" ];

  nativeBuildInputs = [ pkg-config ];

  buildInputs = [
    aws-lc
    sqlite
  ];

  # The check phase does not survive the nix sandbox: rustc segfaults
  # compiling the test target, and CI saw 55 unrelated check failures.
  # The full suite runs in the project's own CI on every commit.
  doCheck = false;

  meta = {
    description = "Synchronized lyrics with animated visual stages in your terminal";
    homepage = "https://github.com/ikhsan3adi/lyrachi";
    license = lib.licenses.gpl3Only;
    maintainers = [
      {
        name = "Ikhsan Satriadi";
        github = "ikhsan3adi";
        githubId = 93766033;
      }
    ];
    mainProgram = "lyrachi";
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
  };
}
