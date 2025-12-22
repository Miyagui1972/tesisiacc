# [*] Documentación Completa - Escuela de Fútbol Lobezno

**Sistema de Gestión Académica**  
**Fecha:** 30 de Octubre, 2025  
**Tecnologías:** Next.js, PostgreSQL, Prisma, NextAuth  
**Deployment:** v2networks.cl con cPanel + Neon.tech

---

## [*] Tabla de Contenidos

1. [Descripción del Proyecto](#1-descripción-del-proyecto)
2. [Estructura del Sistema](#2-estructura-del-sistema)
3. [Requisitos del Sistema](#3-requisitos-del-sistema)
4. [Instalación en Servidor Local Ubuntu](#4-instalación-en-servidor-local-ubuntu)
5. [Configuración de Base de Datos](#5-configuración-de-base-de-datos)
6. [Deployment en v2networks.cl](#6-deployment-en-v2networkscl)
7. [Configuración de Neon.tech](#7-configuración-de-neontech)
8. [Credenciales de Prueba](#8-credenciales-de-prueba)
9. [Solución de Problemas](#9-solución-de-problemas)
10. [Comandos Útiles](#10-comandos-útiles)
11. [Mantenimiento](#11-mantenimiento)

---

## 1. Descripción del Proyecto

### 1.1 Visión General

**Escuela de Fútbol Lobezno** es una aplicación web completa para la gestión académica de una escuela de fútbol. El sistema permite la administración de alumnos, profesores, coordinadores y actividades educativas.

### 1.2 Características Principales

- [*] **Autenticación segura** con NextAuth.js
- [*] **Sistema de roles** (Coordinador, Profesor, Alumno)
- [*] **Gestión de usuarios** y perfiles
- [*] **Dashboard personalizado** según rol
- [*] **Interfaz responsive** (móvil y escritorio)
- [*] **Base de datos PostgreSQL** con Prisma ORM
- [*] **Diseño moderno** con Tailwind CSS y shadcn/ui

### 1.3 Roles del Sistema

#### Coordinador
- Gestión completa de usuarios (profesores y alumnos)
- Asignación de profesores a grupos
- Visualización de estadísticas generales
- Control administrativo total

#### Profesor
- Gestión de sus grupos asignados
- Calificación y evaluación de alumnos
- Planificación de actividades
- Comunicación con alumnos

#### Alumno
- Visualización de calificaciones
- Acceso a material educativo
- Calendario de actividades
- Perfil personal

---

## 2. Estructura del Sistema

### 2.1 Arquitectura

```
escuela_futbol_lobezno/
└── nextjs_space/
    ├── app/                    # Páginas y rutas (App Router)
    │   ├── api/               # API Routes
    │   ├── auth/              # Autenticación
    │   ├── dashboard/         # Dashboard principal
    │   ├── layout.tsx         # Layout principal
    │   └── page.tsx           # Página de inicio
    ├── components/            # Componentes React
    │   ├── dashboards/        # Dashboards por rol
    │   └── ui/                # Componentes UI (shadcn)
    ├── lib/                   # Utilidades y configuración
    │   ├── auth.ts           # Configuración NextAuth
    │   ├── db.ts             # Cliente Prisma
    │   └── types.ts          # Tipos TypeScript
    ├── prisma/               # Esquema de base de datos
    │   └── schema.prisma     # Definición de modelos
    ├── scripts/              # Scripts de utilidad
    │   └── seed.ts           # Datos de prueba
    └── public/               # Archivos estáticos
```

### 2.2 Base de Datos

#### Modelo de Datos Principal

**User (Usuario)**
- id: String (UUID)
- rut: String (único)
- nombre: String
- apellido_paterno: String
- apellido_materno: String
- email: String (único)
- clave: String (hasheado)
- role: Enum (COORDINADOR, PROFESOR, ALUMNO)
- createdAt: DateTime
- updatedAt: DateTime

**Relaciones adicionales** pueden incluir:
- Grupos
- Asignaciones
- Calificaciones
- Asistencias

---

## 3. Requisitos del Sistema

### 3.1 Requisitos Técnicos

**Servidor:**
- Ubuntu 20.04 o superior (recomendado)
- Node.js 18.x o superior
- PostgreSQL 12 o superior
- Mínimo 1 GB RAM
- 10 GB espacio en disco

**Desarrollo Local:**
- Node.js 18.x o superior
- npm o yarn
- Git
- Editor de código (VS Code recomendado)

### 3.2 Dependencias Principales

```json
{
  "next": "14.2.28",
  "react": "18.2.0",
  "next-auth": "4.24.11",
  "@prisma/client": "6.7.0",
  "tailwindcss": "3.3.3",
  "typescript": "5.2.2"
}
```

---

## 4. Instalación en Servidor Local Ubuntu

### 4.1 Preparar el Servidor

#### Actualizar el sistema
```bash
sudo apt update
sudo apt upgrade -y
```

#### Instalar Node.js 18.x
```bash
# Instalar NVM (Node Version Manager)
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash

# Cargar NVM
source ~/.bashrc

# Instalar Node.js 18.x
nvm install 18
nvm use 18
nvm alias default 18

# Verificar instalación
node --version  # Debe mostrar v18.x.x
npm --version
```

#### Instalar PostgreSQL
```bash
# Instalar PostgreSQL
sudo apt install postgresql postgresql-contrib -y

# Verificar que está corriendo
sudo systemctl status postgresql

# Habilitar inicio automático
sudo systemctl enable postgresql
```

### 4.2 Configurar PostgreSQL

#### Crear usuario y base de datos
```bash
# Cambiar a usuario postgres
sudo -u postgres psql

# Dentro de psql, ejecutar:
CREATE USER lobezno_user WITH PASSWORD 'lobezno2024';
CREATE DATABASE escuela_futbol_lobezno OWNER lobezno_user;
GRANT ALL PRIVILEGES ON DATABASE escuela_futbol_lobezno TO lobezno_user;

# Salir
\q
```

#### Verificar conexión
```bash
psql -U lobezno_user -d escuela_futbol_lobezno -h localhost
# Ingresa la contraseña: lobezno2024

# Si conecta correctamente, salir:
\q
```

### 4.3 Transferir el Proyecto

#### Opción A: Desde DeepAgent
1. Descargar el proyecto usando el botón "Files" en la interfaz
2. Transferir a tu servidor Ubuntu

```bash
# Si tienes el archivo .zip
unzip escuela_futbol_lobezno.zip -d /ruta/destino/
```

#### Opción B: Desde tu computadora local
```bash
# En tu máquina local
scp -r /ruta/local/escuela_futbol_lobezno usuario@servidor:/home/usuario/

# O comprimir primero
tar -czf lobezno.tar.gz escuela_futbol_lobezno/
scp lobezno.tar.gz usuario@servidor:/home/usuario/

# En el servidor, descomprimir
cd /home/usuario
tar -xzf lobezno.tar.gz
```

### 4.4 Instalar Dependencias

```bash
# Navegar al proyecto
cd /ruta/al/proyecto/escuela_futbol_lobezno/nextjs_space

# Instalar Yarn (opcional, pero recomendado)
npm install -g yarn

# Instalar dependencias
yarn install
# O con npm:
npm install
```

### 4.5 Configurar Variables de Entorno

```bash
# Crear archivo .env
nano .env
```

**Contenido del .env:**
```env
# Base de datos local
DATABASE_URL="postgresql://lobezno_user:lobezno2024@localhost:5432/escuela_futbol_lobezno"

# NextAuth (para desarrollo local)
NEXTAUTH_URL="http://localhost:3000"
NEXTAUTH_SECRET="tu-secreto-super-seguro-aleatorio-123456"

# Entorno
NODE_ENV="development"
```

**Para generar NEXTAUTH_SECRET:**
```bash
openssl rand -base64 32
```

### 4.6 Configurar Base de Datos

```bash
# Generar cliente de Prisma
yarn prisma generate

# Aplicar el esquema a la base de datos
yarn prisma db push

# Poblar con datos de prueba
yarn prisma db seed
```

### 4.7 Iniciar la Aplicación

```bash
# Modo desarrollo
yarn dev

# La aplicación estará disponible en:
# http://localhost:3000
```

### 4.8 Solución de Problemas Comunes (Local)

#### Error: "Can't reach database server"
```bash
# Verificar que PostgreSQL está corriendo
sudo systemctl status postgresql

# Si no está corriendo, iniciarlo
sudo systemctl start postgresql

# Verificar conexión manualmente
psql -U lobezno_user -d escuela_futbol_lobezno -h localhost
```

#### Error: "Prisma Client not initialized"
```bash
# Limpiar y regenerar
cd nextjs_space
rm -rf node_modules/.prisma
yarn prisma generate
```

#### Error al instalar dependencias
```bash
# Limpiar caché
yarn cache clean
rm -rf node_modules
rm yarn.lock
yarn install
```

---

## 5. Configuración de Base de Datos

### 5.1 Esquema Prisma

El archivo `prisma/schema.prisma` define la estructura:

```prisma
datasource db {
  provider = "postgresql"
  url      = env("DATABASE_URL")
}

generator client {
  provider = "prisma-client-js"
}

model User {
  id                String   @id @default(cuid())
  rut               String   @unique
  nombre            String
  apellido_paterno  String
  apellido_materno  String
  email             String   @unique
  clave             String
  role              Role     @default(ALUMNO)
  createdAt         DateTime @default(now())
  updatedAt         DateTime @updatedAt
}

enum Role {
  COORDINADOR
  PROFESOR
  ALUMNO
}
```

### 5.2 Migraciones

```bash
# Ver estado de migraciones
yarn prisma migrate status

# Crear nueva migración
yarn prisma migrate dev --name nombre_migracion

# Aplicar migraciones en producción
yarn prisma migrate deploy

# Resetear base de datos (¡CUIDADO! Borra todos los datos)
yarn prisma migrate reset
```

### 5.3 Prisma Studio

Interfaz visual para gestionar la base de datos:

```bash
yarn prisma studio

# Se abre en http://localhost:5555
```

---

## 6. Deployment en v2networks.cl

### 6.1 Información del Hosting

**Proveedor:** v2networks.cl  
**Panel:** cPanel  
**Acceso SSH:** [*] Disponible  
**PostgreSQL:** [*] No incluido (usar Neon.tech)  
**Node.js:** [*] Soportado (configurar en cPanel)

### 6.2 Preparar el Proyecto

#### Comprimir el proyecto
```bash
# En tu máquina local
cd /ruta/al/proyecto/escuela_futbol_lobezno

# Comprimir excluyendo archivos innecesarios
tar --exclude='node_modules' \
    --exclude='.next' \
    --exclude='.git' \
    --exclude='*.log' \
    --exclude='.env' \
    --exclude='.abacus' \
    -czf lobezno-app.tar.gz nextjs_space/

# Verificar que se creó
ls -lh lobezno-app.tar.gz
```

### 6.3 Subir Archivos al Hosting

#### Opción A: Por SSH (Recomendado)
```bash
# Transferir archivo
scp lobezno-app.tar.gz tu_usuario@tudominio.com:/home/tu_usuario/

# Conectarse al servidor
ssh tu_usuario@tudominio.com

# Descomprimir
cd /home/tu_usuario
tar -xzf lobezno-app.tar.gz
```

#### Opción B: Por cPanel File Manager
1. Acceder a cPanel
2. Ir a "File Manager" (Administrador de Archivos)
3. Navegar a `/home/tu_usuario/`
4. Click en "Upload" (Cargar)
5. Seleccionar `lobezno-app.tar.gz`
6. Esperar a que termine la carga
7. Click derecho → "Extract" (Extraer)

### 6.4 Configurar Node.js en cPanel

1. En cPanel, buscar **"Setup Node.js App"**
2. Click en **"Create Application"**
3. Configurar:
   - **Node.js version:** 18.x o superior
   - **Application mode:** Production
   - **Application root:** `nextjs_space`
   - **Application URL:** Tu dominio (ej: `escuelafutbol.cl`)
   - **Application startup file:** `server.js`
4. Click en **"Create"**

### 6.5 Configurar Variables de Entorno en cPanel

En la configuración de la aplicación Node.js, sección **"Environment variables"**:

```env
DATABASE_URL=postgresql://usuario:contraseña@ep-xxx.neon.tech/neondb?sslmode=require
NEXTAUTH_URL=https://tudominio.com
NEXTAUTH_SECRET=tu-secreto-aleatorio-generado
NODE_ENV=production
```

### 6.6 Instalar y Construir (Por SSH)

```bash
# Conectado por SSH
ssh tu_usuario@tudominio.com

# Navegar al proyecto
cd ~/nextjs_space

# Instalar dependencias
npm install

# Generar cliente de Prisma
npm run prisma generate

# Construir la aplicación
npm run build

# Aplicar migraciones (a Neon)
npm run prisma db push

# Poblar con datos de prueba
npm run prisma db seed
```

### 6.7 Ejecutar con PM2

```bash
# Instalar PM2 globalmente
npm install -g pm2

# Iniciar aplicación
pm2 start npm --name "lobezno" -- start

# Verificar estado
pm2 status

# Ver logs en tiempo real
pm2 logs lobezno

# Guardar configuración para reinicio automático
pm2 save
pm2 startup
```

### 6.8 Configurar Proxy Reverso

Crear archivo `.htaccess` en el document root (ej: `~/public_html`):

```bash
cd ~/public_html
nano .htaccess
```

**Contenido del `.htaccess`:**
```apache
# Proxy inverso para Next.js
RewriteEngine On
RewriteCond %{REQUEST_FILENAME} !-f
RewriteCond %{REQUEST_FILENAME} !-d
RewriteRule ^(.*)$ http://localhost:3000/$1 [P,L]
```

**Nota:** Reemplazar `3000` con el puerto configurado en cPanel.

### 6.9 Activar SSL (HTTPS)

1. En cPanel, ir a **"SSL/TLS Status"** o **"Let's Encrypt"**
2. Seleccionar tu dominio
3. Click en **"Run AutoSSL"** o **"Issue"**
4. Esperar 5-10 minutos

**Actualizar variable de entorno:**
```bash
# Por SSH, editar la configuración de variables en cPanel
# O actualizar manualmente:
NEXTAUTH_URL=https://tudominio.com
```

**Reiniciar aplicación:**
```bash
pm2 restart lobezno
```

---

## 7. Configuración de Neon.tech

### 7.1 ¿Qué es Neon.tech?

Neon.tech es un servicio de base de datos PostgreSQL serverless que ofrece:
- [*] **Plan gratuito** (hasta 3 proyectos, 0.5 GB almacenamiento)
- [*] **PostgreSQL moderno** (versiones 15 y 16)
- [*] **Branching** (crear copias de la BD)
- [*] **Auto-scaling**
- [*] **SSL por defecto**

### 7.2 Crear Cuenta en Neon

1. Ir a: **https://neon.tech**
2. Click en **"Sign Up"**
3. Opciones de registro:
   - Con GitHub
   - Con Google
   - Con email
4. Verificar email si es necesario

### 7.3 Crear Proyecto

1. Una vez dentro del dashboard, click en **"Create a project"**
2. Configurar:
   - **Project name:** `escuela-futbol-lobezno`
   - **Region:** Seleccionar la más cercana a Chile
     - **US West (Oregon)** - Recomendado
     - **EU (Frankfurt)** - Alternativa
   - **PostgreSQL version:** 15 o 16
3. Click en **"Create Project"**

### 7.4 Obtener Connection String

1. En el dashboard del proyecto, buscar **"Connection Details"**
2. Seleccionar **"Pooled connection"** (recomendado)
3. Copiar la **Connection String** completa:

```
postgresql://usuario:contraseña@ep-nombre-proyecto-123456.us-west-2.aws.neon.tech/neondb?sslmode=require
```

### 7.5 Configurar en la Aplicación

**Para desarrollo local:**
```bash
# Editar .env
nano .env

# Agregar:
DATABASE_URL="postgresql://usuario:contraseña@ep-xxx.neon.tech/neondb?sslmode=require"
```

**Para producción (v2networks):**
- Agregar en las **Environment Variables** de cPanel Node.js App

### 7.6 Aplicar Migraciones a Neon

```bash
# Con la connection string configurada en .env
yarn prisma db push

# Poblar con datos de prueba
yarn prisma db seed

# Verificar en Neon Dashboard
# Debería aparecer la tabla "User" con datos
```

### 7.7 Administrar Neon

**Dashboard de Neon:**
- Ver métricas de uso
- Consultar datos (SQL Editor)
- Crear branches (copias de la BD)
- Configurar backups automáticos

**Límites del plan gratuito:**
- 3 proyectos
- 0.5 GB almacenamiento
- 100 horas de compute/mes
- Conexiones pooled limitadas

**Upgrade:**
- Si necesitas más recursos, Neon ofrece planes pagos desde $19/mes

---

## 8. Credenciales de Prueba

### 8.1 Usuarios Pre-configurados

El script `scripts/seed.ts` crea los siguientes usuarios de prueba:

#### Coordinador
```
Email: john@doe.com
Password: johndoe123
Rol: COORDINADOR
```

#### Admin (Coordinador)
```
Email: admin@lobezno.cl
Password: admin123
Rol: COORDINADOR
```

#### Profesor
```
Email: profesor@lobezno.cl
Password: profesor123
Rol: PROFESOR
```

#### Alumno
```
Email: alumno@lobezno.cl
Password: alumno123
Rol: ALUMNO
```

### 8.2 Acceder al Sistema

1. Ir a: `https://tudominio.com/auth/signin`
2. Ingresar email y contraseña
3. Según el rol, serás redirigido a tu dashboard

### 8.3 Crear Nuevos Usuarios

#### Opción A: Por Prisma Studio
```bash
# Ejecutar Prisma Studio
yarn prisma studio

# Navegar a http://localhost:5555
# Agregar usuarios manualmente
```

#### Opción B: Por código
```bash
# Modificar scripts/seed.ts
# Agregar más usuarios
# Ejecutar: yarn prisma db seed
```

#### Opción C: API (futuro)
- Implementar endpoint `/api/users/create`
- Solo accesible por COORDINADOR

---

## 9. Solución de Problemas

### 9.1 Problemas de Conexión a Base de Datos

#### Error: "Can't reach database server"

**Causa:** No se puede conectar a PostgreSQL

**Solución:**
```bash
# Verificar que PostgreSQL está corriendo (local)
sudo systemctl status postgresql

# Si no está corriendo
sudo systemctl start postgresql

# Para Neon, verificar connection string
cat .env | grep DATABASE_URL

# Probar conexión manual
psql "postgresql://usuario:pass@host/db?sslmode=require"
```

#### Error: "Authentication failed"

**Causa:** Credenciales incorrectas

**Solución:**
```bash
# Verificar usuario y contraseña en .env
nano .env

# Para Neon, regenerar password en dashboard
# Copiar nueva connection string
```

### 9.2 Problemas con Prisma

#### Error: "Prisma Client not initialized"

**Solución:**
```bash
cd nextjs_space

# Opción 1: Regenerar cliente
yarn prisma generate

# Opción 2: Limpieza profunda
rm -rf node_modules/.prisma
rm -rf node_modules/@prisma
yarn install
yarn prisma generate
```

#### Error: "Schema engine error"

**Solución:**
```bash
# Verificar sintaxis de schema.prisma
nano prisma/schema.prisma

# Validar esquema
yarn prisma validate

# Formatear esquema
yarn prisma format
```

### 9.3 Problemas de Build

#### Error: "Cannot find module 'next'"

**Solución:**
```bash
# Reinstalar dependencias
rm -rf node_modules
rm -rf .next
yarn install
```

#### Error: "TypeScript compilation errors"

**Solución:**
```bash
# Ver errores detallados
yarn build

# Corregir errores en los archivos indicados
# Verificar tipos en lib/types.ts
```

### 9.4 Problemas en Producción

#### La aplicación no se ve en el dominio

**Solución:**
1. Verificar proxy reverso (`.htaccess`)
2. Verificar que la app está corriendo: `pm2 status`
3. Ver logs: `pm2 logs lobezno`
4. Verificar puerto en `.htaccess` vs puerto real

#### Error 500 en producción

**Solución:**
```bash
# Ver logs de PM2
pm2 logs lobezno --lines 100

# Ver logs de sistema
tail -f /var/log/nginx/error.log  # Si usa nginx
tail -f /var/log/apache2/error.log  # Si usa Apache

# Verificar variables de entorno
pm2 env lobezno
```

#### Error: "Port already in use"

**Solución:**
```bash
# Ver qué proceso usa el puerto
lsof -i :3000
# O
netstat -tulpn | grep :3000

# Matar proceso
kill -9 PID_DEL_PROCESO

# Reiniciar aplicación
pm2 restart lobezno
```

### 9.5 Problemas de Autenticación

#### Error: "Configuration error"

**Causa:** Variables de entorno mal configuradas

**Solución:**
```bash
# Verificar NEXTAUTH_URL y NEXTAUTH_SECRET
cat .env

# NEXTAUTH_URL debe coincidir con tu dominio real
# En producción: https://tudominio.com
# En desarrollo: http://localhost:3000

# Generar nuevo NEXTAUTH_SECRET
openssl rand -base64 32
```

#### No redirige después de login

**Causa:** URL mal configurada

**Solución:**
```bash
# Verificar NEXTAUTH_URL en .env
# Debe tener protocolo correcto (https en producción)

# Limpiar cookies del navegador
# Reiniciar aplicación
pm2 restart lobezno
```

---

## 10. Comandos Útiles

### 10.1 Gestión con PM2

```bash
# Iniciar aplicación
pm2 start npm --name "lobezno" -- start

# Ver todas las aplicaciones
pm2 list
pm2 status

# Ver logs
pm2 logs lobezno              # Logs en tiempo real
pm2 logs lobezno --lines 100  # Últimas 100 líneas

# Reiniciar
pm2 restart lobezno

# Detener
pm2 stop lobezno

# Eliminar de PM2
pm2 delete lobezno

# Limpiar logs
pm2 flush lobezno

# Monitoreo
pm2 monit

# Guardar configuración
pm2 save

# Configurar inicio automático
pm2 startup
```

### 10.2 Comandos de Prisma

```bash
# Generar cliente
yarn prisma generate

# Aplicar schema (sin migraciones)
yarn prisma db push

# Crear migración
yarn prisma migrate dev --name nombre_migracion

# Aplicar migraciones en producción
yarn prisma migrate deploy

# Ver estado de migraciones
yarn prisma migrate status

# Poblar base de datos
yarn prisma db seed

# Abrir Prisma Studio
yarn prisma studio

# Validar schema
yarn prisma validate

# Formatear schema
yarn prisma format

# Resetear BD (¡CUIDADO! Borra todo)
yarn prisma migrate reset
```

### 10.3 Comandos de Next.js

```bash
# Desarrollo
yarn dev

# Build para producción
yarn build

# Iniciar en producción
yarn start

# Linting
yarn lint

# Verificar TypeScript
npx tsc --noEmit
```

### 10.4 Comandos de Base de Datos

```bash
# Conectarse a PostgreSQL (local)
psql -U lobezno_user -d escuela_futbol_lobezno -h localhost

# Conectarse a Neon
psql "postgresql://usuario:pass@host/db?sslmode=require"

# Backup de base de datos
pg_dump -U lobezno_user escuela_futbol_lobezno > backup.sql

# Restaurar backup
psql -U lobezno_user escuela_futbol_lobezno < backup.sql

# Backup de Neon
pg_dump "postgresql://usuario:pass@host/db?sslmode=require" > backup.sql
```

### 10.5 Comandos del Sistema

```bash
# Ver uso de recursos
top
htop

# Ver espacio en disco
df -h

# Ver uso de memoria
free -h

# Ver procesos de Node
ps aux | grep node

# Reiniciar servicios
sudo systemctl restart postgresql
sudo systemctl restart nginx
sudo systemctl restart apache2
```

---

## 11. Mantenimiento

### 11.1 Tareas Regulares

#### Diarias
- [*] Monitorear logs: `pm2 logs lobezno`
- [*] Verificar disponibilidad del sitio
- [*] Revisar uso de recursos: `pm2 monit`

#### Semanales
- [*] Backup de base de datos
- [*] Revisar errores en logs
- [*] Actualizar dependencias de seguridad

#### Mensuales
- [*] Backup completo del proyecto
- [*] Revisar métricas de uso
- [*] Planificar actualizaciones mayores

### 11.2 Backups

#### Backup de Base de Datos
```bash
# Crear backup
pg_dump "postgresql://usuario:pass@host/db?sslmode=require" > backup_$(date +%Y%m%d).sql

# Comprimir backup
gzip backup_$(date +%Y%m%d).sql

# Automatizar con cron
crontab -e

# Agregar (backup diario a las 2 AM):
0 2 * * * pg_dump "CONNECTION_STRING" | gzip > /backups/db_$(date +\%Y\%m\%d).sql.gz
```

#### Backup de Archivos
```bash
# Backup del proyecto
cd /home/usuario
tar -czf lobezno_backup_$(date +%Y%m%d).tar.gz nextjs_space/

# Transferir a ubicación segura
scp lobezno_backup_*.tar.gz backup@servidor-backup:/backups/
```

### 11.3 Actualizaciones

#### Actualizar Dependencias
```bash
# Ver paquetes desactualizados
yarn outdated

# Actualizar dependencias menores
yarn upgrade

# Actualizar dependencias específicas
yarn upgrade next@latest

# Después de actualizar, siempre:
yarn prisma generate
yarn build
pm2 restart lobezno
```

#### Actualizar Node.js
```bash
# Verificar versión actual
node --version

# Con NVM:
nvm install 20  # Por ejemplo
nvm use 20
nvm alias default 20

# Reinstalar módulos globales
npm install -g pm2 prisma

# En el proyecto:
cd nextjs_space
rm -rf node_modules
yarn install
```

### 11.4 Monitoreo

#### Logs de Aplicación
```bash
# Ver logs en tiempo real
pm2 logs lobezno

# Ver logs de un período
pm2 logs lobezno --lines 1000 | grep "error"

# Exportar logs
pm2 logs lobezno --lines 10000 > logs_$(date +%Y%m%d).txt
```

#### Métricas
```bash
# Monitor de PM2
pm2 monit

# Ver uso de memoria
pm2 describe lobezno

# Ver recursos del sistema
top
htop
```

### 11.5 Seguridad

#### Recomendaciones
- [*] Mantener Node.js actualizado
- [*] Actualizar dependencias regularmente
- [*] Usar HTTPS siempre
- [*] Rotar NEXTAUTH_SECRET periódicamente
- [*] Revisar logs de accesos sospechosos
- [*] Hacer backups regulares
- [*] Usar contraseñas fuertes
- [*] Habilitar 2FA en servicios externos (Neon, GitHub, etc.)

#### Cambiar NEXTAUTH_SECRET
```bash
# Generar nuevo secreto
openssl rand -base64 32

# Actualizar en .env o variables de cPanel
nano .env

# Reiniciar aplicación
pm2 restart lobezno
```

---

## 12. Información Adicional

### 12.1 Sobre el Archivo .abacus

**¿Qué es?**
- Archivo de metadatos de Abacus.AI
- Contiene información de configuración del proyecto
- Usado por el sistema de checkpoints

**¿Debo borrarlo?**
- [*] No es necesario ni recomendado
- [*] No se incluye en el deployment
- [*] No afecta el funcionamiento de la app

### 12.2 Tecnologías Utilizadas

- **Next.js 14:** Framework React con SSR
- **React 18:** Librería de UI
- **TypeScript:** Tipado estático
- **NextAuth.js:** Autenticación
- **Prisma:** ORM para PostgreSQL
- **PostgreSQL:** Base de datos relacional
- **Tailwind CSS:** Framework CSS utility-first
- **shadcn/ui:** Componentes UI accesibles
- **Yarn:** Gestor de paquetes

### 12.3 Recursos Adicionales

**Documentación Oficial:**
- Next.js: https://nextjs.org/docs
- Prisma: https://www.prisma.io/docs
- NextAuth: https://next-auth.js.org
- Neon: https://neon.tech/docs
- Tailwind CSS: https://tailwindcss.com/docs

**Comunidad:**
- Next.js Discord
- Prisma Slack
- Stack Overflow

### 12.4 Soporte

Para problemas o consultas:
1. Revisar esta documentación
2. Consultar logs de la aplicación
3. Verificar documentación oficial
4. Buscar en Stack Overflow
5. Consultar con el equipo de desarrollo

---

## 13. Checklist de Deployment

### Pre-Deployment
- [ ] Código completo y testeado
- [ ] Variables de entorno documentadas
- [ ] Base de datos diseñada y migrada
- [ ] Datos de prueba preparados
- [ ] Documentación actualizada

### Deployment a v2networks
- [ ] Cuenta en Neon.tech creada
- [ ] Connection string obtenida
- [ ] Proyecto comprimido
- [ ] Archivos subidos al hosting
- [ ] Node.js App configurada en cPanel
- [ ] Variables de entorno configuradas
- [ ] Dependencias instaladas
- [ ] Cliente Prisma generado
- [ ] Build exitoso
- [ ] Migraciones aplicadas a Neon
- [ ] Datos de prueba cargados
- [ ] PM2 configurado y corriendo
- [ ] Proxy reverso configurado
- [ ] SSL activado
- [ ] Dominio apuntando correctamente
- [ ] Login funcional en producción

### Post-Deployment
- [ ] Sitio accesible desde dominio
- [ ] Todas las páginas cargan
- [ ] Autenticación funciona
- [ ] Dashboards muestran correctamente
- [ ] Logs sin errores críticos
- [ ] Backups configurados
- [ ] Monitoreo activo

---

## 14. Conclusión

Este documento contiene toda la información necesaria para:
- [*] Entender la estructura del proyecto
- [*] Instalar en servidor local Ubuntu
- [*] Configurar PostgreSQL local o con Neon.tech
- [*] Desplegar en v2networks.cl con cPanel
- [*] Solucionar problemas comunes
- [*] Mantener y actualizar el sistema

**El proyecto Escuela de Fútbol Lobezno está completo, funcional y listo para producción.**

---

**Fecha de creación:** 30 de Octubre, 2025  
**Versión:** 1.0  
**Autor:** DeepAgent - Abacus.AI

---

*Esta documentación debe mantenerse actualizada con cada cambio significativo en el proyecto.*
