#!/usr/bin/env bash
set -euo pipefail
[[ $(dpkg --print-architecture) == amd64 ]] || { echo "Heronite requires x86_64" >&2; exit 1; }
root=()
if (( EUID != 0 )); then root=(sudo); fi
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
curl -fsSL --retry 3 https://rafaelgoulartb.github.io/apt-heronite/heronite.asc -o "$tmp/key.asc"
fingerprints=$(gpg --homedir "$tmp" --batch --show-keys --with-colons "$tmp/key.asc" | awk -F: '$1=="fpr" {print $10}')
[[ $fingerprints == 1175CF23312BAC59CECD783270E40602BA246640 ]] || { echo "Unexpected signing key" >&2; exit 1; }
"${root[@]}" install -Dm644 "$tmp/key.asc" /etc/apt/keyrings/heronite.asc
echo 'deb [arch=amd64 signed-by=/etc/apt/keyrings/heronite.asc] https://rafaelgoulartb.github.io/apt-heronite/ stable main' > "$tmp/heronite.list"
"${root[@]}" install -m644 "$tmp/heronite.list" /etc/apt/sources.list.d/heronite.list
"${root[@]}" apt-get update
"${root[@]}" apt-get install -y heronite
