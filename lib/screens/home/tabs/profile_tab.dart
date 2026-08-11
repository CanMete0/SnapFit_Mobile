import 'package:flutter/material.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/custom_button.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildProfileHeader(),
          const SizedBox(height: 24),
          const Text(
            'GÜNLÜK HEDEFLERİN',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          _buildGoalInfo('Kalori', '2200 kcal', Icons.local_fire_department_rounded, const Color(0xFF10B981)),
          const SizedBox(height: 8),
          _buildGoalInfo('Adım', '10000', Icons.directions_walk_rounded, const Color(0xFF8B5CF6)),
          const SizedBox(height: 8),
          _buildGoalInfo('Su', '2500 ml', Icons.water_drop_rounded, const Color(0xFF3B82F6)),
          const SizedBox(height: 24),
          const Text(
            'MOTİVASYON NOTU',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          _buildMotivationNote(),
          const SizedBox(height: 24),
          CustomButton(
            text: 'Verileri Sıfırla (Çıkış Yap)',
            onPressed: () {},
            color: const Color(0xFFEF4444), // Red color for reset
          ),
        ],
      ),
    );
  }

  Widget _buildProfileHeader() {
    return GlassCard(
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: const Color(0xFF10B981).withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.person_rounded, size: 32, color: Color(0xFF10B981)),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Can Mete', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                SizedBox(height: 4),
                Text('Yağ Yak + Kas Kazan', style: TextStyle(color: Color(0xFF10B981), fontSize: 12)),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.edit_rounded, color: Colors.grey),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildGoalInfo(String label, String value, IconData icon, Color color) {
    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold))),
          Text(value, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildMotivationNote() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B).withOpacity(0.5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: const TextField(
        maxLines: 3,
        style: TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: 'Bugün nasılsın? Ne hissediyorsun?',
          hintStyle: TextStyle(color: Colors.grey),
          border: InputBorder.none,
        ),
      ),
    );
  }
}
