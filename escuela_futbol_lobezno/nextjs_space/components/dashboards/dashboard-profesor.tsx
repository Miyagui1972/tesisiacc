
'use client';

import { Button } from '@/components/ui/button';
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from '@/components/ui/card';
import { Users, Calendar, Target, Activity, LogOut } from 'lucide-react';
import { signOut } from 'next-auth/react';

interface DashboardUser {
  name?: string | null;
  rol?: string;
  escuela?: string;
}

interface DashboardProfesorProps {
  user: DashboardUser;
}

export function DashboardProfesor({ user }: DashboardProfesorProps) {
  return (
    <div>
      {/* Header */}
      <header className="bg-white shadow-sm border-b">
        <div className="max-w-7xl mx-auto px-4 py-4 flex items-center justify-between">
          <div>
            <h1 className="text-2xl font-bold text-gray-900">{user.escuela}</h1>
            <p className="text-sm text-gray-600">Panel de {user.rol} - {user.name || 'Usuario'}</p>
          </div>
          <Button 
            variant="outline" 
            onClick={() => signOut({ callbackUrl: '/' })}
            className="flex items-center gap-2"
          >
            <LogOut className="w-4 h-4" />
            Cerrar Sesión
          </Button>
        </div>
      </header>

      {/* Dashboard Content */}
      <div className="max-w-7xl mx-auto px-4 py-8">
        <div className="mb-8">
          <h2 className="text-3xl font-bold text-gray-900 mb-2">Panel del Profesor</h2>
          <p className="text-gray-600">Gestión de tus categorías y alumnos</p>
        </div>

        {/* Quick Actions for Professor */}
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
          <Card className="cursor-pointer hover:shadow-md transition-shadow">
            <CardHeader>
              <CardTitle className="flex items-center gap-2">
                <Users className="w-5 h-5 text-blue-600" />
                Mis Alumnos
              </CardTitle>
              <CardDescription>
                Ver y evaluar alumnos de tus categorías
              </CardDescription>
            </CardHeader>
            <CardContent>
              <Button className="w-full">Ver Alumnos</Button>
            </CardContent>
          </Card>

          <Card className="cursor-pointer hover:shadow-md transition-shadow">
            <CardHeader>
              <CardTitle className="flex items-center gap-2">
                <Calendar className="w-5 h-5 text-green-600" />
                Tomar Asistencia
              </CardTitle>
              <CardDescription>
                Registrar asistencia de entrenamientos
              </CardDescription>
            </CardHeader>
            <CardContent>
              <Button className="w-full">Tomar Asistencia</Button>
            </CardContent>
          </Card>

          <Card className="cursor-pointer hover:shadow-md transition-shadow">
            <CardHeader>
              <CardTitle className="flex items-center gap-2">
                <Activity className="w-5 h-5 text-orange-600" />
                Evaluaciones
              </CardTitle>
              <CardDescription>
                Realizar evaluaciones físicas y deportivas
              </CardDescription>
            </CardHeader>
            <CardContent>
              <Button className="w-full">Evaluar</Button>
            </CardContent>
          </Card>

          <Card className="cursor-pointer hover:shadow-md transition-shadow">
            <CardHeader>
              <CardTitle className="flex items-center gap-2">
                <Target className="w-5 h-5 text-purple-600" />
                Objetivos Individuales
              </CardTitle>
              <CardDescription>
                Establecer y seguir objetivos personalizados
              </CardDescription>
            </CardHeader>
            <CardContent>
              <Button className="w-full">Gestionar Objetivos</Button>
            </CardContent>
          </Card>
        </div>
      </div>
    </div>
  );
}
