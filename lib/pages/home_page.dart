import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/calculator.dart';
import '../pages/age_calculator_page.dart';
import '../pages/roman_num_page.dart';
import '../pages/bmi_page.dart';
import '../pages/password_gen_page.dart';
import '../pages/gpa_page.dart';
import '../pages/coin_flip_page.dart';
import '../pages/brasize_page.dart';
import '../pages/love_calculator_page.dart';
import '../pages/flames_page.dart';
import '../pages/dice_page.dart';
import '../pages/morse_code_page.dart';
import '../pages/unit_converter_page.dart';
import '../pages/currency_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchController = TextEditingController();
  List<String> _favoriteIds = [];
  String _searchQuery = "";

  // 1. Define the List of Calculators (The "Big Five" to start)
  // Note: Replace PlaceholderPage() with your actual Page widgets later
  final List<Calculator> _allCalculators = [
    // Change this line in your home_page.dart list:
    Calculator(
      id: 'age_calc',
      name: 'Age Calculator',
      category: 'Date & Time',
      icon: Icons.cake,
      page: const AgePage(),
    ),
    Calculator(
      id: 'roman_conv',
      name: 'Roman Numeral',
      category: 'Measurements',
      icon: Icons.account_balance,
      page: const RomanPage(),
    ),
    Calculator(
      id: 'pass_gen',
      name: 'Password Generator',
      category: 'Security',
      icon: Icons.password,
      page: const PasswordPage(),
    ),
    Calculator(
      id: 'bmi_calc',
      name: 'BMI Calculator',
      category: 'Health',
      icon: Icons.monitor_weight,
      page: const BMIPage(),
    ),
    Calculator(
      id: 'gpa_calc',
      name: 'GPA Calculator',
      category: 'Everyday Utility',
      icon: Icons.school,
      page: const GPAPage(),
    ),
    Calculator(
      id: 'coin_toss',
      name: 'Coin Toss',
      category: 'Games',
      icon: Icons.toll,
      page: const CoinFlipPage(),
    ),
    Calculator(
      id: 'bra_calc',
      name: 'Bra Size Calculator',
      category: 'Everyday Utility',
      icon: Icons.straighten,
      page: const BraSizePage(),
    ),
    Calculator(
      id: 'love_calc',
      name: 'Love Calculator',
      category: 'Games',
      icon: Icons.favorite,
      page: const LoveCalculatorPage(),
    ),
    Calculator(
      id: 'flames_calc',
      name: 'FLAMES',
      category: 'Games',
      icon: Icons.local_fire_department,
      page: const FlamesPage(),
    ),
    Calculator(
      id: 'dice_roll',
      name: 'Dice Roll',
      category: 'Games',
      icon: Icons.casino,
      page: const DiceRollPage(),
    ),
    Calculator(
      id: 'morse_calc',
      name: 'Morse Code',
      category: 'Everyday Utility',
      icon: Icons.code,
      page: const MorseCodePage(),
    ),
    Calculator(
      id: 'unit_conv',
      name: 'Unit Converter',
      category: 'Everyday Utility',
      icon: Icons.sync_alt,
      page: const UnitConverterPage(),
    ),
    Calculator(
      id: 'currency_calc',
      name: 'Currency Converter',
      category: 'Everyday Utility',
      icon: Icons.attach_money,
      page: const CurrencyPage(),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  // Load favorites from local storage
  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _favoriteIds = prefs.getStringList('favorites') ?? [];
    });
  }

  // Save/Remove favorites
  Future<void> _toggleFavorite(String id) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      if (_favoriteIds.contains(id)) {
        _favoriteIds.remove(id);
      } else {
        _favoriteIds.add(id);
      }
    });
    await prefs.setStringList('favorites', _favoriteIds);
  }

  @override
  Widget build(BuildContext context) {
    // Filter logic based on search query
    final filteredCalcs = _allCalculators
        .where((c) => c.name.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();

    // Grouping by category
    final categories = filteredCalcs.map((e) => e.category).toSet().toList();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // --- THE SEARCH BAR (Pinned at top) ---
          SliverAppBar(
            floating: true,
            pinned: true,
            expandedHeight: 50,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 4,
              ),
              title: TextField(
                controller: _searchController,
                onChanged: (val) => setState(() => _searchQuery = val),
                decoration: InputDecoration(
                  hintText: "Search calculators...",
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.9),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ),

          // --- FAVORITES SECTION ---
          if (_favoriteIds.isNotEmpty && _searchQuery.isEmpty)
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      "Favorites",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 100,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: _allCalculators
                          .where((c) => _favoriteIds.contains(c.id))
                          .map((c) => _buildFavIcon(c))
                          .toList(),
                    ),
                  ),
                ],
              ),
            ),

          // --- CATEGORY-WISE LIST ---
          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              final category = categories[index];
              final categoryItems = filteredCalcs
                  .where((c) => c.category == category)
                  .toList();

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
                    child: Text(
                      category.toUpperCase(),
                      style: const TextStyle(
                        color: Colors.grey,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  ...categoryItems.map(
                    (c) => ListTile(
                      leading: Icon(c.icon, color: Colors.blue),
                      title: Text(c.name),
                      trailing: IconButton(
                        icon: Icon(
                          _favoriteIds.contains(c.id)
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: Colors.red,
                        ),
                        onPressed: () => _toggleFavorite(c.id),
                      ),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Scaffold(body: c.page),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            }, childCount: categories.length),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        height: 50,
        alignment: Alignment.center,
        child: Text(
          "Made with ❤️ by Laya",
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ),
    );
  }

  Widget _buildFavIcon(Calculator c) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: Colors.blue.shade50,
            child: IconButton(
              icon: Icon(c.icon, color: Colors.blue),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Scaffold(body: c.page)),
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(c.name.split(' ')[0], style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
