import 'package:flutter/material.dart';

class TableLayoutScreen extends StatelessWidget {
  const TableLayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () {},
        ),
        title: const Text(
          'Table Layout',
          style: TextStyle(color: Colors.black87),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Row(
              children: [
                _TopButton(title: 'Help Video Tutorial'),
                const SizedBox(width: 8),
                _TopButton(title: 'Menu'),
                const SizedBox(width: 8),
                _IconBadge(icon: Icons.restaurant_menu, count: 7),
                const SizedBox(width: 8),
                const CircleAvatar(
                  radius: 14,
                  backgroundColor: Colors.teal,
                  child: Icon(Icons.person, color: Colors.white, size: 16),
                ),
                const SizedBox(width: 8),
                const Text('Kapil', style: TextStyle(color: Colors.black87)),
                const SizedBox(width: 16),
              ],
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _ActionButton(title: 'Sync Table', icon: Icons.sync),
                const SizedBox(width: 8),
                _ActionButton(title: 'Reservations List', icon: Icons.list_alt),
                const SizedBox(width: 8),
                _ActionButton(
                  title: 'Merge Tables',
                  icon: Icons.table_restaurant,
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00AFAA),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  child: const Text('Default Layout'),
                ),
              ],
            ),

            const SizedBox(height: 20),
            const Text(
              'Table',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // Table Grid
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 6,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1,
                ),
                itemCount: 20,
                itemBuilder: (context, index) {
                  return _TableCard(
                    tableName: '0${index + 1}',
                    seats: index % 2 == 0 ? 4 : 5,
                    statusColor: Colors.green.shade300,
                  );
                },
              ),
            ),

            // Legend
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                _LegendDot(color: Colors.green, label: 'Available'),
                _LegendDot(color: Colors.orange, label: 'Cooking'),
                _LegendDot(color: Colors.teal, label: 'Ready to Serve'),
                _LegendDot(color: Colors.grey, label: 'Served'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String title;
  final IconData icon;
  const _ActionButton({required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.teal.shade50,
        foregroundColor: Colors.teal,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      ),
      icon: Icon(icon, size: 18),
      label: Text(title),
    );
  }
}

class _TopButton extends StatelessWidget {
  final String title;
  const _TopButton({required this.title});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.teal.shade50,
        foregroundColor: Colors.teal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
      child: Text(title),
    );
  }
}

class _IconBadge extends StatelessWidget {
  final IconData icon;
  final int count;
  const _IconBadge({required this.icon, required this.count});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Icon(icon, color: Colors.teal, size: 28),
        Positioned(
          right: 0,
          child: CircleAvatar(
            radius: 8,
            backgroundColor: Colors.red,
            child: Text(
              '$count',
              style: const TextStyle(fontSize: 10, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}

class _TableCard extends StatelessWidget {
  final String tableName;
  final int seats;
  final Color statusColor;
  final String status; // New field for status

  const _TableCard({
    required this.tableName,
    required this.seats,
    required this.statusColor,
    this.status = 'Available', // Default status
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: statusColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.person, size: 16, color: Colors.blue),
                  Text(
                    ' - $seats',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Tooltip(
                message: status, // Tooltip for status
                child: Text(
                  tableName,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            top: 6,
            left: 6,
            child: CircleAvatar(
              radius: 12,
              backgroundColor: Colors.orange.shade100,
              child: const Icon(
                Icons.restaurant,
                color: Colors.orange,
                size: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;
  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          CircleAvatar(radius: 6, backgroundColor: color),
          const SizedBox(width: 4),
          Text(label, style: const TextStyle(color: Colors.black87)),
        ],
      ),
    );
  }
}
