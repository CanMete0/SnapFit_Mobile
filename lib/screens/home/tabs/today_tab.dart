import 'package:flutter/material.dart';
import '../../widgets/glass_card.dart';

class TodayTab extends StatelessWidget {
  const TodayTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'BUGÜN NE YAPTIK?',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          _buildDailySummary(),
          const SizedBox(height: 16),
          _buildWaterTracker(),
          const SizedBox(height: 16),
          _buildTodayProgram(),
        ],
      ),
    );
  }

  Widget _buildDailySummary() {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Günlük Kalori',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              Text(
                '2200 kcal',
                style: const TextStyle(fontWeight: FontWeight.w900, color: Color(0xFF10B981)),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Main Calorie Bar
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: const LinearProgressIndicator(
              value: 0.4,
              minHeight: 12,
              backgroundColor: Color(0xFF1E293B),
              color: Color(0xFF10B981),
            ),
          ),
          const SizedBox(height: 20),
          // Macros
          Row(
            children: [
              Expanded(child: _buildMacroItem('Protein', '40g', '150g', const Color(0xFF10B981), 0.25)),
              const SizedBox(width: 8),
              Expanded(child: _buildMacroItem('Karb', '120g', '250g', const Color(0xFF3B82F6), 0.48)),
              const SizedBox(width: 8),
              Expanded(child: _buildMacroItem('Yağ', '30g', '60g', const Color(0xFFF59E0B), 0.5)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMacroItem(String label, String current, String target, Color color, double progress) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B).withOpacity(0.5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text('$current', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: color)),
          Text('/$target', style: const TextStyle(fontSize: 9, color: Colors.grey)),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 4,
              backgroundColor: const Color(0xFF0F172A),
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWaterTracker() {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Su Tüketimi', style: TextStyle(fontWeight: FontWeight.bold)),
              Text('0 / 2500 ml', style: TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(8, (index) {
              bool isFilled = index < 2; // Mock data
              return Icon(
                isFilled ? Icons.water_drop_rounded : Icons.water_drop_outlined,
                color: isFilled ? const Color(0xFF3B82F6) : Colors.grey.withOpacity(0.3),
                size: 28,
              );
            }),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add, size: 16),
                  label: const Text('250ml', style: TextStyle(fontSize: 12)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E293B),
                    foregroundColor: const Color(0xFF3B82F6),
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add, size: 16),
                  label: const Text('500ml', style: TextStyle(fontSize: 12)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E293B),
                    foregroundColor: const Color(0xFF3B82F6),
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTodayProgram() {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Günün Egzersizi', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B).withOpacity(0.5),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: const Row(
              children: [
                Icon(Icons.directions_run_rounded, color: Color(0xFF10B981), size: 32),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Bugün İçin Program Yok', style: TextStyle(fontWeight: FontWeight.bold)),
                      SizedBox(height: 4),
                      Text('Yeni bir program oluştur veya hazır seç.', style: TextStyle(fontSize: 11, color: Colors.grey)),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right_rounded, color: Colors.grey),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
