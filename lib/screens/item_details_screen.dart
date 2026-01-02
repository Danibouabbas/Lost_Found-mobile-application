import 'package:flutter/material.dart';

class ItemDetailsScreen extends StatelessWidget {
  final Map item;
  const ItemDetailsScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(item['title'])),
      body: Column(
        children: [
          Image.network(item['image']),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(item['description']),
          ),
        ],
      ),
    );
  }
}
