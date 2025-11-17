// TODO Implement this library.import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:uuid/uuid.dart';

import '../../core/theme/app_colors.dart';
import '../../models/agenda_event.dart';
import '../../repositories/agenda_repository.dart';

class AgendaPage extends StatefulWidget {
  const AgendaPage({super.key});

  @override
  State<AgendaPage> createState() => _AgendaPageState();
}

class _AgendaPageState extends State<AgendaPage> {
  DateTime _focusedDay = DateTime.now();
  DateTime _selectedDay = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Agenda'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        onPressed: () => _openAddDialog(context),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: Column(
          children: [
            TableCalendar(
              firstDay: DateTime.utc(2019, 1, 1),
              lastDay: DateTime.utc(2099, 12, 31),
              focusedDay: _focusedDay,
              selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
              onDaySelected: (sel, foc) => setState(() { _selectedDay = sel; _focusedDay = foc; }),
              headerStyle: const HeaderStyle(formatButtonVisible: false, titleCentered: true),
              calendarStyle: const CalendarStyle(todayDecoration: BoxDecoration(color: Colors.transparent), selectedDecoration: BoxDecoration(color: Colors.transparent)),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: uid == null
                  ? const Center(child: Text('Non connecté'))
                  : StreamBuilder<List<AgendaEvent>>(
                      stream: AgendaRepository.instance.watchEventsForDay(uid, _selectedDay),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return const Center(child: CircularProgressIndicator());
                        }
                        final items = snapshot.data ?? const [];
                        if (items.isEmpty) {
                          return const Center(child: Text('Aucun événement ce jour'));
                        }
                        return ListView.separated(
                          padding: const EdgeInsets.all(16),
                          itemBuilder: (c, i) {
                            final e = items[i];
                            final time = TimeOfDay.fromDateTime(e.startAt);
                            return ListTile(
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: AppColors.border)),
                              leading: Icon(Icons.circle, size: 10, color: AppColors.textSecondary),
                              title: Text(e.title, style: theme.textTheme.bodyMedium),
                              subtitle: Text('${time.format(context)} • ${e.type.name}'),
                            );
                          },
                          separatorBuilder: (_, __) => const SizedBox(height: 8),
                          itemCount: items.length,
                        );
                      },
                    ),
            )
          ],
        ),
      ),
    );
  }

  Future<void> _openAddDialog(BuildContext context) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    final formKey = GlobalKey<FormState>();
    final titleCtrl = TextEditingController();
    AgendaEventType type = AgendaEventType.reminder;
    TimeOfDay time = const TimeOfDay(hour: 9, minute: 0);
    bool loading = false;

    await showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(builder: (ctx, setS) {
          Future<void> save() async {
            if (!(formKey.currentState?.validate() ?? false)) return;
            setS(() => loading = true);
            try {
              final id = const Uuid().v4();
              final start = DateTime(
                _selectedDay.year,
                _selectedDay.month,
                _selectedDay.day,
                time.hour,
                time.minute,
              );
              final ev = AgendaEvent(
                id: id,
                userId: uid,
                title: titleCtrl.text.trim(),
                type: type,
                startAt: start,
              );
              await AgendaRepository.instance.addEvent(uid, ev);
              if (mounted) Navigator.of(ctx).pop();
            } finally {
              setS(() => loading = false);
            }
          }

          return AlertDialog(
            title: const Text('Nouvel événement'),
            content: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: titleCtrl,
                    decoration: const InputDecoration(hintText: 'Titre (ex: Prendre vitamines)'),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Obligatoire' : null,
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<AgendaEventType>(
                    value: type,
                    items: const [
                      DropdownMenuItem(value: AgendaEventType.appointment, child: Text('Rendez-vous')),
                      DropdownMenuItem(value: AgendaEventType.reminder, child: Text('Rappel')),
                      DropdownMenuItem(value: AgendaEventType.medication, child: Text('Médicament')),
                      DropdownMenuItem(value: AgendaEventType.custom, child: Text('Autre')),
                    ],
                    onChanged: (v) => setS(() => type = v ?? AgendaEventType.reminder),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Text('Heure:'),
                      const SizedBox(width: 8),
                      TextButton(
                        onPressed: () async {
                          final picked = await showTimePicker(context: context, initialTime: time);
                          if (picked != null) setS(() => time = picked);
                        },
                        child: Text(time.format(context)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Annuler')),
              ElevatedButton(
                onPressed: loading ? null : save,
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white),
                child: loading
                    ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                    : const Text('Enregistrer'),
              ),
            ],
          );
        });
      },
    );
  }
}
