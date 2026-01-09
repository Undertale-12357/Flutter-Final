import 'package:final_exam/ui/widgets/chip/stars_chip.dart';
import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../../models/restaurant_type.dart';
import '../theme.dart';
import '../widgets/chip/restaurant_type_chip.dart';
import 'restaurant_comments_view.dart';

class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key, required this.restaurants});

  final List<Restaurant> restaurants;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  bool onlyKhmer = false;

  List<Restaurant> get filter {
    if (onlyKhmer) {
      return widget.restaurants
          .where((restaurant) => restaurant.type == RestaurantType.khmer)
          .toList();
    }
    return widget.restaurants;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),
      body: Column(
        children: [
          Row(
            children: [
              Checkbox(
                value: onlyKhmer,
                onChanged: (bool? value) {
                  setState(() {
                    onlyKhmer = value!;
                  });
                },
              ),
              const Text("Show only Khmer restaurants"),
            ],
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(30),
              child: ListView.builder(
              itemCount: filter.length,
              itemBuilder: (context, index) {
                final restaurant = filter[index];
                return ListTile(
                  tileColor: Colors.grey,
                  title: Text(
                    restaurant.name,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          StarsChip(rate: restaurant.averageRate),
                          const SizedBox(width: 8,),
                          RestaurantTypeChip(type: restaurant.type),
                          const SizedBox(width: 8),
                        ],
                      ),
                    ],
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => RestaurantCommentsView(
                          restaurant: restaurant,
                        ),
                      ),
                    ).then((_) {
                      setState(() {});
                    });
                  },
                );
              },

            ),
          ),
          ),
        ],
      ),
    );
  }
}
