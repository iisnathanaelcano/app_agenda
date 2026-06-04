import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import '../models/tarea.dart';
import '../data/data_helper.dart';
import '../main.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  
  final TextEditingController _dialogController = TextEditingController();
  List<Tarea> _tareas = [];

  final Map<String, int> _opcionesColores = {
    'Azul Clásico': 0xFF2196F3,
    'Rosa Cutecore': 0xFFFF80AB,
    'Morado Mágico': 0xFF9C27B0,
    'Verde Menta': 0xFF00E676,
    'Amarillo Sol': 0xFFFFD700,
  };

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
    _cargarTareas();
  }

  @override
  void dispose() {
    _dialogController.dispose();
    super.dispose();
  }

  Future<void> _cargarTareas() async {
    try {
      final datos = await DatabaseHelper.instance.leerTodasLasTareas();
      setState(() {
        _tareas = datos;
      });
    } catch (e) {
      debugPrint("Error al cargar tareas: $e");
    }
  }

  List<Tarea> _getTareasDelDia(DateTime day) {
    return _tareas.where((tarea) {
      return tarea.fecha.year == day.year &&
             tarea.fecha.month == day.month &&
             tarea.fecha.day == day.day;
    }).toList();
  }

  Future<void> _conmutarTarea(Tarea tarea) async {
    tarea.completada = !tarea.completada;
    await DatabaseHelper.instance.actualizarTarea(tarea);
    _cargarTareas();
  }

  Future<void> _eliminarTarea(int id) async {
    await DatabaseHelper.instance.eliminarTarea(id);
    _cargarTareas();
  }

  void _mostrarDialogoNuevaTarea() {
    String materiaSeleccionada = 'General';
    String prioridadSeleccionada = 'Media';
    String tipoSeleccionado = 'Tarea';
    String colorNombreSeleccionado = 'Azul Clásico'; 

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Nueva Tarea'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: _dialogController,
                      decoration: const InputDecoration(
                        labelText: 'Nombre de la tarea',
                        hintText: 'Ej: Estudiar para examen',
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    // Dropdown Materia
                    DropdownButtonFormField<String>(
                      value: materiaSeleccionada,
                      decoration: const InputDecoration(labelText: 'Materia / Categoría'),
                      items: <String>['General', 'Sistemas', 'Inglés', 'Programación', 'Base de Datos']
                          .map((String value) => DropdownMenuItem<String>(
                                value: value,
                                child: Text(value),
                              ))
                          .toList(),
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          setDialogState(() => materiaSeleccionada = newValue);
                        }
                      },
                    ),
                    const SizedBox(height: 12),

                    // Dropdown Prioridad
                    DropdownButtonFormField<String>(
                      value: prioridadSeleccionada,
                      decoration: const InputDecoration(labelText: 'Prioridad'),
                      items: <String>['Alta', 'Media', 'Baja']
                          .map((String value) => DropdownMenuItem<String>(
                                value: value,
                                child: Text(value),
                              ))
                          .toList(),
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          setDialogState(() => prioridadSeleccionada = newValue);
                        }
                      },
                    ),
                    const SizedBox(height: 12),

                    // Dropdown Tipo
                    DropdownButtonFormField<String>(
                      value: tipoSeleccionado,
                      decoration: const InputDecoration(labelText: 'Tipo de Actividad'),
                      items: <String>['Tarea', 'Proyecto', 'Examen', 'Recordatorio']
                          .map((String value) => DropdownMenuItem<String>(
                                value: value,
                                child: Text(value),
                              ))
                          .toList(),
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          setDialogState(() => tipoSeleccionado = newValue);
                        }
                      },
                    ),
                    const SizedBox(height: 12),

                    DropdownButtonFormField<String>(
                      value: colorNombreSeleccionado,
                      decoration: const InputDecoration(labelText: 'Color del Marcador Estrella'),
                      items: _opcionesColores.keys
                          .map((String key) => DropdownMenuItem<String>(
                                value: key,
                                child: Row(
                                  children: [
                                    Icon(Icons.star, color: Color(_opcionesColores[key]!), size: 20),
                                    const SizedBox(width: 8),
                                    Text(key),
                                  ],
                                ),
                              ))
                          .toList(),
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          setDialogState(() => colorNombreSeleccionado = newValue);
                        }
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    _dialogController.clear();
                    Navigator.pop(context);
                  },
                  child: const Text('Cancelar'),
                ),
                ElevatedButton(
                  onPressed: () async {
                    if (_dialogController.text.isNotEmpty) {

                      int colorHex = _opcionesColores[colorNombreSeleccionado] ?? 0xFF2196F3;

                      final nueva = Tarea(
                        nombre: _dialogController.text,
                        fecha: _selectedDay ?? _focusedDay,
                        completada: false,
                        materia: materiaSeleccionada,
                        prioridad: prioridadSeleccionada,
                        tipoTarea: tipoSeleccionado,
                        colorEstrella: colorHex,
                      );

                      await DatabaseHelper.instance.insertarTarea(nueva);
                      _dialogController.clear();
                      
                      if (!context.mounted) return;
                      Navigator.pop(context);
                      _cargarTareas(); 
                    }
                  },
                  child: const Text('Guardar'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Color _obtenerColorPrioridad(String prioridad) {
    switch (prioridad) {
      case 'Alta':
        return Colors.red.shade400;
      case 'Baja':
        return Colors.green.shade400;
      case 'Media':
      default:
        return Colors.orange.shade400;
    }
  }

  @override
  Widget build(BuildContext context) {
    final tareasDelDia = _getTareasDelDia(_selectedDay ?? _focusedDay);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Agenda Académica'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              themeManager.isDarkMode ? Icons.wb_sunny : Icons.nightlight_round,
              color: themeManager.isDarkMode ? Colors.amber : Colors.blueGrey,
            ),
            tooltip: themeManager.isDarkMode ? 'Modo Claro' : 'Modo Oscuro',
            onPressed: () {
              setState(() {
                themeManager.toggleTheme();
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          TableCalendar(
            firstDay: DateTime.utc(2020, 1, 1),
            lastDay: DateTime.utc(2030, 12, 31),
            focusedDay: _focusedDay,
            calendarFormat: _calendarFormat,
            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              });
            },
            onFormatChanged: (format) {
              setState(() {
                _calendarFormat = format;
              });
            },
            onPageChanged: (focusedDay) {
              _focusedDay = focusedDay;
            },
            eventLoader: _getTareasDelDia,
            
            calendarBuilders: CalendarBuilders(
              // DÍA SELECCIONADO
              selectedBuilder: (context, day, focusedDay) {
                final tareasEseDia = _getTareasDelDia(day);
                Color colorEstrellaBase = tareasEseDia.isNotEmpty 
                    ? Color(tareasEseDia.first.colorEstrella)
                    : Theme.of(context).colorScheme.primary;

                return Stack(
                  alignment: Alignment.center,
                  children: [
                    Icon(
                      Icons.star,
                      size: 42,
                      color: colorEstrellaBase.withOpacity(0.4), // Opacidad suave para el fondo
                    ),
                    Text(
                      '${day.day}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).brightness == Brightness.dark 
                            ? Colors.white 
                            : Colors.blue.shade900,
                      ),
                    ),
                  ],
                );
              },

              // DÍA ACTUAL
              todayBuilder: (context, day, focusedDay) {
                final tareasEseDia = _getTareasDelDia(day);
                Color colorEstrellaBase = tareasEseDia.isNotEmpty 
                    ? Color(tareasEseDia.first.colorEstrella)
                    : Theme.of(context).colorScheme.primary;

                return Stack(
                  alignment: Alignment.center,
                  children: [
                    Icon(
                      Icons.star_border_rounded,
                      size: 42,
                      color: colorEstrellaBase, // Silueta de color sólido
                    ),
                    Text(
                      '${day.day}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).brightness == Brightness.dark 
                            ? Colors.white 
                            : Colors.black,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          const Divider(),
          
          // Lista de tareas del día seleccionado
          Expanded(
            child: tareasDelDia.isEmpty
                ? const Center(child: Text('No hay pendientes para este día.'))
                : ListView.builder(
                    itemCount: tareasDelDia.length,
                    itemBuilder: (context, index) {
                      final tarea = tareasDelDia[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        child: ListTile(
                          leading: Checkbox(
                            value: tarea.completada,
                            onChanged: (value) => _conmutarTarea(tarea),
                          ),
                          title: Text(
                            tarea.nombre,
                            style: TextStyle(
                              decoration: tarea.completada
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 4.0),
                            child: Wrap(
                              spacing: 6,
                              runSpacing: 4,
                              children: [
                                Chip(
                                  label: Text(tarea.materia, style: const TextStyle(fontSize: 11)),
                                  padding: EdgeInsets.zero,
                                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ),
                                Chip(
                                  backgroundColor: _obtenerColorPrioridad(tarea.prioridad).withOpacity(0.2),
                                  label: Text(
                                    tarea.prioridad, 
                                    style: TextStyle(fontSize: 11, color: _obtenerColorPrioridad(tarea.prioridad), fontWeight: FontWeight.bold)
                                  ),
                                  padding: EdgeInsets.zero,
                                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ),
                                Chip(
                                  label: Text(tarea.tipoTarea, style: const TextStyle(fontSize: 11)),
                                  padding: EdgeInsets.zero,
                                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ),
                              ],
                            ),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.star, color: Color(tarea.colorEstrella), size: 20),
                              const SizedBox(width: 8),
                              IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () => _eliminarTarea(tarea.id!),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _mostrarDialogoNuevaTarea,
        child: const Icon(Icons.add),
      ),
    );
  }
}