#!/bin/bash

set -ouex pipefail

# Copy the contents of system_files/ of the git repo to /
cp -avf "/ctx/system_files"/. /

### Install packages

# Packages can be installed from any enabled yum repo on the image.
# RPMfusion repos are available by default in ublue main images
# List of rpmfusion packages can be found here:
# https://mirrors.rpmfusion.org/mirrorlist?path=free/fedora/updates/43/x86_64/repoview/index.html&protocol=https&redirect=1

# this installs a package from fedora repos
dnf5 install -y tmux

# Use a COPR Example:
#
# dnf5 -y copr enable ublue-os/staging
# dnf5 -y install package
# Disable COPRs so they don't end up enabled on the final image:
# dnf5 -y copr disable ublue-os/staging

#### Example for enabling a System Unit File

systemctl enable podman.socket

# === Configuração do Tema de Boot Personalizado (Temerk OS) ===
echo "=== Configurando o tema Plymouth Temerk Boot ==="

# 1. Mover a pasta do tema para o diretório padrão do Fedora/Bazzite
mkdir -p /usr/share/plymouth/themes
cp -r /shared/plymouth/themes/temerk-boot /usr/share/plymouth/themes/

# 2. Definir o teu tema como o padrão do sistema
plymouth-set-default-theme temerk-boot

# 3. Atualizar o initramfs (Dracut) para que o tema carregue logo no boot
dracut --regenerate-all --force
