#!/bin/bash

##############################################################################
# SCRIPT DE INSTALACIÓN AUTOMATIZADO
# Escuela de Fútbol Lobezno - Sistema de Gestión Integral
# 
# Usuario del sistema: jvv
# Sistema operativo: Ubuntu 20.04/22.04/24.04
#
# Este script instala y configura todo el sistema automáticamente
##############################################################################

set -e  # Salir si hay algún error

# Colores para mensajes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # Sin color

# Función para imprimir mensajes
print_message() {
    echo -e "${GREEN}[LOBEZNO]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[AVISO]${NC} $1"
}

print_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

# Verificar que se ejecuta como root
if [ "$EUID" -ne 0 ]; then 
    print_error "Este script debe ejecutarse como root (sudo)"
    exit 1
fi

print_message "==================================================================="
print_message "  INSTALACIÓN DE ESCUELA DE FÚTBOL LOBEZNO - SISTEMA COMPLETO"
print_message "==================================================================="
echo ""

# Variables de configuración
USERNAME="jvv"
USER_PASSWORD="Cumple1971?*"
APP_NAME="escuela_futbol_lobezno"
APP_DIR="/home/$USERNAME/$APP_NAME"
DB_NAME="escuela_futbol_lobezno"
DB_USER="lobezno_user"
DB_PASSWORD="lobezno2024"
NODE_VERSION="20"

print_message "Configuración:"
print_info "  Usuario del sistema: $USERNAME"
print_info "  Directorio de aplicación: $APP_DIR"
print_info "  Base de datos: $DB_NAME"
print_info "  Usuario de BD: $DB_USER"
echo ""

# ============================================================================
# 1. ACTUALIZAR SISTEMA
# ============================================================================
print_message "Paso 1/10: Actualizando sistema Ubuntu..."
apt-get update -qq
apt-get upgrade -y -qq

# ============================================================================
# 2. INSTALAR DEPENDENCIAS DEL SISTEMA
# ============================================================================
print_message "Paso 2/10: Instalando dependencias del sistema..."
apt-get install -y -qq \
    curl \
    git \
    build-essential \
    ca-certificates \
    gnupg \
    lsb-release \
    software-properties-common \
    ufw \
    fail2ban

# ============================================================================
# 3. CREAR USUARIO SI NO EXISTE
# ============================================================================
print_message "Paso 3/10: Configurando usuario $USERNAME..."
if id "$USERNAME" &>/dev/null; then
    print_info "El usuario $USERNAME ya existe"
else
    print_info "Creando usuario $USERNAME..."
    useradd -m -s /bin/bash "$USERNAME"
    echo "$USERNAME:$USER_PASSWORD" | chpasswd
    usermod -aG sudo "$USERNAME"
    print_info "Usuario creado exitosamente"
fi

# ============================================================================
# 4. INSTALAR NODE.JS Y YARN
# ============================================================================
print_message "Paso 4/10: Instalando Node.js ${NODE_VERSION}.x y Yarn..."
curl -fsSL https://deb.nodesource.com/setup_${NODE_VERSION}.x | bash - > /dev/null 2>&1
apt-get install -y -qq nodejs

# Instalar Yarn
npm install -g yarn@1.22.22 > /dev/null 2>&1

print_info "Node.js $(node --version) instalado"
print_info "Yarn $(yarn --version) instalado"

# ============================================================================
# 5. INSTALAR Y CONFIGURAR POSTGRESQL
# ============================================================================
print_message "Paso 5/10: Instalando y configurando PostgreSQL..."

# Instalar PostgreSQL
apt-get install -y -qq postgresql postgresql-contrib

# Iniciar servicio
systemctl start postgresql
systemctl enable postgresql

# Esperar a que PostgreSQL esté listo
sleep 3

# Crear usuario y base de datos
print_info "Creando base de datos y usuario..."
sudo -u postgres psql -c "DROP DATABASE IF EXISTS $DB_NAME;" 2>/dev/null || true
sudo -u postgres psql -c "DROP USER IF EXISTS $DB_USER;" 2>/dev/null || true
sudo -u postgres psql -c "CREATE USER $DB_USER WITH PASSWORD '$DB_PASSWORD';"
sudo -u postgres psql -c "ALTER USER $DB_USER CREATEDB;"
sudo -u postgres psql -c "CREATE DATABASE $DB_NAME OWNER $DB_USER;"
sudo -u postgres psql -c "GRANT ALL PRIVILEGES ON DATABASE $DB_NAME TO $DB_USER;"

print_info "PostgreSQL configurado exitosamente"

# ============================================================================
# 6. CONFIGURAR FIREWALL
# ============================================================================
print_message "Paso 6/10: Configurando firewall..."
ufw --force enable
ufw allow 22/tcp    # SSH
ufw allow 80/tcp    # HTTP
ufw allow 443/tcp   # HTTPS
ufw allow 3000/tcp  # Next.js dev
print_info "Firewall configurado"

# ============================================================================
# 7. COPIAR APLICACIÓN
# ============================================================================
print_message "Paso 7/10: Copiando aplicación al directorio del usuario..."

# Crear directorio si no existe
mkdir -p "$APP_DIR"

# Copiar archivos del proyecto
if [ -d "/home/ubuntu/escuela_futbol_lobezno/nextjs_space" ]; then
    cp -r /home/ubuntu/escuela_futbol_lobezno/nextjs_space/* "$APP_DIR/"
    print_info "Aplicación copiada exitosamente"
else
    print_error "No se encontró el directorio de la aplicación"
    exit 1
fi

# Cambiar permisos
chown -R $USERNAME:$USERNAME "$APP_DIR"

# ============================================================================
# 8. CONFIGURAR VARIABLES DE ENTORNO
# ============================================================================
print_message "Paso 8/10: Configurando variables de entorno..."

cat > "$APP_DIR/.env" << EOFENV
DATABASE_URL="postgresql://$DB_USER:$DB_PASSWORD@localhost:5432/$DB_NAME"
NEXTAUTH_URL="http://localhost:3000"
NEXTAUTH_SECRET="$(openssl rand -base64 32)"
NODE_ENV="production"
EOFENV

chown $USERNAME:$USERNAME "$APP_DIR/.env"
chmod 600 "$APP_DIR/.env"

print_info "Variables de entorno configuradas"

# ============================================================================
# 9. INSTALAR DEPENDENCIAS Y CONFIGURAR BASE DE DATOS
# ============================================================================
print_message "Paso 9/10: Instalando dependencias de Node.js..."
cd "$APP_DIR"
sudo -u $USERNAME bash << EOFUSER
export HOME=/home/$USERNAME
cd "$APP_DIR"
yarn install --frozen-lockfile
yarn prisma generate
yarn prisma db push --accept-data-loss
yarn prisma db seed
EOFUSER

print_info "Dependencias instaladas y base de datos configurada"

# ============================================================================
# 10. CREAR SERVICIO SYSTEMD
# ============================================================================
print_message "Paso 10/10: Creando servicio systemd..."

cat > /etc/systemd/system/lobezno.service << EOFSERVICE
[Unit]
Description=Escuela de Fútbol Lobezno - Sistema de Gestión
After=network.target postgresql.service
Requires=postgresql.service

[Service]
Type=simple
User=$USERNAME
WorkingDirectory=$APP_DIR
Environment="NODE_ENV=production"
Environment="PORT=3000"
ExecStart=/usr/bin/yarn start
Restart=always
RestartSec=10
StandardOutput=journal
StandardError=journal
SyslogIdentifier=lobezno

[Install]
WantedBy=multi-user.target
EOFSERVICE

# Recargar systemd
systemctl daemon-reload

# Habilitar e iniciar servicio
systemctl enable lobezno.service

print_info "Servicio systemd creado"

# ============================================================================
# CONSTRUIR APLICACIÓN
# ============================================================================
print_message "Construyendo aplicación de producción..."
cd "$APP_DIR"
sudo -u $USERNAME bash << EOFBUILD
export HOME=/home/$USERNAME
cd "$APP_DIR"
yarn build
EOFBUILD

print_info "Aplicación construida exitosamente"

# ============================================================================
# INICIAR SERVICIO
# ============================================================================
print_message "Iniciando servicio..."
systemctl start lobezno.service

# Esperar un poco para que el servicio inicie
sleep 5

# Verificar estado
if systemctl is-active --quiet lobezno.service; then
    print_message "✓ Servicio iniciado correctamente"
else
    print_warning "El servicio no se inició correctamente. Verifica los logs con: sudo journalctl -u lobezno -f"
fi

# ============================================================================
# INFORMACIÓN FINAL
# ============================================================================
echo ""
print_message "==================================================================="
print_message "  INSTALACIÓN COMPLETADA EXITOSAMENTE"
print_message "==================================================================="
echo ""
print_info "Información del sistema:"
echo "  • Usuario: $USERNAME"
echo "  • Password: $USER_PASSWORD"
echo "  • Directorio: $APP_DIR"
echo "  • Base de datos: $DB_NAME"
echo "  • URL de la aplicación: http://localhost:3000"
echo ""
print_info "Credenciales de acceso predeterminadas:"
echo ""
echo "  COORDINADOR:"
echo "    RUT: 12345678-9"
echo "    Clave: lobezno2024"
echo ""
echo "  PROFESOR:"
echo "    RUT: 98765432-1"
echo "    Clave: profesor123"
echo ""
echo "  ALUMNO:"
echo "    RUT: 11223344-5"
echo "    Clave: alumno123"
echo ""
print_info "Comandos útiles:"
echo "  • Ver estado del servicio: sudo systemctl status lobezno"
echo "  • Ver logs: sudo journalctl -u lobezno -f"
echo "  • Reiniciar servicio: sudo systemctl restart lobezno"
echo "  • Detener servicio: sudo systemctl stop lobezno"
echo "  • Acceder como usuario: su - $USERNAME"
echo ""
print_message "¡El sistema está listo para usar!"
print_message "Accede desde tu navegador a: http://localhost:3000"
echo ""
