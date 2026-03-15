import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class DonorRegistration extends StatefulWidget {
  const DonorRegistration({super.key});

  @override
  State<DonorRegistration> createState() => _DonorRegistrationState();
}

class _DonorRegistrationState extends State<DonorRegistration> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController contactController = TextEditingController();

  String bloodGroup = 'A+';

  final List<String> bloodGroups = [
    'A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-'
  ];

  void submitDonor() {
    if (_formKey.currentState!.validate()) {
      // Professional Validation: Age check for RaktSetu standards
      int age = int.parse(ageController.text);
      if (age < 18 || age > 65) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('⚠️ Eligibility Note: Donors must be between 18 and 65 years old.'),
            backgroundColor: Colors.orange,
          ),
        );
        return;
      }

      final donorBox = Hive.box('donors');

      donorBox.add({
        'name': nameController.text,
        'age': ageController.text,
        'bloodGroup': bloodGroup,
        'contact': contactController.text,
        'status': 'Fit for Donation',
        'createdAt': DateTime.now().toString(),
      });

      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text('Registration Success! 🎉'),
          content: const Text(
            'Welcome to the RaktSetu family. Your donor profile is now active.\n\n'
            'You can now be reached by local blood banks in case of emergencies.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text('View My Report', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1976D2))),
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
                      'Donor Enrollment 🧑‍⚕️',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    Text(
                      'Become a lifesaver today',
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
                      title: 'Personal Identity 👤',
                      children: [
                        _textField(
                          controller: nameController,
                          label: 'Full Legal Name',
                          validator: (v) => v!.isEmpty ? 'Please enter your name' : null,
                        ),
                        _gap(),
                        _textField(
                          controller: ageController,
                          label: 'Current Age',
                          keyboard: TextInputType.number,
                          validator: (v) => v!.isEmpty ? 'Age is required' : null,
                        ),
                      ],
                    ),
                    _sectionCard(
                      title: 'Biological Information 🩸',
                      children: [
                        DropdownButtonFormField<String>(
                          value: bloodGroup,
                          dropdownColor: Colors.white,
                          decoration: InputDecoration(
                            labelText: 'Verified Blood Group',
                            labelStyle: const TextStyle(color: Color(0xFF1976D2), fontSize: 13),
                            filled: true,
                            fillColor: const Color(0xFFF1F5F9),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                          ),
                          items: bloodGroups.map((g) => DropdownMenuItem(value: g, child: Text(g))).toList(),
                          onChanged: (v) => setState(() => bloodGroup = v!),
                        ),
                      ],
                    ),
                    _sectionCard(
                      title: 'Communication 📞',
                      children: [
                        _textField(
                          controller: contactController,
                          label: 'Emergency Contact Number',
                          keyboard: TextInputType.phone,
                          validator: (v) => v!.length < 10 ? 'Enter a valid 10-digit number' : null,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'By registering, you agree to be contacted by RaktSetu verified medical staff.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 11, color: Colors.blueGrey),
                    ),
                    const SizedBox(height: 24),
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
                        onPressed: submitDonor,
                        child: const Text('Complete Registration ✅',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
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

  Widget _textField({required TextEditingController controller, required String label, TextInputType keyboard = TextInputType.text, String? Function(String?)? validator}) {
    return TextFormField(
      controller: controller,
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