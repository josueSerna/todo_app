# todo_app

# ¿Que hace esta app?

Una aplicacion para gestionar tareas pendientes. Puedes **Crear**, **Editar**,**Ver detalles** y **Eliminar** tus tareas.


### 1. **TaskModel** - La estructura de una tarea
- title: El nombre de la tarea
- subtitle: Un resumen corto
- description: Detalles mas extensos
- creationDate: Cunado se creó
- editDate: Cuando se editó (se crea y actializa cada que se edita la tarea)

### 2. **HomeScreen** - Pantalla principal
- Muestra todas las tareas en una lista
- Botón "editar" para modificar la tarea
- Botón "Eliminar" para elimnar la tarea, pide confirmacion para eliminar
- Botón en la parte inferior derecha  para crear nuevas tareas

### 3. **FormScreen** - Crear o Editar
- Misma pantalla para crear y editar tareas
- Tiene 3 campos: titulo, subtitulo y descripcion(opcional)
- Los campos de titulo y subtitulo son obligatorios
- Valida antes de guardar

### 4. **DetailScreen** - Ver una tarea completa
- Muestra toda la informacion de la tarea
- Contiene botones para editar o eliminar


## 🔄 Cómo fluye la app
```
Abres la app
    ↓
Ves HomeScreen (lista de tareas)
    ├─ Presionas + → FormScreen (crear) → Vuelve a HomeScreen
    ├─ Presionas editar → FormScreen (editar) → Vuelve a HomeScreen
    ├─ Presionas eliminar → Pide confirmación → Elimina → Vuelve a HomeScreen
    └─ Tocas una tarea → DetailsScreen
            ├─ Editar → FormScreen → Vuelve a DetailsScreen
            └─ Eliminar → Pide confirmación → Vuelve a HomeScreen
```

## Importante

### Los datos desaparecen cuando la app se cierra
Las tareas solo se guardan en memoria. Una vez cerrada la app todo los datos desaparecen

### El formulario usa TextEditingController
- Se crea en `initState` (cuando la pantalla aparece)
- Se borra en `dispose` (cuando la pantalla desaparece)
- Esto evita que se dañe la memoria

## Información técnica

- **Flutter version**: 3.9.2 o superior
- **Language**: Español
- **Estado**: Usa `setState`