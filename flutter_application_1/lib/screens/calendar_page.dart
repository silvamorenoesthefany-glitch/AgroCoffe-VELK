// lib/screens/calendar_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/models/event.dart';
import 'package:table_calendar/table_calendar.dart';
import 'agenda_screen.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  final Map<DateTime, List<Event>> _events = {};

  List<Event> _getEventsForDay(DateTime day) {
    return _events[DateTime(day.year, day.month, day.day)] ?? [];
  }

  void _addEvent(DateTime day, String title, String hour, String status) {
    final key = DateTime(day.year, day.month, day.day);
    final e = Event(title: title, hour: hour, status: status);
    setState(() {
      _events.putIfAbsent(key, () => []);
      _events[key]!.add(e);
    });
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'urgent':
        return Colors.red;
      case 'medium':
        return Colors.orange;
      case 'long':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  Widget _legendDot(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 10, height: 10, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.white)),
      ],
    );
  }

  void _showAddEventDialogForSelectedDay(DateTime day) async {
    final titleCtrl = TextEditingController();
    String pickedTime = '';
    String selectedStatus = 'medium';

    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF2E5339),
          title: const Text('Agregar evento', style: TextStyle(color: Colors.white)),
          content: StatefulBuilder(builder: (context, setInner) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleCtrl,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    labelText: 'Título',
                    labelStyle: TextStyle(color: Colors.white),
                    enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.white54)),
                    focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.white)),
                  ),
                ),
                const SizedBox(height: 8),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFEBD8C3)),
                  onPressed: () async {
                    final t = await showTimePicker(context: context, initialTime: TimeOfDay.now());
                    if (t != null) setInner(() => pickedTime = t.format(context));
                  },
                  icon: const Icon(Icons.access_time, color: Color(0xFF5A2D1E)),
                  label: Text(
                    pickedTime.isEmpty ? 'Seleccionar hora' : pickedTime,
                    style: const TextStyle(color: Color(0xFF5A2D1E)),
                  ),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  value: selectedStatus,
                  dropdownColor: const Color(0xFF2E5339),
                  items: const [
                    DropdownMenuItem(value: 'urgent', child: Text('Próximo a vencer', style: TextStyle(color: Colors.white))),
                    DropdownMenuItem(value: 'medium', child: Text('Tiempo mediano', style: TextStyle(color: Colors.white))),
                    DropdownMenuItem(value: 'long', child: Text('Aún falta mucho', style: TextStyle(color: Colors.white))),
                  ],
                  onChanged: (v) => setInner(() => selectedStatus = v ?? 'medium'),
                  decoration: const InputDecoration(
                    labelText: 'Estado',
                    labelStyle: TextStyle(color: Colors.white),
                    enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.white54)),
                    focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.white)),
                  ),
                ),
              ],
            );
          }),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar', style: TextStyle(color: Colors.white70)),
            ),
            ElevatedButton(
              onPressed: () {
                if (titleCtrl.text.isNotEmpty && pickedTime.isNotEmpty) {
                  _addEvent(day, titleCtrl.text.trim(), pickedTime, selectedStatus);
                  Navigator.pop(context);
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF6D1A1A)),
              child: const Text('Guardar', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final legend = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _legendDot(Colors.red, 'Próximo a vencer'),
          _legendDot(Colors.orange, 'Tiempo mediano'),
          _legendDot(Colors.blue, 'Aún falta mucho'),
        ],
      ),
    );

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: const [
            Icon(Icons.coffee, color: Colors.white, size: 22),
            SizedBox(width: 8),
            Text(
              'coffe   VELK',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ],
        ),
        centerTitle: false,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF6D1A1A), Color(0xFF5A2D1E)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Container(
        color: const Color(0xFF2E5339),
        child: Column(
          children: [
            legend,
            TableCalendar<Event>(
              firstDay: DateTime.utc(2020, 1, 1),
              lastDay: DateTime.utc(2035, 12, 31),
              focusedDay: _focusedDay,
              selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
              calendarFormat: CalendarFormat.month,
              eventLoader: _getEventsForDay,
              onDaySelected: (selectedDay, focusedDay) {
                setState(() {
                  _selectedDay = selectedDay;
                  _focusedDay = focusedDay;
                });
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => AgendaScreen(
                      selectedDay: selectedDay,
                      events: List<Event>.from(_getEventsForDay(selectedDay)),
                      onAdd: (title, hour, status) => _addEvent(selectedDay, title, hour, status),
                    ),
                  ),
                );
              },
              headerStyle: const HeaderStyle(
                titleCentered: true,
                formatButtonVisible: false,
                titleTextStyle: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                leftChevronIcon: Icon(Icons.chevron_left, color: Colors.white),
                rightChevronIcon: Icon(Icons.chevron_right, color: Colors.white),
              ),
              daysOfWeekStyle: const DaysOfWeekStyle(
                weekdayStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                weekendStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
              calendarStyle: CalendarStyle(
                defaultTextStyle: const TextStyle(color: Colors.white),
                weekendTextStyle: const TextStyle(color: Colors.white),
                todayDecoration: BoxDecoration(color: Colors.green[700], borderRadius: BorderRadius.circular(8)),
                selectedDecoration: BoxDecoration(color: Color(0xFF6D1A1A), borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFEBD8C3), // beige
        onPressed: () {
          final day = _selectedDay ?? DateTime.now();
          _showAddEventDialogForSelectedDay(day);
        },
        child: const Icon(Icons.add, color: Color(0xFF5A2D1E)), // café
      ),
    );
  }
}
