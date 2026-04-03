import 'package:flutter/material.dart';
import '../../services/ai_service.dart';
import '../../models/trip.dart';
import '../../providers/app_providers.dart';
import '../../services/dummy_data.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../trips/itinerary_screen.dart';

class AiAssistantScreen extends ConsumerStatefulWidget {
  const AiAssistantScreen({super.key});

  @override
  ConsumerState<AiAssistantScreen> createState() => _AiAssistantScreenState();
}

class _AiAssistantScreenState extends ConsumerState<AiAssistantScreen> {
  final _budgetController = TextEditingController();
  final _daysController = TextEditingController(text: '3');
  bool _isGenerating = false;
  String? _selectedTier;

  final _tiers = [
    {'label': 'Low (₹500–₹1500/day)', 'value': '1000', 'emoji': '🎒'},
    {'label': 'Mid (₹1500–₹4000/day)', 'value': '3000', 'emoji': '🏨'},
    {'label': 'High (₹4000+/day)', 'value': '8000', 'emoji': '👑'},
  ];

  @override
  void dispose() {
    _budgetController.dispose();
    _daysController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        title: Text('AI Trip Planner', style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface)),
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [BoxShadow(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.06), blurRadius: 8)],
            ),
            child: Icon(Icons.arrow_back_ios_new, size: 16, color: Theme.of(context).colorScheme.onSurface),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 28),
            _buildBudgetTiers(),
            const SizedBox(height: 24),
            _buildCustomBudget(),
            const SizedBox(height: 24),
            _buildDaysInput(),
            const SizedBox(height: 32),
            _buildGenerateButton(),
            if (_isGenerating) ...[
              const SizedBox(height: 32),
              Center(
                child: Column(
                  children: [
                    CircularProgressIndicator(color: Theme.of(context).colorScheme.primary, strokeWidth: 3),
                    const SizedBox(height: 16),
                    Text(
                      'Crafting your Mumbai plan...',
                      style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7), fontSize: 14),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 28),
            _buildOptimizerSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Theme.of(context).colorScheme.primary, Theme.of(context).colorScheme.secondary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Icon(Icons.auto_awesome_rounded, color: Theme.of(context).colorScheme.onPrimary, size: 40),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Mumbai Smart Planner',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Real itineraries, real prices, real Mumbai',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onPrimary.withValues(alpha: 0.85),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBudgetTiers() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select Budget Tier',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface),
        ),
        const SizedBox(height: 12),
        Column(
          children: _tiers.map((tier) {
            final isSelected = _selectedTier == tier['value'];
            return GestureDetector(
              onTap: () => setState(() {
                _selectedTier = tier['value'] as String;
                _budgetController.text = tier['value'] as String;
              }),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isSelected ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.12) : Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isSelected ? Theme.of(context).colorScheme.primary : Colors.transparent,
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Text(tier['emoji'] as String, style: const TextStyle(fontSize: 24)),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        tier['label'] as String,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: isSelected ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.onSurface,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    if (isSelected)
                      Icon(Icons.check_circle_rounded, color: Theme.of(context).colorScheme.primary, size: 20),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildCustomBudget() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Or enter custom daily budget (₹)',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7)),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _budgetController,
          keyboardType: TextInputType.number,
          onChanged: (_) => setState(() => _selectedTier = null),
          decoration: InputDecoration(
            hintText: 'e.g. 2500',
            prefixText: '₹  ',
            fillColor: Theme.of(context).colorScheme.surface,
            filled: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDaysInput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Number of days in Mumbai',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7)),
        ),
        const SizedBox(height: 10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [1, 2, 3, 5, 7].map((d) {
              final isSelected = _daysController.text == '$d';
            return GestureDetector(
              onTap: () => setState(() => _daysController.text = '$d'),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.only(right: 10),
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.05),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Text(
                  '$d day${d > 1 ? 's' : ''}',
                  style: TextStyle(
                    color: isSelected ? Theme.of(context).colorScheme.onPrimary : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ),
            );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildGenerateButton() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton.icon(
        onPressed: _isGenerating ? null : _generatePlan,
        style: ElevatedButton.styleFrom(
          backgroundColor: Theme.of(context).colorScheme.primary,
          foregroundColor: Theme.of(context).colorScheme.onPrimary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 0,
        ),
        icon: const Icon(Icons.auto_awesome_rounded, size: 20),
        label: Text(
          'Generate Mumbai Itinerary',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Theme.of(context).colorScheme.onPrimary),
        ),
      ),
    );
  }

  Widget _buildOptimizerSection() {
    return GestureDetector(
      onTap: _isGenerating ? null : _optimizeBudget,
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Theme.of(context).colorScheme.secondary.withValues(alpha: 0.3)),
          boxShadow: [
            BoxShadow(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.04), blurRadius: 12),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.secondary.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text('💡', style: TextStyle(fontSize: 22)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Optimize for Mumbai Transit',
                    style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface),
                  ),
                  Text(
                    'Smart tips to save ₹ on your trip',
                    style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6), fontSize: 12),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 14, color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6)),
          ],
        ),
      ),
    );
  }

  void _generatePlan() async {
    final budget = double.tryParse(_budgetController.text) ?? 1000.0;
    final daysCount = int.tryParse(_daysController.text) ?? 3;
    final totalBudget = budget * daysCount;

    setState(() => _isGenerating = true);
    await Future.delayed(const Duration(seconds: 2));

    final days = AiService.generatePersonalizedItinerary(budget, daysCount);

    if (!mounted) return;
    setState(() => _isGenerating = false);

    final tripId = 'ai_trip_${DateTime.now().millisecondsSinceEpoch}';
    final tierLabel = budget < 500
        ? 'Ultra Budget'
        : budget < 1500
            ? 'Budget'
            : budget < 4000
                ? 'Mid-Range'
                : 'Luxury';
    final mockTrip = Trip(
      id: tripId,
      title: '$tierLabel Mumbai Trip',
      location: 'Mumbai, India',
      imageUrl: DummyDataService.getTrips().first.imageUrl,
      price: totalBudget,
      durationDays: days.length,
      description: 'A custom ${days.length}-day $tierLabel itinerary for Mumbai, tailored to your budget of ₹${budget.toInt()}/day.',
      highlights: ['Local Experience', 'Budget Aware', 'Real Mumbai'],
      itinerary: Map.fromEntries(
        days.asMap().entries.map((e) => MapEntry(e.key + 1, e.value)),
      ),
    );

    ref.read(tripsProvider.notifier).state = [...ref.read(tripsProvider), mockTrip];

    if (!mounted) return;
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ItineraryScreen(trip: mockTrip)),
    );
  }

  void _optimizeBudget() async {
    final budget = double.tryParse(_budgetController.text) ?? 1000.0;
    setState(() => _isGenerating = true);
    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) return;
    setState(() => _isGenerating = false);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Text('💡', style: TextStyle(fontSize: 24)),
                const SizedBox(width: 10),
                Text(
                  'Budget Optimization Tips',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'For your daily budget of ₹${budget.toInt()}, here\'s how to make the most of Mumbai:',
              style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7), fontSize: 13),
            ),
            const SizedBox(height: 20),
            _optimizeTip('🚆', 'Transport', 'Use Mumbai Local Smart Card instead of Uber. Saves up to ₹400/day.'),
            _optimizeTip('🏨', 'Housing', 'Stay in Colaba or Bandra hostels/Airbnbs instead of hotels. Saves ₹800–₹2000/night.'),
            _optimizeTip('🍽️', 'Food', 'Eat at Khao Gallis and local dhabas. A full meal = ₹80–₹150.'),
            _optimizeTip('🎭', 'Activities', 'Marine Drive, Gateway, Haji Ali — all free. Skip paid tours.'),
            _optimizeTip('🛍️', 'Shopping', 'Bargain at Colaba Causeway. Never pay the first price!'),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Theme.of(context).colorScheme.onPrimary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  elevation: 0,
                ),
                child: Text('Got it!', style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onPrimary)),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _optimizeTip(String emoji, String category, String tip) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(category, style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface, fontSize: 14)),
                Text(tip, style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7), fontSize: 13, height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
