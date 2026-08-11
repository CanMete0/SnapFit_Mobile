import 'package:flutter/material.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/custom_button.dart';
import '../home/main_layout.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentStep = 0;

  // Controllers for Step 0
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _stepGoalController = TextEditingController(text: '10000');
  String _selectedSex = '';

  // Controllers for Step 1
  String _selectedActivity = '1.55';
  String _selectedGoal = 'recomp';

  void _nextStep() {
    if (_currentStep == 0) {
      if (_nameController.text.isEmpty ||
          _heightController.text.isEmpty ||
          _weightController.text.isEmpty ||
          _ageController.text.isEmpty ||
          _selectedSex.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Lütfen tüm alanları doldurun')),
        );
        return;
      }
    }
    
    if (_currentStep < 2) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      setState(() => _currentStep++);
    } else {
      _finishOnboard();
    }
  }

  void _prevStep() {
    if (_currentStep > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      setState(() => _currentStep--);
    }
  }

  void _finishOnboard() {
    // Profil hazır, Ana sayfaya geçiş yap.
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const MainLayout()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              const Text(
                'SNAPFIT',
                style: TextStyle(
                  color: Color(0xFF10B981),
                  fontWeight: FontWeight.w900,
                  fontSize: 12,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Önce Seni Tanıyalım.',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Profilini tamamlamadan uygulamayı kullanamazsın. Böylece kalori, makro, su ve hedeflerin sana göre hesaplanır.',
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (index) => _buildDot(index)),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: PageView(
                  controller: _pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    _buildStep0(),
                    _buildStep1(),
                    _buildStep2(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDot(int index) {
    bool isActive = index <= _currentStep;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: isActive ? 24 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF10B981) : Colors.grey.withOpacity(0.3),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }

  Widget _buildStep0() {
    return SingleChildScrollView(
      child: GlassCard(
        child: Column(
          children: [
            _buildTextField('Ad Soyad', 'Örn. Can Mete', _nameController),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: _buildTextField('Boy (cm)', '175', _heightController, isNumber: true)),
                const SizedBox(width: 12),
                Expanded(child: _buildTextField('Kilo (kg)', '75', _weightController, isNumber: true)),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: _buildTextField('Yaş', '25', _ageController, isNumber: true)),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildDropdown('Cinsiyet', ['Erkek', 'Kadın'], _selectedSex, (val) {
                    setState(() => _selectedSex = val == 'Erkek' ? 'male' : (val == 'Kadın' ? 'female' : ''));
                  }),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildTextField('Günlük Adım Hedefi', 'Örn. 5000', _stepGoalController, isNumber: true),
            const SizedBox(height: 20),
            CustomButton(text: 'Devam Et →', onPressed: _nextStep),
          ],
        ),
      ),
    );
  }

  Widget _buildStep1() {
    return SingleChildScrollView(
      child: GlassCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildDropdown(
              'Günlük Hareket Düzeyi',
              [
                'Çok Az Hareket',
                'Hafif Aktif · 1–3 Gün',
                'Orta Aktif · 3–5 Gün',
                'Çok Aktif · 6–7 Gün',
                'Çok Yoğun / Fiziksel İş'
              ],
              'Orta Aktif · 3–5 Gün', // default representation
              (val) {
                // Map back to value
                if (val!.contains('Çok Az')) _selectedActivity = '1.2';
                else if (val.contains('Hafif')) _selectedActivity = '1.375';
                else if (val.contains('Orta')) _selectedActivity = '1.55';
                else if (val.contains('Çok Aktif')) _selectedActivity = '1.725';
                else _selectedActivity = '1.9';
                setState(() {});
              },
            ),
            const SizedBox(height: 20),
            const Text('Hedefin', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
            const SizedBox(height: 8),
            _buildGoalCard('cut', 'Kilo Ver / Yağ Yak', 'Yağ kaybı için kontrollü kalori açığı.'),
            const SizedBox(height: 8),
            _buildGoalCard('recomp', 'Yağ Yak + Kas Kazan', 'Kas koruyarak hafif yağ kaybı.'),
            const SizedBox(height: 8),
            _buildGoalCard('bulk', 'Kilo Al / Kas Kazan', 'Kas gelişimi için kalori fazlası.'),
            const SizedBox(height: 20),
            CustomButton(text: 'Devam Et →', onPressed: _nextStep),
            const SizedBox(height: 8),
            CustomButton(text: '← Geri', onPressed: _prevStep, isPrimary: false),
          ],
        ),
      ),
    );
  }

  Widget _buildStep2() {
    return SingleChildScrollView(
      child: GlassCard(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white.withOpacity(0.1)),
              ),
              child: const Text(
                'Değerleriniz hesaplanıyor...\nBurada kullanıcının kalori ve makro önizlemesi yer alacaktır.',
                style: TextStyle(color: Colors.white),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Bu değerler başlangıç tahminidir. İlerleme verilerine göre hedefini zaman içinde yeniden ayarlayabilirsin.',
              style: TextStyle(color: Colors.grey, fontSize: 12),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            CustomButton(text: 'SnapFit\\'i Başlat', onPressed: _nextStep, color: const Color(0xFF10B981)),
            const SizedBox(height: 8),
            CustomButton(text: '← Geri', onPressed: _prevStep, isPrimary: false),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, String hint, TextEditingController controller, {bool isNumber = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey)),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          keyboardType: isNumber ? TextInputType.number : TextInputType.text,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: Colors.white.withOpacity(0.3)),
            filled: true,
            fillColor: const Color(0xFF0F172A).withOpacity(0.5),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.white.withOpacity(0.1)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.white.withOpacity(0.1)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFF10B981)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdown(String label, List<String> items, String currentValue, Function(String?) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey)),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: const Color(0xFF0F172A).withOpacity(0.5),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              isExpanded: true,
              dropdownColor: const Color(0xFF1E293B),
              value: currentValue.isEmpty ? null : (items.contains(currentValue) ? currentValue : null),
              hint: Text('Seç', style: TextStyle(color: Colors.white.withOpacity(0.3))),
              icon: const Icon(Icons.arrow_drop_down, color: Colors.grey),
              style: const TextStyle(color: Colors.white),
              items: items.map((String val) {
                return DropdownMenuItem<String>(
                  value: val,
                  child: Text(val),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGoalCard(String goalKey, String title, String desc) {
    bool isSelected = _selectedGoal == goalKey;
    return GestureDetector(
      onTap: () => setState(() => _selectedGoal = goalKey),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF10B981).withOpacity(0.1) : const Color(0xFF0F172A).withOpacity(0.5),
          border: Border.all(
            color: isSelected ? const Color(0xFF10B981) : Colors.white.withOpacity(0.1),
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                color: isSelected ? const Color(0xFF10B981) : Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              desc,
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
