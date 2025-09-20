import 'package:flutter/material.dart';

class CustomCardDetails extends StatelessWidget {
  final String itemName;
  final String itemImage;
  final String itemWeight;

  const CustomCardDetails({
    super.key,
    required this.itemName,
    required this.itemImage,
    required this.itemWeight,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 315,
      height: 75,
      decoration: BoxDecoration(
        color: Color(0xffD9D9D9),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              SizedBox(width: 10),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),

                  child: Image.network(itemImage, width: 36, height: 36),
                ),
              ),
              SizedBox(width: 16),
              SizedBox(
                width: 120,
                child: Text(
                  itemName,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,

                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          SizedBox(width: 35),
          Text(itemWeight, style: TextStyle(color: Color(0xffA9A9A9))),
          SizedBox(width: 1),
        ],
      ),
    );
  }
}
