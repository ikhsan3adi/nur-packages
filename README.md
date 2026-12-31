# nur-packages

Personal [NUR](https://github.com/nix-community/NUR) repository.

## Packages

- `lyrachi`: synchronized lyrics with animated visual stages in your terminal.
  Upstream: <https://github.com/ikhsan3adi/lyrachi>

## Usage

With NUR's flake without importing the full repository:

```sh
nix profile install 'github:nix-community/NUR#repos.ikhsan3adi.lyrachi'
```

With the `nur` overlay from nixpkgs:

```sh
nix-env -iA nur.repos.ikhsan3adi.lyrachi
```

## Building locally

```sh
nix-build -A lyrachi
```

The derivation installs the prebuilt Linux release asset, so no Rust
toolchain is needed. macOS users should install the crate instead:
`cargo install lyrachi`.
