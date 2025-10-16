import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  final List<Map<String, String>> attractions = [
    {'image': 'assets/images/taj_mahal.jpg', 'caption': 'Taj Mahal, India'},
    {'image': 'assets/images/great_wall.jpg', 'caption': 'Great Wall of China'},
    {'image': 'assets/images/petronas.jpg', 'caption': 'Petronas Towers, Malaysia'},
    {'image': 'assets/images/angkor_wat.jpg', 'caption': 'Angkor Wat, Cambodia'},
    {'image': 'assets/images/mount_fuji.jpg', 'caption': 'Mount Fuji, Japan'},
    {'image': 'assets/images/shwedagon.jpg', 'caption': 'Shwedagon Pagoda, Myanmar'},
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.all(10),
      itemCount: attractions.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // 2 columns
        childAspectRatio: 0.8,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        return Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  attractions[index]['image']!,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
            ),
            SizedBox(height: 5),
            Text(
              attractions[index]['caption']!,
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        );
      },
    );
  }
}
