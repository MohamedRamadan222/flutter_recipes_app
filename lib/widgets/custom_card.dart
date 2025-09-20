import 'package:flutter/material.dart';
import 'package:food_recipe/models/Food_model.dart';

class CustomCard extends StatelessWidget {
  final FoodModel food;
  final VoidCallback? onTap;
  const CustomCard({super.key, required this.food,this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
        ),
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                food.image,
                fit: BoxFit.cover,
                width: 315,
                height: 150,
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
                    const SizedBox(width: 7),
                    const Icon(
                      Icons.star,
                      size: 17,
                      color: Color(0xffFFAD30),
                    ),
                    const SizedBox(width: 3),
                    Text("${food.rating}", style: TextStyle(fontSize: 14)),
                    const SizedBox(width: 3),
                  ],
                ),
              ),
            ),
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  'assets/2.png',
                  width: 315,
                  height: 150,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Positioned(
              left: 10,
              bottom: 10,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 180,
                    child: Text(
                      food.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const Text(
                    'By Chef John',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white60,
                    ),
                  ),
                ],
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
                    "${food.time} min",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white60,
                    ),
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
    );
  }
}
