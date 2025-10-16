import 'package:flutter/material.dart';

class ListScreen extends StatelessWidget {
  final List<Map<String, String>> destinations = [
    {'name': 'Paris', 'desc': 'City of lights and love.'},
    {'name': 'Tokyo', 'desc': 'A bustling mix of tradition and tech.'},
    {'name': 'New York', 'desc': 'The city that never sleeps.'},
    {'name': 'Cairo', 'desc': 'Home of the ancient pyramids.'},
    {'name': 'Rio de Janeiro', 'desc': 'Famous for its carnival and beaches.'},
    {'name': 'Sydney', 'desc': 'Explore the iconic Opera House.'},
    {'name': 'Rome', 'desc': 'The heart of the Roman Empire.'},
    {'name': 'Istanbul', 'desc': 'Where East meets West.'},
    {'name': 'Cape Town', 'desc': 'Stunning landscapes and wildlife.'},
    {'name': 'Bangkok', 'desc': 'Vibrant street life and temples.'},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: destinations.length,
      itemBuilder: (context, index) {
        return ListTile(
          leading: Icon(Icons.location_on),
          title: Text(destinations[index]['name']!),
          subtitle: Text(destinations[index]['desc']!),
        );
      },
    );
  }
}
