# Solución: Instalar PostgreSQL Local en Ubuntu

## 1. Instalar PostgreSQL
```bash
sudo apt update
sudo apt install -y postgresql postgresql-contrib
```

## 2. Iniciar el servicio PostgreSQL
```bash
sudo service postgresql start
```

## 3. Verificar que está corriendo
```bash
sudo service postgresql status
```

## 4. Crear usuario y base de datos
```bash
# Acceder como usuario postgres
sudo -u postgres psql

# Dentro de psql, ejecutar:
CREATE USER lobezno_user WITH PASSWORD 'lobezno2024';
CREATE DATABASE escuela_futbol_lobezno OWNER lobezno_user;
GRANT ALL PRIVILEGES ON DATABASE escuela_futbol_lobezno TO lobezno_user;
\q
```

## 5. Aplicar el schema de Prisma
```bash
cd /home/ubuntu/escuela_futbol_lobezno/nextjs_space
yarn prisma db push
```

## 6. Hacer seed de datos iniciales
```bash
yarn prisma db seed
```

## 7. Ejecutar la aplicación
```bash
yarn dev
```

La aplicación estará disponible en: http://localhost:3000
