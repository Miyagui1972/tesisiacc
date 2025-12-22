
#!/bin/bash

# Script para instalar y configurar PostgreSQL local en Ubuntu

echo "🔧 Instalando PostgreSQL local..."
echo ""

# Actualizar repositorios
echo "📦 Actualizando repositorios..."
sudo apt update

# Instalar PostgreSQL
echo "📦 Instalando PostgreSQL..."
sudo apt install -y postgresql postgresql-contrib

# Iniciar servicio
echo "🚀 Iniciando servicio PostgreSQL..."
sudo service postgresql start

# Verificar estado
echo "📊 Verificando estado..."
sudo service postgresql status

echo ""
echo "✅ PostgreSQL instalado y corriendo"
echo ""
echo "Ahora necesitas crear el usuario y la base de datos:"
echo ""
echo "1. Ejecuta: sudo -u postgres psql"
echo ""
echo "2. Dentro de psql, copia y pega estos comandos:"
echo ""
echo "   CREATE USER lobezno_user WITH PASSWORD 'lobezno2024';"
echo "   CREATE DATABASE escuela_futbol_lobezno OWNER lobezno_user;"
echo "   GRANT ALL PRIVILEGES ON DATABASE escuela_futbol_lobezno TO lobezno_user;"
echo "   \q"
echo ""
echo "3. Luego ejecuta:"
echo ""
echo "   cd /home/ubuntu/escuela_futbol_lobezno/nextjs_space"
echo "   yarn prisma generate"
echo "   yarn prisma db push"
echo "   yarn prisma db seed"
echo "   yarn dev"
echo ""
