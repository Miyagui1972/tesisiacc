# 📖 MANUAL DE INSTALACIÓN Y USO
## Escuela de Fútbol Lobezno - Sistema de Gestión Integral

---

## 📋 TABLA DE CONTENIDOS

1. [Requisitos del Sistema](#requisitos-del-sistema)
2. [Instalación Rápida](#instalación-rápida)
3. [Instalación Manual](#instalación-manual)
4. [Configuración Post-Instalación](#configuración-post-instalación)
5. [Operaciones CRUD Disponibles](#operaciones-crud-disponibles)
6. [Guía de Uso](#guía-de-uso)
7. [Mantenimiento](#mantenimiento)
8. [Resolución de Problemas](#resolución-de-problemas)

---

## 🖥️ REQUISITOS DEL SISTEMA

### Hardware Mínimo
- **CPU:** 2 cores
- **RAM:** 4 GB
- **Disco:** 20 GB libres
- **Red:** Conexión a internet (para instalación)

### Software
- **Sistema Operativo:** Ubuntu 20.04/22.04/24.04 LTS
- **Usuario:** jvv (se crea automáticamente)
- **Password:** Cumple1971?*

---

## ⚡ INSTALACIÓN RÁPIDA (Recomendada)

### Opción 1: Script Automatizado

```bash
# 1. Ejecutar como root
sudo bash /home/ubuntu/INSTALACION_ESCUELA_LOBEZNO_UBUNTU.sh
```

El script instalará automáticamente:
- ✅ Node.js 20.x y Yarn
- ✅ PostgreSQL 14+
- ✅ Todas las dependencias
- ✅ Base de datos configurada
- ✅ Servicio systemd
- ✅ Firewall configurado
- ✅ Usuario jvv creado

### Tiempo estimado: 10-15 minutos

Cuando finalice, accede a: **http://localhost:3000**

---

## 🔧 INSTALACIÓN MANUAL

Si prefieres instalar paso a paso:

### 1. Preparar el Sistema

```bash
# Actualizar sistema
sudo apt update && sudo apt upgrade -y

# Instalar dependencias básicas
sudo apt install -y curl git build-essential
```

### 2. Instalar Node.js y Yarn

```bash
# Instalar Node.js 20.x
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo bash -
sudo apt install -y nodejs

# Instalar Yarn
sudo npm install -g yarn@1.22.22

# Verificar instalación
node --version  # debe mostrar v20.x.x
yarn --version  # debe mostrar 1.22.22
```

### 3. Instalar PostgreSQL

```bash
# Instalar PostgreSQL
sudo apt install -y postgresql postgresql-contrib

# Iniciar servicio
sudo systemctl start postgresql
sudo systemctl enable postgresql

# Crear usuario y base de datos
sudo -u postgres psql << EOF
CREATE USER lobezno_user WITH PASSWORD 'lobezno2024';
ALTER USER lobezno_user CREATEDB;
CREATE DATABASE escuela_futbol_lobezno OWNER lobezno_user;
GRANT ALL PRIVILEGES ON DATABASE escuela_futbol_lobezno TO lobezno_user;
EOF
```

### 4. Crear Usuario del Sistema

```bash
# Crear usuario jvv
sudo useradd -m -s /bin/bash jvv
echo "jvv:Cumple1971?*" | sudo chpasswd
sudo usermod -aG sudo jvv
```

### 5. Configurar la Aplicación

```bash
# Cambiar al usuario jvv
su - jvv

# Copiar aplicación
mkdir -p /home/jvv/escuela_futbol_lobezno
cp -r /home/ubuntu/escuela_futbol_lobezno/nextjs_space/* /home/jvv/escuela_futbol_lobezno/

# Ir al directorio
cd /home/jvv/escuela_futbol_lobezno

# Crear archivo .env
cat > .env << EOF
DATABASE_URL="postgresql://lobezno_user:lobezno2024@localhost:5432/escuela_futbol_lobezno"
NEXTAUTH_URL="http://localhost:3000"
NEXTAUTH_SECRET="$(openssl rand -base64 32)"
NODE_ENV="production"
EOF

# Instalar dependencias
yarn install

# Generar Prisma Client
yarn prisma generate

# Aplicar schema a la base de datos
yarn prisma db push

# Cargar datos iniciales
yarn prisma db seed

# Construir aplicación
yarn build
```

### 6. Crear Servicio Systemd

```bash
# Volver a root
exit

# Crear archivo de servicio
sudo bash -c 'cat > /etc/systemd/system/lobezno.service << EOF
[Unit]
Description=Escuela de Fútbol Lobezno - Sistema de Gestión
After=network.target postgresql.service
Requires=postgresql.service

[Service]
Type=simple
User=jvv
WorkingDirectory=/home/jvv/escuela_futbol_lobezno
Environment="NODE_ENV=production"
Environment="PORT=3000"
ExecStart=/usr/bin/yarn start
Restart=always
RestartSec=10

[Install]
WantedBy=multi-user.target
EOF'

# Recargar systemd
sudo systemctl daemon-reload

# Habilitar e iniciar servicio
sudo systemctl enable lobezno.service
sudo systemctl start lobezno.service

# Verificar estado
sudo systemctl status lobezno.service
```

---

## ⚙️ CONFIGURACIÓN POST-INSTALACIÓN

### Firewall

```bash
sudo ufw enable
sudo ufw allow 22/tcp   # SSH
sudo ufw allow 80/tcp   # HTTP
sudo ufw allow 443/tcp  # HTTPS
sudo ufw allow 3000/tcp # Next.js
```

### Configurar Dominio (Opcional)

Si tienes un dominio, actualiza el archivo `.env`:

```bash
sudo nano /home/jvv/escuela_futbol_lobezno/.env
```

Cambia:
```
NEXTAUTH_URL="http://tu-dominio.com"
```

Reinicia el servicio:
```bash
sudo systemctl restart lobezno.service
```

---

## 📊 OPERACIONES CRUD DISPONIBLES

El sistema incluye APIs RESTful completas para todas las entidades:

### 1. ALUMNOS

#### Listar todos los alumnos
```http
GET /api/alumnos
Query params: ?escuelaId=xxx&categoria=2010
```

#### Obtener un alumno
```http
GET /api/alumnos/[id]
```

#### Crear alumno
```http
POST /api/alumnos
Body: {
  "usuario": { ... },
  "alumno": { ... },
  "apoderado": { ... }
}
```

#### Actualizar alumno
```http
PUT /api/alumnos/[id]
Body: {
  "usuario": { ... },
  "alumno": { ... }
}
```

#### Eliminar alumno (soft delete)
```http
DELETE /api/alumnos/[id]
```

### 2. PROFESORES

```http
GET    /api/profesores           # Listar
POST   /api/profesores           # Crear
GET    /api/profesores/[id]      # Obtener uno
PUT    /api/profesores/[id]      # Actualizar
DELETE /api/profesores/[id]      # Eliminar
```

### 3. EVENTOS

```http
GET    /api/eventos              # Listar
POST   /api/eventos              # Crear
GET    /api/eventos/[id]         # Obtener uno
PUT    /api/eventos/[id]         # Actualizar
DELETE /api/eventos/[id]         # Eliminar
```

### 4. ASISTENCIAS

```http
GET    /api/asistencias          # Listar
POST   /api/asistencias          # Crear
Query params: ?eventoId=xxx&usuarioId=xxx
```

### 5. EVALUACIONES

#### Evaluaciones Físicas
```http
GET    /api/evaluaciones/fisicas       # Listar
POST   /api/evaluaciones/fisicas       # Crear
Query params: ?alumnoId=xxx
```

#### Evaluaciones Deportivas
```http
GET    /api/evaluaciones/deportivas    # Listar
POST   /api/evaluaciones/deportivas    # Crear
Query params: ?alumnoId=xxx
```

### Autenticación

Todas las rutas requieren autenticación mediante NextAuth.js.
El token de sesión se envía automáticamente vía cookies.

---

## 📱 GUÍA DE USO

### Acceso al Sistema

1. Abrir navegador en: **http://localhost:3000**
2. Hacer clic en "Iniciar Sesión"

### Credenciales Predeterminadas

#### Coordinador (Acceso completo)
- **RUT:** 12345678-9
- **Clave:** lobezno2024

#### Profesor
- **RUT:** 98765432-1
- **Clave:** profesor123

#### Alumno
- **RUT:** 11223344-5
- **Clave:** alumno123

### Roles y Permisos

| Operación | Coordinador | Profesor | Alumno |
|-----------|-------------|----------|--------|
| Ver alumnos | ✅ | ✅ | ❌ |
| Crear alumnos | ✅ | ❌ | ❌ |
| Editar alumnos | ✅ | ✅ | ❌ |
| Eliminar alumnos | ✅ | ❌ | ❌ |
| Crear eventos | ✅ | ✅ | ❌ |
| Registrar asistencias | ✅ | ✅ | ❌ |
| Realizar evaluaciones | ✅ | ✅ | ❌ |
| Ver estadísticas | ✅ | ✅ | ✅ |

---

## 🔧 MANTENIMIENTO

### Comandos Útiles

```bash
# Ver estado del servicio
sudo systemctl status lobezno

# Iniciar servicio
sudo systemctl start lobezno

# Detener servicio
sudo systemctl stop lobezno

# Reiniciar servicio
sudo systemctl restart lobezno

# Ver logs en tiempo real
sudo journalctl -u lobezno -f

# Ver últimos 100 logs
sudo journalctl -u lobezno -n 100

# Verificar uso de recursos
htop  # instalar con: sudo apt install htop
```

### Respaldo de Base de Datos

```bash
# Crear respaldo
sudo -u postgres pg_dump escuela_futbol_lobezno > backup_$(date +%Y%m%d).sql

# Restaurar respaldo
sudo -u postgres psql escuela_futbol_lobezno < backup_20240101.sql
```

### Actualizar Aplicación

```bash
# Como usuario jvv
su - jvv
cd /home/jvv/escuela_futbol_lobezno

# Hacer backup de .env
cp .env .env.backup

# Actualizar código
# (copiar nuevos archivos aquí)

# Reinstalar dependencias
yarn install

# Regenerar Prisma Client
yarn prisma generate

# Aplicar cambios de schema (si hay)
yarn prisma db push

# Reconstruir
yarn build

# Volver a root y reiniciar
exit
sudo systemctl restart lobezno
```

---

## 🔍 RESOLUCIÓN DE PROBLEMAS

### Problema: Servicio no inicia

```bash
# Ver logs detallados
sudo journalctl -u lobezno -n 50 --no-pager

# Verificar puerto 3000
sudo netstat -tulpn | grep 3000

# Verificar permisos
ls -la /home/jvv/escuela_futbol_lobezno
```

### Problema: Error de base de datos

```bash
# Verificar que PostgreSQL está corriendo
sudo systemctl status postgresql

# Probar conexión
sudo -u postgres psql -c "SELECT version();"

# Verificar usuario y base de datos
sudo -u postgres psql -c "\du"
sudo -u postgres psql -c "\l"

# Regenerar schema
cd /home/jvv/escuela_futbol_lobezno
sudo -u jvv yarn prisma db push --accept-data-loss
```

### Problema: Página no carga

```bash
# Verificar que el servicio está activo
sudo systemctl is-active lobezno

# Verificar firewall
sudo ufw status

# Probar con curl
curl http://localhost:3000
```

### Problema: Error de permisos

```bash
# Arreglar permisos del directorio
sudo chown -R jvv:jvv /home/jvv/escuela_futbol_lobezno
sudo chmod -R 755 /home/jvv/escuela_futbol_lobezno

# Arreglar permisos del .env
sudo chmod 600 /home/jvv/escuela_futbol_lobezno/.env
```

---

## 📞 SOPORTE

### Verificar Instalación

```bash
# Ejecutar script de diagnóstico
sudo bash /home/ubuntu/DIAGNOSTICO_SISTEMA.sh
```

### Información del Sistema

```bash
# Versiones instaladas
node --version
yarn --version
psql --version

# Estado de servicios
sudo systemctl status postgresql
sudo systemctl status lobezno

# Conexión a base de datos
sudo -u jvv bash -c "cd /home/jvv/escuela_futbol_lobezno && yarn prisma db pull"
```

---

## 📝 NOTAS FINALES

- **Seguridad:** Cambia las credenciales predeterminadas después de la primera instalación
- **Respaldos:** Configura respaldos automáticos de la base de datos
- **Actualizaciones:** Mantén el sistema Ubuntu actualizado: `sudo apt update && sudo apt upgrade`
- **Monitoreo:** Revisa los logs periódicamente para detectar errores

---

**Versión del Manual:** 1.0  
**Última actualización:** Diciembre 2024  
**Sistema:** Escuela de Fútbol Lobezno v1.0
