import 'package:flutter/material.dart';
import '../models/dish.dart';
import '../services/dish_storage.dart';
import '../widgets/dish_card.dart';
import 'dish_detail_screen.dart';
import 'dish_form_screen.dart';
import 'about_screen.dart';

class DishListScreen extends StatefulWidget {
  const DishListScreen({Key? key}) : super(key: key);

  @override
  State<DishListScreen> createState() => _DishListScreenState();
}

class _DishListScreenState extends State<DishListScreen> {
  final _storage = DishStorage();

  List<Dish> _allDishes = [];
  List<Dish> _filteredDishes = [];

  String _searchQuery = '';
  bool _underRM5 = false;
  String? _selectedStall;

  int _currentIndex = 0;

  static const green = Color(0xFF2E7D32);
  static const lightGreen = Color(0xFFE8F5E9);
  static const orange = Color(0xFFFFA000);

  @override
  void initState() {
    super.initState();
    _loadDishes();
  }

  Future<void> _loadDishes() async {
    final loadedDishes = await _storage.load();

    if (loadedDishes.isNotEmpty) {
      setState(() {
        _allDishes = loadedDishes;
      });
    } else {
      setState(() {
        _allDishes = [
          Dish(
            id: '1',
            name: 'Nasi Lemak Ayam Goreng',
            stall: 'Makcik Cafe',
            price: 6.50,
            category: 'Rice',
            description: 'Classic Malaysian dish with crispy fried chicken.',
          ),
          Dish(
            id: '2',
            name: 'Mee Goreng Mamak',
            stall: 'Ali Maju',
            price: 4.50,
            category: 'Noodles',
            description: 'Spicy fried noodles with egg and tofu.',
          ),
          Dish(
            id: '3',
            name: 'Roti Canai',
            stall: 'Ali Maju',
            price: 1.50,
            category: 'Bread',
            description: 'Crispy flatbread served with dhal.',
          ),
          Dish(
            id: '4',
            name: 'Chicken Chop',
            stall: 'Western Station',
            price: 12.00,
            category: 'Western',
            description: 'Grilled chicken with black pepper sauce.',
          ),
        ];
      });

      await _storage.save(_allDishes);
    }

    _applyFilters();
  }

  void _applyFilters() {
    final filtered = _allDishes.where((dish) {
      final matchesSearch =
          dish.name.toLowerCase().contains(_searchQuery.toLowerCase());

      final matchesPrice = !_underRM5 || dish.price < 5.0;

      final matchesStall =
          _selectedStall == null || dish.stall == _selectedStall;

      return matchesSearch && matchesPrice && matchesStall;
    }).toList();

    setState(() {
      _filteredDishes = filtered;
    });
  }

  Future<void> _addOrEditDish([Dish? dish]) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DishFormScreen(dish: dish),
      ),
    );

    if (result != null && result is Dish) {
      setState(() {
        if (dish == null) {
          _allDishes.add(result);
        } else {
          final index = _allDishes.indexWhere(
            (existingDish) => existingDish.id == result.id,
          );

          if (index != -1) {
            _allDishes[index] = result;
          }
        }
      });

      await _storage.save(_allDishes);
      _applyFilters();
    }
  }

  Future<void> _deleteDishWithConfirm(Dish dish) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text(
            'Delete Dish?',
            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Text(
            'Are you sure you want to delete "${dish.name}"?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (confirm == true) {
      _removeDishFromList(dish);
    }
  }

  Future<void> _removeDishFromList(Dish dish) async {
    final index = _allDishes.indexOf(dish);

    setState(() {
      _allDishes.remove(dish);
    });

    _applyFilters();
    await _storage.save(_allDishes);

    if (!mounted) return;

    ScaffoldMessenger.of(context).clearSnackBars();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${dish.name} was deleted'),
        action: SnackBarAction(
          label: 'UNDO',
          onPressed: () async {
            setState(() {
              _allDishes.insert(index, dish);
            });

            _applyFilters();
            await _storage.save(_allDishes);
          },
        ),
      ),
    );
  }

  List<String> get _stalls {
    final stalls = _allDishes.map((dish) => dish.stall).toSet().toList();

    stalls.sort();
    return stalls;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.restaurant_menu,
                size: 22,
              ),
            ),
            const SizedBox(width: 10),
            const Text('Cafeteria Guide'),
          ],
        ),
      ),
      body: _currentIndex == 0 ? _buildHome() : const AboutScreen(),
      floatingActionButton: _currentIndex == 0
          ? FloatingActionButton.extended(
              onPressed: () => _addOrEditDish(),
              icon: const Icon(Icons.add),
              label: const Text(
                'Add Dish',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.fastfood_outlined),
            selectedIcon: Icon(Icons.fastfood),
            label: 'Dishes',
          ),
          NavigationDestination(
            icon: Icon(Icons.info_outline),
            selectedIcon: Icon(Icons.info),
            label: 'About',
          ),
        ],
      ),
    );
  }

  Widget _buildHome() {
    final totalDishes = _filteredDishes.length;

    final averagePrice = totalDishes > 0
        ? _filteredDishes.map((dish) => dish.price).reduce((a, b) => a + b) /
            totalDishes
        : 0.0;

    return Column(
      children: [
        // Welcome header
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 22),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF2E7D32),
                Color(0xFF66BB6A),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(28),
              bottomRight: Radius.circular(28),
            ),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Good food, better choices!',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 5),
              Text(
                'Find your favourite dishes around campus.',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),

        // Search bar
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 12),
          child: TextField(
            onChanged: (value) {
              _searchQuery = value;
              _applyFilters();
            },
            decoration: InputDecoration(
              hintText: 'Search for a dish...',
              prefixIcon: const Icon(
                Icons.search,
                color: green,
              ),
              suffixIcon: _searchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _searchQuery = '';
                        _applyFilters();
                      },
                    )
                  : null,
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: const BorderSide(
                  color: Color(0xFFE0E0E0),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: const BorderSide(
                  color: green,
                  width: 2,
                ),
              ),
            ),
          ),
        ),

        // Filter chips
        SizedBox(
          height: 46,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              FilterChip(
                avatar: const Icon(
                  Icons.savings_outlined,
                  size: 18,
                ),
                label: const Text('Under RM5'),
                selected: _underRM5,
                selectedColor: lightGreen,
                checkmarkColor: green,
                onSelected: (selected) {
                  _underRM5 = selected;
                  _applyFilters();
                },
              ),
              const SizedBox(width: 8),
              ..._stalls.map(
                (stall) {
                  final isSelected = _selectedStall == stall;

                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      avatar: const Icon(
                        Icons.storefront_outlined,
                        size: 18,
                      ),
                      label: Text(stall),
                      selected: isSelected,
                      selectedColor: lightGreen,
                      checkmarkColor: green,
                      onSelected: (selected) {
                        _selectedStall = selected ? stall : null;
                        _applyFilters();
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        // Stats card
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 16,
          ),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                Color(0xFFFFF3E0),
                Color(0xFFFFE0B2),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: const Color(0xFFFFCC80),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: _statItem(
                  icon: Icons.restaurant_outlined,
                  title: 'Total Dishes',
                  value: '$totalDishes',
                  color: green,
                ),
              ),
              Container(
                width: 1,
                height: 45,
                color: Colors.orange.shade200,
              ),
              Expanded(
                child: _statItem(
                  icon: Icons.payments_outlined,
                  title: 'Average Price',
                  value: 'RM ${averagePrice.toStringAsFixed(2)}',
                  color: orange,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        // Dish list
        Expanded(
          child: _filteredDishes.isEmpty
              ? _buildEmptyState()
              : ListView.builder(
                  padding: const EdgeInsets.only(
                    top: 4,
                    bottom: 90,
                  ),
                  itemCount: _filteredDishes.length,
                  itemBuilder: (context, index) {
                    final dish = _filteredDishes[index];

                    return Dismissible(
                      key: Key(dish.id),
                      direction: DismissDirection.endToStart,
                      background: Container(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 7,
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 22,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.red.shade400,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        alignment: Alignment.centerRight,
                        child: const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.delete_outline,
                              color: Colors.white,
                              size: 28,
                            ),
                            SizedBox(height: 3),
                            Text(
                              'Delete',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      onDismissed: (direction) {
                        _removeDishFromList(dish);
                      },
                      child: DishCard(
                        dish: dish,
                        onTap: () async {
                          final action = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return DishDetailScreen(dish: dish);
                              },
                            ),
                          );

                          if (action == 'edit') {
                            _addOrEditDish(dish);
                          } else if (action == 'delete') {
                            _deleteDishWithConfirm(dish);
                          }
                        },
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _statItem({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(
          radius: 21,
          backgroundColor: color.withOpacity(0.12),
          child: Icon(
            icon,
            color: color,
            size: 22,
          ),
        ),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                color: Colors.grey.shade700,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: TextStyle(
                color: color,
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: lightGreen,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.restaurant_outlined,
                size: 58,
                color: green,
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'No dishes found',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Try adjusting your filters or add a new dish.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 20),
            OutlinedButton.icon(
              onPressed: () => _addOrEditDish(),
              icon: const Icon(Icons.add),
              label: const Text('Add a Dish'),
            ),
          ],
        ),
      ),
    );
  }
}
