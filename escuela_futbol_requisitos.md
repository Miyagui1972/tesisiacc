# Especificación Completa - Sistema de Gestión de Escuela de Fútbol "Lobezno"
## Analytics Fútbol - Escuelas de Fútbol

---

## 📋 Índice

1. [Resumen Ejecutivo](#resumen-ejecutivo)
2. [Estructura Organizacional](#estructura-organizacional)
3. [Roles de Usuarios y Permisos](#roles-de-usuarios-y-permisos)
4. [Modelo de Datos](#modelo-de-datos)
5. [Módulos del Sistema](#módulos-del-sistema)
6. [Funcionalidades Detalladas](#funcionalidades-detalladas)
7. [Requisitos Funcionales](#requisitos-funcionales)
8. [Requisitos No Funcionales](#requisitos-no-funcionales)
9. [Consideraciones de UI/UX](#consideraciones-de-uiux)
10. [Especificaciones Técnicas](#especificaciones-técnicas)

---

## 1. Resumen Ejecutivo

### 1.1 Propósito del Sistema
El sistema **Analytics Fútbol - Escuelas de Fútbol** es una plataforma web integral diseñada para la gestión completa de escuelas de fútbol. Proporciona herramientas para el control administrativo, seguimiento de alumnos, gestión financiera, evaluación deportiva, y coordinación de eventos.

### 1.2 Objetivos Principales
- **Control y Gestión**: Herramienta completa para administración de escuelas de fútbol
- **Interfaz Intuitiva**: Lenguaje visual claro y fácil de usar
- **Multi-Usuario**: Diferentes niveles de acceso según roles
- **Seguimiento Integral**: Desde asistencias y pagos hasta evaluaciones deportivas
- **Gestión de Inventario**: Control de equipamiento y recursos

### 1.3 Alcance del MVP
El MVP (Producto Mínimo Viable) incluye:
- Sistema de autenticación multi-rol
- Gestión de alumnos, profesores y personal administrativo
- Control de asistencias y eventos
- Gestión financiera básica
- Evaluaciones físicas y deportivas
- Módulo de emergencias
- Creación de alineaciones
- Reportes y visualizaciones

---

## 2. Estructura Organizacional

### 2.1 Jerarquía de la Escuela

```
┌─────────────────────┐
│    COORDINADOR      │
│  (Máxima autoridad) │
└──────────┬──────────┘
           │
    ┌──────┴──────┬──────────────┐
    │             │              │
┌───▼────┐   ┌───▼────┐   ┌────▼─────┐
│PROFESOR│   │NO      │   │ALUMNO/   │
│        │   │PROFESOR│   │APODERADO │
└────────┘   └────────┘   └──────────┘
```

### 2.2 Descripción de Roles

#### 2.2.1 Coordinador
- **Definición**: Máxima autoridad de la escuela
- **Responsabilidades**:
  - Gestión de todos los usuarios
  - Asignación de módulos y permisos
  - Acceso total a todos los módulos
  - Creación y eliminación de usuarios
  - Configuración del sistema
- **Puede ser**: Director, Coordinador General o Gerente General

#### 2.2.2 Profesor
- **Definición**: Personal docente que imparte clases
- **Responsabilidades**:
  - Impartir sesiones de entrenamiento
  - Evaluar alumnos (física y deportivamente)
  - Tomar asistencia
  - Crear alineaciones
  - Establecer objetivos individuales
- **Requisitos**: Persona cualificada o en proceso de formación

#### 2.2.3 No Profesor
- **Definición**: Personal de apoyo administrativo
- **Responsabilidades**:
  - Toma de asistencia
  - Gestión de pagos
  - Apoyo en sesiones de entrenamiento
  - Gestión administrativa
- **Ejemplo**: Encargado de asistencia y pagos, tesorero

#### 2.2.4 Alumno y/o Apoderado
- **Sub-roles**:
  - **Alumno**: Persona que asiste a clases (puede tener acceso propio si >15 años)
  - **Apoderado**: Responsable legal del alumno
- **Características**:
  - Un apoderado puede gestionar múltiples alumnos
  - Acceso a información personalizada
  - Visualización de progreso y pagos

---

## 3. Roles de Usuarios y Permisos

### 3.1 Sistema de Autenticación

#### Datos de Ingreso (Login)
```
┌─────────────────────────────┐
│  1. Elegir Escuela          │ → Dropdown con escuelas disponibles
├─────────────────────────────┤
│  2. RUT Usuario             │ → Número de identificación nacional
├─────────────────────────────┤
│  3. Clave                   │ → Contraseña asignada por Coordinador
└─────────────────────────────┘
```

**Notas**:
- Las escuelas vienen predefinidas en el sistema
- El RUT es el número de identificación nacional
- La clave solo puede ser modificada por el Coordinador
- Opción "Recordar Clave" disponible

### 3.2 Matriz de Permisos por Módulo

| Módulo | Coordinador | Profesor | No Profesor | Alumno/Apoderado |
|--------|-------------|----------|-------------|------------------|
| **Emergencias** | ✅ Total | ✅ Lectura | ✅ Lectura | ❌ |
| **Recursos Humanos** | ✅ Total | ✅ Lectura | ✅ Lectura | ❌ |
| **Ver/Editar Alumno** | ✅ Total | ✅ Total | ✅ Lectura | ✅ Propio (Lectura) |
| **Crear Alineaciones** | ✅ Total | ✅ Total | ❌ | ❌ |
| **Finanzas** | ✅ Total | 🔶 Opcional | ✅ Total | ✅ Propio (Lectura) |
| **Tomar Asistencia** | ✅ Total | ✅ Total | ✅ Total | ❌ |
| **Ver Asistencia** | ✅ Total | ✅ Total | ✅ Total | ✅ Propio (Lectura) |
| **Objetivos Individuales** | ✅ Total | ✅ Total | ❌ | ✅ Propio (Lectura) |
| **Evaluación Física** | ✅ Total | ✅ Total | 🔶 Opcional | ✅ Propio (Lectura) |
| **Evaluación Deportiva** | ✅ Total | ✅ Total | 🔶 Opcional | ✅ Propio (Lectura) |
| **Campeonatos** | ✅ Total | ✅ Total | 🔶 Opcional | ✅ Lectura |
| **Equipamiento** | ✅ Total | 🔶 Opcional | 🔶 Opcional | ❌ |
| **Calendario** | ✅ Total | ✅ Lectura | ✅ Lectura | ✅ Lectura |

**Leyenda**:
- ✅ = Acceso completo (lectura y escritura)
- 🔶 = Opcional (el Coordinador decide si habilita)
- ❌ = Sin acceso

### 3.3 Módulos Base vs Opcionales

#### Módulos Base por Rol

**Coordinador** (Todos los módulos son base):
- Emergencias
- Recursos Humanos
- Ver/Editar Alumno
- Crear Alineaciones
- Finanzas
- Tomar/Ver Asistencia
- Objetivos Individuales
- Evaluaciones (Física y Deportiva)
- Campeonatos
- Equipamiento
- Calendario

**Profesor** (Base):
- Emergencias
- Recursos Humanos
- Ver/Editar Alumno
- Crear Alineaciones
- Tomar/Ver Asistencia
- Objetivos Individuales
- Evaluaciones

**No Profesor** (Base):
- Emergencias
- Recursos Humanos
- Finanzas
- Tomar/Ver Asistencia

**Alumno/Apoderado** (Base):
- Resumen Personal
- Datos Personales
- Características Físicas
- Características Posicionales
- Datos de Salud
- Pagos
- Asistencias
- Objetivos Individuales
- Evaluaciones (solo lectura)

---

## 4. Modelo de Datos

### 4.1 Entidades Principales

#### 4.1.1 ESCUELA
```typescript
interface Escuela {
  id: string;
  nombre: string;
  direccion: Direccion;
  telefono: string;
  email: string;
  logo?: string;
  fechaCreacion: Date;
  activa: boolean;
  configuracion: ConfiguracionEscuela;
}

interface ConfiguracionEscuela {
  mesesActivos: number[]; // 1-12
  mesesInactivos: number[];
  categorias: string[]; // Años de nacimiento
  modalidadesPago: string[]; // "Matricula", "Por Clase", "Mensual", "Semestral"
}
```

#### 4.1.2 USUARIO (Base)
```typescript
interface Usuario {
  id: string;
  escuelaId: string;
  rut: string; // Identificación nacional (único)
  nombres: string;
  apellidos: string;
  nombreCorto: string; // Nombre + Apellido
  fechaNacimiento: Date;
  edad: number; // Calculado
  telefono: string[];
  email: string[];
  direccion: Direccion;
  foto?: string;
  rol: 'COORDINADOR' | 'PROFESOR' | 'NO_PROFESOR' | 'ALUMNO';
  clave: string; // Hash
  activo: boolean;
  fechaIngreso: Date;
}

interface Direccion {
  calle: string;
  numero: string;
  depto?: string;
  comuna: string;
  region: string;
}
```

#### 4.1.3 ALUMNO
```typescript
interface Alumno extends Usuario {
  rol: 'ALUMNO';
  apodo?: string;
  categoria: string; // Año de nacimiento
  apoderadoId: string;
  
  // Características Físicas
  caracteristicasFisicas: {
    peso: number; // kg
    altura: number; // metros
    piernaHabil: 'DERECHO' | 'IZQUIERDO' | 'AMBAS';
    tallaCamiseta: string; // XS, S, M, L, XL, XXL u otra
    tallaPantalon: string;
    largoPie: number; // cm
  };
  
  // Características Posicionales
  caracteristicasPosicionales: {
    posicionPrincipal: string;
    posicionesSecundarias: string[];
    modalidades: {
      futbol11: string[];
      futbol9: string[];
      futbol7: string[];
      futbol5: string[];
    };
  };
  
  // Datos de Salud
  datosSalud: {
    centroSalud: {
      nombre: string;
      ubicacionGoogleMaps: string;
    };
    alergias?: string;
    condicionesPreexistentes?: string;
    lesiones?: string;
    electrocardiograma?: {
      fecha: Date;
      archivo?: string;
    };
    seguroEscolar: boolean;
  };
  
  // Financiero
  modalidadPago: 'MATRICULA' | 'POR_CLASE' | 'MENSUAL' | 'SEMESTRAL';
  estadoPago: EstadoPago;
  
  // Evaluaciones
  puntajeDeportivo: number; // 0-100
  ultimaEvaluacionFisica?: Date;
  ultimaEvaluacionDeportiva?: Date;
}

interface EstadoPago {
  matricula: 'SIN_DEUDA' | 'PENDIENTE';
  pagos: PagoDetalle[];
}

interface PagoDetalle {
  fecha: Date;
  monto: number;
  concepto: string;
  metodoPago: string;
}
```

#### 4.1.4 APODERADO
```typescript
interface Apoderado {
  id: string;
  usuarioId: string; // Puede ser el mismo que alumno si >15 años
  nombres: string;
  apellidos: string;
  rut: string;
  fechaNacimiento: Date;
  direccion: Direccion;
  telefono: string[];
  email: string[];
  relacionConAlumno: string; // "Padre", "Madre", "Hermano", "Tutor", "Otro"
  alumnosACargo: string[]; // IDs de alumnos
  
  // Contacto de Emergencia
  otroContacto?: {
    nombre: string;
    telefono: string;
  };
}
```

#### 4.1.5 PROFESOR
```typescript
interface Profesor extends Usuario {
  rol: 'PROFESOR';
  categoriasACargo: string[]; // Años que entrena
  
  datosAcademicos: {
    titulos: {
      titulo: string;
      institucion: string;
      anoTitulacion: number;
    }[];
  };
  
  contactoEmergencia: {
    nombre: string;
    telefono: string;
  };
  
  centroSalud: {
    nombre: string;
    ubicacionGoogleMaps: string;
  };
  
  // Estadísticas
  asistenciaEntrenamientos: number;
  asistenciaAmistosos: number;
  asistenciaCampeonatos: number;
}
```

#### 4.1.6 NO_PROFESOR
```typescript
interface NoProfesor extends Usuario {
  rol: 'NO_PROFESOR';
  cargo: string; // "Tesorero", "Asistente", etc.
  
  contactoEmergencia: {
    nombre: string;
    telefono: string;
  };
  
  centroSalud: {
    nombre: string;
    ubicacionGoogleMaps: string;
  };
  
  // Estadísticas
  asistenciaEntrenamientos: number;
  asistenciaAmistosos: number;
  asistenciaCampeonatos: number;
}
```

#### 4.1.7 EVENTO
```typescript
interface Evento {
  id: string;
  escuelaId: string;
  tipo: 'ENTRENAMIENTO' | 'AMISTOSO' | 'CAMPEONATO';
  descripcion: string;
  fecha: Date;
  hora: string;
  lugar?: string;
  categorias: string[]; // Categorías participantes
  
  // Configuración según tipo
  configuracion: ConfiguracionEvento;
  
  creadorId: string; // Usuario que creó el evento
  estado: 'PROGRAMADO' | 'EN_CURSO' | 'FINALIZADO' | 'CANCELADO';
}

interface ConfiguracionEvento {
  // Para entrenamientos
  tipoCancha?: 'COMPLETA' | 'MEDIA' | 'CUARTO';
  jugadoresPorLado?: number;
  numeroEquipos?: number;
  
  // Para partidos oficiales
  campeonatoId?: string;
  plantelId?: string;
  rival?: string;
}
```

#### 4.1.8 ASISTENCIA
```typescript
interface Asistencia {
  id: string;
  eventoId: string;
  usuarioId: string; // Puede ser alumno, profesor o no profesor
  presente: boolean;
  fecha: Date;
  
  // Para alumnos en eventos de pago
  pagoRegistrado?: {
    monto: number;
    fecha: Date;
  };
  
  esInvitado: boolean; // Si no está registrado en la escuela
  datosInvitado?: {
    nombre: string;
    categoria?: string;
  };
}
```

#### 4.1.9 EVALUACION_FISICA
```typescript
interface EvaluacionFisica {
  id: string;
  alumnoId: string;
  fecha: Date;
  evaluadorId: string; // ID del profesor
  
  // Test de Agilidad (10 posturas)
  testAgilidad: {
    postura1: boolean;
    postura2: boolean;
    postura3: boolean;
    postura4: boolean;
    postura5: boolean;
    postura6: boolean;
    postura7: boolean;
    postura8: boolean;
    postura9: boolean;
    postura10: boolean;
    puntaje: number; // 0-10
  };
  
  // Test de Velocidad
  testVelocidad15m: {
    tiempo: number; // segundos
    puntaje: number;
  };
  
  // Test de Saltabilidad Vertical
  testSaltabilidadVertical: {
    altura: number; // cm
    puntaje: number;
  };
  
  // Test de Salto Horizontal
  testSaltoHorizontal: {
    distancia: number; // cm
    puntaje: number;
  };
  
  puntajeTotal: number;
  observaciones?: string;
}
```

#### 4.1.10 EVALUACION_DEPORTIVA
```typescript
interface EvaluacionDeportiva {
  id: string;
  alumnoId: string;
  fecha: Date;
  evaluadorId: string; // ID del profesor
  
  // Criterios (escala 1-5)
  criterios: {
    tecnica: number;
    fuerza: number;
    ataque: number;
    defensa: number;
    resistencia: number;
    velocidad: number;
  };
  
  // Calculado como promedio
  puntajeTotal: number; // 0-5
  
  // Posiciones donde rinde mejor
  posicionesPreferentes: string[];
  
  observaciones?: string;
}
```

#### 4.1.11 OBJETIVOS_INDIVIDUALES
```typescript
interface ObjetivosIndividuales {
  id: string;
  alumnoId: string;
  profesorId: string;
  tipo: 'TACTICO' | 'TECNICO' | 'PSICOLOGICO';
  
  objetivoFinal: string;
  objetivoInicial: string;
  objetivosIntermedios: string[]; // Máximo 3
  
  fechaCreacion: Date;
  fechaActualizacion: Date;
  progreso: number; // 0-100%
  completado: boolean;
}
```

#### 4.1.12 ALINEACION
```typescript
interface Alineacion {
  id: string;
  eventoId: string;
  creadorId: string;
  tipo: 'ENTRENAMIENTO' | 'AMISTOSO' | 'CAMPEONATO';
  
  // Configuración
  tipoCancha: 'COMPLETA' | 'MEDIA' | 'CUARTO';
  jugadoresPorLado: number;
  formacion: string; // "4-4-2", "4-3-3", etc.
  
  // Equipos (para entrenamientos)
  equipos?: {
    numero: number;
    jugadores: JugadorEnAlineacion[];
  }[];
  
  // Titulares y suplentes (para partidos)
  titulares?: JugadorEnAlineacion[];
  suplentes?: JugadorEnAlineacion[];
  
  considerarAsistencia: boolean;
  fechaCreacion: Date;
}

interface JugadorEnAlineacion {
  alumnoId: string;
  posicion: string;
  numero?: number;
}
```

#### 4.1.13 CAMPEONATO
```typescript
interface Campeonato {
  id: string;
  escuelaId: string;
  nombre: string;
  categoria: string;
  fechaInicio: Date;
  fechaFin: Date;
  organizador: string;
  
  plantel: {
    jugadores: string[]; // IDs de alumnos
    cuerpoTecnico: string[]; // IDs de profesores
  };
  
  partidos: PartidoCampeonato[];
  activo: boolean;
}

interface PartidoCampeonato {
  id: string;
  campeonatoId: string;
  fecha: Date;
  rival: string;
  resultado?: {
    golesAFavor: number;
    golesEnContra: number;
  };
  
  estadisticas: {
    alumnoId: string;
    minutosJugados: number;
    goles: number;
    asistencias: number;
    tarjetasAmarillas: number;
    tarjetasRojas: number;
  }[];
}
```

#### 4.1.14 FINANZAS
```typescript
interface RegistroFinanciero {
  id: string;
  escuelaId: string;
  tipo: 'INGRESO' | 'EGRESO';
  categoria: string;
  concepto: string;
  monto: number;
  fecha: Date;
  mes: number; // 1-12
  ano: number;
  
  // Relaciones
  eventoId?: string;
  alumnoId?: string;
  usuarioId?: string;
  
  metodoPago?: string;
  comprobante?: string;
  registradoPor: string; // ID del usuario que registró
}

interface CategoriaFinanciera {
  // Ingresos
  MATRICULAS: 'Matrículas';
  PAGOS_CLASES: 'Pagos por Clases';
  PAGOS_AMISTOSOS: 'Pagos por Amistosos';
  PAGOS_CAMPEONATOS: 'Pagos por Campeonatos';
  AUSPICIADORES: 'Auspiciadores';
  DONACIONES: 'Donaciones, Colectas, Rifas';
  VENTA_ROPA: 'Venta de Ropa de la Escuela';
  
  // Egresos
  IVA: 'IVA';
  CONTADOR: 'Contador';
  RECURSOS_HUMANOS: 'Pagos a Recursos Humanos';
  CANCHAS: 'Pago de Canchas';
  ARBITROS: 'Pago de Árbitros';
  EQUIPAMIENTO: 'Equipamiento';
  OTROS: 'Otros';
}
```

#### 4.1.15 EQUIPAMIENTO
```typescript
interface Equipamiento {
  id: string;
  escuelaId: string;
  tipo: string; // "Balón", "Cono", "Peto", "Uniforme", etc.
  descripcion: string;
  cantidad: number;
  estado: 'NUEVO' | 'BUENO' | 'REGULAR' | 'MALO';
  fechaAdquisicion: Date;
  costo: number;
  ubicacion?: string;
  
  asignaciones?: {
    usuarioId: string;
    fecha: Date;
    cantidad: number;
    devuelto: boolean;
  }[];
}
```

### 4.2 Relaciones entre Entidades

```
ESCUELA (1) ←──→ (N) USUARIO
ESCUELA (1) ←──→ (N) EVENTO
ESCUELA (1) ←──→ (N) CAMPEONATO
ESCUELA (1) ←──→ (N) EQUIPAMIENTO
ESCUELA (1) ←──→ (N) REGISTRO_FINANCIERO

USUARIO (Padre)
  ├─ ALUMNO (Hijo)
  ├─ PROFESOR (Hijo)
  └─ NO_PROFESOR (Hijo)

ALUMNO (1) ←──→ (1) APODERADO
ALUMNO (1) ←──→ (N) EVALUACION_FISICA
ALUMNO (1) ←──→ (N) EVALUACION_DEPORTIVA
ALUMNO (1) ←──→ (N) OBJETIVOS_INDIVIDUALES
ALUMNO (1) ←──→ (N) ASISTENCIA
ALUMNO (N) ←──→ (N) EVENTO (through ASISTENCIA)
ALUMNO (N) ←──→ (N) CAMPEONATO

EVENTO (1) ←──→ (N) ASISTENCIA
EVENTO (1) ←──→ (1) ALINEACION

PROFESOR (1) ←──→ (N) EVALUACION_FISICA
PROFESOR (1) ←──→ (N) EVALUACION_DEPORTIVA
PROFESOR (1) ←──→ (N) OBJETIVOS_INDIVIDUALES

CAMPEONATO (1) ←──→ (N) PARTIDO_CAMPEONATO
```

---

## 5. Módulos del Sistema

### 5.1 Módulo: RESUMEN

**Descripción**: Pantalla principal que muestra información básica del usuario y acceso a módulos disponibles.

**Usuarios**: Todos

**Funcionalidades**:
- Mostrar información básica del usuario logueado
- Iconos de acceso rápido a módulos habilitados
- Próxima actividad programada
- Notificaciones importantes

**Vista según Rol**:

**Alumno/Apoderado**:
```
- Foto y datos básicos del alumno
- Próxima actividad (con confirmación de asistencia)
- Estado de pagos
- Acceso a módulos: Datos Personales, Características, Salud, Pagos, Asistencias
- Redes sociales de la escuela
```

**Profesor**:
```
- Foto y datos básicos
- Categorías a cargo
- Próximos eventos
- Acceso a módulos disponibles
```

**No Profesor**:
```
- Foto y datos básicos
- Cargo
- Próximos eventos
- Acceso a módulos disponibles
```

**Coordinador**:
```
- Información general de la escuela
- Estadísticas rápidas
- Acceso a todos los módulos
```

### 5.2 Módulo: EMERGENCIAS

**Descripción**: Información de contacto de emergencia para alumnos, profesores y no profesores.

**Usuarios con acceso**: Coordinador, Profesor, No Profesor

**Sub-módulos**:
1. **Alumnos**
2. **Profesores**
3. **No Profesores**

**Funcionalidades**:

#### 5.2.1 Sub-módulo Alumnos

**Columnas**:
- Alumno (Nombre corto + Apodo)
- Apoderado (Relación + Teléfono)
- Otro Contacto (Nombre + Teléfono)
- Centro de Salud (Lugar + Link Google Maps)
- Antecedentes médicos

**Características**:
- Buscador por nombre
- Ordenamiento alfabético por columnas
- Acceso rápido a Google Maps para ubicación

#### 5.2.2 Sub-módulo Profesores

**Columnas**:
- Profesor (Nombre corto)
- Contacto (Nombre + Teléfono)
- Centro de Salud (Lugar + Link Google Maps)

**Características**:
- Buscador por nombre

#### 5.2.3 Sub-módulo No Profesores

**Columnas**:
- No Profesor (Nombre corto)
- Contacto (Nombre + Teléfono)
- Centro de Salud (Lugar + Link Google Maps)

**Características**:
- Buscador por nombre

### 5.3 Módulo: RECURSOS HUMANOS

**Descripción**: Gestión del personal de la escuela (profesores y no profesores).

**Usuarios con acceso**: Coordinador (edición), Profesor y No Profesor (solo lectura)

**Sub-módulos**:
1. **Profesores**
2. **No Profesores**

**Funcionalidades**:

#### 5.3.1 Sub-módulo Profesores

**Columnas**:
- Foto
- Nombre (Nombre + Apellido)
- RUT
- Teléfono
- Correo Electrónico
- Fecha de Ingreso
- Asistencia Entrenamientos (contador)
- Asistencia Amistosos (contador)
- Asistencia Campeonatos (contador)
- Acción: Editar (icono)

**Funcionalidades**:
- Ver listado completo
- Editar información
- Ver estadísticas de asistencia
- Filtros y búsqueda

#### 5.3.2 Sub-módulo No Profesores

**Columnas**:
- Foto
- Cargo
- Nombre (Nombre + Apellido)
- RUT
- Teléfono
- Correo Electrónico
- Fecha de Ingreso
- Asistencia Entrenamientos
- Asistencia Amistosos
- Asistencia Campeonatos
- Acción: Editar (icono)

**Funcionalidades**:
- Ver listado completo
- Editar información
- Ver estadísticas de asistencia
- Filtros y búsqueda

### 5.4 Módulo: VER Y EDITAR ALUMNO

**Descripción**: Gestión completa de información de alumnos.

**Usuarios con acceso**: 
- Coordinador y Profesor (edición completa)
- No Profesor (solo lectura)
- Alumno/Apoderado (solo lectura de su propia información)

**Columnas principales**:
- Nombre (Nombre + Apellido)
- CAT (Categoría/Año de nacimiento)
- Posición
- PTJ (Puntaje de evaluación deportiva)
- Peso (kg)
- Altura (metros)
- Talla Camiseta
- Talla Pantalón
- Largo del Pie (cm)

**Panel lateral de información deportiva**:
- Gráfico de evaluación deportiva (rombo/radar)
- Valores de criterios: Técnica, Fuerza, Ataque, Defensa, Resistencia, Velocidad
- Puntaje total

**Funcionalidades**:
- Listado de todos los alumnos
- Búsqueda por nombre
- Ordenamiento por columnas
- **Comparar Alumnos**: Permite congelar un alumno y comparar con otros
- Editar información completa
- Ver historial de evaluaciones
- Botón "+ CREAR ALUMNO"

**Sub-secciones de Datos del Alumno**:

#### 5.4.1 Datos Personales
- Identificación del alumno (nombre, RUT, fecha de nacimiento, dirección)
- Identificación del apoderado (con opción de usar misma dirección)
- Otro contacto para emergencias
- Foto del alumno

#### 5.4.2 Características Físicas
- Peso
- Altura
- Pierna hábil (Derecho/Izquierdo/Ambas)
- Talla de camiseta (XS, S, M, L, XL, XXL u otra)
- Talla de pantalón
- Largo del pie (cm)

#### 5.4.3 Características Posicionales
- Posiciones en el campo según modalidad:
  - Fútbol 11
  - Fútbol 9
  - Fútbol 7
  - Fútbol 5
- Representación visual de la cancha
- Posiciones principales y secundarias

#### 5.4.4 Datos de Salud
- Electrocardiograma (subir archivo, año, semestre)
- Centro de salud para emergencias (con link a Google Maps)
- Alergias, condiciones o enfermedades preexistentes
- Seguro escolar (contratado/pendiente)

#### 5.4.5 Pagos
- Modalidad de pago (Matrícula, Por clase, Mensual, Semestral)
- Estado de matrícula
- Historial de pagos

#### 5.4.6 Asistencias
- Entrenamientos (sesiones asistidas / total)
- Amistosos (partidos asistidos / total)
- Campeonatos (por campeonato):
  - Partidos jugados
  - Minutos jugados
  - Goles
  - Pases gol (asistencias)
  - Tarjetas amarillas
  - Tarjetas rojas
- Fecha de ingreso a la escuela
- Selector de año para histórico

### 5.5 Módulo: CREAR ALINEACIONES

**Descripción**: Herramienta para crear equipos y alineaciones para entrenamientos, amistosos y campeonatos.

**Usuarios con acceso**: Coordinador, Profesor

**Sub-módulos**:
1. **Sesiones de Entrenamiento**
2. **Amistoso**
3. **Campeonato**

**Funcionalidades**:

#### 5.5.1 Sub-módulo: Sesiones de Entrenamiento

**Parámetros de configuración**:
- **Cancha**: Completa / Media / Cuarto
- **X Lado**: Cantidad de jugadores por lado (5, 7, 9, 11)
- **Equipos**: Cantidad de equipos necesarios (2-4)
- **Categorías**: Selección múltiple de categorías participantes
- **Considerar Asistencia**: Checkbox para usar solo jugadores presentes

**Botones**:
- **Crear**: Genera equipos balanceados automáticamente
- **Random**: Regenera equipos aleatoriamente (mantiene balance posicional)

**Características**:
- Jugadores representados por camisetas de colores
- Drag & drop para intercambiar jugadores entre equipos
- Selector de formación por equipo
- Balance automático considerando:
  - Posiciones de los jugadores
  - Puntaje de evaluación deportiva
  - Distribución equitativa

#### 5.5.2 Sub-módulo: Amistoso

**Parámetros de configuración**:
- **Cancha**: Completa / Media / Cuarto
- **X Lado**: Cantidad de jugadores por lado
- **Categorías**: Categorías participantes
- **Considerar Asistencia**: Checkbox

**Funcionalidades**:
- Crear equipo titular + suplentes
- Basado en características posicionales y puntaje deportivo
- Toggle "Ver valor Deportivo" para mostrar puntajes
- Selector de formación
- Cambios de jugadores por drag & drop
- Cuadro de diálogo comparativo:
  - Muestra 2 jugadores seleccionados
  - Datos del jugador
  - Valor de evaluación deportiva
  - Gráfico rombo/radar

#### 5.5.3 Sub-módulo: Campeonato

**Parámetros de configuración**:
- **Campeonato**: Selector de campeonato activo
- **Cancha**: Tipo de cancha
- **X Lado**: Jugadores por lado
- **Plantel**: Equipo inscrito en el campeonato
- **Considerar Asistencia**: Checkbox

**Funcionalidades**:
- Igual que Amistoso pero vinculado a campeonato oficial
- Solo muestra jugadores del plantel inscrito
- Registro de cambios y sustituciones
- Cuadro de diálogo comparativo

### 5.6 Módulo: FINANZAS

**Descripción**: Gestión financiera de la escuela, control de pagos de alumnos.

**Usuarios con acceso**: Coordinador, No Profesor (completo), Profesor (opcional), Alumno/Apoderado (solo lectura propia)

**Sub-módulos según modalidad de pago**:
1. **Matrícula**
2. **Por Clase**
3. **Mensualidad**
4. **Semestral**

**Funcionalidades generales**:
- Registro de ingresos y egresos
- Generación de reportes mensuales/anuales
- Gráficos de ingresos vs egresos
- Control de morosidad
- Historial de pagos

#### 5.6.1 Sub-módulo: Matrícula

**Columnas**:
- Alumno (Nombre corto + Apodo)
- Matrícula (Estado: SIN DEUDA / PENDIENTE)

**Funcionalidades**:
- Buscador por nombre
- Registro de pago de matrícula
- Indicadores visuales de estado

#### 5.6.2 Sub-módulo: Por Clase

**Descripción**: Para alumnos que pagan clase a clase.

**Columnas**:
- Alumno
- Mes actual (calendario con días de clase)

**Funcionalidades**:
- Marcar asistencia y pago por día
- Visualización mensual
- Deudas pendientes por día
- Buscador

#### 5.6.3 Sub-módulo: Mensualidad

**Columnas**:
- Alumno
- Meses activos (9-10 columnas según configuración)

**Estados posibles por mes**:
- Pagado (✓)
- Pendiente (!)
- No aplica (mes inactivo)

**Funcionalidades**:
- Selector de año
- Configuración de meses activos/inactivos
- Registro de pagos por mes
- Alertas de morosidad
- Buscador

#### 5.6.4 Sub-módulo: Semestral

**Columnas**:
- Alumno
- 1º Semestre (Estado)
- 2º Semestre (Estado)

**Estados**: Pagado / Pendiente / Parcial

**Funcionalidades**:
- Registro de pagos semestrales
- Seguimiento de pagos parciales
- Buscador

#### 5.6.5 Gestión Financiera Global (Coordinador/No Profesor)

**Vista de Ingresos**:

Categorías:
- Matrículas
- Pagos por Clases
- Pagos por Amistosos
- Pagos por Campeonatos
- Auspiciadores
- Donaciones, Colectas, Rifas
- Venta de Ropa de la Escuela

**Vista de Egresos**:

Categorías:
- IVA
- Contador
- Pagos a Recursos Humanos
- Pago de Canchas
- Pago de Árbitros
- Equipamiento
- Otros gastos operativos

**Reportes**:
- Tabla mensual de ingresos y egresos
- Diferencia mensual (utilidades)
- Total anual por categoría
- Gráficos comparativos
- Selector de año
- Vista "Mes a Mes" vs "Gráfico"

### 5.7 Módulo: TOMAR ASISTENCIA

**Descripción**: Registro de asistencia para entrenamientos, amistosos y campeonatos.

**Usuarios con acceso**: Coordinador, Profesor, No Profesor

**Sub-módulos**:
1. **Alumnos**
2. **Profesores**
3. **No Profesores**

**Bloque común: EVENTOS**

**Componentes**:
- Icono según tipo de evento (⚽ Entrenamiento / 🤝 Amistoso / 🏆 Campeonato)
- Descripción del evento
- Hora del evento
- Fecha del evento
- Botón "+ Crear Evento"
- Botón "Editar" (para modificar evento existente)

**Tipos de evento**:
1. **Entrenamiento**: Sesión de práctica regular
2. **Amistoso**: Partido no oficial
3. **Campeonato**: Partido oficial

**Funcionalidades**:

#### 5.7.1 Sub-módulo: Alumnos

**Elementos por alumno**:
- Checkbox de asistencia
- Foto
- Nombres
- Apellidos
- Categoría
- Icono de registro de pago (💰)

**Características**:
- Búsqueda por: Nombre / Apellido / Categoría
- Filtro por categoría
- Botón "+ INVITADO" para agregar alumnos no registrados
- Los invitados se guardan para eventos futuros
- Registro simultáneo de asistencia y pago

**Flujo**:
1. Seleccionar o crear evento
2. Marcar asistencia de alumnos
3. Opcional: Registrar pagos de alumnos con modalidad "Por Clase"
4. Guardar

#### 5.7.2 Sub-módulo: Profesores

**Elementos por profesor**:
- Checkbox de asistencia
- Foto
- Nombres
- Apellidos
- Número de profesor

**Características**:
- Búsqueda por: Nombre / Apellido
- Botón "+ INVITADO"
- Los invitados se guardan

#### 5.7.3 Sub-módulo: No Profesores

**Elementos por no profesor**:
- Checkbox de asistencia
- Foto
- Nombres
- Apellidos
- Cargo

**Características**:
- Búsqueda por: Nombre / Apellido
- Botón "+ INVITADO"
- Los invitados se guardan

### 5.8 Módulo: VER ASISTENCIA

**Descripción**: Visualización de asistencias registradas.

**Usuarios con acceso**: Coordinador, Profesor, No Profesor (vista completa), Alumno/Apoderado (solo propia)

**Sub-módulos**:
1. **Alumnos**
2. **Profesores**
3. **No Profesores**

**Bloque común: EVENTOS**

Similar al módulo "Tomar Asistencia" pero sin edición (solo lectura).

**Funcionalidades**:

#### 5.8.1 Modo: Por Evento

**Vista**:
- Seleccionar un evento específico
- Ver quiénes asistieron

**Elementos por persona**:
- Foto
- Nombres
- Apellidos
- Categoría (para alumnos) / Número o Cargo (para staff)
- Indicador de asistencia (✓)

#### 5.8.2 Modo: Resumen

**Vista**:
- Tabla resumen con todos los alumnos/staff
- Columnas: Una por cada evento hasta el último creado
- Filas: Cada persona
- Celdas: Indicador de asistencia (✓ / ✗)

**Características**:
- Contador total de asistencias por persona
- Contador total de asistentes por evento
- Porcentaje de asistencia
- Exportar a Excel/PDF

### 5.9 Módulo: OBJETIVOS INDIVIDUALES

**Descripción**: Establecimiento y seguimiento de objetivos personalizados por alumno.

**Usuarios con acceso**: 
- Coordinador y Profesor (edición)
- Alumno/Apoderado (solo lectura de propios objetivos)

**Sub-módulos (tipos de objetivos)**:
1. **Objetivos Tácticos**
2. **Objetivos Técnicos**
3. **Objetivos Psicológicos**

**Estructura común**:

```
Objetivo Final
      ↑
Objetivo Intermedio 3 (opcional)
      ↑
Objetivo Intermedio 2 (opcional)
      ↑
Objetivo Intermedio 1 (opcional)
      ↑
Objetivo Inicial
```

**Funcionalidades**:

#### 5.9.1 Objetivos Tácticos

**Definición**: Acciones colectivas o individuales que afectan la relación con el equipo durante un partido.

**Ejemplos**:
- Mejorar el posicionamiento defensivo
- Aumentar la participación en ataque
- Mejorar comunicación con compañeros

**Bloques**:
- Objetivo Final (el resultado que se busca)
- Objetivo Inicial (primera acción a realizar)
- Objetivos Intermedios (1 a 3, pasos entre inicial y final)

#### 5.9.2 Objetivos Técnicos

**Definición**: Acciones individuales de gestos técnicos.

**Ejemplos**:
- Mejorar precisión en pases largos
- Perfeccionar control orientado
- Aumentar efectividad en remates

**Gestos técnicos**:
- Pase
- Recepción
- Conducción
- Remate
- Dribbling

**Bloques**: Igual que tácticos

#### 5.9.3 Objetivos Psicológicos

**Definición**: Gestión de emociones y concentración durante la práctica deportiva.

**Ejemplos**:
- Mejorar control de frustración
- Aumentar confianza en situaciones de presión
- Desarrollar liderazgo positivo

**Bloques**: Igual que anteriores

**Características generales**:
- Fecha de creación
- Profesor asignado
- Progreso (0-100%)
- Estado: Activo / Completado
- Observaciones y notas
- Historial de actualizaciones

### 5.10 Módulo: EVALUACIÓN FÍSICA

**Descripción**: Evaluación de capacidades físicas de los alumnos mediante tests estandarizados.

**Usuarios con acceso**: 
- Coordinador y Profesor (edición)
- No Profesor (opcional)
- Alumno/Apoderado (solo lectura propia)

**Identificación del alumno**:
- Nombres
- Apellidos
- Apodo
- Categoría
- Posición
- Puntaje actual
- Foto
- Edad
- Selector para cambiar alumno a evaluar

**Tests incluidos**:

#### 5.10.1 Test de Agilidad

**Descripción**: 10 posturas que determinan rangos de movilidad.

**Evaluación**:
- 10 posturas (sí/no por cada una)
- Puntaje: 0-10
- Video instructivo de cómo realizar cada postura

#### 5.10.2 Test de Velocidad en 15 metros

**Descripción**: Cronometraje de carrera en línea recta.

**Evaluación**:
- Tiempo en segundos
- Conversión a puntaje normalizado
- Video instructivo

#### 5.10.3 Test de Saltabilidad (Altura Máxima)

**Descripción**: Salto vertical sin impulso.

**Evaluación**:
- Distancia en centímetros
- Conversión a puntaje
- Video instructivo

#### 5.10.4 Test de Salto Horizontal

**Descripción**: Salto horizontal sin impulso.

**Evaluación**:
- Distancia en centímetros
- Conversión a puntaje
- Video instructivo

**Funcionalidades**:
- Videos instructivos para cada test (icono ▶)
- Registro de resultados
- Cálculo automático de puntajes
- Comparación con evaluaciones anteriores
- Gráficos de evolución
- Observaciones del evaluador

### 5.11 Módulo: EVALUACIÓN DEPORTIVA

**Descripción**: Evaluación de habilidades futbolísticas durante partidos.

**Usuarios con acceso**: 
- Coordinador y Profesor (edición)
- No Profesor (opcional)
- Alumno/Apoderado (solo lectura propia)

**Identificación del alumno**:
(Igual que Evaluación Física)

**Criterios de Evaluación** (Escala 1-5):

#### Criterios evaluados:
1. **Técnica**: Habilidad en gestos técnicos
2. **Fuerza**: Potencia física y juego aéreo
3. **Ataque**: Participación y efectividad ofensiva
4. **Defensa**: Capacidad defensiva y anticipación
5. **Resistencia**: Aguante durante el partido
6. **Velocidad**: Rapidez con y sin balón

**Puntaje Total**: Promedio de los 6 criterios

**Información Posicional**:
- Posiciones preferentes en el terreno
- Pueden variar a lo largo del proceso formativo
- Representación visual en campo

**Gráfico de Valorización**:
- **Tipo**: Rombo / Radar / Tela de araña
- **Ejes**: Los 6 criterios
- **Representación visual** del perfil del jugador
- **Puntaje final** destacado

**Características**:
- La evaluación se basa en desempeño en PARTIDOS (no entrenamientos)
- Histórico de evaluaciones
- Comparación entre evaluaciones
- Observaciones del evaluador

### 5.12 Módulo: CAMPEONATOS

**Descripción**: Gestión de campeonatos oficiales, planteles e inscripciones.

**Usuarios con acceso**: Coordinador, Profesor, No Profesor (opcional), Alumno/Apoderado (lectura)

**Funcionalidades**:

#### 5.12.1 Crear Campeonato

**Datos**:
- Nombre del campeonato
- Categoría
- Organizador
- Fecha de inicio
- Fecha de fin
- Tipo de cancha
- Cantidad de jugadores por lado
- Reglamento (archivo)

#### 5.12.2 Crear Plantel

**Composición**:
- Jugadores inscritos (selección de alumnos)
- Cuerpo técnico (profesores)
- Número de camiseta por jugador
- Capitán
- Arqueros

**Validaciones**:
- Todos de la misma categoría
- Número mínimo y máximo de jugadores
- Números de camiseta únicos

#### 5.12.3 Registro de Partidos

**Por partido**:
- Fecha y hora
- Rival
- Local/Visita
- Alineación (vincular con módulo Crear Alineaciones)
- Resultado (goles a favor y en contra)

**Estadísticas individuales**:
- Minutos jugados
- Goles
- Asistencias
- Tarjetas amarillas
- Tarjetas rojas

#### 5.12.4 Tabla de Posiciones

- Equipos
- Partidos jugados
- Ganados/Empatados/Perdidos
- Goles a favor
- Goles en contra
- Diferencia de goles
- Puntos

#### 5.12.5 Estadísticas del Equipo

**Acumuladas**:
- Total de partidos
- Efectividad (victorias/total)
- Goles anotados totales
- Goles recibidos totales
- Goleadores
- Asistidores
- Jugadores con más participación

**Individuales** (accesible desde perfil de alumno):
- Partidos jugados en el campeonato
- Minutos totales
- Goles
- Asistencias
- Tarjetas

### 5.13 Módulo: EQUIPAMIENTO

**Descripción**: Inventario y control de equipamiento deportivo.

**Usuarios con acceso**: Coordinador, Profesor (opcional), No Profesor (opcional)

**Tipos de equipamiento**:
- Balones
- Conos
- Petos/Pecheras
- Uniformes
- Portería portátil
- Material de entrenamiento
- Botiquín

**Información por ítem**:
- Tipo
- Descripción
- Cantidad disponible
- Estado (Nuevo/Bueno/Regular/Malo)
- Fecha de adquisición
- Costo
- Ubicación
- Foto

**Funcionalidades**:

#### 5.13.1 Inventario

**Vista de lista**:
- Todos los ítems
- Filtros por tipo, estado
- Búsqueda
- Alertas de stock bajo
- Alertas de reemplazo necesario

#### 5.13.2 Asignación

**Registro**:
- Asignar equipamiento a usuarios
- Fecha de entrega
- Fecha de devolución
- Estado al devolver
- Responsable

**Control**:
- Equipamiento asignado y no devuelto
- Historial de asignaciones
- Alertas de devoluciones pendientes

#### 5.13.3 Mantenimiento

- Registro de mantenimientos
- Reparaciones
- Reemplazos
- Costos asociados

### 5.14 Módulo: CALENDARIO

**Descripción**: Visualización de eventos programados.

**Usuarios con acceso**: Todos (lectura)

**Vista**:
- Calendario mensual
- Eventos marcados por tipo (código de colores)
- Vista semanal
- Vista de lista

**Tipos de eventos**:
- 🎯 Entrenamientos
- ⚽ Amistosos
- 🏆 Campeonatos
- 📋 Evaluaciones programadas
- 💰 Fechas de pago

**Funcionalidades**:
- Filtrar por tipo de evento
- Filtrar por categoría
- Sincronización con calendario personal (Google Calendar, etc.)
- Notificaciones de eventos próximos
- Confirmación de asistencia (para alumnos/apoderados)

---

## 6. Funcionalidades Detalladas

### 6.1 Sistema de Autenticación

#### 6.1.1 Login

**Flujo**:
1. Usuario accede a la página de login
2. Selecciona escuela (dropdown)
3. Ingresa RUT (con validación de formato chileno)
4. Ingresa clave
5. Click en "ENTRAR"
6. Sistema valida credenciales
7. Redirección a módulo RESUMEN

**Características**:
- Opción "Recordar Clave"
- Validación en tiempo real
- Mensajes de error claros
- Intentos limitados (seguridad)
- Recuperación de contraseña (solo Coordinador puede resetear)

#### 6.1.2 Gestión de Sesiones

- Sesión activa por 24 horas
- Auto-logout por inactividad (30 minutos)
- Un usuario, una sesión activa
- Token JWT para autenticación

### 6.2 Dashboards por Rol

#### 6.2.1 Dashboard Coordinador

**Widgets**:
- Total de alumnos activos
- Total de profesores
- Próximos eventos (3 días)
- Estado financiero del mes
- Alumnos con pagos pendientes
- Alumnos sin evaluar (últimos 3 meses)
- Resumen de asistencias
- Acceso rápido a todos los módulos

#### 6.2.2 Dashboard Profesor

**Widgets**:
- Categorías a cargo
- Próximos entrenamientos
- Alumnos a evaluar pendientes
- Últimas asistencias tomadas
- Objetivos individuales en progreso
- Acceso a módulos habilitados

#### 6.2.3 Dashboard No Profesor

**Widgets**:
- Próximos eventos
- Alumnos con pagos pendientes hoy
- Resumen financiero
- Asistencias del día
- Acceso a módulos habilitados

#### 6.2.4 Dashboard Alumno/Apoderado

**Widgets**:
- Información del/los alumno(s)
- Próxima actividad (con confirmación)
- Estado de pagos
- Última evaluación
- Objetivos actuales
- Redes sociales de la escuela

### 6.3 Búsquedas y Filtros

**Implementación global**:
- Barra de búsqueda en todos los listados
- Búsqueda por múltiples campos
- Autocompletado
- Resultados en tiempo real
- Filtros combinables
- Guardado de filtros favoritos

**Filtros comunes**:
- Por categoría
- Por estado (activo/inactivo)
- Por fecha
- Por rango de valores
- Por texto libre

### 6.4 Exportación de Datos

**Formatos disponibles**:
- Excel (.xlsx)
- PDF
- CSV
- JSON (para integraciones)

**Reportes exportables**:
- Listado de alumnos
- Asistencias (por período)
- Estados financieros
- Evaluaciones
- Estadísticas de campeonatos
- Inventario

### 6.5 Notificaciones

**Canales**:
- In-app (dentro de la plataforma)
- Email
- SMS (opcional)

**Tipos de notificaciones**:

**Para Alumnos/Apoderados**:
- Próximo evento (24h antes)
- Pago pendiente
- Nueva evaluación disponible
- Cambio en alineación
- Mensaje del profesor

**Para Profesores**:
- Evento próximo
- Alumno sin evaluar (recordatorio)
- Nueva inscripción en categoría
- Cambio en campeonato

**Para No Profesores**:
- Pagos pendientes
- Evento próximo
- Bajo inventario

**Para Coordinador**:
- Todas las anteriores
- Nuevos registros
- Alertas del sistema
- Reportes automáticos

### 6.6 Gestión de Archivos

**Tipos de archivos**:
- Fotos de perfil (JPG, PNG)
- Documentos médicos (PDF)
- Comprobantes de pago (PDF, JPG)
- Reglamentos (PDF)
- Videos instructivos (MP4, enlaces externos)

**Límites**:
- Tamaño máximo por archivo: 10 MB
- Formatos permitidos específicos por tipo
- Almacenamiento en cloud
- CDN para acceso rápido

### 6.7 Responsividad

**Dispositivos soportados**:
- Desktop (1920x1080 y superiores)
- Laptop (1366x768)
- Tablet (768x1024)
- Mobile (375x667 y superiores)

**Consideraciones**:
- Mobile-first design
- Touch-friendly
- Menús adaptables
- Tablas responsivas (scroll horizontal en móvil)
- Carga progresiva de imágenes

---

## 7. Requisitos Funcionales

### RF001: Autenticación y Autorización
- El sistema debe permitir login con escuela, RUT y clave
- El sistema debe validar credenciales contra base de datos
- El sistema debe mantener sesiones activas
- El sistema debe implementar control de acceso basado en roles (RBAC)

### RF002: Gestión de Usuarios
- El Coordinador debe poder crear, editar y eliminar usuarios
- El sistema debe soportar 4 tipos de usuarios: Coordinador, Profesor, No Profesor, Alumno
- El sistema debe permitir asignación dinámica de módulos a usuarios
- Un apoderado debe poder gestionar múltiples alumnos

### RF003: Módulo de Emergencias
- El sistema debe mantener información de contacto de emergencia
- El sistema debe proveer enlaces a Google Maps para centros de salud
- El sistema debe permitir búsqueda rápida por nombre
- El sistema debe mantener historial de antecedentes médicos

### RF004: Módulo de Recursos Humanos
- El sistema debe registrar información completa de profesores y no profesores
- El sistema debe calcular automáticamente asistencias acumuladas
- El sistema debe permitir edición de información por Coordinador

### RF005: Gestión de Alumnos
- El sistema debe registrar datos personales completos
- El sistema debe registrar características físicas y antropométricas
- El sistema debe gestionar posiciones por modalidad de fútbol
- El sistema debe mantener datos de salud y emergencias
- El sistema debe vincular alumnos con apoderados

### RF006: Alineaciones
- El sistema debe generar alineaciones automáticas balanceadas
- El sistema debe soportar drag & drop para cambios manuales
- El sistema debe considerar posiciones y evaluaciones deportivas
- El sistema debe permitir múltiples formaciones tácticas
- El sistema debe vincular alineaciones con eventos

### RF007: Gestión Financiera
- El sistema debe soportar 4 modalidades de pago
- El sistema debe registrar ingresos y egresos categorizados
- El sistema debe generar reportes financieros mensuales/anuales
- El sistema debe calcular automáticamente utilidades
- El sistema debe alertar pagos pendientes
- El sistema debe generar gráficos comparativos

### RF008: Asistencias
- El sistema debe permitir toma de asistencia por evento
- El sistema debe soportar alumnos, profesores y no profesores
- El sistema debe permitir registro de invitados
- El sistema debe vincular asistencia con pagos (modalidad por clase)
- El sistema debe generar reportes de asistencia

### RF009: Evaluaciones Físicas
- El sistema debe implementar 4 tests físicos estandarizados
- El sistema debe calcular puntajes automáticamente
- El sistema debe proveer videos instructivos
- El sistema debe permitir comparación histórica

### RF010: Evaluaciones Deportivas
- El sistema debe evaluar 6 criterios (escala 1-5)
- El sistema debe calcular puntaje total automático
- El sistema debe generar gráfico de radar/rombo
- El sistema debe registrar posiciones preferentes
- El sistema debe permitir solo evaluadores autorizados

### RF011: Objetivos Individuales
- El sistema debe gestionar 3 tipos de objetivos
- El sistema debe implementar estructura inicial→intermedios→final
- El sistema debe permitir 1-3 objetivos intermedios
- El sistema debe trackear progreso (0-100%)
- El sistema debe vincular objetivos con profesores

### RF012: Campeonatos
- El sistema debe gestionar campeonatos oficiales
- El sistema debe crear y gestionar planteles
- El sistema debe registrar partidos y resultados
- El sistema debe registrar estadísticas individuales
- El sistema debe generar tablas de posiciones
- El sistema debe calcular estadísticas acumuladas

### RF013: Equipamiento
- El sistema debe mantener inventario de equipamiento
- El sistema debe registrar asignaciones y devoluciones
- El sistema debe alertar stock bajo
- El sistema debe registrar mantenimientos

### RF014: Calendario
- El sistema debe mostrar todos los eventos programados
- El sistema debe permitir filtros por tipo y categoría
- El sistema debe enviar notificaciones de eventos próximos
- El sistema debe permitir confirmación de asistencia

### RF015: Reportes y Exportación
- El sistema debe generar reportes en PDF y Excel
- El sistema debe exportar listas y estadísticas
- El sistema debe generar gráficos de tendencias

### RF016: Notificaciones
- El sistema debe enviar notificaciones in-app
- El sistema debe enviar emails según configuración
- El sistema debe permitir configuración de preferencias

### RF017: Búsqueda y Filtros
- El sistema debe implementar búsqueda global
- El sistema debe proveer filtros combinables
- El sistema debe mostrar resultados en tiempo real

---

## 8. Requisitos No Funcionales

### RNF001: Rendimiento
- Tiempo de carga inicial: < 3 segundos
- Tiempo de respuesta de búsquedas: < 500ms
- Soporte para 1000 usuarios concurrentes
- Carga de imágenes progresiva

### RNF002: Seguridad
- Contraseñas hasheadas (bcrypt, salt rounds: 10)
- Comunicación HTTPS obligatoria
- Tokens JWT con expiración
- Validación de inputs (prevención SQL injection, XSS)
- Rate limiting en login (5 intentos / 15 minutos)
- CORS configurado apropiadamente
- Sanitización de datos

### RNF003: Escalabilidad
- Arquitectura serverless o containerizada
- Base de datos con índices optimizados
- Cache de consultas frecuentes (Redis)
- CDN para contenido estático
- Paginación en listados (50 ítems por página)

### RNF004: Disponibilidad
- Uptime: 99.5%
- Backups automáticos diarios
- Recuperación ante desastres < 4 horas
- Monitoreo 24/7

### RNF005: Usabilidad
- Interfaz intuitiva, mínima curva de aprendizaje
- Diseño consistente en toda la aplicación
- Accesibilidad WCAG 2.1 AA
- Soporte multi-idioma (ES inicialmente, EN futuro)
- Tooltips y ayuda contextual

### RNF006: Compatibilidad
- Navegadores: Chrome 90+, Firefox 88+, Safari 14+, Edge 90+
- Sistemas operativos: Windows 10+, macOS 10.15+, Linux (Ubuntu 20+)
- Móviles: iOS 13+, Android 10+

### RNF007: Mantenibilidad
- Código documentado (JSDoc/TSDoc)
- Tests unitarios (coverage > 70%)
- Tests de integración
- CI/CD pipeline
- Logs estructurados
- Versionado semántico

### RNF008: Portabilidad
- Independencia de plataforma
- Datos exportables en formatos estándar
- API REST documentada (OpenAPI/Swagger)

### RNF009: Conformidad Legal
- Cumplimiento GDPR / Ley de Protección de Datos
- Política de privacidad clara
- Términos y condiciones
- Consentimiento para datos de menores
- Derecho al olvido

### RNF010: Auditabilidad
- Log de todas las operaciones críticas
- Registro de cambios en datos sensibles
- Trazabilidad de acciones por usuario
- Retención de logs: 1 año

---

## 9. Consideraciones de UI/UX

### 9.1 Principios de Diseño

#### Claridad
- Lenguaje claro y directo
- Iconografía descriptiva
- Jerarquía visual clara
- Feedback inmediato de acciones

#### Consistencia
- Colores corporativos de la escuela
- Tipografía uniforme
- Espaciado consistente
- Comportamientos predecibles

#### Eficiencia
- Acceso rápido a funciones frecuentes
- Atajos de teclado
- Búsqueda global
- Navegación por breadcrumbs

### 9.2 Paleta de Colores Sugerida

**Primarios**:
- Verde Fútbol: #00A651 (acciones positivas, confirmaciones)
- Azul Escuela: #0066CC (enlaces, información)
- Amarillo Tarjeta: #FFD700 (advertencias)
- Rojo Tarjeta: #DC3545 (errores, acciones críticas)

**Secundarios**:
- Gris Oscuro: #333333 (texto principal)
- Gris Medio: #666666 (texto secundario)
- Gris Claro: #F5F5F5 (fondos)
- Blanco: #FFFFFF (contenido)

**Estados**:
- Success: #28A745
- Info: #17A2B8
- Warning: #FFC107
- Danger: #DC3545

### 9.3 Tipografía

**Fuente Principal**: 
- Roboto o Inter (sans-serif, excelente legibilidad)

**Jerarquía**:
- H1: 32px, bold
- H2: 24px, bold
- H3: 20px, semibold
- H4: 18px, medium
- Body: 16px, regular
- Small: 14px, regular
- Caption: 12px, regular

### 9.4 Iconografía

**Librería sugerida**: 
- Material Icons o Font Awesome

**Iconos por módulo**:
- 🏠 Resumen: Home
- 🚨 Emergencias: Alert / Warning
- 👥 Recursos Humanos: People
- 👤 Alumno: Person
- 📋 Alineaciones: Sports Soccer
- 💰 Finanzas: Attach Money
- ✅ Asistencias: Check Circle
- 🎯 Objetivos: Target
- 📊 Evaluaciones: Assessment
- 🏆 Campeonatos: EmojiEvents
- 📦 Equipamiento: Inventory
- 📅 Calendario: Event

### 9.5 Componentes UI

#### Formularios
- Labels claros encima de inputs
- Placeholders descriptivos
- Validación en tiempo real
- Mensajes de error cerca del campo
- Botones de acción alineados a la derecha
- Loading states en submissions

#### Tablas
- Headers fijos en scroll
- Ordenamiento por columnas
- Paginación con indicador de página
- Acciones por fila (hover)
- Responsive: scroll horizontal en móvil
- Zebra striping para legibilidad

#### Modales/Diálogos
- Fondo oscurecido (overlay)
- Centrado en viewport
- Botón de cerrar (X) visible
- Acciones claras (Cancelar / Confirmar)
- Responsive: fullscreen en móvil

#### Navegación
- Sidebar colapsable
- Breadcrumbs para ubicación
- Menú de usuario (perfil, logout)
- Notificaciones badge

### 9.6 Responsive Breakpoints

```css
/* Mobile */
@media (max-width: 767px) {
  - Menú hamburguesa
  - Sidebar fullscreen overlay
  - Tablas con scroll horizontal
  - Formularios en una columna
}

/* Tablet */
@media (min-width: 768px) and (max-width: 1023px) {
  - Sidebar colapsada por defecto
  - Grids de 2 columnas
}

/* Desktop */
@media (min-width: 1024px) {
  - Sidebar expandida
  - Grids de 3-4 columnas
  - Tooltips en hover
}

/* Large Desktop */
@media (min-width: 1440px) {
  - Mayor espaciado
  - Contenido centrado con max-width
}
```

### 9.7 Interacciones y Animaciones

**Principios**:
- Animaciones sutiles (200-300ms)
- Easing natural (ease-in-out)
- Loading spinners en operaciones > 1s
- Transiciones suaves entre vistas

**Feedback visual**:
- Hover states en elementos clickeables
- Active states en botones
- Focus states accesibles
- Success/Error toasts
- Progress indicators para procesos largos

### 9.8 Accesibilidad

**WCAG 2.1 AA**:
- Contraste mínimo 4.5:1 para texto
- Navegación por teclado completa
- ARIA labels en elementos interactivos
- Alt text en imágenes
- Formularios con labels asociados
- Skip links
- Focus visible
- Tamaño mínimo de touch targets: 44x44px

---

## 10. Especificaciones Técnicas

### 10.1 Stack Tecnológico Recomendado

#### Frontend
**Framework**: Next.js 14+ (App Router)
- Razones:
  - SSR/SSG para performance
  - Routing file-based
  - API routes integradas
  - Image optimization
  - TypeScript first-class support

**UI Library**: 
- React 18+
- TypeScript 5+

**Componentes**:
- shadcn/ui (componentes accesibles, customizables)
- Radix UI (primitivos sin estilo)
- Tailwind CSS (utility-first styling)

**Gestión de Estado**:
- Zustand o Jotai (estado global simple)
- React Query / TanStack Query (estado del servidor)

**Formularios**:
- React Hook Form (performance)
- Zod (validación de esquemas)

**Gráficos**:
- Recharts o Chart.js (gráficos de finanzas, evaluaciones)
- React-Beautiful-DND (drag & drop para alineaciones)

#### Backend/Base de Datos
**Base de Datos**: PostgreSQL 15+
- Razones:
  - Relacional (perfecto para este modelo)
  - JSONB para campos flexibles
  - Performance excelente
  - Maduro y confiable

**ORM**: Prisma
- Type-safe
- Migraciones automáticas
- Prisma Studio para debugging

**Alternativas**:
- Supabase (PostgreSQL + Auth + Storage + Edge Functions)
- Neon (PostgreSQL serverless)

#### Autenticación
- NextAuth.js (múltiples estrategias)
- O implementación custom con JWT

#### Storage
- AWS S3 / Cloudflare R2 (fotos, documentos)
- Vercel Blob (alternativa integrada)

#### Hosting
- Vercel (óptimo para Next.js)
- Railway / Render (alternativas)

### 10.2 Estructura de la Base de Datos (Prisma Schema)

```prisma
// Modelo simplificado - Expandir según necesidad

generator client {
  provider = "prisma-client-js"
}

datasource db {
  provider = "postgresql"
  url      = env("DATABASE_URL")
}

model Escuela {
  id              String   @id @default(cuid())
  nombre          String
  direccion       Json
  telefono        String
  email           String
  logo            String?
  fechaCreacion   DateTime @default(now())
  activa          Boolean  @default(true)
  configuracion   Json
  
  usuarios        Usuario[]
  eventos         Evento[]
  campeonatos     Campeonato[]
  equipamientos   Equipamiento[]
  registrosFinan  RegistroFinanciero[]
}

enum RolUsuario {
  COORDINADOR
  PROFESOR
  NO_PROFESOR
  ALUMNO
}

model Usuario {
  id              String      @id @default(cuid())
  escuelaId       String
  escuela         Escuela     @relation(fields: [escuelaId], references: [id])
  
  rut             String      @unique
  nombres         String
  apellidos       String
  nombreCorto     String
  fechaNacimiento DateTime
  telefono        String[]
  email           String[]
  direccion       Json
  foto            String?
  rol             RolUsuario
  clave           String // Hash
  activo          Boolean     @default(true)
  fechaIngreso    DateTime    @default(now())
  
  // Datos específicos según rol (JSON para flexibilidad)
  datosEspecificos Json?
  
  // Relaciones
  alumno          Alumno?
  profesor        Profesor?
  noProfesor      NoProfesor?
  
  @@index([escuelaId, rol])
  @@index([rut])
}

model Alumno {
  id                          String   @id @default(cuid())
  usuarioId                   String   @unique
  usuario                     Usuario  @relation(fields: [usuarioId], references: [id])
  
  apodo                       String?
  categoria                   String
  apoderadoId                 String
  apoderado                   Apoderado @relation(fields: [apoderadoId], references: [id])
  
  caracteristicasFisicas      Json
  caracteristicasPosicionales Json
  datosSalud                  Json
  modalidadPago               String
  estadoPago                  Json
  puntajeDeportivo            Int      @default(0)
  
  // Relaciones
  evaluacionesFisicas         EvaluacionFisica[]
  evaluacionesDeportivas      EvaluacionDeportiva[]
  objetivos                   ObjetivoIndividual[]
  asistencias                 Asistencia[]
  
  @@index([categoria])
  @@index([apoderadoId])
}

model Apoderado {
  id                 String   @id @default(cuid())
  usuarioId          String?
  nombres            String
  apellidos          String
  rut                String   @unique
  fechaNacimiento    DateTime
  direccion          Json
  telefono           String[]
  email              String[]
  relacionConAlumno  String
  otroContacto       Json?
  
  alumnosACargo      Alumno[]
  
  @@index([rut])
}

model Profesor {
  id                          String   @id @default(cuid())
  usuarioId                   String   @unique
  usuario                     Usuario  @relation(fields: [usuarioId], references: [id])
  
  categoriasACargo            String[]
  datosAcademicos             Json
  contactoEmergencia          Json
  centroSalud                 Json
  asistenciaEntrenamientos    Int      @default(0)
  asistenciaAmistosos         Int      @default(0)
  asistenciaCampeonatos       Int      @default(0)
  
  // Relaciones
  evaluacionesFisicas         EvaluacionFisica[]
  evaluacionesDeportivas      EvaluacionDeportiva[]
  objetivos                   ObjetivoIndividual[]
}

model NoProfesor {
  id                          String   @id @default(cuid())
  usuarioId                   String   @unique
  usuario                     Usuario  @relation(fields: [usuarioId], references: [id])
  
  cargo                       String
  contactoEmergencia          Json
  centroSalud                 Json
  asistenciaEntrenamientos    Int      @default(0)
  asistenciaAmistosos         Int      @default(0)
  asistenciaCampeonatos       Int      @default(0)
}

enum TipoEvento {
  ENTRENAMIENTO
  AMISTOSO
  CAMPEONATO
}

enum EstadoEvento {
  PROGRAMADO
  EN_CURSO
  FINALIZADO
  CANCELADO
}

model Evento {
  id             String        @id @default(cuid())
  escuelaId      String
  escuela        Escuela       @relation(fields: [escuelaId], references: [id])
  
  tipo           TipoEvento
  descripcion    String
  fecha          DateTime
  hora           String
  lugar          String?
  categorias     String[]
  configuracion  Json
  creadorId      String
  estado         EstadoEvento  @default(PROGRAMADO)
  
  // Relaciones
  asistencias    Asistencia[]
  alineacion     Alineacion?
  
  @@index([escuelaId, fecha])
  @@index([tipo, estado])
}

model Asistencia {
  id             String   @id @default(cuid())
  eventoId       String
  evento         Evento   @relation(fields: [eventoId], references: [id])
  usuarioId      String?  // Null si es invitado
  alumno         Alumno?  @relation(fields: [usuarioId], references: [id])
  
  presente       Boolean
  fecha          DateTime @default(now())
  pagoRegistrado Json?
  esInvitado     Boolean  @default(false)
  datosInvitado  Json?
  
  @@index([eventoId])
  @@index([usuarioId])
}

model EvaluacionFisica {
  id                      String   @id @default(cuid())
  alumnoId                String
  alumno                  Alumno   @relation(fields: [alumnoId], references: [id])
  evaluadorId             String
  evaluador               Profesor @relation(fields: [evaluadorId], references: [id])
  
  fecha                   DateTime @default(now())
  testAgilidad            Json
  testVelocidad15m        Json
  testSaltabilidadVertical Json
  testSaltoHorizontal     Json
  puntajeTotal            Int
  observaciones           String?
  
  @@index([alumnoId, fecha])
}

model EvaluacionDeportiva {
  id                    String   @id @default(cuid())
  alumnoId              String
  alumno                Alumno   @relation(fields: [alumnoId], references: [id])
  evaluadorId           String
  evaluador             Profesor @relation(fields: [evaluadorId], references: [id])
  
  fecha                 DateTime @default(now())
  criterios             Json     // tecnica, fuerza, ataque, defensa, resistencia, velocidad
  puntajeTotal          Float
  posicionesPreferentes String[]
  observaciones         String?
  
  @@index([alumnoId, fecha])
}

enum TipoObjetivo {
  TACTICO
  TECNICO
  PSICOLOGICO
}

model ObjetivoIndividual {
  id                    String       @id @default(cuid())
  alumnoId              String
  alumno                Alumno       @relation(fields: [alumnoId], references: [id])
  profesorId            String
  profesor              Profesor     @relation(fields: [profesorId], references: [id])
  
  tipo                  TipoObjetivo
  objetivoFinal         String
  objetivoInicial       String
  objetivosIntermedios  String[]
  fechaCreacion         DateTime     @default(now())
  fechaActualizacion    DateTime     @updatedAt
  progreso              Int          @default(0)
  completado            Boolean      @default(false)
  
  @@index([alumnoId, tipo])
}

model Alineacion {
  id                  String   @id @default(cuid())
  eventoId            String   @unique
  evento              Evento   @relation(fields: [eventoId], references: [id])
  creadorId           String
  tipo                String
  tipoCancha          String
  jugadoresPorLado    Int
  formacion           String
  equipos             Json?
  titulares           Json?
  suplentes           Json?
  considerarAsistencia Boolean @default(false)
  fechaCreacion       DateTime @default(now())
}

model Campeonato {
  id             String   @id @default(cuid())
  escuelaId      String
  escuela        Escuela  @relation(fields: [escuelaId], references: [id])
  
  nombre         String
  categoria      String
  fechaInicio    DateTime
  fechaFin       DateTime
  organizador    String
  plantel        Json
  partidos       PartidoCampeonato[]
  activo         Boolean  @default(true)
  
  @@index([escuelaId, activo])
}

model PartidoCampeonato {
  id             String      @id @default(cuid())
  campeonatoId   String
  campeonato     Campeonato  @relation(fields: [campeonatoId], references: [id])
  
  fecha          DateTime
  rival          String
  resultado      Json?
  estadisticas   Json
  
  @@index([campeonatoId, fecha])
}

enum TipoTransaccion {
  INGRESO
  EGRESO
}

model RegistroFinanciero {
  id             String           @id @default(cuid())
  escuelaId      String
  escuela        Escuela          @relation(fields: [escuelaId], references: [id])
  
  tipo           TipoTransaccion
  categoria      String
  concepto       String
  monto          Float
  fecha          DateTime
  mes            Int
  ano            Int
  eventoId       String?
  alumnoId       String?
  usuarioId      String?
  metodoPago     String?
  comprobante    String?
  registradoPor  String
  
  @@index([escuelaId, fecha])
  @@index([tipo, categoria])
}

model Equipamiento {
  id                 String   @id @default(cuid())
  escuelaId          String
  escuela            Escuela  @relation(fields: [escuelaId], references: [id])
  
  tipo               String
  descripcion        String
  cantidad           Int
  estado             String
  fechaAdquisicion   DateTime
  costo              Float
  ubicacion          String?
  asignaciones       Json?
  
  @@index([escuelaId, tipo])
}
```

### 10.3 API Routes (Next.js)

**Estructura de carpetas** (App Router):
```
app/
├── api/
│   ├── auth/
│   │   ├── login/route.ts
│   │   ├── logout/route.ts
│   │   └── session/route.ts
│   ├── usuarios/
│   │   ├── route.ts (GET all, POST create)
│   │   └── [id]/route.ts (GET, PUT, DELETE)
│   ├── alumnos/
│   │   ├── route.ts
│   │   ├── [id]/route.ts
│   │   └── [id]/
│   │       ├── evaluaciones/route.ts
│   │       ├── objetivos/route.ts
│   │       └── asistencias/route.ts
│   ├── eventos/
│   │   ├── route.ts
│   │   └── [id]/
│   │       ├── route.ts
│   │       └── asistencias/route.ts
│   ├── finanzas/
│   │   ├── route.ts
│   │   └── reportes/route.ts
│   ├── campeonatos/
│   │   ├── route.ts
│   │   └── [id]/
│   │       ├── route.ts
│   │       └── partidos/route.ts
│   └── ...
```

**Ejemplo de ruta**:
```typescript
// app/api/alumnos/route.ts
import { NextRequest, NextResponse } from 'next/server';
import { prisma } from '@/lib/prisma';
import { getSession } from '@/lib/auth';

export async function GET(request: NextRequest) {
  const session = await getSession(request);
  
  if (!session) {
    return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
  }
  
  const { searchParams } = new URL(request.url);
  const categoria = searchParams.get('categoria');
  
  const alumnos = await prisma.alumno.findMany({
    where: {
      ...(categoria && { categoria }),
      usuario: { escuelaId: session.escuelaId }
    },
    include: {
      usuario: true,
      apoderado: true
    }
  });
  
  return NextResponse.json(alumnos);
}

export async function POST(request: NextRequest) {
  const session = await getSession(request);
  
  if (!session || !['COORDINADOR', 'PROFESOR'].includes(session.rol)) {
    return NextResponse.json({ error: 'Forbidden' }, { status: 403 });
  }
  
  const data = await request.json();
  
  // Validación con Zod
  const validated = alumnoSchema.parse(data);
  
  const alumno = await prisma.alumno.create({
    data: {
      ...validated,
      usuario: {
        create: {
          escuelaId: session.escuelaId,
          ...validated.usuario
        }
      }
    }
  });
  
  return NextResponse.json(alumno, { status: 201 });
}
```

### 10.4 Estructura del Proyecto Frontend

```
src/
├── app/
│   ├── (auth)/
│   │   ├── login/
│   │   └── layout.tsx
│   ├── (dashboard)/
│   │   ├── layout.tsx (sidebar, header)
│   │   ├── page.tsx (resumen)
│   │   ├── emergencias/
│   │   │   └── page.tsx
│   │   ├── alumnos/
│   │   │   ├── page.tsx (lista)
│   │   │   └── [id]/
│   │   │       └── page.tsx (detalle)
│   │   ├── alineaciones/
│   │   ├── finanzas/
│   │   ├── asistencias/
│   │   ├── evaluaciones/
│   │   ├── objetivos/
│   │   ├── campeonatos/
│   │   ├── equipamiento/
│   │   └── calendario/
│   └── api/ (como se describió arriba)
├── components/
│   ├── ui/ (shadcn/ui components)
│   │   ├── button.tsx
│   │   ├── input.tsx
│   │   ├── table.tsx
│   │   ├── modal.tsx
│   │   └── ...
│   ├── layout/
│   │   ├── Sidebar.tsx
│   │   ├── Header.tsx
│   │   ├── Footer.tsx
│   │   └── Breadcrumbs.tsx
│   ├── forms/
│   │   ├── AlumnoForm.tsx
│   │   ├── EventoForm.tsx
│   │   └── ...
│   ├── cards/
│   │   ├── AlumnoCard.tsx
│   │   ├── StatsCard.tsx
│   │   └── ...
│   └── modules/
│       ├── emergencias/
│       ├── alineaciones/
│       │   ├── CanchaView.tsx
│       │   ├── JugadorDraggable.tsx
│       │   └── FormacionSelector.tsx
│       └── ...
├── lib/
│   ├── prisma.ts
│   ├── auth.ts
│   ├── api.ts (API client)
│   ├── utils.ts
│   └── validations/ (Zod schemas)
│       ├── alumno.ts
│       ├── evento.ts
│       └── ...
├── hooks/
│   ├── useAuth.ts
│   ├── useAlumnos.ts
│   ├── useEventos.ts
│   └── ...
├── types/
│   ├── index.ts
│   ├── alumno.ts
│   ├── usuario.ts
│   └── ...
├── styles/
│   └── globals.css
└── middleware.ts (auth middleware)
```

### 10.5 Seguridad

#### Autenticación
```typescript
// lib/auth.ts
import { SignJWT, jwtVerify } from 'jose';
import bcrypt from 'bcryptjs';

export async function hashPassword(password: string): Promise<string> {
  return bcrypt.hash(password, 10);
}

export async function verifyPassword(password: string, hash: string): Promise<boolean> {
  return bcrypt.compare(password, hash);
}

export async function createToken(payload: any): Promise<string> {
  const secret = new TextEncoder().encode(process.env.JWT_SECRET!);
  
  return new SignJWT(payload)
    .setProtectedHeader({ alg: 'HS256' })
    .setIssuedAt()
    .setExpirationTime('24h')
    .sign(secret);
}

export async function verifyToken(token: string) {
  try {
    const secret = new TextEncoder().encode(process.env.JWT_SECRET!);
    const { payload } = await jwtVerify(token, secret);
    return payload;
  } catch {
    return null;
  }
}
```

#### Middleware
```typescript
// middleware.ts
import { NextRequest, NextResponse } from 'next/server';
import { verifyToken } from '@/lib/auth';

export async function middleware(request: NextRequest) {
  const token = request.cookies.get('token')?.value;
  
  if (!token) {
    return NextResponse.redirect(new URL('/login', request.url));
  }
  
  const payload = await verifyToken(token);
  
  if (!payload) {
    return NextResponse.redirect(new URL('/login', request.url));
  }
  
  // Verificar permisos según ruta y rol
  const { pathname } = request.nextUrl;
  const rol = payload.rol as string;
  
  if (!hasPermission(pathname, rol)) {
    return NextResponse.redirect(new URL('/unauthorized', request.url));
  }
  
  return NextResponse.next();
}

export const config = {
  matcher: [
    '/emergencias/:path*',
    '/alumnos/:path*',
    '/finanzas/:path*',
    // ... otras rutas protegidas
  ],
};

function hasPermission(pathname: string, rol: string): boolean {
  // Implementar lógica de permisos según tabla de matriz de permisos
  // ...
}
```

### 10.6 Testing

#### Tests Unitarios (Jest + React Testing Library)
```typescript
// __tests__/components/AlumnoCard.test.tsx
import { render, screen } from '@testing-library/react';
import AlumnoCard from '@/components/cards/AlumnoCard';

describe('AlumnoCard', () => {
  const mockAlumno = {
    id: '1',
    nombres: 'Juan',
    apellidos: 'Pérez',
    apodo: 'Juanito',
    categoria: '2010',
    puntajeDeportivo: 75,
  };
  
  it('renders alumno information', () => {
    render(<AlumnoCard alumno={mockAlumno} />);
    
    expect(screen.getByText('Juan Pérez')).toBeInTheDocument();
    expect(screen.getByText('Juanito')).toBeInTheDocument();
    expect(screen.getByText('2010')).toBeInTheDocument();
  });
  
  it('displays puntaje deportivo', () => {
    render(<AlumnoCard alumno={mockAlumno} />);
    
    expect(screen.getByText('75')).toBeInTheDocument();
  });
});
```

#### Tests de Integración (Playwright)
```typescript
// e2e/login.spec.ts
import { test, expect } from '@playwright/test';

test.describe('Login Flow', () => {
  test('successful login as coordinador', async ({ page }) => {
    await page.goto('/login');
    
    await page.selectOption('select[name="escuela"]', 'escuela-test-id');
    await page.fill('input[name="rut"]', '12.345.678-9');
    await page.fill('input[name="password"]', 'password123');
    await page.click('button[type="submit"]');
    
    await expect(page).toHaveURL('/');
    await expect(page.locator('h1')).toContainText('Resumen');
  });
  
  test('failed login with wrong credentials', async ({ page }) => {
    await page.goto('/login');
    
    await page.selectOption('select[name="escuela"]', 'escuela-test-id');
    await page.fill('input[name="rut"]', '12.345.678-9');
    await page.fill('input[name="password"]', 'wrongpassword');
    await page.click('button[type="submit"]');
    
    await expect(page.locator('.error-message')).toContainText('Credenciales inválidas');
  });
});
```

### 10.7 Deployment

#### Variables de Entorno
```env
# .env
DATABASE_URL="postgresql://user:password@localhost:5432/escuela_futbol"
JWT_SECRET="tu-secreto-super-seguro-aqui"
NEXT_PUBLIC_API_URL="https://api.tudominio.com"

# AWS S3 / Storage
AWS_ACCESS_KEY_ID="..."
AWS_SECRET_ACCESS_KEY="..."
AWS_BUCKET_NAME="escuela-futbol-files"

# Email (opcional)
SMTP_HOST="smtp.gmail.com"
SMTP_PORT="587"
SMTP_USER="tu-email@gmail.com"
SMTP_PASSWORD="..."

# Otros
NODE_ENV="production"
```

#### Vercel Deployment
```bash
# Instalar Vercel CLI
npm i -g vercel

# Login
vercel login

# Deploy
vercel --prod

# Configurar variables de entorno en Vercel Dashboard
# https://vercel.com/dashboard/project/settings/environment-variables
```

#### Docker (alternativa)
```dockerfile
# Dockerfile
FROM node:18-alpine AS base

FROM base AS deps
RUN apk add --no-cache libc6-compat
WORKDIR /app
COPY package*.json ./
RUN npm ci

FROM base AS builder
WORKDIR /app
COPY --from=deps /app/node_modules ./node_modules
COPY . .
RUN npx prisma generate
RUN npm run build

FROM base AS runner
WORKDIR /app
ENV NODE_ENV production

RUN addgroup --system --gid 1001 nodejs
RUN adduser --system --uid 1001 nextjs

COPY --from=builder /app/public ./public
COPY --from=builder --chown=nextjs:nodejs /app/.next/standalone ./
COPY --from=builder --chown=nextjs:nodejs /app/.next/static ./.next/static

USER nextjs

EXPOSE 3000

ENV PORT 3000

CMD ["node", "server.js"]
```

```yaml
# docker-compose.yml
version: '3.8'

services:
  postgres:
    image: postgres:15
    restart: always
    environment:
      POSTGRES_USER: escuelafutbol
      POSTGRES_PASSWORD: password123
      POSTGRES_DB: escuela_futbol
    ports:
      - "5432:5432"
    volumes:
      - postgres-data:/var/lib/postgresql/data

  app:
    build: .
    restart: always
    ports:
      - "3000:3000"
    environment:
      DATABASE_URL: "postgresql://escuelafutbol:password123@postgres:5432/escuela_futbol"
      JWT_SECRET: "super-secret-jwt-key"
    depends_on:
      - postgres

volumes:
  postgres-data:
```

### 10.8 Monitoreo y Logging

#### Sentry (Error tracking)
```typescript
// sentry.client.config.ts
import * as Sentry from "@sentry/nextjs";

Sentry.init({
  dsn: process.env.NEXT_PUBLIC_SENTRY_DSN,
  tracesSampleRate: 1.0,
  environment: process.env.NODE_ENV,
});
```

#### Logging estructurado
```typescript
// lib/logger.ts
import pino from 'pino';

export const logger = pino({
  level: process.env.LOG_LEVEL || 'info',
  ...(process.env.NODE_ENV === 'production' && {
    transport: {
      target: 'pino-pretty',
    },
  }),
});

// Uso:
logger.info({ userId: '123', action: 'login' }, 'Usuario logged in');
logger.error({ error, userId: '123' }, 'Error al crear alumno');
```

---

## 11. Cronograma de Desarrollo (Estimado)

### Fase 1: Setup y Core (4 semanas)
- **Semana 1**: Setup proyecto, DB schema, autenticación
- **Semana 2**: Módulos base (Resumen, Login, Sidebar, Routing)
- **Semana 3**: Módulo Alumnos (CRUD completo)
- **Semana 4**: Módulo Profesores/No Profesores, Emergencias

### Fase 2: Funcionalidades Principales (6 semanas)
- **Semana 5-6**: Módulo Asistencias (tomar y ver)
- **Semana 7**: Módulo Finanzas (vista alumno y gestión básica)
- **Semana 8**: Módulo Evaluaciones (física y deportiva)
- **Semana 9**: Módulo Objetivos Individuales
- **Semana 10**: Módulo Alineaciones (drag & drop, generación automática)

### Fase 3: Funcionalidades Avanzadas (4 semanas)
- **Semana 11-12**: Módulo Campeonatos (completo)
- **Semana 13**: Módulo Equipamiento
- **Semana 14**: Módulo Calendario y Notificaciones

### Fase 4: Refinamiento y Testing (3 semanas)
- **Semana 15**: Tests unitarios y de integración
- **Semana 16**: Optimización de performance, accesibilidad
- **Semana 17**: UAT (User Acceptance Testing), bugfixes

### Fase 5: Deployment y Documentación (1 semana)
- **Semana 18**: Deploy a producción, documentación final, capacitación

**Total estimado**: 18 semanas (4.5 meses)

---

## 12. Consideraciones Adicionales

### 12.1 Escalabilidad Futura
- Multi-tenancy (múltiples escuelas en una instancia)
- API pública para integraciones
- App móvil nativa (React Native)
- Módulo de comunicación (chat profesor-apoderado)
- Integración con pasarelas de pago
- Sistema de reportes avanzados con BI

### 12.2 Mantenimiento
- Backups automáticos diarios
- Monitoreo de uptime (UptimeRobot, Pingdom)
- Plan de actualización de dependencias
- Soporte técnico (ticket system)

### 12.3 Cumplimiento Legal
- Política de privacidad
- Términos de servicio
- Consentimiento informado para menores
- Derecho a la portabilidad de datos
- Derecho al olvido

---

## 13. Glosario

- **Alumno**: Persona que asiste a la escuela de fútbol para aprender
- **Apoderado**: Responsable legal del alumno
- **Categoría**: Año de nacimiento del alumno (2010, 2011, etc.)
- **Coordinador**: Máxima autoridad de la escuela en el sistema
- **Evaluación Deportiva**: Valoración de habilidades futbolísticas (1-5)
- **Evaluación Física**: Tests de capacidades físicas (agilidad, velocidad, etc.)
- **Modalidad de Pago**: Forma en que el alumno paga (Matrícula, Mensual, etc.)
- **No Profesor**: Personal de apoyo que no imparte clases
- **Objetivos Individuales**: Metas personalizadas para cada alumno
- **Plantel**: Grupo de jugadores inscritos en un campeonato
- **Puntaje Deportivo**: Valor numérico de la evaluación deportiva
- **RUT**: Rol Único Tributario (número de identificación chileno)

---

## 14. Contacto y Soporte

**Autor del Manual**: Juan Daniel Arestizábal Guevara  
**Título**: DT Fútbol Profesional ATFA  
**Derechos**: © 2021, SOFTWARE Analytics Fútbol Escuelas de Fútbol  
**Registro**: Nº 2021-A-4659 / Departamento de Derechos Intelectuales  

---

**Documento generado**: Octubre 2025  
**Versión**: 1.0 - MVP  
**Estado**: Especificación Completa para Desarrollo  

---

*Este documento consolida toda la información de los archivos originales (Manual DOCX, Relaciones PPTX, MVP PPTX) en un formato estructurado para facilitar el desarrollo de la aplicación web con Next.js y PostgreSQL.*
