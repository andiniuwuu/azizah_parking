import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ITS Parking Monitor',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
      ),
      home: const ParkingMonitorScreen(),
    );
  }
}

class ParkingMonitorScreen extends StatefulWidget {
  const ParkingMonitorScreen({super.key});

  @override
  State<ParkingMonitorScreen> createState() => _ParkingMonitorScreenState();
}

class _ParkingMonitorScreenState extends State<ParkingMonitorScreen> {
  final zones = [
    ParkingZone('Lantai 1', 30, 24),
    ParkingZone('Lantai 2', 35, 31),
    ParkingZone('Lantai 3', 30, 20),
    ParkingZone('VIP Zone', 25, 12),
  ];

  int get occupied => zones.fold(0, (s, z) => s + z.occupied);
  int get total => zones.fold(0, (s, z) => s + z.total);
  int get available => total - occupied;
  int get percent => ((occupied / total) * 100).toInt();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Gradient
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.blueGrey[900]!,
                  Colors.blueGrey[700]!,
                  Colors.blueGrey[600]!,
                  Colors.grey[100]!,
                ],
                stops: const [0, 0.3, 0.6, 1],
              ),
            ),
          ),
          // Decorative Circles
          Positioned(
            top: -100,
            right: -80,
            child: _buildCircle(300, Colors.blue[700]!),
          ),
          Positioned(
            bottom: -50,
            left: -100,
            child: _buildCircle(250, Colors.blueGrey[300]!),
          ),
          // Main Content
          SafeArea(
            child: Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      const Text(
                        'ITS PARKING',
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 2,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Sistem Monitoring Parkir',
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.grey[200],
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ],
                  ),
                ),
                // Summary Cards
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    children: [
                      _buildCard('TOTAL SLOT', '$total'),
                      const SizedBox(width: 16),
                      _buildCard('TERSEDIA', '$available'),
                      const SizedBox(width: 16),
                      _buildCard('TERISI', '$occupied'),
                    ],
                  ),
                ),
                // Occupancy Progress
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Tingkat Okupansi: $percent%',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: occupied / total,
                          minHeight: 16,
                          backgroundColor: Colors.grey[300],
                          valueColor: AlwaysStoppedAnimation(
                            percent > 80
                                ? Colors.blueGrey[600]!
                                : Colors.blueGrey[400]!,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Zone List
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 8,
                    ),
                    itemCount: zones.length,
                    itemBuilder: (_, i) => _buildZoneCard(zones[i]),
                  ),
                ),
                // Footer
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.blueGrey[600]!,
                              Colors.blueGrey[500]!,
                              Colors.blueGrey[600]!,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildStatusColumn('Status', '● AKTIF'),
                            Container(
                              width: 1,
                              height: 40,
                              color: Colors.blueGrey[400],
                            ),
                            _buildStatusColumn('Update', 'Real-Time'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCircle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withAlpha(30),
      ),
    );
  }

  Widget _buildCard(String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.blueGrey[100]!, width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.blueGrey.withAlpha(51),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.blueGrey[600],
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color(0xFF546E7A),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildZoneCard(ParkingZone zone) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withAlpha(51),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  zone.name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF37474F),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Terisi: ${zone.occupied}/${zone.total}',
                  style: TextStyle(fontSize: 14, color: Colors.blueGrey[600]),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.blueGrey[400]!.withAlpha(51),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.blueGrey[400]!, width: 2),
            ),
            child: Text(
              '${((zone.occupied / zone.total) * 100).toInt()}%',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF78909C),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusColumn(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[300],
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.blueGrey[100],
          ),
        ),
      ],
    );
  }
}

class ParkingZone {
  final String name;
  final int total;
  final int occupied;

  ParkingZone(this.name, this.total, this.occupied);
}
