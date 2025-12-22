
#!/bin/bash

# Script para aplicar la solución rápida - Usar Base de Datos Remota
# Este script restaura la configuración de la base de datos remota que ya tenías

echo "🔧 Aplicando solución rápida..."
echo ""

# Navegar al directorio del proyecto
cd /home/ubuntu/escuela_futbol_lobezno/nextjs_space

# Crear archivo .env con base de datos remota
echo "📝 Configurando variables de entorno..."
cat > .env << 'ENVEOF'
DATABASE_URL="postgresql://role_16ef207c66:NHWlK4ykRu0qU9RaiC8Ve5VdvJBtVhEd@db-16ef207c66.db002.hosteddb.reai.io:5432/16ef207c66?connect_timeout=15"
NEXTAUTH_URL="http://localhost:3000"
NEXTAUTH_SECRET="NrB97px9u3QUhS8ldnvkFgD4DNRgo5eX"
NODE_ENV="development"
ENVEOF

echo "✅ Variables de entorno configuradas"
echo ""

# Generar Prisma Client
echo "🔄 Generando Prisma Client..."
yarn prisma generate

echo ""
echo "✅ ¡Listo! Ahora puedes ejecutar:"
echo ""
echo "   cd /home/ubuntu/escuela_futbol_lobezno/nextjs_space"
echo "   yarn dev"
echo ""
echo "   Luego abre: http://localhost:3000"
echo ""
