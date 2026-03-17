#!/bin/bash

# Script de instalación para Ugreen AX900 WiFi 6 (DKMS v2.0)
# Uso: sudo ./install_v2.sh

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}"
echo "============================================"
echo "   Instalador Ugreen AX900 WiFi 6 (DKMS)"
echo "============================================"
echo -e "${NC}"

if [ "$EUID" -ne 0 ]; then
   echo -e "${RED}Error: Ejecutar como root: sudo ./install_v2.sh${NC}"
   exit 1
fi

DEB_FILE="ugreen-ax900-dkms_2.0.1-1_all.deb"

if [ ! -f "$DEB_FILE" ]; then
    echo -e "${RED}Error: No se encontró $DEB_FILE${NC}"
    exit 1
fi

echo "Sistema: $(lsb_release -d 2>/dev/null | cut -f2 || cat /etc/os-release | grep PRETTY_NAME | cut -d= -f2)"
echo "Kernel:  $(uname -r)"
echo "Arch:    $(uname -m)"
echo ""

echo -e "${BLUE}Limpiando instalaciones previas rotas (si existen)...${NC}"
dpkg --remove --force-all ugreen-ax900-dkms 2>/dev/null || true

echo -e "${BLUE}1/3 Instalando dependencias...${NC}"
apt-get update -qq
apt-get install -y dkms linux-headers-$(uname -r) 2>/dev/null || apt-get install -y dkms linux-headers-generic
echo -e "${GREEN}✓ Dependencias OK${NC}"

echo ""
echo -e "${BLUE}2/3 Instalando paquete DKMS...${NC}"
dpkg -i "$DEB_FILE" || apt-get -f install -y
echo -e "${GREEN}✓ Paquete instalado${NC}"

echo ""
echo -e "${BLUE}3/3 Verificando DKMS...${NC}"
dkms status | grep aic8800 || echo "(DKMS compilará en la siguiente carga)"
echo -e "${GREEN}✓ Configuración completa${NC}"

echo ""
echo -e "${GREEN}============================================"
echo "   ✓ ¡INSTALACIÓN COMPLETADA!"
echo "============================================${NC}"
echo ""
echo "Ventajas de esta versión:"
echo "  • DKMS: Se recompila automáticamente con cada kernel nuevo"
echo "  • Firmware instalado en /lib/firmware/"
echo ""
echo -e "Conecta tu adaptador y verifica con: ${YELLOW}ifconfig${NC}"
echo -e "Estado DKMS: ${YELLOW}dkms status | grep aic8800${NC}"
echo -e "Desinstalar:  ${YELLOW}sudo apt remove ugreen-ax900-dkms${NC}"
echo ""
