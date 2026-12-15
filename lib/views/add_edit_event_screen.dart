import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../models/event_model.dart';
import '../viewmodels/calendar_viewmodel.dart';

class AddEditEventScreen extends StatefulWidget {
  final DateTime initialDate;
  final int? initialHour;
  final EventModel? eventToEdit;

  const AddEditEventScreen({
    super.key,
    required this.initialDate,
    this.initialHour,
    this.eventToEdit,
  });

  @override
  State<AddEditEventScreen> createState() => _AddEditEventScreenState();
}

class _AddEditEventScreenState extends State<AddEditEventScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _title;
  late String _description;
  late DateTime _date;
  late TimeOfDay _startTime;
  late TimeOfDay _endTime;
  late String _category;
  late Color _color;

  final List<String> _categories = ['Work', 'Personal', 'Health', 'Meeting', 'Other'];
  final List<Color> _colors = [
    Colors.blue,
    Colors.indigo,
    Colors.green,
    Colors.orange,
    Colors.purple,
    Colors.teal,
    Colors.red,
  ];

  @override
  void initState() {
    super.initState();
    final edit = widget.eventToEdit;
    _title = edit?.title ?? '';
    _description = edit?.description ?? '';
    _date = edit?.date ?? widget.initialDate;
    
    final hour = widget.initialHour ?? 9;
    _startTime = edit?.startTime ?? TimeOfDay(hour: hour, minute: 0);
    _endTime = edit?.endTime ?? TimeOfDay(hour: hour + 1, minute: 0);
    _category = edit?.category ?? 'Work';
    _color = edit?.color ?? Colors.blue;
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.eventToEdit != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Event' : 'New Event'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title Field
              TextFormField(
                initialValue: _title,
                decoration: InputDecoration(
                  labelText: 'Event Title',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.title_rounded),
                ),
                validator: (val) => val == null || val.isEmpty ? 'Please enter a title' : null,
                onSaved: (val) => _title = val!,
              ),
              const SizedBox(height: 20),

              // Description Field
              TextFormField(
                initialValue: _description,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Description',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.notes_rounded),
                ),
                onSaved: (val) => _description = val ?? '',
              ),
              const SizedBox(height: 20),

              // Date Picker Tile
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  leading: const Icon(Icons.calendar_today_rounded, color: Colors.blue),
                  title: const Text('Date'),
                  subtitle: Text(DateFormat('EEEE, MMM d, yyyy').format(_date)),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: _date,
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2030),
                    );
                    if (picked != null) {
                      setState(() => _date = picked);
                    }
                  },
                ),
              ),
              const SizedBox(height: 12),

              // Start & End Time Row
              Row(
                children: [
                  Expanded(
                    child: Card(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      child: ListTile(
                        title: const Text('Start Time', style: TextStyle(fontSize: 13)),
                        subtitle: Text(_startTime.format(context), style: const TextStyle(fontWeight: FontWeight.bold)),
                        onTap: () async {
                          final picked = await showTimePicker(
                            context: context,
                            initialTime: _startTime,
                          );
                          if (picked != null) {
                            setState(() => _startTime = picked);
                          }
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Card(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      child: ListTile(
                        title: const Text('End Time', style: TextStyle(fontSize: 13)),
                        subtitle: Text(_endTime.format(context), style: const TextStyle(fontWeight: FontWeight.bold)),
                        onTap: () async {
                          final picked = await showTimePicker(
                            context: context,
                            initialTime: _endTime,
                          );
                          if (picked != null) {
                            setState(() => _endTime = picked);
                          }
                        },
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Category Dropdown
              DropdownButtonFormField<String>(
                value: _category,
                decoration: InputDecoration(
                  labelText: 'Category',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.category_rounded),
                ),
                items: _categories.map((cat) {
                  return DropdownMenuItem(value: cat, child: Text(cat));
                }).toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _category = val);
                },
              ),
              const SizedBox(height: 20),

              // Color Picker
              const Text('Event Color', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: _colors.map((c) {
                  final isSelected = _color.value == c.value;
                  return GestureDetector(
                    onTap: () => setState(() => _color = c),
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: c,
                        shape: BoxShape.circle,
                        border: isSelected ? Border.all(color: Colors.black, width: 3) : null,
                      ),
                      child: isSelected ? const Icon(Icons.check, color: Colors.white, size: 20) : null,
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 40),

              // Save Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    foregroundColor: Theme.of(context).colorScheme.onPrimary,
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _formKey.currentState!.save();
                      final viewModel = context.read<CalendarViewModel>();

                      if (isEditing) {
                        final updated = widget.eventToEdit!.copyWith(
                          title: _title,
                          description: _description,
                          date: _date,
                          startTime: _startTime,
                          endTime: _endTime,
                          category: _category,
                          color: _color,
                        );
                        viewModel.updateEvent(updated);
                      } else {
                        final newEvent = EventModel(
                          id: DateTime.now().millisecondsSinceEpoch.toString(),
                          title: _title,
                          description: _description,
                          date: _date,
                          startTime: _startTime,
                          endTime: _endTime,
                          category: _category,
                          color: _color,
                        );
                        viewModel.addEvent(newEvent);
                      }
                      Navigator.pop(context);
                    }
                  },
                  child: Text(
                    isEditing ? 'Save Changes' : 'Create Event',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
