import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'weather_monitoring_screen.dart';
import 'chatbot_screen.dart';

class ComprehensiveSchemesScreen extends ConsumerStatefulWidget {
  const ComprehensiveSchemesScreen({super.key});

  @override
  ConsumerState<ComprehensiveSchemesScreen> createState() => _ComprehensiveSchemesScreenState();
}

class _ComprehensiveSchemesScreenState extends ConsumerState<ComprehensiveSchemesScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  final List<Map<String, dynamic>> _allData = [
    // Government Schemes
    {
      'type': 'scheme',
      'title': 'PM-KISAN',
      'description': 'Direct income support of ₹6,000 per year to farmers',
      'status': 'Active',
      'lastUpdated': '2 hours ago',
      'category': 'Government Scheme',
    },
    {
      'type': 'scheme',
      'title': 'YSR Rythu Bharosa',
      'description': 'Financial assistance of ₹13,500 per year to farmers',
      'status': 'Active',
      'lastUpdated': '4 hours ago',
      'category': 'Government Scheme',
    },
    {
      'type': 'scheme',
      'title': 'PM Fasal Bima',
      'description': 'Crop insurance scheme for farmers',
      'status': 'Active',
      'lastUpdated': '6 hours ago',
      'category': 'Government Scheme',
    },
    
    // Crop Prices
    {
      'type': 'price',
      'title': 'Rice',
      'description': 'Current price: ₹2,100 per quintal',
      'price': '₹2,100',
      'change': '+5.2%',
      'lastUpdated': '1 hour ago',
      'category': 'Crop Price',
    },
    {
      'type': 'price',
      'title': 'Wheat',
      'description': 'Current price: ₹2,350 per quintal',
      'price': '₹2,350',
      'change': '-2.1%',
      'lastUpdated': '1 hour ago',
      'category': 'Crop Price',
    },
    {
      'type': 'price',
      'title': 'Cotton',
      'description': 'Current price: ₹6,800 per quintal',
      'price': '₹6,800',
      'change': '+8.7%',
      'lastUpdated': '1 hour ago',
      'category': 'Crop Price',
    },
    
    // Alerts
    {
      'type': 'alert',
      'title': 'Weather Alert',
      'description': 'Heavy rainfall expected in next 48 hours. Prepare for waterlogging.',
      'priority': 'High',
      'lastUpdated': '2 hours ago',
      'category': 'Weather Alert',
    },
    {
      'type': 'alert',
      'title': 'Price Alert',
      'description': 'Rice prices increased by 8% this week. Good time to sell.',
      'priority': 'Medium',
      'lastUpdated': '4 hours ago',
      'category': 'Price Alert',
    },
    {
      'type': 'alert',
      'title': 'Scheme Update',
      'description': 'New PM-KISAN installment credited to eligible farmers.',
      'priority': 'High',
      'lastUpdated': '6 hours ago',
      'category': 'Scheme Update',
    },
    
    // Market Trends
    {
      'type': 'trend',
      'title': 'Monsoon Forecast',
      'description': 'Above normal rainfall expected in major agricultural regions',
      'impact': 'Positive',
      'lastUpdated': '8 hours ago',
      'category': 'Market Trend',
    },
    {
      'type': 'trend',
      'title': 'Export Demand',
      'description': 'Increased demand for Indian rice in global markets',
      'impact': 'Positive',
      'lastUpdated': '10 hours ago',
      'category': 'Market Trend',
    },
    
    // Weather Alerts
    {
      'type': 'weather',
      'title': 'Temperature Alert',
      'description': 'Current temperature: 32°C - Optimal for rice cultivation',
      'temperature': '32°C',
      'condition': 'Sunny',
      'lastUpdated': '30 minutes ago',
      'category': 'Weather Update',
    },
    {
      'type': 'weather',
      'title': 'Rainfall Prediction',
      'description': 'Light showers expected in next 24 hours - Good for cotton',
      'rainfall': '15mm',
      'condition': 'Partly Cloudy',
      'lastUpdated': '1 hour ago',
      'category': 'Weather Update',
    },
    
    // Real-time Market Data
    {
      'type': 'market',
      'title': 'Live Market Prices',
      'description': 'Current mandi prices updated every hour',
      'market': 'APMC Guntur',
      'volume': 'High',
      'lastUpdated': '15 minutes ago',
      'category': 'Market Data',
    },
    {
      'type': 'market',
      'title': 'Export Opportunities',
      'description': 'Basmati rice export prices up 12% this week',
      'export': '₹45,000/tonne',
      'demand': 'High',
      'lastUpdated': '2 hours ago',
      'category': 'Market Data',
    },
  ];

  List<Map<String, dynamic>> get _filteredData {
    if (_searchQuery.isEmpty) return _allData;
    return _allData.where((item) {
      final query = _searchQuery.toLowerCase();
      return item['title'].toLowerCase().contains(query) ||
             item['description'].toLowerCase().contains(query) ||
             item['category'].toLowerCase().contains(query);
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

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
          child: Column(
            children: [
              // Quick access buttons
              _buildQuickAccessButtons(),
              const SizedBox(height: 16),
              
              // Search bar
              _buildSearchBar(),
              const SizedBox(height: 16),
              
              // Data list
              Expanded(
                child: _filteredData.isEmpty
                    ? _buildNoResults()
                    : ListView.builder(
                        padding: const EdgeInsets.only(
                          left: 16,
                          right: 16,
                          bottom: 100, // Add bottom padding for navbar
                        ),
                        itemCount: _filteredData.length,
                        itemBuilder: (context, index) {
                          final item = _filteredData[index];
                          return _buildDataCard(item);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickAccessButtons() {
    return Container(
      margin: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: _buildQuickAccessButton(
              icon: Icons.wb_sunny,
              label: 'Weather',
              color: Colors.orange,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const WeatherMonitoringScreen()),
                );
              },
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildQuickAccessButton(
              icon: Icons.smart_toy,
              label: 'Chat Assistant',
              color: Colors.blue,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ChatbotScreen()),
                );
              },
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 500.ms).slideY(begin: -0.2);
  }

  Widget _buildQuickAccessButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.95),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.3)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (value) => setState(() => _searchQuery = value),
        decoration: InputDecoration(
          hintText: 'Search schemes, prices, alerts...',
          prefixIcon: const Icon(Icons.search, color: Colors.green),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _searchQuery = '');
                  },
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
    ).animate().fadeIn(duration: 700.ms).slideY(begin: -0.2);
  }

  Widget _buildDataCard(Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _getCategoryColor(item['category']).withValues(alpha: 0.3),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getCategoryColor(item['category']).withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    item['category'],
                    style: TextStyle(
                      color: _getCategoryColor(item['category']),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  item['lastUpdated'],
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              item['title'],
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              item['description'],
              style: TextStyle(
                color: Colors.grey.shade700,
                fontSize: 14,
              ),
            ),
            if (item['type'] == 'price') ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  Text(
                    'Price: ${item['price']}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    'Change: ${item['change']}',
                    style: TextStyle(
                      color: item['change'].contains('+') ? Colors.green : Colors.red,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
            if (item['type'] == 'alert') ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _getPriorityColor(item['priority']).withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Priority: ${item['priority']}',
                  style: TextStyle(
                    color: _getPriorityColor(item['priority']),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
            if (item['type'] == 'trend') ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _getImpactColor(item['impact']).withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Impact: ${item['impact']}',
                  style: TextStyle(
                    color: _getImpactColor(item['impact']),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
            if (item['type'] == 'weather') ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  if (item['temperature'] != null) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.orange.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'Temp: ${item['temperature']}',
                        style: const TextStyle(
                          color: Colors.orange,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                  if (item['condition'] != null) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.blue.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        item['condition'],
                        style: const TextStyle(
                          color: Colors.blue,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
            if (item['type'] == 'market') ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  if (item['market'] != null) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.purple.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        item['market'],
                        style: const TextStyle(
                          color: Colors.purple,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                  if (item['volume'] != null) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.green.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'Volume: ${item['volume']}',
                        style: const TextStyle(
                          color: Colors.green,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildNoResults() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off,
            size: 64,
            color: Colors.white.withValues(alpha: 0.7),
          ),
          const SizedBox(height: 16),
          Text(
            'No results found',
            style: TextStyle(
              fontSize: 18,
              color: Colors.white.withValues(alpha: 0.9),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try different search terms',
            style: TextStyle(
              fontSize: 14,
              color: Colors.white.withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Government Scheme':
        return Colors.blue;
      case 'Crop Price':
        return Colors.green;
      case 'Weather Alert':
        return Colors.orange;
      case 'Price Alert':
        return Colors.purple;
      case 'Scheme Update':
        return Colors.teal;
      case 'Market Trend':
        return Colors.indigo;
      case 'Weather Update':
        return Colors.orange;
      case 'Market Data':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  Color _getPriorityColor(String priority) {
    switch (priority) {
      case 'High':
        return Colors.red;
      case 'Medium':
        return Colors.orange;
      case 'Low':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  Color _getImpactColor(String impact) {
    switch (impact) {
      case 'Positive':
        return Colors.green;
      case 'Negative':
        return Colors.red;
      case 'Neutral':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }
}
