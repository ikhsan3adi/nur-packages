{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
  glibc,
}:

let
  version = "0.8.0";

  # Release assets are built with `--features experimental-providers` on top of
  # the default features, so the prebuilt binary matches what a source build
  # would produce. Fetching it keeps the derivation free of a Rust toolchain
  # and of `cargoHash` churn on every upstream release.
  hashes = {
    x86_64-linux = "sha256-BVFGyfpuwq7Te5huSQIlM8xGiUUJGw4Wj/AnaW6kveU=";
    aarch64-linux = "sha256-pDujNwujWM5mCf2tfxBI1XcyjAlIEBGUUDHxOyUUDb4=";
  };

  asset = {
    x86_64-linux = "x86_64-unknown-linux-gnu";
    aarch64-linux = "aarch64-unknown-linux-gnu";
  };
in
stdenv.mkDerivation {
  pname = "lyrachi";
  inherit version;

  src = fetchurl {
    url = "https://github.com/ikhsan3adi/lyrachi/releases/download/v${version}/lyrachi-v${version}-${asset.${stdenv.hostPlatform.system}}.tar.gz";
    hash = "sha256-${hashes.${stdenv.hostPlatform.system}}";
  };

  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];

  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
    glibc
    stdenv.cc.cc.lib
  ];

  sourceRoot = ".";

  installPhase = ''
    runHook preInstall

    install -Dm755 lyrachi $out/bin/lyrachi
    install -Dm644 LICENSE $out/share/licenses/lyrachi/LICENSE
    install -Dm644 README.md $out/share/doc/lyrachi/README.md
    install -Dm644 Third-Party-Licenses $out/share/doc/lyrachi/Third-Party-Licenses

    runHook postInstall
  '';

  meta = {
    description = "Synchronized lyrics with animated visual stages in your terminal";
    homepage = "https://github.com/ikhsan3adi/lyrachi";
    license = lib.licenses.gpl3Only;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    maintainers = [
      {
        name = "Ikhsan Satriadi";
        github = "ikhsan3adi";
        githubId = 93766033;
      }
    ];
    mainProgram = "lyrachi";
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
    ];
  };
}
