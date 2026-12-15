import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../viewmodels/calendar_viewmodel.dart';
import 'add_edit_event_screen.dart';

class DayScheduleScreen extends StatelessWidget {
  const DayScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<CalendarViewModel>();
    final selectedDate = viewModel.selectedDate;
    final events = viewModel.eventsForSelectedDate;

    // Hours from 8 AM to 10 PM
    final hours = List.generate(15, (index) => index + 8);

    return Scaffold(
      appBar: AppBar(
        title: Text(DateFormat('EEEE, MMM d, yyyy').format(selectedDate)),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_view_day_rounded),
            onPressed: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: selectedDate,
                firstDate: DateTime(2020),
                lastDate: DateTime(2030),
              );
              if (picked != null) {
                viewModel.setSelectedDate(picked);
              }
            },
            tooltip: 'Pick Date',
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: hours.length,
        itemBuilder: (context, index) {
          final hour = hours[index];
          // Find events starting in this hour
          final hourEvents = events.where((e) => e.startTime.hour == hour).toList();

          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Time indicator
                SizedBox(
                  width: 70,
                  child: Text(
                    _formatHour(hour),
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade600,
                      fontSize: 13,
                    ),
                  ),
                ),
                // Timeline slot & events
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border(
                        left: BorderSide(color: Colors.grey.shade300, width: 2),
                      ),
                    ),
                    padding: const EdgeInsets.only(left: 12),
                    child: hourEvents.isEmpty
                        ? InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => AddEditEventScreen(
                                    initialDate: selectedDate,
                                    initialHour: hour,
                                  ),
                                ),
                              );
                            },
                            child: Container(
                              height: 40,
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'Tap to add event',
                                style: TextStyle(color: Colors.grey.shade400, fontSize: 12, fontStyle: FontStyle.italic),
                              ),
                            ),
                          )
                        : Column(
                            children: hourEvents.map((event) {
                              return Container(
                                margin: const EdgeInsets.only(bottom: 8),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: event.color.withOpacity(0.15),
                                  border: Border(left: BorderSide(color: event.color, width: 4)),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          event.title,
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 15,
                                            color: event.color,
                                          ),
                                        ),
                                        Text(
                                          '${event.startTime.format(context)} - ${event.endTime.format(context)}',
                                          style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      event.description,
                                      style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  String _formatHour(int hour) {
    if (hour == 0) return '12:00 AM';
    if (hour < 12) return '$hour:00 AM';
    if (hour == 12) return '12:00 PM';
    return '${hour - 12}:00 PM';
  }
}
