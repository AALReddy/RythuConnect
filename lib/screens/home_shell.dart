import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rythu_connect/screens/storage_locator_screen.dart';
import 'package:rythu_connect/screens/comprehensive_schemes_screen.dart';
import 'package:rythu_connect/screens/market_connect_screen.dart';
import 'package:rythu_connect/screens/listings_hub_screen.dart';
import 'package:go_router/go_router.dart';

class HomeShell extends ConsumerStatefulWidget {
  const HomeShell({super.key});

  @override
  ConsumerState<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends ConsumerState<HomeShell> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
          final pages = <Widget>[
        const ComprehensiveSchemesScreen(), // First page after login
        const MarketConnectScreen(),
        const StorageLocatorScreen(),
        const ListingsHubScreen(),
        const _ProfileScreen(),
      ];

    return Scaffold(
      body: Stack(
        children: [
          // Full screen background
          Container(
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
              child: IndexedStack(
                index: _currentIndex,
                children: pages,
              ),
            ),
          ),
          
          // Bottom navigation
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
                            child: SizedBox(
                  height: 80, // Reduced from default height
                  child: NavigationBar(
                height: 80, // Reduced height
                selectedIndex: _currentIndex,
                onDestinationSelected: (idx) => setState(() => _currentIndex = idx),
                destinations: const [
                  NavigationDestination(
                    icon: Icon(Icons.campaign_outlined, size: 30), // Reduced icon size
                    selectedIcon: Icon(Icons.campaign, size: 30), // Reduced icon size
                    label: 'Info',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.store_mall_directory_outlined, size: 30), // Reduced icon size
                    selectedIcon: Icon(Icons.store_mall_directory, size: 30), // Reduced icon size
                    label: 'Market',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.warehouse_outlined, size: 30), // Reduced icon size
                    selectedIcon: Icon(Icons.warehouse, size: 30), // Reduced icon size
                    label: 'Storage',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.inventory_2_outlined, size: 30), // Reduced icon size
                    selectedIcon: Icon(Icons.inventory_2, size: 30), // Reduced icon size
                    label: 'Listings',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.account_circle_outlined, size: 30), // Reduced icon size
                    selectedIcon: Icon(Icons.account_circle, size: 30), // Reduced icon size
                    label: 'Profile',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}







class _ProfileScreen extends StatelessWidget {
  const _ProfileScreen();

  @override
  Widget build(BuildContext context) {
    return Container(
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
        child: SafeArea(
          child: Stack(
            children: [
              // Main content
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const SizedBox(height: 60), // Space for logout button
                    const CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.person, size: 50, color: Colors.green),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Farmer Profile',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 32),
                    Expanded(
                      child: ListView(
                        padding: const EdgeInsets.only(bottom: 100), // Add bottom padding for navbar
                        children: [
                          _ProfileEditField(
                            icon: Icons.person,
                            label: 'Name',
                            value: 'John Doe',
                            hint: 'Enter your full name',
                          ),
                          _ProfileEditField(
                            icon: Icons.location_on,
                            label: 'Village/Area',
                            value: 'Guntur, Andhra Pradesh',
                            hint: 'Enter your village or area',
                          ),
                          _ProfileEditField(
                            icon: Icons.phone,
                            label: 'Phone Number',
                            value: '+91 98765 43210',
                            hint: 'Enter your phone number',
                          ),
                          _ProfileEditField(
                            icon: Icons.agriculture,
                            label: 'Acres of Land',
                            value: '5.2 acres',
                            hint: 'Enter total land area',
                          ),
                          _ProfileEditField(
                            icon: Icons.crop,
                            label: 'Crops Cultivating',
                            value: 'Rice, Cotton, Pulses',
                            hint: 'Enter crops you cultivate',
                          ),
                          _ProfileEditField(
                            icon: Icons.water_drop,
                            label: 'Irrigation Type',
                            value: 'Borewell + Canal',
                            hint: 'Enter irrigation method',
                          ),
                          _ProfileEditField(
                            icon: Icons.build,
                            label: 'Equipment Owned',
                            value: 'Tractor, Harvester',
                            hint: 'Enter farming equipment',
                          ),
                          const SizedBox(height: 24),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            decoration: BoxDecoration(
                              color: Colors.green.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: Colors.green.withValues(alpha: 0.5),
                              ),
                            ),
                            child: const Text(
                              'Save Changes',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.green,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              
              // Logout button in top-right
              Positioned(
                top: 0,
                right: 24,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.9),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: IconButton(
                    onPressed: () => context.go('/'),
                    icon: const Icon(Icons.logout, color: Colors.white, size: 24),
                    tooltip: 'Logout',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileEditField extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String hint;

  const _ProfileEditField({
    required this.icon,
    required this.label,
    required this.value,
    required this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.3),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Colors.white, size: 20),
                const SizedBox(width: 12),
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: TextStyle(
                  color: Colors.white.withValues(alpha: 0.6),
                ),
                filled: true,
                fillColor: Colors.white.withValues(alpha: 0.1),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(
                    color: Colors.white.withValues(alpha: 0.3),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(
                    color: Colors.white.withValues(alpha: 0.3),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(
                    color: Colors.green,
                    width: 2,
                  ),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
              ),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
              ),
              controller: TextEditingController(text: value),
            ),
          ],
        ),
      ),
    );
  }
}

