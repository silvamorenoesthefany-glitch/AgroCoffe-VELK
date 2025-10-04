// lib/screens/agenda_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/models/event.dart';

class AgendaScreen extends StatefulWidget {
  final DateTime selectedDay;
  final List<Event> events;
  final void Function(String title, String hour, String status) onAdd;

  const AgendaScreen({
    super.key,
    required this.selectedDay,
    required this.events,
    required this.onAdd,
  });

  @override
  State<AgendaScreen> createState() => _AgendaScreenState();
}

class _AgendaScreenState extends State<AgendaScreen> {
  late List<Event> _events;

  @override
  void initState() {
    super.initState();
    _events = List<Event>.from(widget.events)..sort((a, b) => a.hour.compareTo(b.hour));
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

  Future<void> _showAddDialog() async {
    final titleCtrl = TextEditingController();
    String pickedTime = '';
    String status = 'medium';

    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF2E5339),
          title: const Text('Agregar evento', style: TextStyle(color: Colors.white)),
          content: Column(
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
                  if (t != null) setState(() => pickedTime = t.format(context));
                },
                icon: const Icon(Icons.access_time, color: Color(0xFF5A2D1E)),
                label: Text(pickedTime.isEmpty ? 'Seleccionar hora' : pickedTime, style: const TextStyle(color: Color(0xFF5A2D1E))),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar', style: TextStyle(color: Colors.white70))),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF6D1A1A)),
              onPressed: () {
                if (titleCtrl.text.isNotEmpty && pickedTime.isNotEmpty) {
                  widget.onAdd(titleCtrl.text.trim(), pickedTime, status);
                  setState(() {
                    _events.add(Event(title: titleCtrl.text.trim(), hour: pickedTime, status: status));
                  });
                  Navigator.pop(context);
                }
              },
              child: const Text('Guardar', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.selectedDay;
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const Icon(Icons.calendar_month, color: Colors.white, size: 22),
            const SizedBox(width: 8),
            Text(
              'Agenda ${s.day}/${s.month}/${s.year}',
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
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
        child: ListView.builder(
          itemCount: 24,
          itemBuilder: (context, index) {
            final hourLabel = '${index.toString().padLeft(2, '0')}:00';
            final items = _events.where((e) => e.hour.startsWith(hourLabel.split(':')[0])).toList();
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Colors.white24))),
              child: Row(
                children: [
                  SizedBox(width: 70, child: Text(hourLabel, style: const TextStyle(color: Colors.white70))),
                  const SizedBox(width: 8),
                  Expanded(
                    child: items.isEmpty
                        ? const Text('')
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: items.map((e) {
                              return Container(
                                margin: const EdgeInsets.only(bottom: 6),
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                decoration: BoxDecoration(
                                  color: _statusColor(e.status).withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: _statusColor(e.status).withOpacity(0.6)),
                                ),
                                child: Row(
                                  children: [
                                    Container(width: 10, height: 10, decoration: BoxDecoration(color: _statusColor(e.status), shape: BoxShape.circle)),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(e.title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                                    ),
                                    Text(e.hour, style: const TextStyle(color: Colors.white70)),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFEBD8C3),
        onPressed: _showAddDialog,
        child: const Icon(Icons.add, color: Color(0xFF5A2D1E)),
      ),
    );
  }
}
