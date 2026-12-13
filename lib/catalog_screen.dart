import 'package:flutter/material.dart';
import 'profile_screen.dart';
import 'registration_screen.dart';
class CatalogItem {
  final String title;
  final String subtitle;
  final double price;
  final IconData icon;

  const CatalogItem({
    required this.title,
    required this.subtitle,
    required this.price,
    required this.icon,
  });
}

const List<CatalogItem> sampleItems = [
  CatalogItem(
    title: 'Espresso',
    subtitle: 'Strong and small',
    price: 8.0,
    icon: Icons.coffee,
  ),
  CatalogItem(
    title: 'Latte',
    subtitle: 'Milky coffee',
    price: 12.0,
    icon: Icons.local_cafe,
  ),
  CatalogItem(
    title: 'Karak Tea',
    subtitle: 'Spiced milk tea',
    price: 5.0,
    icon: Icons.emoji_food_beverage,
  ),
  CatalogItem(
    title: 'Chicken Sandwich',
    subtitle: 'Grilled, with salad',
    price: 18.0,
    icon: Icons.lunch_dining,
  ),
  CatalogItem(
    title: 'Croissant',
    subtitle: 'Fresh and buttery',
    price: 9.0,
    icon: Icons.bakery_dining,
  ),
  CatalogItem(
    title: 'Chocolate Cake',
    subtitle: 'One slice',
    price: 14.0,
    icon: Icons.cake,
  ),
  CatalogItem(
    title: 'Ice Cream',
    subtitle: 'Two scoops',
    price: 10.0,
    icon: Icons.icecream,
  ),
  CatalogItem(
    title: 'Noodle Bowl',
    subtitle: 'Hot and spicy',
    price: 22.0,
    icon: Icons.ramen_dining,
  ),
  CatalogItem(
    title: 'Pizza Slice',
    subtitle: 'Margherita',
    price: 11.0,
    icon: Icons.local_pizza,
  ),
  CatalogItem(
    title: 'Fish Plate',
    subtitle: 'With rice',
    price: 28.0,
    icon: Icons.set_meal,
  ),
];

class CatalogScreen extends StatelessWidget {
  final VoidCallback? onToggleTheme;

  const CatalogScreen({
    super.key,
    this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Catalog'),
          actions: [
            IconButton(
  icon: const Icon(Icons.person_add),
  tooltip: 'Registration',
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const RegistrationScreen(),
      ),
    );
  },
),
            IconButton(
  icon: const Icon(Icons.person),
  tooltip: 'Profile',
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ProfileScreen(),
      ),
    );
  },
),
  IconButton(
    icon: Icon(
      Theme.of(context).brightness == Brightness.dark
          ? Icons.light_mode
          : Icons.dark_mode,
    ),
    onPressed: onToggleTheme,
  ),
],
          backgroundColor: Theme.of(context).colorScheme.surface,
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.list), text: 'List'),
              Tab(icon: Icon(Icons.grid_view), text: 'Grid'),
            ],
          ),
        ),
        body: SafeArea(
          child: TabBarView(
            children: [
              ListView.builder(
                padding: const EdgeInsets.all(8),
                itemCount: sampleItems.length,
                itemBuilder: (context, index) {
                  final item = sampleItems[index];

                  return Card(
                    child: ListTile(
                      leading: Icon(
                        item.icon,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      title: Text(
  item.title,
  style: Theme.of(context).textTheme.titleMedium,
),
                      subtitle: Text(
  item.subtitle,
  style: Theme.of(context).textTheme.bodyMedium,
),
                      trailing: Text(
  '${item.price} SAR',
  style: Theme.of(context).textTheme.bodySmall,
),
                    ),
                  );
                },
              ),
              GridView.extent(
                maxCrossAxisExtent: 220,
                mainAxisExtent: 170,
                padding: const EdgeInsets.all(12),
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                children: sampleItems.map((item) {
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        mainAxisAlignment:
                            MainAxisAlignment.center,
                        children: [
                          Icon(
                            item.icon,
                            size: 32,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            item.title,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.titleMedium,
                            ),
                          
                          Text(
  item.subtitle,
  textAlign: TextAlign.center,
  style: Theme.of(context).textTheme.bodyMedium,
),
                          const SizedBox(height: 8),
                          Text(
  '${item.price} SAR',
  style: Theme.of(context).textTheme.bodySmall,
),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}