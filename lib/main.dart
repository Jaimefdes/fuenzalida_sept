import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  initializeDateFormatting('es_ES', null).then((_) => runApp(const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Date Picker',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const DatePickerScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class DatePickerScreen extends StatefulWidget {
  const DatePickerScreen({super.key});

  @override
  State<DatePickerScreen> createState() => _DatePickerScreenState();
}

class _DatePickerScreenState extends State<DatePickerScreen> {
  // selección de fechas
  DateTime? selectedDay;
  DateTime? rangeStart;
  DateTime? rangeEnd;
  bool roundTrip = true;

  // tamaños compactos
  final double rowH = 28;
  final double dowH = 14;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final m1 = DateTime(now.year, now.month, 1);
    final m2 = DateTime(now.year, now.month + 1, 1);
    final m3 = DateTime(now.year, now.month + 2, 1);

    return Scaffold(
      // app bar simple
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () {},
        ),
        title: const Text('Selecciona las fechas', style: TextStyle(color: Colors.black)),
        centerTitle: true,
      ),

      // estructura: arriba fijo, centro scroll, abajo fijo
      body: Column(
        children: [
          // barra superior
          Container(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        roundTrip = true;
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: roundTrip ? Colors.indigo[400] : Colors.grey[200],
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: Text(
                      'Ida y vuelta',
                      style: TextStyle(color: roundTrip ? Colors.white : Colors.black),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        roundTrip = false;
                        rangeEnd = null;
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: !roundTrip ? Colors.indigo[400] : Colors.grey[200],
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: Text(
                      'Solo ida',
                      style: TextStyle(color: !roundTrip ? Colors.white : Colors.black),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // centro scrolleable con 3 meses
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Column(
                  children: [
                    // mes 1
                    TableCalendar(
                      locale: 'es_ES',
                      firstDay: DateTime.utc(2020, 1, 1),
                      lastDay: DateTime.utc(2030, 12, 31),
                      focusedDay: m1,
                      selectedDayPredicate: (d) => isSameDay(selectedDay, d),
                      rangeStartDay: rangeStart,
                      rangeEndDay: rangeEnd,
                      calendarFormat: CalendarFormat.month,
                      rangeSelectionMode:
                          roundTrip ? RangeSelectionMode.toggledOn : RangeSelectionMode.toggledOff,
                      onDaySelected: (d, _) {
                        setState(() {
                          selectedDay = d;
                          if (!roundTrip) {
                            rangeStart = d;
                            rangeEnd = null;
                          }
                        });
                      },
                      onRangeSelected: (s, e, _) {
                        setState(() {
                          selectedDay = null;
                          rangeStart = s;
                          rangeEnd = e;
                        });
                      },
                      availableGestures: AvailableGestures.none,
                      pageAnimationEnabled: false,
                      headerStyle: const HeaderStyle(
                        titleCentered: true,
                        formatButtonVisible: false,
                        leftChevronVisible: false,
                        rightChevronVisible: false,
                      ),
                      rowHeight: rowH,
                      daysOfWeekHeight: dowH,
                      calendarStyle: CalendarStyle(
                        rangeHighlightColor: Colors.indigo[100]!,
                        rangeStartDecoration:
                            BoxDecoration(color: Colors.indigo[400], shape: BoxShape.circle),
                        rangeEndDecoration:
                            BoxDecoration(color: Colors.indigo[400], shape: BoxShape.circle),
                        todayDecoration:
                            const BoxDecoration(color: Colors.transparent, shape: BoxShape.circle),
                        selectedDecoration:
                            BoxDecoration(color: Colors.indigo[400], shape: BoxShape.circle),
                        todayTextStyle: const TextStyle(color: Colors.black),
                      ),
                    ),

                    const SizedBox(height: 2),

                    // mes 2 (copiado)
                    TableCalendar(
                      locale: 'es_ES',
                      firstDay: DateTime.utc(2020, 1, 1),
                      lastDay: DateTime.utc(2030, 12, 31),
                      focusedDay: m2,
                      selectedDayPredicate: (d) => isSameDay(selectedDay, d),
                      rangeStartDay: rangeStart,
                      rangeEndDay: rangeEnd,
                      calendarFormat: CalendarFormat.month,
                      rangeSelectionMode:
                          roundTrip ? RangeSelectionMode.toggledOn : RangeSelectionMode.toggledOff,
                      onDaySelected: (d, _) {
                        setState(() {
                          selectedDay = d;
                          if (!roundTrip) {
                            rangeStart = d;
                            rangeEnd = null;
                          }
                        });
                      },
                      onRangeSelected: (s, e, _) {
                        setState(() {
                          selectedDay = null;
                          rangeStart = s;
                          rangeEnd = e;
                        });
                      },
                      availableGestures: AvailableGestures.none,
                      pageAnimationEnabled: false,
                      headerStyle: const HeaderStyle(
                        titleCentered: true,
                        formatButtonVisible: false,
                        leftChevronVisible: false,
                        rightChevronVisible: false,
                      ),
                      rowHeight: rowH,
                      daysOfWeekHeight: dowH,
                      calendarStyle: CalendarStyle(
                        rangeHighlightColor: Colors.indigo[100]!,
                        rangeStartDecoration:
                            BoxDecoration(color: Colors.indigo[400], shape: BoxShape.circle),
                        rangeEndDecoration:
                            BoxDecoration(color: Colors.indigo[400], shape: BoxShape.circle),
                        todayDecoration:
                            const BoxDecoration(color: Colors.transparent, shape: BoxShape.circle),
                        selectedDecoration:
                            BoxDecoration(color: Colors.indigo[400], shape: BoxShape.circle),
                        todayTextStyle: const TextStyle(color: Colors.black),
                      ),
                    ),

                    const SizedBox(height: 2),

                    // mes 3 (copiado)
                    TableCalendar(
                      locale: 'es_ES',
                      firstDay: DateTime.utc(2020, 1, 1),
                      lastDay: DateTime.utc(2030, 12, 31),
                      focusedDay: m3,
                      selectedDayPredicate: (d) => isSameDay(selectedDay, d),
                      rangeStartDay: rangeStart,
                      rangeEndDay: rangeEnd,
                      calendarFormat: CalendarFormat.month,
                      rangeSelectionMode:
                          roundTrip ? RangeSelectionMode.toggledOn : RangeSelectionMode.toggledOff,
                      onDaySelected: (d, _) {
                        setState(() {
                          selectedDay = d;
                          if (!roundTrip) {
                            rangeStart = d;
                            rangeEnd = null;
                          }
                        });
                      },
                      onRangeSelected: (s, e, _) {
                        setState(() {
                          selectedDay = null;
                          rangeStart = s;
                          rangeEnd = e;
                        });
                      },
                      availableGestures: AvailableGestures.none,
                      pageAnimationEnabled: false,
                      headerStyle: const HeaderStyle(
                        titleCentered: true,
                        formatButtonVisible: false,
                        leftChevronVisible: false,
                        rightChevronVisible: false,
                      ),
                      rowHeight: rowH,
                      daysOfWeekHeight: dowH,
                      calendarStyle: CalendarStyle(
                        rangeHighlightColor: Colors.indigo[100]!,
                        rangeStartDecoration:
                            BoxDecoration(color: Colors.indigo[400], shape: BoxShape.circle),
                        rangeEndDecoration:
                            BoxDecoration(color: Colors.indigo[400], shape: BoxShape.circle),
                        todayDecoration:
                            const BoxDecoration(color: Colors.transparent, shape: BoxShape.circle),
                        selectedDecoration:
                            BoxDecoration(color: Colors.indigo[400], shape: BoxShape.circle),
                        todayTextStyle: const TextStyle(color: Colors.black),
                      ),
                    ),

                    const SizedBox(height: 90), // holgura para el bottom bar
                  ],
                ),
              ),
            ),
          ),
        ],
      ),

      // barra inferior
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          padding: const EdgeInsets.all(12),
          color: Colors.white,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade400),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        rangeStart != null
                            ? '${rangeStart!.day}/${rangeStart!.month}/${rangeStart!.year}'
                            : 'Fecha de ida',
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade400),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        roundTrip
                            ? (rangeEnd != null
                                ? '${rangeEnd!.day}/${rangeEnd!.month}/${rangeEnd!.year}'
                                : 'Fecha de vuelta')
                            : '—',
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text('Está bien', style: TextStyle(fontSize: 18, color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
