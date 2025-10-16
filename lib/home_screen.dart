import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Image.network(
            'https://images.unsplash.com/photo-1507525428034-b723cf961d3e',
            height: 200,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Container(
            padding: EdgeInsets.all(16),
            color: Colors.blue.shade50,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome to Travel Guide!',
                  style: TextStyle(fontSize: 20),
                ),
                SizedBox(height: 10),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Explore ',
                        style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 22),
                      ),
                      TextSpan(
                        text: 'the World ',
                        style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold, fontSize: 22),
                      ),
                      TextSpan(
                        text: 'with Us!',
                        style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 22),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: _controller,
                  decoration: InputDecoration(
                    labelText: 'Enter a destination',
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    final text = _controller.text;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Searching for "$text"...')),
                    );
                  },
                  child: Text('Search'),
                ),
                TextButton(
                  onPressed: () {
                    print('Explore More pressed!');
                  },
                  child: Text('Explore More'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
