#!/usr/bin/env -S bash -eux

export RUSTFLAGS="-Cdebug-assertions=y -Dwarnings"
T=wasm32v1-none
cargo check --release 
cargo check --release --target=$T --no-default-features
cargo check --release --target=$T --no-default-features  --features="full_crypto"
cargo check --release --target=$T --no-default-features  --features="serde"
cargo check --release --target=$T --no-default-features  --features="serde,full_crypto"
cargo check --release --target=$T --no-default-features  --features="bls-experimental"
cargo check --release --target=$T --no-default-features  --features="bls-experimental,full_crypto"
