import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class CampRegistration extends StatefulWidget {
  const CampRegistration({super.key});

  @override
  State<CampRegistration> createState() => _CampRegistrationState();
}

class _CampRegistrationState extends State<CampRegistration> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController organizerController = TextEditingController();
  final TextEditingController contactController = TextEditingController();
  final TextEditingController locationController = TextEditingController();

  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  Future<Box> _openCampBox() async {
    if (!Hive.isBoxOpen('campRequests')) {
      return await Hive.openBox('campRequests');
    }
    return Hive.box('campRequests');
  }

  Future<void> pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(primary: Color(0xFF0D47A1)),
        ),
        child: child!,
      ),
    );
    if (date != null) setState(() => selectedDate = date);
  }

  Future<void> pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(primary: Color(0xFF0D47A1)),
        ),
        child: child!,
      ),
    );
    if (time != null) setState(() => selectedTime = time);
  }

  void submitCamp(Box campBox) {
    if (_formKey.currentState!.validate() &&
        selectedDate != null &&
        selectedTime != null) {
      campBox.add({
        'organizer': organizerController.text,
        'location': locationController.text,
        'date': '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
        'time': selectedTime!.format(context),
        'contact': contactController.text,
        'status': 'Pending',
        'createdAt': DateTime.now().toString(),
      });

      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text('Registration Sent 🚀'),
          content: const Text(
            'Your RaktSetu camp request is successfully logged.\n\n'
            'Our medical coordinator will review the venue details shortly.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text('Back to Home', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1976D2))),
            )
          ],
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('⚠️ Please select both Date and Time for the camp'),
          backgroundColor: Colors.orange,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Box>(
      future: _openCampBox(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(body: Center(child: CircularProgressIndicator(color: Color(0xFF0D47A1))));
        }

        final campBox = snapshot.data!;

        return Scaffold(
          backgroundColor: const Color(0xFFF8FAFC),
          body: Column(
            children: [
              // 🟦 RAKTSETU BRANDED HEADER
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 60, 20, 28),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF0D47A1), Color(0xFF1976D2)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(32),
                    bottomRight: Radius.circular(32),
                  ),
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Camp Registration 📅',
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                        Text(
                          'Bridge the gap with RaktSetu',
                          style: TextStyle(fontSize: 13, color: Colors.white70),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        _sectionCard(
                          title: 'Organizer Details 👤',
                          children: [
                            _textField(
                              controller: organizerController,
                              label: 'Full Name / Organization',
                              validator: (v) => v!.isEmpty ? 'Field required' : null,
                            ),
                            _gap(),
                            _textField(
                              controller: contactController,
                              label: 'Contact Number',
                              keyboard: TextInputType.phone,
                              validator: (v) => v!.length < 10 ? 'Enter valid number' : null,
                            ),
                          ],
                        ),
                        _sectionCard(
                          title: 'Venue Details 🏕️',
                          children: [
                            _textField(
                              controller: locationController,
                              label: 'Full Camp Address',
                              maxLines: 2,
                              validator: (v) => v!.isEmpty ? 'Address required' : null,
                            ),
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                Expanded(
                                  child: _pickerTile(
                                    icon: Icons.calendar_month_rounded,
                                    label: selectedDate == null
                                        ? 'Select Date'
                                        : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                                    onTap: pickDate,
                                    active: selectedDate != null,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: _pickerTile(
                                    icon: Icons.access_time_rounded,
                                    label: selectedTime == null ? 'Select Time' : selectedTime!.format(context),
                                    onTap: pickTime,
                                    active: selectedTime != null,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF1976D2),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                              elevation: 0,
                            ),
                            onPressed: () => submitCamp(campBox),
                            child: const Text('Submit Request ✅',
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ---------- UI COMPONENTS ----------

  Widget _pickerTile({required IconData icon, required String label, required VoidCallback onTap, required bool active}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: active ? const Color(0xFFE3F2FD) : const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: active ? const Color(0xFF1976D2) : Colors.transparent),
        ),
        child: Column(
          children: [
            Icon(icon, size: 20, color: const Color(0xFF1976D2)),
            const SizedBox(height: 4),
            Text(label, style: TextStyle(fontSize: 12, fontWeight: active ? FontWeight.bold : FontWeight.normal, color: active ? const Color(0xFF0D47A1) : Colors.blueGrey)),
          ],
        ),
      ),
    );
  }

  Widget _sectionCard({required String title, required List<Widget> children}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF263238))),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }

  Widget _textField({required TextEditingController controller, required String label, int maxLines = 1, TextInputType keyboard = TextInputType.text, String? Function(String?)? validator}) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboard,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Color(0xFF1976D2), fontSize: 13),
        filled: true,
        fillColor: const Color(0xFFF1F5F9),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      validator: validator,
    );
  }

  Widget _gap() => const SizedBox(height: 16);
}