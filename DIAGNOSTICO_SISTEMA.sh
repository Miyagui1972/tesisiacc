#!/bin/bash

# Script de diagnóstico del sistema Escuela de Fútbol Lobezno

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo "=============================================="
echo "  DIAGNÓSTICO DEL SISTEMA - ESCUELA LOBEZNO"
echo "=============================================="
echo ""

# Verificar usuario
echo -n "Usuario jvv existe: "
if id "jvv" &>/dev/null; then
    echo -e "${GREEN}✓${NC}"
else
    echo -e "${RED}✗${NC}"
fi

# Verificar Node.js
echo -n "Node.js instalado: "
if command -v node &>/dev/null; then
    echo -e "${GREEN}✓ $(node --version)${NC}"
else
    echo -e "${RED}✗${NC}"
fi

# Verificar Yarn
echo -n "Yarn instalado: "
if command -v yarn &>/dev/null; then
    echo -e "${GREEN}✓ $(yarn --version)${NC}"
else
    echo -e "${RED}✗${NC}"
fi

# Verificar PostgreSQL
echo -n "PostgreSQL instalado: "
if command -v psql &>/dev/null; then
    echo -e "${GREEN}✓ $(psql --version | head -1)${NC}"
else
    echo -e "${RED}✗${NC}"
fi

# Verificar servicio PostgreSQL
echo -n "PostgreSQL corriendo: "
if systemctl is-active --quiet postgresql; then
    echo -e "${GREEN}✓${NC}"
else
    echo -e "${RED}✗${NC}"
fi

# Verificar directorio de aplicación
echo -n "Directorio de app existe: "
if [ -d "/home/jvv/escuela_futbol_lobezno" ]; then
    echo -e "${GREEN}✓${NC}"
else
    echo -e "${RED}✗${NC}"
fi

# Verificar archivo .env
echo -n "Archivo .env existe: "
if [ -f "/home/jvv/escuela_futbol_lobezno/.env" ]; then
    echo -e "${GREEN}✓${NC}"
else
    echo -e "${RED}✗${NC}"
fi

# Verificar servicio lobezno
echo -n "Servicio lobezno configurado: "
if [ -f "/etc/systemd/system/lobezno.service" ]; then
    echo -e "${GREEN}✓${NC}"
else
    echo -e "${RED}✗${NC}"
fi

# Verificar servicio corriendo
echo -n "Servicio lobezno corriendo: "
if systemctl is-active --quiet lobezno; then
    echo -e "${GREEN}✓${NC}"
else
    echo -e "${RED}✗${NC}"
fi

# Verificar puerto 3000
echo -n "Puerto 3000 en uso: "
if netstat -tuln 2>/dev/null | grep -q ":3000 "; then
    echo -e "${GREEN}✓${NC}"
else
    echo -e "${RED}✗${NC}"
fi

# Verificar base de datos
echo -n "Base de datos existe: "
if sudo -u postgres psql -lqt 2>/dev/null | cut -d \| -f 1 | grep -qw escuela_futbol_lobezno; then
    echo -e "${GREEN}✓${NC}"
else
    echo -e "${RED}✗${NC}"
fi

echo ""
echo "=============================================="
echo "  Información adicional"
echo "=============================================="
echo ""
echo "Uso de disco:"
df -h / | tail -1
echo ""
echo "Memoria RAM:"
free -h | grep Mem
echo ""
echo "Estado del servicio lobezno:"
systemctl status lobezno --no-pager -l | head -10
echo ""
