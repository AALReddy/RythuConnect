import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class PublicSchemesScreen extends ConsumerStatefulWidget {
  const PublicSchemesScreen({super.key});

  @override
  ConsumerState<PublicSchemesScreen> createState() => _PublicSchemesScreenState();
}

class _PublicSchemesScreenState extends ConsumerState<PublicSchemesScreen> {
  int _selectedTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Schemes & Market Info'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/farming.jpeg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withValues(alpha: 0.2),
                Colors.black.withValues(alpha: 0.6),
              ],
            ),
          ),
          child: Column(
            children: [
              // Tab bar
              Container(
                margin: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    _TabButton(
                      label: 'Schemes',
                      isSelected: _selectedTabIndex == 0,
                      onTap: () => setState(() => _selectedTabIndex = 0),
                    ),
                    _TabButton(
                      label: 'Crop Prices',
                      isSelected: _selectedTabIndex == 1,
                      onTap: () => setState(() => _selectedTabIndex = 1),
                    ),
                    _TabButton(
                      label: 'Market Trends',
                      isSelected: _selectedTabIndex == 2,
                      onTap: () => setState(() => _selectedTabIndex = 2),
                    ),
                  ],
                ),
              ),
              // Tab content
              Expanded(
                child: IndexedStack(
                  index: _selectedTabIndex,
                  children: const [
                    _SchemesTab(),
                    _CropPricesTab(),
                    _MarketTrendsTab(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _TabButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? Colors.green : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.green,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

class _SchemesTab extends StatelessWidget {
  const _SchemesTab();

  @override
  Widget build(BuildContext context) {
    final schemes = [
      {
        'name': 'PM-KISAN',
        'description': 'Direct income support of ₹6,000 per year to farmers',
        'eligibility': 'Small and marginal farmers',
        'status': 'Active',
        'color': Colors.blue,
      },
      {
        'name': 'YSR Rythu Bharosa',
        'description': 'Financial assistance of ₹13,500 per year to farmers',
        'eligibility': 'Andhra Pradesh farmers',
        'status': 'Active',
        'color': Colors.green,
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: schemes.length,
      itemBuilder: (context, index) {
        final scheme = schemes[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.95),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  scheme['name'] as String,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(scheme['description'] as String),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _CropPricesTab extends StatelessWidget {
  const _CropPricesTab();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Crop Prices with Real-time Charts',
        style: TextStyle(color: Colors.white, fontSize: 18),
      ),
    );
  }
}

class _MarketTrendsTab extends StatelessWidget {
  const _MarketTrendsTab();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Market Trends & Analysis',
        style: TextStyle(color: Colors.white, fontSize: 18),
      ),
    );
  }
}
