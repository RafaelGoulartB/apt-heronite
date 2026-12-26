#!/usr/bin/env bash
set -euo pipefail
export GNUPGHOME
GNUPGHOME=$(mktemp -d)
trap 'rm -rf "$GNUPGHOME"' EXIT
gpg --batch --import
key=1175CF23312BAC59CECD783270E40602BA246640
cd public
dist=dists/stable
index=$dist/main/binary-amd64
mkdir -p "$index"
apt-ftparchive packages pool > "$index/Packages"
gzip -n -9c "$index/Packages" > "$index/Packages.gz"
apt-ftparchive -o APT::FTPArchive::Release::Origin=Heronite \
  -o APT::FTPArchive::Release::Label=Heronite \
  -o APT::FTPArchive::Release::Suite=stable \
  -o APT::FTPArchive::Release::Codename=stable \
  -o APT::FTPArchive::Release::Architectures=amd64 \
  -o APT::FTPArchive::Release::Components=main release "$dist" > Release
mv Release "$dist/"
cd "$dist"
gpg --batch -u "$key" --clearsign -o InRelease Release
gpg --batch -u "$key" -ab -o Release.gpg Release
gpg --verify InRelease
gpg --verify Release.gpg Release
