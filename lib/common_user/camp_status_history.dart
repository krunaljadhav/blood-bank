import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class CampStatusHistory extends StatefulWidget {
  const CampStatusHistory({super.key});

  @override
  State<CampStatusHistory> createState() => _CampStatusHistoryState();
}

class _CampStatusHistoryState extends State<CampStatusHistory> {
  late Box historyBox;

  Future<void> _openBox() async {
    historyBox = Hive.box('campHistory');

    // ✅ Track that the user has seen the latest updates
    final prefs = Hive.box('donors');
    prefs.put('campStatusViewed', true);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _openBox(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator(color: Color(0xFF1976D2))),
          );
        }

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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
                          onPressed: () => Navigator.pop(context),
                        ),
                        const Text(
                          'Camp Status Log',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    const Padding(
                      padding: EdgeInsets.only(left: 48),
                      child: Text(
                        'Monitor your camp approval pipeline',
                        style: TextStyle(fontSize: 13, color: Colors.white70),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // 🔹 STATUS LIST
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: ValueListenableBuilder(
                    valueListenable: historyBox.listenable(),
                    builder: (context, Box box, _) {
                      // Reversed so the newest requests appear at the top
                      final history = box.values
                          .map((e) => Map<String, dynamic>.from(e))
                          .toList()
                          .reversed
                          .toList();

                      if (history.isEmpty) {
                        return _emptyState();
                      }

                      return ListView.builder(
                        itemCount: history.length,
                        padding: const EdgeInsets.only(top: 10),
                        itemBuilder: (context, index) {
                          final camp = history[index];
                          final String status = camp['status'] ?? 'Pending';
                          final bool isAccepted = status == 'Accepted';

                          return Container(
                            margin: const EdgeInsets.only(bottom: 18),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.04),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: IntrinsicHeight(
                              child: Row(
                                children: [
                                  // Colored Side Indicator
                                  Container(
                                    width: 6,
                                    decoration: BoxDecoration(
                                      color: isAccepted ? Colors.green : Colors.redAccent,
                                      borderRadius: const BorderRadius.only(
                                        topLeft: Radius.circular(20),
                                        bottomLeft: Radius.circular(20),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.all(18),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                camp['organizer'] ?? 'Unknown Organizer',
                                                style: const TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                  color: Color(0xFF263238),
                                                ),
                                              ),
                                              _statusBadge(status, isAccepted),
                                            ],
                                          ),
                                          const SizedBox(height: 12),
                                          Row(
                                            children: [
                                              const Icon(Icons.location_on_outlined, size: 16, color: Color(0xFF1976D2)),
                                              const SizedBox(width: 6),
                                              Expanded(
                                                child: Text(
                                                  camp['location'] ?? 'No Location Provided',
                                                  style: const TextStyle(fontSize: 13, color: Colors.blueGrey),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 6),
                                          Row(
                                            children: [
                                              const Icon(Icons.calendar_today_outlined, size: 14, color: Colors.blueGrey),
                                              const SizedBox(width: 8),
                                              Text(
                                                camp['date'] ?? 'TBD',
                                                style: const TextStyle(fontSize: 12, color: Colors.blueGrey),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // 🟢🔴 STATUS BADGE
  Widget _statusBadge(String status, bool isAccepted) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isAccepted ? const Color(0xFFE8F5E9) : const Color(0xFFFFEBEE),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        status.toUpperCase(),
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w900,
          color: isAccepted ? Colors.green.shade700 : Colors.red.shade800,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  // 📭 EMPTY STATE
  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(color: Color(0xFFF1F5F9), shape: BoxShape.circle),
            child: Icon(Icons.assignment_late_outlined, size: 50, color: Colors.blueGrey.shade200),
          ),
          const SizedBox(height: 20),
          const Text(
            'No History Found',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF263238)),
          ),
          const SizedBox(height: 8),
          const Text(
            'Your camp application updates will appear here.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: Colors.blueGrey),
          ),
        ],
      ),
    );
  }
}