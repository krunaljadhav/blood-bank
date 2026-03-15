import 'package:flutter/material.dart';
import '../models/blood_bank_model.dart';
import '../services/csv_service.dart';

class SearchBloodBank extends StatefulWidget {
  const SearchBloodBank({super.key});

  @override
  State<SearchBloodBank> createState() => _SearchBloodBankState();
}

class _SearchBloodBankState extends State<SearchBloodBank> {
  List<BloodBank> allBanks = [];
  List<String> states = [];
  List<String> cities = [];

  String? selectedState;
  String? selectedCity;

  final List<String> bloodGroups = ['A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-'];
  String selectedGroup = 'A+';
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final data = await CsvService.loadBloodBanks();
    final stateSet = data.map((b) => b.state.trim()).toSet().toList()..sort();

    setState(() {
      allBanks = data;
      states = stateSet;
      selectedState = states.isNotEmpty ? states.first : null;
      loading = false;
      updateCities();
    });
  }

  void updateCities() {
    final citySet = allBanks
        .where((b) => b.state.trim() == selectedState)
        .map((b) => b.city.trim())
        .toSet()
        .toList()
      ..sort();

    setState(() {
      cities = citySet;
      selectedCity = cities.isNotEmpty ? cities.first : null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredBanks = allBanks.where((b) {
      return b.state.trim() == selectedState && b.city.trim() == selectedCity;
    }).toList();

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
                      'Search Blood Banks',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'Find the nearest facility',
                      style: TextStyle(fontSize: 13, color: Colors.white70),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Expanded(
            child: loading
                ? const Center(child: CircularProgressIndicator(color: Color(0xFF1976D2)))
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        const SizedBox(height: 20),
                        // 🔹 CLEAN FILTER CARD
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.04),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              _buildDropdown('State', selectedState, states, (val) {
                                setState(() {
                                  selectedState = val;
                                  updateCities();
                                });
                              }),
                              const SizedBox(height: 16),
                              _buildDropdown('City', selectedCity, cities, (val) {
                                setState(() => selectedCity = val);
                              }),
                              const SizedBox(height: 16),
                              _buildDropdown('Blood Group Needed', selectedGroup, bloodGroups, (val) {
                                setState(() => selectedGroup = val!);
                              }),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        // 🔹 RESULTS SECTION
                        Expanded(
                          child: filteredBanks.isEmpty
                              ? _buildEmptyState()
                              : ListView.builder(
                                  padding: const EdgeInsets.only(bottom: 20),
                                  itemCount: filteredBanks.length,
                                  itemBuilder: (context, index) => _buildBankCard(filteredBanks[index]),
                                ),
                        ),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown(String label, String? value, List<String> items, ValueChanged<String?> onChanged) {
    return DropdownButtonFormField<String>(
      value: value,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Color(0xFF1976D2), fontWeight: FontWeight.w500),
        filled: true,
        fillColor: const Color(0xFFF1F5F9),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      items: items.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
      onChanged: onChanged,
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.location_off_outlined, size: 64, color: Colors.grey),
          SizedBox(height: 12),
          Text('No blood banks found in this area', style: TextStyle(color: Colors.grey, fontSize: 16)),
        ],
      ),
    );
  }

  Widget _buildBankCard(BloodBank bank) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.blue.shade50),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.local_hospital_rounded, color: Color(0xFF1976D2), size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(bank.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1E293B))),
                const SizedBox(height: 4),
                Text(bank.address, style: TextStyle(fontSize: 13, color: Colors.blueGrey.shade400)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.bloodtype_outlined, size: 14, color: Colors.blueAccent),
                    const SizedBox(width: 4),
                    Text('Type: $selectedGroup', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                  ],
                ),
              ],
            ),
          ),
          
        ],
      ),
    );
  }
}