{
  pkgs,
  unstable,
  ...
}: {
  home.packages = [
    unstable.rustc
    unstable.cargo
    unstable.rustfmt
    unstable.clippy
    unstable.cargo-leptos
    unstable.cargo-watch
    unstable.cargo-edit
    unstable.cargo-generate
    unstable.wasm-pack
    unstable.leptosfmt
    unstable.lld
    unstable.wasm-bindgen-cli_0_2_129
    unstable.topcoat-cli
    (unstable.trunk.overrideAttrs (old: {
      buildInputs =
        (old.buildInputs or [])
        ++ [
          pkgs.zstd.dev
        ];
    }))
    (unstable.dioxus-cli.overrideAttrs (old: {
      buildInputs =
        (old.buildInputs or [])
        ++ [
          unstable.zstd.dev
        ];
    }))
  ];
}
