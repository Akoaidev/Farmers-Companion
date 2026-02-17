import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../chat/screens/chat_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // User selections
  String _selectedLanguage = 'en';
  String _experienceLevel = 'beginner';
  final List<String> _selectedCrops = [];

  final List<Map<String, String>> _languages = [
    {'code': 'en', 'name': 'English'},
    {'code': 'fr', 'name': 'Français'},
    {'code': 'es', 'name': 'Español'},
    {'code': 'sw', 'name': 'Kiswahili'},
    {'code': 'ha', 'name': 'Hausa'},
    {'code': 'ig', 'name': 'Igbo'},
  ];

  final List<String> _experienceLevels = ['beginner', 'intermediate', 'expert'];

  final List<Map<String, String>> _commonCrops = [
    {'id': 'maize', 'name': 'Maize / Corn'},
    {'id': 'rice', 'name': 'Rice'},
    {'id': 'cassava', 'name': 'Cassava'},
    {'id': 'tomato', 'name': 'Tomatoes'},
    {'id': 'beans', 'name': 'Beans'},
    {'id': 'yam', 'name': 'Yam'},
    {'id': 'potato', 'name': 'Potatoes'},
    {'id': 'pepper', 'name': 'Peppers'},
    {'id': 'groundnut', 'name': 'Groundnuts'},
    {'id': 'plantain', 'name': 'Plantain'},
  ];

  void _nextPage() {
    if (_currentPage < 3) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _completeOnboarding();
    }
  }

  void _completeOnboarding() {
    // TODO: Save user profile to database
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const ChatScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Progress indicator
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: List.generate(4, (index) {
                  return Expanded(
                    child: Container(
                      height: 4,
                      margin: const EdgeInsets.symmetric(horizontal: 2),
                      decoration: BoxDecoration(
                        color: index <= _currentPage
                            ? AppColors.primary
                            : AppColors.offline,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  );
                }),
              ),
            ),

            // Pages
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (page) => setState(() => _currentPage = page),
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _buildWelcomePage(),
                  _buildLanguagePage(),
                  _buildCropsPage(),
                  _buildExperiencePage(),
                ],
              ),
            ),

            // Navigation buttons
            Padding(
              padding: const EdgeInsets.all(24),
              child: Row(
                children: [
                  if (_currentPage > 0)
                    TextButton(
                      onPressed: () => _pageController.previousPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      ),
                      child: const Text('Back'),
                    ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: _nextPage,
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(140, 52),
                    ),
                    child: Text(
                        _currentPage == 3 ? AppStrings.getStarted : AppStrings.next),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomePage() {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.eco, size: 80, color: AppColors.primary),
          const SizedBox(height: 24),
          Text(
            AppStrings.welcomeTitle,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            AppStrings.welcomeSubtitle,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.textSecondary,
                ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildLanguagePage() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppStrings.selectLanguage,
              style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: _languages.length,
              itemBuilder: (context, index) {
                final lang = _languages[index];
                final isSelected = _selectedLanguage == lang['code'];
                return ListTile(
                  title: Text(lang['name']!,
                      style: const TextStyle(fontSize: 18)),
                  trailing:
                      isSelected ? const Icon(Icons.check, color: AppColors.primary) : null,
                  selected: isSelected,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                  onTap: () =>
                      setState(() => _selectedLanguage = lang['code']!),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCropsPage() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppStrings.selectCrops,
              style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text('Select all that apply',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  )),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: _commonCrops.length,
              itemBuilder: (context, index) {
                final crop = _commonCrops[index];
                final isSelected = _selectedCrops.contains(crop['id']);
                return CheckboxListTile(
                  title: Text(crop['name']!, style: const TextStyle(fontSize: 16)),
                  value: isSelected,
                  activeColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                  onChanged: (checked) {
                    setState(() {
                      if (checked == true) {
                        _selectedCrops.add(crop['id']!);
                      } else {
                        _selectedCrops.remove(crop['id']!);
                      }
                    });
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExperiencePage() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppStrings.selectExperience,
              style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 24),
          ..._experienceLevels.map((level) {
            final isSelected = _experienceLevel == level;
            final icons = {
              'beginner': Icons.spa,
              'intermediate': Icons.agriculture,
              'expert': Icons.emoji_events,
            };
            final descriptions = {
              'beginner': 'I\'m new to farming or gardening',
              'intermediate': 'I\'ve been farming for a few seasons',
              'expert': 'I\'m an experienced farmer',
            };

            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: InkWell(
                onTap: () => setState(() => _experienceLevel = level),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: isSelected ? AppColors.primary : AppColors.offline,
                      width: isSelected ? 2 : 1,
                    ),
                    borderRadius: BorderRadius.circular(12),
                    color: isSelected
                        ? AppColors.primary.withValues(alpha: 0.05)
                        : null,
                  ),
                  child: Row(
                    children: [
                      Icon(icons[level],
                          size: 32,
                          color:
                              isSelected ? AppColors.primary : AppColors.textSecondary),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              level[0].toUpperCase() + level.substring(1),
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: isSelected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              descriptions[level]!,
                              style: TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
