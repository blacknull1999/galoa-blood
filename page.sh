#!/bin/sh
set -e
cd "$(dirname "$0")"
out=$(mktemp -d)
cp -R app porism site "$out"
printf 'Workspace {\n    members: ["app", "porism", "site"]\n}\n' > "$out/workspace.blood"
(cd "$out" && blood build site --release --target wasm32-unknown-unknown --emit cdylib -o page.wasm)
gz=$(gzip -9nc "$out/page.wasm" | base64 | tr -d '\n')
printf 'namespace galoa.assets.wasm\n\nconst GZ: str = "%s"\npub fn gz() -> Vec<u8> { std.enc.base64_decode_vec(std.bytes.of_str(GZ), .Standard) ?? [] }\n' "$gz" > app/assets/wasm.blood
cp "$out/page.wasm" "${1:-/dev/null}"
rm -r "$out"
