import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/events_model.dart';
import '../../providers/app_providers.dart';

class AddEventScreen extends ConsumerStatefulWidget {
  const AddEventScreen({super.key});

  @override
  ConsumerState<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends ConsumerState<AddEventScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _dateController = TextEditingController();
  final _locationController = TextEditingController();
  final _priceRangeController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _dateController.dispose();
    _locationController.dispose();
    _priceRangeController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final event = Event(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: _nameController.text.trim(),
      date: _dateController.text.trim(),
      location: _locationController.text.trim(),
      priceRange: _priceRangeController.text.trim(),
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/commons/a/ac/No_image_available.svg',
      rating: 4.0,
    );

    ref.read(eventsProvider.notifier).addEvent(event);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Event added successfully!')));

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Custom Event'),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _buildTextField(_nameController, 'Event Name', Icons.event),
              const SizedBox(height: 12),
              _buildTextField(
                _dateController,
                'Event Date',
                Icons.calendar_today,
              ),
              const SizedBox(height: 12),
              _buildTextField(
                _locationController,
                'Location',
                Icons.location_on,
              ),
              const SizedBox(height: 12),
              _buildTextField(
                _priceRangeController,
                'Price Range',
                Icons.attach_money,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                ),
                child: const Text('Save Event'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label,
    IconData icon, {
    bool requiredField = true,
  }) {
    return TextFormField(
      controller: controller,
      validator: requiredField
          ? (value) => value == null || value.trim().isEmpty
                ? 'Please enter $label'
                : null
          : (value) {
              if (value != null && value.trim().isNotEmpty) {
                final url = value.trim();
                final uri = Uri.tryParse(url);
                if (uri == null ||
                    !uri.isAbsolute ||
                    !(url.startsWith('http://') ||
                        url.startsWith('https://'))) {
                  return 'Please enter a valid HTTP/HTTPS image URL or leave blank';
                }
              }
              return null;
            },
      decoration: InputDecoration(
        prefixIcon: Icon(icon),
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }
}
