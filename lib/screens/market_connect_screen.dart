import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';

class MarketConnectScreen extends ConsumerStatefulWidget {
  const MarketConnectScreen({super.key});

  @override
  ConsumerState<MarketConnectScreen> createState() => _MarketConnectScreenState();
}

class _MarketConnectScreenState extends ConsumerState<MarketConnectScreen> {
  String _selectedCategory = 'All';
  String _selectedSortBy = 'Distance';
  
  final List<String> _categories = ['All', 'Rice', 'Wheat', 'Cotton', 'Vegetables', 'Fruits'];
  final List<String> _sortOptions = ['Distance', 'Price', 'Rating', 'Volume'];

  final List<Map<String, dynamic>> _buyers = [
    {
      'id': '1',
      'name': 'APMC Guntur',
      'category': 'Rice',
      'distance': '2.5 km',
      'rating': 4.5,
      'price': '₹2,150/quintal',
      'volume': 'High',
      'status': 'Active',
      'contact': '+91 98765 43210',
      'address': 'Guntur, Andhra Pradesh',
      'description': 'Government regulated market for rice trading',
      'image': 'https://via.placeholder.com/150',
    },
    {
      'id': '2',
      'name': 'Cotton Exchange',
      'category': 'Cotton',
      'distance': '5.2 km',
      'rating': 4.3,
      'price': '₹6,800/quintal',
      'volume': 'Medium',
      'status': 'Active',
      'contact': '+91 87654 32109',
      'address': 'Vijayawada, Andhra Pradesh',
      'description': 'Specialized cotton trading center',
      'image': 'https://via.placeholder.com/150',
    },
    {
      'id': '3',
      'name': 'Fresh Produce Hub',
      'category': 'Vegetables',
      'distance': '3.8 km',
      'rating': 4.7,
      'price': '₹45/kg',
      'volume': 'High',
      'status': 'Active',
      'contact': '+91 76543 21098',
      'address': 'Hyderabad, Telangana',
      'description': 'Premium vegetable wholesale market',
      'image': 'https://via.placeholder.com/150',
    },
    {
      'id': '4',
      'name': 'Wheat Traders',
      'category': 'Wheat',
      'distance': '7.1 km',
      'rating': 4.2,
      'price': '₹2,350/quintal',
      'volume': 'Medium',
      'status': 'Active',
      'contact': '+91 65432 10987',
      'address': 'Warangal, Telangana',
      'description': 'Traditional wheat trading facility',
      'image': 'https://via.placeholder.com/150',
    },
    {
      'id': '5',
      'name': 'Organic Farm Connect',
      'category': 'Fruits',
      'distance': '4.5 km',
      'rating': 4.8,
      'price': '₹80/kg',
      'volume': 'Low',
      'status': 'Premium',
      'contact': '+91 54321 09876',
      'address': 'Visakhapatnam, Andhra Pradesh',
      'description': 'Organic fruits and premium produce',
      'image': 'https://via.placeholder.com/150',
    },
  ];

  List<Map<String, dynamic>> get _filteredBuyers {
    List<Map<String, dynamic>> filtered = List.from(_buyers);
    
    if (_selectedCategory != 'All') {
      filtered = filtered.where((buyer) => buyer['category'] == _selectedCategory).toList();
    }
    
    // Sort by selected option
    switch (_selectedSortBy) {
      case 'Distance':
        filtered.sort((a, b) => double.parse(a['distance'].split(' ')[0])
            .compareTo(double.parse(b['distance'].split(' ')[0])));
        break;
      case 'Rating':
        filtered.sort((a, b) => (b['rating'] as double).compareTo(a['rating'] as double));
        break;
      case 'Price':
        filtered.sort((a, b) => _extractPrice(b['price']).compareTo(_extractPrice(a['price'])));
        break;
      case 'Volume':
        final volumeOrder = {'High': 3, 'Medium': 2, 'Low': 1};
        filtered.sort((a, b) => volumeOrder[b['volume']]!.compareTo(volumeOrder[a['volume']]!));
        break;
    }
    
    return filtered;
  }

  double _extractPrice(String priceString) {
    final price = priceString.replaceAll(RegExp(r'[₹,/\s]'), '').split('.')[0];
    return double.tryParse(price) ?? 0.0;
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
              _buildHeader(),
              _buildFilters(),
              Expanded(
                child: _buildBuyersList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(Icons.storefront, color: Colors.green, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Market Connect',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    Text(
                      'Find buyers and markets near you',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.location_on, color: Colors.blue, size: 20),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildStatCard('Buyers', '${_buyers.length}', Icons.people),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard('Categories', '${_categories.length - 1}', Icons.category),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard('Active', '${_buyers.where((b) => b['status'] == 'Active').length}', Icons.check_circle),
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(duration: 500.ms).slideY(begin: -0.2);
  }

  Widget _buildStatCard(String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.green.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.green.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.green, size: 20),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.green,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildFilterDropdown(
                  'Category',
                  _selectedCategory,
                  _categories,
                  (value) => setState(() => _selectedCategory = value!),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildFilterDropdown(
                  'Sort By',
                  _selectedSortBy,
                  _sortOptions,
                  (value) => setState(() => _selectedSortBy = value!),
                ),
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(duration: 700.ms).slideY(begin: -0.2);
  }

  Widget _buildFilterDropdown(
    String label,
    String value,
    List<String> items,
    ValueChanged<String?> onChanged,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.green.withValues(alpha: 0.3)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          onChanged: onChanged,
          items: items.map((item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(
                item,
                style: const TextStyle(color: Colors.green),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildBuyersList() {
    final buyers = _filteredBuyers;
    
    if (buyers.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.search_off, size: 64, color: Colors.white70),
            const SizedBox(height: 16),
            Text(
              'No buyers found',
              style: TextStyle(
                fontSize: 18,
                color: Colors.white.withValues(alpha: 0.9),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Try different filters',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: buyers.length,
      itemBuilder: (context, index) {
        final buyer = buyers[index];
        return _buildBuyerCard(buyer, index);
      },
    );
  }

  Widget _buildBuyerCard(Map<String, dynamic> buyer, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.green.withValues(alpha: 0.1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        buyer['name'],
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        buyer['address'],
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getStatusColor(buyer['status']).withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    buyer['status'],
                    style: TextStyle(
                      color: _getStatusColor(buyer['status']),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // Content
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  buyer['description'],
                  style: const TextStyle(fontSize: 14, color: Colors.black87),
                ),
                const SizedBox(height: 12),
                
                // Metrics
                Row(
                  children: [
                    _buildMetricChip('Distance', buyer['distance'], Icons.location_on, Colors.blue),
                    const SizedBox(width: 8),
                    _buildMetricChip('Rating', '${buyer['rating']}', Icons.star, Colors.orange),
                    const SizedBox(width: 8),
                    _buildMetricChip('Volume', buyer['volume'], Icons.trending_up, Colors.green),
                  ],
                ),
                const SizedBox(height: 12),
                
                // Price
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.green.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.attach_money, color: Colors.green, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'Current Price: ',
                        style: TextStyle(color: Colors.grey.shade700),
                      ),
                      Text(
                        buyer['price'],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                
                // Actions
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => _showBuyerDetails(buyer),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        icon: const Icon(Icons.info, size: 18),
                        label: const Text('View Details'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _contactBuyer(buyer),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.green,
                          side: const BorderSide(color: Colors.green),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        icon: const Icon(Icons.phone, size: 18),
                        label: const Text('Contact'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: (index * 100 + 900).ms).slideX(begin: 0.2);
  }

  Widget _buildMetricChip(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Active':
        return Colors.green;
      case 'Premium':
        return Colors.purple;
      case 'Busy':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  void _showBuyerDetails(Map<String, dynamic> buyer) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildBuyerDetailsSheet(buyer),
    );
  }

  Widget _buildBuyerDetailsSheet(Map<String, dynamic> buyer) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.7,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(top: 12),
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    buyer['name'],
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    buyer['address'],
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    buyer['description'],
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 20),
                  
                  // Contact Information
                  _buildDetailSection('Contact Information', [
                    _buildDetailItem('Phone', buyer['contact']),
                    _buildDetailItem('Category', buyer['category']),
                    _buildDetailItem('Status', buyer['status']),
                  ]),
                  
                  const SizedBox(height: 20),
                  
                  // Market Information
                  _buildDetailSection('Market Information', [
                    _buildDetailItem('Distance', buyer['distance']),
                    _buildDetailItem('Current Price', buyer['price']),
                    _buildDetailItem('Volume', buyer['volume']),
                    _buildDetailItem('Rating', '${buyer['rating']}/5'),
                  ]),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _contactBuyer(buyer),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.green,
                      side: const BorderSide(color: Colors.green),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    icon: const Icon(Icons.phone),
                    label: const Text('Call Now'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _shareBuyerInfo(buyer),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    icon: const Icon(Icons.share),
                    label: const Text('Share'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.green,
          ),
        ),
        const SizedBox(height: 12),
        ...children,
      ],
    );
  }

  Widget _buildDetailItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade600,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  void _contactBuyer(Map<String, dynamic> buyer) {
    // Implement contact functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Contacting ${buyer['name']}...'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _shareBuyerInfo(Map<String, dynamic> buyer) {
    // Implement share functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sharing ${buyer['name']} details...'),
        backgroundColor: Colors.blue,
      ),
    );
  }
}
