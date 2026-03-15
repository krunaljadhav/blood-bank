import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class CampRequests extends StatefulWidget {
  const CampRequests({super.key});

  @override
  State<CampRequests> createState() => _CampRequestsState();
}

class _CampRequestsState extends State<CampRequests> {
  late Box campBox;
  late Box historyBox;

  Future<void> _openBoxes() async {
    campBox = Hive.box('campRequests');
    historyBox = Hive.box('campHistory');
  }

  void _updateStatus(int index, String action) {
    final camp = Map<String, dynamic>.from(campBox.getAt(index));

    historyBox.add({
      ...camp,
      'status': action,
      'updatedAt': DateTime.now().toString(),
    });

    final prefs = Hive.box('donors');
    prefs.put('campStatusViewed', false);

    campBox.deleteAt(index);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Camp $action'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: action == 'Accepted' ? Colors.teal : Colors.redAccent,
      ),
    );

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _openBoxes(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator(color: Color(0xFFB71C1C))),
          );
        }

        return Scaffold(
          backgroundColor: const Color(0xFFF8F9FA),
          body: Column(
            children: [
              _buildHeader(context),
              const SizedBox(height: 10),
              Expanded(
                child: ValueListenableBuilder(
                  valueListenable: campBox.listenable(),
                  builder: (context, Box box, _) {
                    final requests = box.values.toList();
                    if (requests.isEmpty) return _emptyState();

                    return ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      itemCount: requests.length,
                      itemBuilder: (context, index) {
                        final camp = Map<String, dynamic>.from(requests[index]);
                        return _buildCampCard(camp, index);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF8E0000), Color(0xFFD32F2F)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(45),
          bottomRight: Radius.circular(45),
        ),
        boxShadow: [
          BoxShadow(color: Color(0x44B71C1C), blurRadius: 20, offset: Offset(0, 10)),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -20,
            top: -10,
            child: Icon(Icons.calendar_month_rounded, size: 180, color: Colors.white.withOpacity(0.05)),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 60, 24, 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(12)),
                    child: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 18),
                  ),
                ),
                const SizedBox(height: 25),
                const Text(
                  'Camp Requests',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: -1),
                ),
                const SizedBox(height: 5),
                Text(
                  'Manage pending donation events',
                  style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 15),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCampCard(Map<String, dynamic> camp, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15, offset: const Offset(0, 8)),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        camp['organizer'] ?? 'Unknown Organizer',
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF2D3436)),
                      ),
                    ),
                    const Icon(Icons.more_horiz, color: Colors.grey),
                  ],
                ),
                const Divider(height: 30, thickness: 1),
                _infoRow(Icons.location_on_rounded, camp['location'] ?? 'No location', Colors.redAccent),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(child: _infoRow(Icons.calendar_today_rounded, camp['date'] ?? 'N/A', Colors.blueAccent)),
                    Expanded(child: _infoRow(Icons.access_time_rounded, camp['time'] ?? 'N/A', Colors.orangeAccent)),
                  ],
                ),
                const SizedBox(height: 12),
                _infoRow(Icons.phone_rounded, camp['contact'] ?? 'No contact', Colors.teal),
              ],
            ),
          ),
          // Action Buttons
          Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(25), bottomRight: Radius.circular(25)),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: TextButton.icon(
                    onPressed: () => _updateStatus(index, 'Rejected'),
                    icon: const Icon(Icons.close_rounded, color: Colors.redAccent, size: 20),
                    label: const Text('Reject', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
                  ),
                ),
                Container(width: 1, height: 20, color: Colors.grey.shade300),
                Expanded(
                  child: TextButton.icon(
                    onPressed: () => _updateStatus(index, 'Accepted'),
                    icon: const Icon(Icons.check_rounded, color: Colors.teal, size: 20),
                    label: const Text('Accept', style: TextStyle(color: Colors.teal, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String text, Color color) {
    return Row(
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(color: Colors.blueGrey.shade700, fontSize: 14, fontWeight: FontWeight.w500),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.auto_awesome_rounded, size: 80, color: Colors.grey.withOpacity(0.3)),
          const SizedBox(height: 20),
          const Text('All Caught Up!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.blueGrey)),
          const SizedBox(height: 8),
          Text('No pending camp requests to review.', style: TextStyle(color: Colors.grey.shade500, fontSize: 15)),
        ],
      ),
    );
  }
}