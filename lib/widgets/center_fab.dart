import 'package:flutter/material.dart';

class CenterFab extends StatelessWidget {
  const CenterFab({super.key});

  void _showAddItemSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Text('Add new activity or select saved items'),
              // Add form fields or list here as needed
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () => _showAddItemSheet(context),
      tooltip: 'Add Item',
      child: const Icon(Icons.add),
    );
  }
}
