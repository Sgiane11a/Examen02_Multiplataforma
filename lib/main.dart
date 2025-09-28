import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mi Calendario Gianella',
      theme: ThemeData(
        primarySwatch: Colors.pink,
        fontFamily: 'Roboto',
      ),
      home: const CalendarioScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CalendarioScreen extends StatefulWidget {
  const CalendarioScreen({super.key});

  @override
  CalendarioScreenState createState() => CalendarioScreenState();
}

class CalendarioScreenState extends State<CalendarioScreen> {
  DateTime fechaSeleccionada = DateTime.now();
  DateTime mesActual = DateTime.now();
  Map<String, List<Evento>> eventos = {};

  @override
  void initState() {
    super.initState();
    _generarEventosEjemplo();
  }

  void _generarEventosEjemplo() {
    final fechasEjemplo = [
      {'dia': 2, 'titulo': 'Reunión de trabajo', 'desc': 'Presentación proyecto Q1', 'tarea': false},
      {'dia': 5, 'titulo': 'Cita médica', 'desc': 'Control rutinario', 'tarea': false},
      {'dia': 8, 'titulo': 'Comprar regalos', 'desc': 'Para cumpleaños de mamá', 'tarea': true},
      {'dia': 10, 'titulo': 'Yoga matutino', 'desc': 'Clase 7:00 AM', 'tarea': false},
      {'dia': 12, 'titulo': 'Terminar reporte', 'desc': 'Informe mensual ventas', 'tarea': true},
      {'dia': 15, 'titulo': 'Cena romántica', 'desc': 'Restaurante italiano', 'tarea': false},
      {'dia': 18, 'titulo': 'Llamar al dentista', 'desc': 'Agendar limpieza', 'tarea': true},
      {'dia': 20, 'titulo': 'Conferencia online', 'desc': 'Marketing Digital 2024', 'tarea': false},
      {'dia': 22, 'titulo': 'Día de spa', 'desc': 'Relajación y masajes', 'tarea': false},
      {'dia': 25, 'titulo': 'Revisar facturas', 'desc': 'Organizar finanzas', 'tarea': true},
      {'dia': 28, 'titulo': 'Salida con amigas', 'desc': 'Brunch dominical', 'tarea': false},
    ];

    for (var evento in fechasEjemplo) {
      String fechaKey = '${mesActual.year}-${mesActual.month}-${evento['dia']}';
      if (eventos[fechaKey] == null) {
        eventos[fechaKey] = [];
      }
      eventos[fechaKey]!.add(
        Evento(
          titulo: evento['titulo'] as String,
          descripcion: evento['desc'] as String,
          esTarea: evento['tarea'] as bool,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F3FF), 
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: const Text(
          'Mi Calendario 💜',
          style: TextStyle(
            color: Color(0xFF7C3AED), 
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildHeader(),
          _buildCalendar(),
          _buildEventsList(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _mostrarDialogoAgregarEvento,
        backgroundColor: const Color(0xFF8B5CF6), 
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF8B5CF6), Color(0xFFA855F7)], 
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF8B5CF6).withValues(alpha: 0.3),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () {
              setState(() {
                mesActual = DateTime(mesActual.year, mesActual.month - 1);
              });
            },
            icon: const Icon(Icons.chevron_left, color: Colors.white, size: 30),
          ),
          Text(
            '${_getNombreMes(mesActual.month)} ${mesActual.year}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          IconButton(
            onPressed: () {
              setState(() {
                mesActual = DateTime(mesActual.year, mesActual.month + 1);
              });
            },
            icon: const Icon(Icons.chevron_right, color: Colors.white, size: 30),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildDaysHeader(),
          const SizedBox(height: 10),
          _buildDaysGrid(),
        ],
      ),
    );
  }

  Widget _buildDaysHeader() {
    List<String> diasSemana = ['Lu', 'Ma', 'Mi', 'Ju', 'Vi', 'Sa', 'Do'];
    return Row(
      children: diasSemana.map((day) {
        return Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              day,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF7C3AED), 
                fontSize: 16,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDaysGrid() {
    int diasEnMes = DateTime(mesActual.year, mesActual.month + 1, 0).day;
    int primerDiaSemana = DateTime(mesActual.year, mesActual.month, 1).weekday;
    
    List<Widget> days = [];
    
    for (int i = 1; i < primerDiaSemana; i++) {
      days.add(Container());
    }
    
    int totalDias = diasEnMes < 30 ? 30 : diasEnMes;
    
    for (int day = 1; day <= totalDias; day++) {
      DateTime fecha = DateTime(mesActual.year, mesActual.month, day);
      String fechaKey = _getFechaKey(fecha);
      bool tieneEventos = eventos[fechaKey]?.isNotEmpty ?? false;
      bool esHoy = _esHoy(fecha);
      bool estaSeleccionado = _esMismaFecha(fecha, fechaSeleccionada);
      bool esDiaValido = day <= diasEnMes;
      
      days.add(
        GestureDetector(
          onTap: esDiaValido ? () {
            setState(() {
              fechaSeleccionada = fecha;
            });
          } : null,
          child: Container(
            margin: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: estaSeleccionado && esDiaValido
                  ? const Color(0xFF8B5CF6) 
                  : esHoy && esDiaValido
                      ? const Color(0xFFA855F7).withValues(alpha: 0.3) 
                      : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Stack(
              children: [
                Center(
                  child: Text(
                    esDiaValido ? '$day' : '',
                    style: TextStyle(
                      color: estaSeleccionado && esDiaValido
                          ? Colors.white 
                          : esHoy && esDiaValido
                              ? const Color(0xFF7C3AED)
                              : esDiaValido 
                                  ? Colors.black87
                                  : Colors.transparent,
                      fontWeight: (estaSeleccionado || esHoy) && esDiaValido
                          ? FontWeight.bold 
                          : FontWeight.normal,
                      fontSize: 16,
                    ),
                  ),
                ),
                if (tieneEventos && esDiaValido)
                  Positioned(
                    top: 4,
                    right: 4,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: estaSeleccionado 
                            ? Colors.white 
                            : const Color(0xFF8B5CF6), 
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
    }
    
    return GridView.count(
      shrinkWrap: true,
      crossAxisCount: 7,
      children: days,
    );
  }

  Widget _buildEventsList() {
    String fechaKey = _getFechaKey(fechaSeleccionada);
    List<Evento> eventosDelDia = eventos[fechaKey] ?? [];
    
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.event_note,
                  color: Color(0xFF8B5CF6), 
                  size: 24,
                ),
                const SizedBox(width: 8),
                Text(
                  'Eventos del ${fechaSeleccionada.day}/${fechaSeleccionada.month}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF7C3AED), 
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: eventosDelDia.isEmpty
                  ? const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.calendar_today_outlined,
                            size: 64,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 16),
                          Text(
                            'No hay eventos para este día',
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            '¡Presiona + para agregar uno!',
                            style: TextStyle(
                              color: Color(0xFF8B5CF6),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: eventosDelDia.length,
                      itemBuilder: (context, index) {
                        Evento evento = eventosDelDia[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: evento.esTarea
                                  ? const [Color(0xFFDDD6FE), Color(0xFFC4B5FD)] 
                                  : const [Color(0xFFE0E7FF), Color(0xFFC7D2FE)], 
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.08),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Icon(
                                evento.esTarea ? Icons.task_alt : Icons.event,
                                color: const Color(0xFF7C3AED),
                                size: 24,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      evento.titulo,
                                      style: const TextStyle(
                                        color: Color(0xFF5B21B6), 
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      evento.descripcion,
                                      style: const TextStyle(
                                        color: Color(0xFF7C3AED), 
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    eventosDelDia.removeAt(index);
                                    if (eventosDelDia.isEmpty) {
                                      eventos.remove(fechaKey);
                                    }
                                  });
                                },
                                icon: const Icon(
                                  Icons.delete_outline,
                                  color: Color(0xFF7C3AED), 
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  void _mostrarDialogoAgregarEvento() {
    TextEditingController tituloController = TextEditingController();
    TextEditingController descripcionController = TextEditingController();
    bool esTarea = false;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: Text(
                'Agregar ${esTarea ? "Tarea" : "Evento"}',
                style: const TextStyle(
                  color: Color(0xFF7C3AED), 
                  fontWeight: FontWeight.bold,
                ),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      const Text('Tipo: '),
                      Switch(
                        value: esTarea,
                        onChanged: (value) {
                          setDialogState(() {
                            esTarea = value;
                          });
                        },
                        activeColor: const Color(0xFF8B5CF6), 
                      ),
                      Text(esTarea ? 'Tarea' : 'Evento'),
                    ],
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: tituloController,
                    decoration: InputDecoration(
                      labelText: 'Título',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Color(0xFF8B5CF6)), 
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: descripcionController,
                    decoration: InputDecoration(
                      labelText: 'Descripción (opcional)',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Color(0xFF8B5CF6)), 
                      ),
                    ),
                    maxLines: 2,
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancelar'),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (tituloController.text.isNotEmpty) {
                      String fechaKey = _getFechaKey(fechaSeleccionada);
                      if (eventos[fechaKey] == null) {
                        eventos[fechaKey] = [];
                      }
                      eventos[fechaKey]!.add(
                        Evento(
                          titulo: tituloController.text,
                          descripcion: descripcionController.text,
                          esTarea: esTarea,
                        ),
                      );
                      setState(() {});
                      Navigator.pop(context);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF8B5CF6), 
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Agregar', style: TextStyle(color: Colors.white)),
                ),
              ],
            );
          },
        );
      },
    );
  }

  String _getNombreMes(int mes) {
    List<String> meses = [
      'Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo', 'Junio',
      'Julio', 'Agosto', 'Septiembre', 'Octubre', 'Noviembre', 'Diciembre'
    ];
    return meses[mes - 1];
  }

  String _getFechaKey(DateTime fecha) {
    return '${fecha.year}-${fecha.month}-${fecha.day}';
  }

  bool _esHoy(DateTime fecha) {
    DateTime hoy = DateTime.now();
    return fecha.year == hoy.year && 
           fecha.month == hoy.month && 
           fecha.day == hoy.day;
  }

  bool _esMismaFecha(DateTime fecha1, DateTime fecha2) {
    return fecha1.year == fecha2.year && 
           fecha1.month == fecha2.month && 
           fecha1.day == fecha2.day;
  }
}

class Evento {
  final String titulo;
  final String descripcion;
  final bool esTarea;

  Evento({
    required this.titulo,
    required this.descripcion,
    required this.esTarea,
  });
}