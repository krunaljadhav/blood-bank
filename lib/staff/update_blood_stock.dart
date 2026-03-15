import 'package:flutter/material.dart';

class UpdateBloodStock extends StatefulWidget {
  const UpdateBloodStock({super.key});

  @override
  State<UpdateBloodStock> createState() => _UpdateBloodStockState();
}

class _UpdateBloodStockState extends State<UpdateBloodStock> {
  // Mock data - In a real app, this would come from Hive or Firebase
  Map<String, bool> stock = {
    'A+': true, 'A-': false, 'B+': true, 'B-': false,
    'O+': true, 'O-': true, 'AB+': false, 'AB-': false,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDFDFD),
      body: Column(
        children: [
          // 🔴 PREMIUM CURVED HEADER
          _buildHeader(context),

          const SizedBox(height: 10),

          // 🔹 GRID-BASED INVENTORY
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, 
                childAspectRatio: 1.05,
                crossAxisSpacing: 18,
                mainAxisSpacing: 18,
              ),
              itemCount: stock.keys.length,
              itemBuilder: (context, index) {
                String group = stock.keys.elementAt(index);
                bool isAvailable = stock[group]!;

                return _buildStockCard(group, isAvailable);
              },
            ),
          ),
          
          _buildFooter(),
        ],
      ),
    );
  }

  // --- UI COMPONENTS ---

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
          BoxShadow(
            color: Color(0x66B71C1C),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          // 🎨 Subtle Background Icon Pattern
          Positioned(
            right: -20,
            top: -10,
            child: Icon(
              Icons.bloodtype_rounded,
              size: 180,
              color: Colors.white.withOpacity(0.05),
            ),
          ),
          
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 60, 24, 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white24,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 18),
                      ),
                    ),
                    const Badge(
                      label: Text('Live'),
                      backgroundColor: Colors.teal,
                      child: Icon(Icons.sensors, color: Colors.white70),
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                const Text(
                  'Blood Inventory',
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: const BoxDecoration(
                        color: Colors.tealAccent,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Beed Blood Hospital Portal',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStockCard(String group, bool isAvailable) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: isAvailable ? const Color(0xFFB71C1C).withOpacity(0.15) : Colors.transparent,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: isAvailable 
                ? const Color(0xFFB71C1C).withOpacity(0.08) 
                : Colors.black.withOpacity(0.04),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                group,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w900,
                  color: isAvailable ? const Color(0xFFB71C1C) : Colors.grey.shade400,
                ),
              ),
              if (isAvailable)
                const Icon(Icons.check_circle, color: Colors.teal, size: 18),
            ],
          ),
          const Spacer(),
          Column(
            children: [
              Text(
                isAvailable ? 'AVAILABLE' : 'OUT OF STOCK',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.1,
                  color: isAvailable ? Colors.teal : Colors.redAccent.shade100,
                ),
              ),
              const SizedBox(height: 4),
              Transform.scale(
                scale: 0.9,
                child: Switch(
                  value: isAvailable,
                  activeColor: const Color(0xFFB71C1C),
                  activeTrackColor: const Color(0xFFB71C1C).withOpacity(0.2),
                  onChanged: (value) {
                    setState(() => stock[group] = value);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.fromLTRB(30, 10, 30, 30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.cloud_done_outlined, color: Colors.blueGrey.shade300, size: 16),
          const SizedBox(width: 8),
          Text(
            'Syncing changes to cloud...',
            style: TextStyle(
              color: Colors.blueGrey.shade300,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}