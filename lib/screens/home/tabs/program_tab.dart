import 'package:flutter/material.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/custom_button.dart';

class ProgramTab extends StatelessWidget {
  const ProgramTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'ANTRENMAN PROGRAMI',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          _buildDayNavigator(),
          const SizedBox(height: 16),
          _buildActiveProgram(),
          const SizedBox(height: 20),
          const Text(
            'YENİ PROGRAM',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          _buildActionCards(),
        ],
      ),
    );
  }

  Widget _buildDayNavigator() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B).withOpacity(0.5),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.chevron_left_rounded, color: Colors.white),
            onPressed: () {},
          ),
          const Column(
            children: [
              Text('Bugün', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text('11 Ağustos 2026', style: TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.chevron_right_rounded, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildActiveProgram() {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Günün Programı', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              Icon(Icons.edit_rounded, color: Colors.grey, size: 18),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF0F172A).withOpacity(0.5),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: const Center(
              child: Text(
                'Bu gün için atanmış bir antrenman yok.',
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionCards() {
    return Column(
      children: [
        _buildActionCard(
          title: 'Programını Sen Oluştur',
          subtitle: 'Kendi egzersizlerini seç.',
          icon: Icons.add_circle_outline_rounded,
          color: const Color(0xFF10B981),
        ),
        const SizedBox(height: 12),
        _buildActionCard(
          title: 'Yapay Zeka ile Oluştur',
          subtitle: 'Hedefine özel program.',
          icon: Icons.auto_awesome_rounded,
          color: const Color(0xFF8B5CF6), // Purple for AI
        ),
        const SizedBox(height: 12),
        _buildActionCard(
          title: 'Hazır Programlar',
          subtitle: 'Push/Pull/Legs ve Full Body',
          icon: Icons.folder_special_rounded,
          color: const Color(0xFFF59E0B),
        ),
      ],
    );
  }

  Widget _buildActionCard({required String title, required String subtitle, required IconData icon, required Color color}) {
    return GestureDetector(
      onTap: () {},
      child: GlassCard(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey, size: 16),
          ],
        ),
      ),
    );
  }
}
