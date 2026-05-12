import 'package:flutter/material.dart';

class DashboardTileData {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;
  DashboardTileData({required this.title, required this.icon, required this.color, this.onTap});
}

class DashboardTile extends StatelessWidget {
  final DashboardTileData data;
  const DashboardTile({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: data.onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(color: Theme.of(context).cardTheme.color, borderRadius: BorderRadius.circular(16), border: Border.all(color: data.color.withOpacity(0.2))),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: data.color.withOpacity(0.1), borderRadius: BorderRadius.circular(14)), child: Icon(data.icon, color: data.color, size: 28)),
          const SizedBox(height: 12),
          Text(data.title, textAlign: TextAlign.center, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Theme.of(context).textTheme.titleMedium?.color)),
        ]),
      ),
    );
  }
}
