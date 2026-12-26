# Heronite for Debian and Ubuntu

Install the signed APT repository and Heronite on x86_64. You need curl, GnuPG and sudo.

```bash
curl -fsSL https://rafaelgoulartb.github.io/apt-heronite/install.sh | bash
```

The [installer](install.sh) checks the repository key fingerprint before adding the repository. Review it before running. Use Debian 12+ or Ubuntu 22.04+.

Future releases arrive through `sudo apt update && sudo apt upgrade`.

Signing key fingerprint: `1175CF23312BAC59CECD783270E40602BA246640`

## Publishing

GitHub Actions checks the latest stable [Heronite release](https://github.com/RafaelGoulartB/Heronite/releases/latest) twice an hour. It verifies the Minisign signature, version and package SHA-256 before signing the APT metadata and deploying to GitHub Pages. Run the workflow manually to republish.
