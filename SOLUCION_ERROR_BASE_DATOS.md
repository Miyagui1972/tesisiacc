
# 🔧 SOLUCIÓN AL ERROR: "Can't reach database server at localhost:5432"

## 📋 DIAGNÓSTICO

El error ocurre porque **PostgreSQL no está instalado o no está corriendo** en tu máquina local.

Tienes tu `.env` configurado para conectar a `localhost:5432`, pero no hay un servidor PostgreSQL corriendo allí.

---

## ✅ SOLUCIÓN RECOMENDADA: Usar la Base de Datos Remota que YA TIENES

La forma más rápida es usar la base de datos remota que ya estaba configurada en tu proyecto.

### Pasos a seguir:

1. **Restaurar la configuración de base de datos remota:**

```bash
cd /home/ubuntu/escuela_futbol_lobezno/nextjs_space

# Editar el archivo .env
nano .env
```

2. **Reemplazar el contenido con:**

```env
DATABASE_URL="postgresql://role_16ef207c66:NHWlK4ykRu0qU9RaiC8Ve5VdvJBtVhEd@db-16ef207c66.db002.hosteddb.reai.io:5432/16ef207c66?connect_timeout=15"
NEXTAUTH_URL="http://localhost:3000"
NEXTAUTH_SECRET="NrB97px9u3QUhS8ldnvkFgD4DNRgo5eX"
NODE_ENV="development"
```

3. **Regenerar Prisma Client:**

```bash
yarn prisma generate
```

4. **Ejecutar la aplicación:**

```bash
yarn dev
```

5. **Abrir en el navegador:**
```
http://localhost:3000
```

**✅ VENTAJAS:** Esta base de datos ya tiene todos los datos configurados y NO necesitas hacer seed.

---

## 🔄 ALTERNATIVA: Instalar PostgreSQL Local

Si prefieres trabajar con una base de datos local en Ubuntu:

### 1. Instalar PostgreSQL

```bash
sudo apt update
sudo apt install -y postgresql postgresql-contrib
```

### 2. Iniciar PostgreSQL

```bash
sudo service postgresql start
```

### 3. Verificar que está corriendo

```bash
sudo service postgresql status
```

### 4. Crear usuario y base de datos

```bash
# Acceder como usuario postgres
sudo -u postgres psql

# Dentro de psql, ejecutar estos comandos:
CREATE USER lobezno_user WITH PASSWORD 'lobezno2024';
CREATE DATABASE escuela_futbol_lobezno OWNER lobezno_user;
GRANT ALL PRIVILEGES ON DATABASE escuela_futbol_lobezno TO lobezno_user;
\q
```

### 5. Mantener el .env actual

Tu archivo `.env` debe tener:
```env
DATABASE_URL="postgresql://lobezno_user:lobezno2024@localhost:5432/escuela_futbol_lobezno"
NEXTAUTH_URL="http://localhost:3000"
NEXTAUTH_SECRET="NrB97px9u3QUhS8ldnvkFgD4DNRgo5eX"
NODE_ENV="development"
```

### 6. Aplicar el schema de Prisma

```bash
cd /home/ubuntu/escuela_futbol_lobezno/nextjs_space
yarn prisma generate
yarn prisma db push
```

### 7. Cargar datos iniciales

```bash
yarn prisma db seed
```

### 8. Ejecutar la aplicación

```bash
yarn dev
```

---

## 🌐 OTRA ALTERNATIVA: Usar Neon.tech (Base de Datos Gratuita en la Nube)

Si no quieres instalar PostgreSQL localmente:

### 1. Crear cuenta en Neon.tech
- Ir a: https://neon.tech
- Crear cuenta gratuita (no requiere tarjeta de crédito)
- Crear un nuevo proyecto llamado "escuela_futbol_lobezno"

### 2. Obtener la URL de conexión
Neon te dará una URL similar a:
```
postgresql://usuario:password@ep-xxxx.us-east-1.aws.neon.tech/neondb?sslmode=require
```

### 3. Actualizar el archivo .env

```bash
cd /home/ubuntu/escuela_futbol_lobezno/nextjs_space
nano .env
```

Reemplazar con tu URL de Neon:
```env
DATABASE_URL="postgresql://tu-usuario:tu-password@ep-xxxx.us-east-1.aws.neon.tech/neondb?sslmode=require"
NEXTAUTH_URL="http://localhost:3000"
NEXTAUTH_SECRET="NrB97px9u3QUhS8ldnvkFgD4DNRgo5eX"
NODE_ENV="development"
```

### 4. Aplicar schema y seed

```bash
yarn prisma generate
yarn prisma db push
yarn prisma db seed
```

### 5. Ejecutar la aplicación

```bash
yarn dev
```

---

## 📝 RESUMEN DE CONSIDERACIONES

### Para todos los casos corregidos anteriormente:

1. **Prisma Client siempre debe generarse** después de cambiar el DATABASE_URL:
   ```bash
   yarn prisma generate
   ```

2. **El orden correcto de comandos es:**
   ```bash
   yarn prisma generate     # Genera el cliente
   yarn prisma db push      # Aplica el schema
   yarn prisma db seed      # Carga datos iniciales (solo si es nueva BD)
   yarn dev                 # Ejecuta la aplicación
   ```

3. **Variables de entorno necesarias:**
   - `DATABASE_URL` → Conexión a PostgreSQL
   - `NEXTAUTH_URL` → URL de la aplicación (http://localhost:3000 en desarrollo)
   - `NEXTAUTH_SECRET` → Clave secreta para NextAuth
   - `NODE_ENV` → Ambiente (development/production)

4. **Si cambias entre bases de datos:**
   - SIEMPRE regenera Prisma Client con `yarn prisma generate`
   - Si es una base de datos nueva, aplica el schema con `yarn prisma db push`
   - Si es una base de datos nueva, carga datos con `yarn prisma db seed`

---

## 🎯 RECOMENDACIÓN FINAL

Para desarrollo local rápido: **Usa la base de datos remota que ya tienes configurada**

Para producción con tu hosting v2networks.cl: **Usa Neon.tech** (PostgreSQL gratuito en la nube)

---
