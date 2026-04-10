import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChatMessage {
  final String id;
  final String text;
  final bool isUser;
  final DateTime timestamp;
  final MessageType type;

  ChatMessage({
    required this.id,
    required this.text,
    required this.isUser,
    required this.timestamp,
    this.type = MessageType.text,
  });
}

enum MessageType { text, image, suggestion }

class ChatbotService {
  static final List<String> _greetings = [
    'Namaste! I\'m your farming companion. How can I help you grow better crops today? 🌾',
    'Hello farmer! Ready to tackle any agricultural challenge together? Let\'s make your farm thrive! 🚜',
    'Welcome to your farming assistant! Ask me anything about crops, weather, pests, or market prices! 🌱',
    'Hey there! I\'m here 24/7 to help with your farming journey. What\'s on your mind? 💚',
  ];

  static final Map<String, List<String>> _knowledgeBase = {
    'rice': [
      'Rice is best grown in clayey soil with good water retention.',
      'Transplant rice seedlings when they are 15-20 days old.',
      'Maintain water level at 2-3 inches during vegetative growth.',
      'Apply nitrogen fertilizer in split doses for better yield.',
    ],
    'wheat': [
      'Wheat requires well-drained loamy soil with pH 6.0-7.5.',
      'Sow wheat seeds 4-5 cm deep in rows 20-25 cm apart.',
      'Water wheat crops every 10-15 days during growth.',
      'Harvest when grains are hard and moisture content is 14-16%.',
    ],
    'cotton': [
      'Cotton grows best in black cotton soil with good drainage.',
      'Plant cotton seeds 2-3 cm deep with 60-90 cm spacing.',
      'Control bollworm and whitefly pests regularly.',
      'Harvest when bolls are fully open and fibers are mature.',
    ],
    'tomato': [
      'Tomatoes need well-drained sandy loam soil.',
      'Transplant seedlings 45-60 days after sowing.',
      'Provide support with stakes or trellises.',
      'Harvest when fruits are firm and fully colored.',
    ],
    'fertilizer': [
      'Use NPK fertilizers in balanced ratios for better yields.',
      'Apply organic manure to improve soil structure.',
      'Test soil pH before applying fertilizers.',
      'Split fertilizer application during crop growth stages.',
    ],
    'irrigation': [
      'Water crops early morning or late evening to reduce evaporation.',
      'Use drip irrigation for water-efficient farming.',
      'Monitor soil moisture levels regularly.',
      'Adjust irrigation based on weather conditions.',
    ],
    'pest': [
      'Use integrated pest management (IPM) techniques.',
      'Apply neem oil as natural pesticide.',
      'Rotate crops to break pest cycles.',
      'Monitor crops regularly for early pest detection.',
    ],
    'weather': [
      'Monitor weather forecasts regularly for farming decisions.',
      'Protect crops during extreme weather conditions.',
      'Adjust irrigation based on rainfall predictions.',
      'Use weather data for optimal planting times.',
    ],
  };

  static final List<String> _quickSuggestions = [
    'What crops are best for my soil?',
    'How to control pests naturally?',
    'Best irrigation methods for rice?',
    'When to harvest wheat?',
    'How to improve soil fertility?',
    'Weather impact on farming?',
    'Government schemes for farmers?',
    'Market prices for crops?',
  ];

  // Generate AI response based on user input
  static String generateResponse(String userMessage) {
    final message = userMessage.toLowerCase().trim();
    
    // Handle greetings
    if (_isGreeting(message)) {
      return _getRandomGreeting();
    }

    // Handle specific crop queries with enhanced responses
    for (String keyword in _knowledgeBase.keys) {
      if (message.contains(keyword)) {
        final responses = _knowledgeBase[keyword]!;
        final selectedResponse = responses[DateTime.now().millisecond % responses.length];
        return '🌱 **${keyword.toUpperCase()} CULTIVATION TIP:**\n\n$selectedResponse\n\n💡 *Want more specific advice about $keyword? Just ask!*';
      }
    }

    // Enhanced general farming queries
    if (message.contains('soil') || message.contains('land')) {
      return '🌍 **SOIL HEALTH MANAGEMENT:**\n\n✅ Test soil pH and nutrient levels regularly\n✅ Use organic compost and vermicompost\n✅ Practice crop rotation for better yields\n✅ Add green manure to improve fertility\n\n🔬 *What specific soil problem are you facing? I can help with pH correction, nutrient deficiency, or soil structure issues!*';
    }

    if (message.contains('price') || message.contains('market')) {
      return '💰 **CURRENT MARKET SITUATION:**\n\n📈 Rice: ₹2,100-2,200/quintal (Trending up)\n📈 Wheat: ₹2,300-2,400/quintal (Stable)\n📈 Cotton: ₹6,500-7,000/quintal (High demand)\n📈 Vegetables: ₹40-80/kg (Season dependent)\n\n🎯 *Check the Info tab for live prices and market trends. Which crop prices are you interested in?*';
    }

    if (message.contains('scheme') || message.contains('government')) {
      return '🏛️ **GOVERNMENT SCHEMES AVAILABLE:**\n\n💵 PM-KISAN: ₹6,000/year direct benefit\n💵 YSR Rythu Bharosa: ₹13,500/year support\n💵 PM Fasal Bima: Crop insurance coverage\n💵 Soil Health Card: Free soil testing\n\n📋 *Check the Info tab for detailed scheme information and application process. Which scheme interests you?*';
    }

    if (message.contains('weather') || message.contains('rain')) {
      return '🌤️ **WEATHER IMPACT ON FARMING:**\n\n🌧️ Current: Light showers expected (Good for cotton)\n🌡️ Temperature: 28-32°C (Optimal for most crops)\n💨 Wind: 5-8 km/h (Normal conditions)\n💧 Humidity: 65% (Good for plant growth)\n\n⚠️ *Check the Weather tab for detailed forecasts and farming recommendations!*';
    }

    if (message.contains('pest') || message.contains('disease')) {
      return '🐛 **PEST & DISEASE MANAGEMENT:**\n\n🌿 Use neem oil spray for natural pest control\n🌿 Practice crop rotation to break pest cycles\n🌿 Monitor crops weekly for early detection\n🌿 Use integrated pest management (IPM)\n\n🔍 *Describe the pest/disease symptoms you\'re seeing, and I\'ll provide specific treatment advice!*';
    }

    if (message.contains('irrigation') || message.contains('water')) {
      return '💧 **SMART IRRIGATION TIPS:**\n\n⏰ Water early morning or late evening\n💧 Use drip irrigation for water efficiency\n📏 Monitor soil moisture levels\n🌱 Adjust based on crop growth stage\n\n💡 *What irrigation method are you using? I can suggest improvements for better water management!*';
    }

    if (message.contains('help') || message.contains('problem')) {
      return '🤝 **I\'M HERE TO HELP!**\n\n🌾 Crop cultivation & varieties\n🐛 Pest & disease management\n🌍 Soil health & nutrition\n💧 Irrigation & water management\n🌤️ Weather & climate advice\n💰 Market prices & trends\n🏛️ Government schemes\n\n❓ *Just describe your specific farming challenge, and I\'ll provide expert guidance!*';
    }

    if (message.contains('profit') || message.contains('income')) {
      return '💎 **MAXIMIZE FARMING PROFITS:**\n\n📊 Choose high-value crops for your region\n🔄 Practice mixed farming for steady income\n📈 Use modern techniques for better yields\n🤝 Connect with direct buyers (use Market tab)\n\n💡 *What crops are you growing? I can suggest profit-maximizing strategies!*';
    }

    // Enhanced default response
    return '🤔 **That\'s a great question!**\n\nI have expertise in:\n🌾 Crop cultivation (Rice, Wheat, Cotton, Vegetables)\n🐛 Pest & disease management\n🌍 Soil health & nutrition\n💧 Irrigation techniques\n🌤️ Weather-based farming\n💰 Market analysis\n🏛️ Government schemes\n\n💬 *Could you be more specific? I\'m here to provide detailed, actionable farming advice!*';
  }

  static bool _isGreeting(String message) {
    final greetings = ['hello', 'hi', 'hey', 'good morning', 'good afternoon', 'good evening'];
    return greetings.any((greeting) => message.contains(greeting));
  }

  static String _getRandomGreeting() {
    return _greetings[DateTime.now().millisecond % _greetings.length];
  }

  // Get quick suggestions for the user
  static List<String> getQuickSuggestions() {
    return List.from(_quickSuggestions);
  }

  // Get farming tips based on current season
  static List<String> getSeasonalTips() {
    final month = DateTime.now().month;
    
    if (month >= 3 && month <= 5) { // Spring
      return [
        'Spring is perfect for planting summer crops like rice and cotton.',
        'Prepare your fields by plowing and adding organic manure.',
        'Start seed treatment for better germination rates.',
        'Plan your irrigation system for the upcoming dry season.',
      ];
    } else if (month >= 6 && month <= 8) { // Summer
      return [
        'Summer crops need frequent watering and mulching.',
        'Monitor for pest attacks during hot weather.',
        'Harvest early morning to avoid heat stress.',
        'Store harvested crops in cool, dry places.',
      ];
    } else if (month >= 9 && month <= 11) { // Autumn
      return [
        'Autumn is ideal for planting winter crops like wheat.',
        'Prepare seedbeds with proper drainage.',
        'Apply pre-emergence herbicides for weed control.',
        'Monitor soil moisture levels regularly.',
      ];
    } else { // Winter
      return [
        'Winter crops need protection from frost.',
        'Use row covers for temperature-sensitive crops.',
        'Reduce irrigation frequency in cold weather.',
        'Plan for spring planting and seed procurement.',
      ];
    }
  }

  // Get emergency farming contacts
  static Map<String, String> getEmergencyContacts() {
    return {
      'Agriculture Helpline': '1800-180-1551',
      'Kisan Call Center': '1800-180-1551',
      'Weather Helpline': '1800-425-3000',
      'Pest Control': '1800-425-3001',
      'Soil Testing': '1800-425-3002',
    };
  }
}

// Riverpod providers
final chatbotServiceProvider = Provider<ChatbotService>((ref) {
  return ChatbotService();
});

final chatMessagesProvider = StateNotifierProvider<ChatNotifier, List<ChatMessage>>((ref) {
  return ChatNotifier();
});

class ChatNotifier extends StateNotifier<List<ChatMessage>> {
  ChatNotifier() : super([]) {
    // Add welcome message
    _addBotMessage('Hello! I\'m your farming assistant. How can I help you today?');
  }

  void _addBotMessage(String text) {
    final message = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: text,
      isUser: false,
      timestamp: DateTime.now(),
    );
    state = [...state, message];
  }

  void sendMessage(String text) {
    // Add user message
    final userMessage = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: text,
      isUser: true,
      timestamp: DateTime.now(),
    );
    state = [...state, userMessage];

    // Generate bot response
    final response = ChatbotService.generateResponse(text);
    Future.delayed(const Duration(milliseconds: 1000), () {
      _addBotMessage(response);
    });
  }

  void clearMessages() {
    state = [];
    _addBotMessage('Hello! I\'m your farming assistant. How can I help you today?');
  }
}
