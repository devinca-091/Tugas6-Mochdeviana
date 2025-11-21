import 'package:flutter/material.dart';

class DetailCard extends StatelessWidget {
  final String itemTitle;
  final String image;
  final String desc;
  const DetailCard({
    super.key,
    required this.itemTitle,
    required this.image,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 300,
            width: double.infinity,
            child: Image.asset(
              image, 
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  itemTitle,
                  style: TextStyle(
                    fontWeight: FontWeight.bold, 
                    fontSize: 24,
                  ),
                ),
                SizedBox(height: 16),
                Divider(thickness: 1),
                SizedBox(height: 16),
                Text(
                  'Deskripsi',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  desc,
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.justify,
                ),
              ],
            )
          )
        ],
      ),
    );
  }
}