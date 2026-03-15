import 'package:flutter/material.dart';

class BloodBooking extends StatefulWidget {
  const BloodBooking({super.key});

  @override
  State<BloodBooking> createState() => _BloodBookingState();
}

class _BloodBookingState extends State<BloodBooking> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController patientNameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController hospitalController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController contactController = TextEditingController();

  String selectedBloodGroup = 'A+';
  String deliveryOption = 'Blood Bank Delivery';

  final List<String> bloodGroups = ['A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-'];

  void submitBooking() {
    if (_formKey.currentState!.validate()) {
      final bool isDelivery = deliveryOption == 'Blood Bank Delivery';

      final String importantMessage = isDelivery
          ? '🚑 Blood will be delivered to the provided address within the next 2 hours after confirmation.'
          : '⏰ Please ensure that the blood is collected from the selected blood bank within the next 2 hours.';

      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          title: const Text('Booking Successful', style: TextStyle(fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Your blood request has been submitted to EmergeCare systems.'),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFF1976D2).withOpacity(0.3)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.info_outline_rounded, color: Color(0xFF1976D2)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        importantMessage,
                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Color(0xFF0D47A1)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text('Back to Dashboard', style: TextStyle(fontWeight: FontWeight.bold)),
            )
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: Column(
        children: [
          // 🔵 MODERN BLUE HEADER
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
                      'Blood Booking',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    Text(
                      'Request life-saving support',
                      style: TextStyle(fontSize: 13, color: Colors.white70),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    _sectionCard(
                      title: '👤 Patient Details',
                      icon: Icons.person_outline,
                      children: [
                        _textField(
                          controller: patientNameController,
                          label: 'Full Name',
                          validator: (v) => v!.isEmpty ? 'Enter patient name' : null,
                        ),
                        _gap(),
                        Row(
                          children: [
                            Expanded(
                              flex: 1,
                              child: _textField(
                                controller: ageController,
                                label: 'Age',
                                keyboard: TextInputType.number,
                                validator: (v) => v!.isEmpty ? 'Age' : null,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              flex: 2,
                              child: DropdownButtonFormField<String>(
                                value: selectedBloodGroup,
                                decoration: _inputDecoration('Blood Group'),
                                items: bloodGroups.map((g) => DropdownMenuItem(value: g, child: Text(g))).toList(),
                                onChanged: (value) => setState(() => selectedBloodGroup = value!),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    _sectionCard(
                      title: '🏥 Hospital Details',
                      icon: Icons.local_hospital_outlined,
                      children: [
                        _textField(
                          controller: hospitalController,
                          label: 'Hospital Name',
                          validator: (v) => v!.isEmpty ? 'Required' : null,
                        ),
                        _gap(),
                        _textField(
                          controller: addressController,
                          label: 'Full Hospital Address',
                          maxLines: 2,
                          validator: (v) => v!.isEmpty ? 'Required' : null,
                        ),
                      ],
                    ),
                    _sectionCard(
                      title: '📞 Delivery Logistics',
                      icon: Icons.delivery_dining_outlined,
                      children: [
                        _textField(
                          controller: contactController,
                          label: 'Contact Number',
                          keyboard: TextInputType.phone,
                          validator: (v) => v!.length < 10 ? 'Invalid number' : null,
                        ),
                        const SizedBox(height: 10),
                        RadioListTile<String>(
                          title: const Text('EmergeCare Delivery', style: TextStyle(fontSize: 14)),
                          activeColor: const Color(0xFF1976D2),
                          value: 'Blood Bank Delivery',
                          groupValue: deliveryOption,
                          onChanged: (value) => setState(() => deliveryOption = value!),
                        ),
                        RadioListTile<String>(
                          title: const Text('Self-Collection', style: TextStyle(fontSize: 14)),
                          activeColor: const Color(0xFF1976D2),
                          value: 'Self Collection',
                          groupValue: deliveryOption,
                          onChanged: (value) => setState(() => deliveryOption = value!),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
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
                        onPressed: submitBooking,
                        child: const Text('Submit Blood Request', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------- UI HELPERS ----------

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Color(0xFF1976D2), fontSize: 14),
      filled: true,
      fillColor: const Color(0xFFF1F5F9),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    );
  }

  Widget _sectionCard({required String title, required IconData icon, required List<Widget> children}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 20, color: const Color(0xFF1976D2)),
              const SizedBox(width: 8),
              Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF263238))),
            ],
          ),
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
      decoration: _inputDecoration(label),
      validator: validator,
    );
  }

  Widget _gap() => const SizedBox(height: 16);
}