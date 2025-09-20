import 'package:flutter/material.dart';
import 'package:food_recipe/models/Food_model.dart';

import '../widgets/custom_card_details.dart';

class DetailsScreen extends StatelessWidget {
  final FoodModel foods;

  const DetailsScreen({super.key, required this.foods});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 30),
            child: Icon(Icons.more_horiz, size: 32),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            children: [
              SizedBox(height: 10),
              Container(
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        foods.image,
                        fit: BoxFit.cover,
                        width: 315,
                        height: 150,
                        errorBuilder: (context, error, stackTrace) => Image.asset(
                          'assets/2.png',
                          fit: BoxFit.cover,
                          width: 315,
                          height: 150,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 10,
                      right: 10,
                      child: Container(
                        width: 55,
                        height: 22,
                        decoration: BoxDecoration(
                          color: const Color(0xffFFE1B3),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            const SizedBox(width: 5),
                            const Icon(
                              Icons.star,
                              size: 17,
                              color: Color(0xffFFAD30),
                            ),
                            const SizedBox(width: 2.5),
                            Text(
                              "${foods.rating}",
                              style: TextStyle(fontSize: 14),
                            ),
                            const SizedBox(width: 3),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      right: 10,
                      bottom: 10,
                      child: Row(
                        children: [
                          const Icon(Icons.timer_outlined, color: Colors.white60),
                          const SizedBox(width: 5),
                          Text(
                            "${foods.time} min",
                            style: TextStyle(fontSize: 14, color: Colors.white60),
                          ),
                          const SizedBox(width: 10),
                          const SizedBox(
                            width: 24,
                            height: 24,
                            child: CircleAvatar(
                              backgroundColor: Color(0xffD9D9D9),
                              child: Icon(
                                size: 18,
                                Icons.bookmark_border,
                                color: Color(0xff71B1A1),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: 140,
                    child: Text(
                      foods.title,
                      style: const TextStyle(
                        fontSize: 18,
                        overflow: TextOverflow.ellipsis,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  SizedBox(
                    child: Text(
                      "(13k Reviews)",
                      style: TextStyle(fontSize: 14, color: Color(0xffA9A9A9)),
                    ),
                  ),
                ],
              ),
              // Author row with Follow button (restored)
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const SizedBox(width: 2),
                      SizedBox(
                        width: 50,
                        height: 50,
                        child: CircleAvatar(
                          backgroundImage: NetworkImage(foods.image),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Laura wilson',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          SizedBox(height: 2),
                          Row(
                            children: [
                              Icon(
                                Icons.location_on_rounded,
                                color: Color(0xff71B1A1),
                                size: 24,
                              ),
                              SizedBox(width: 1),
                              Text(
                                'Lagos, Nigeria',
                                style: TextStyle(
                                  color: Color(0xffA9A9A9),
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
                      decoration: BoxDecoration(
                        color: const Color(0xff71B1A1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        'Follow',
                        style: TextStyle(color: Colors.white, fontSize: 15),
                      ),
                    ),
                  ),
                ],
              ),
              // Ingredient / Procedure buttons (restored)
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  TextButton(
                    onPressed: () {},
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                      decoration: BoxDecoration(
                        color: const Color(0xff71B1A1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        'Ingredient',
                        style: TextStyle(color: Colors.white, fontSize: 15),
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        'Procedure',
                        style: TextStyle(color: Color(0xff71B1A1), fontSize: 15),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.soup_kitchen_outlined,
                        color: Color(0xffA9A9A9),
                        size: 16,
                      ),
                      SizedBox(width: 4),
                      Text(
                        '1 serve',
                        style: TextStyle(fontSize: 14, color: Color(0xffA9A9A9)),
                      ),
                    ],
                  ),
                  Text(
                    '10 item',
                    style: TextStyle(fontSize: 14, color: Color(0xffA9A9A9)),
                  ),
                ],
              ),
              SizedBox(height: 20),
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: foods.ingredients.length,
                itemBuilder: (context, index) {
                  final String ingredient = foods.ingredients[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: CustomCardDetails(
                      itemName: ingredient,
                      itemImage: foods.image,
                      itemWeight: '—',
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
