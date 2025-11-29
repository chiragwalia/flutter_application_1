import 'package:flutter/material.dart';

class ItemSearchPage extends StatelessWidget {
  const ItemSearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Item Search'),
      ),
      body: const Center(
        child: Text('Search functionality goes here'),
      ),
    );
  }
}
