#!/bin/bash

set -ex

# Bundle all library licenses
cargo-bundle-licenses \
  --format yaml \
  --output ${SRC_DIR}/THIRDPARTY.yml

# Apply PEP517 to install the package

export RUSTFLAGS="--cfg uuid_unstable"
export MATURIN_PEP517_ARGS="--features pyo3/abi3-py311"
$PYTHON -m pip install . -vv --no-deps --no-build-isolation
