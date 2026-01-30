import 'package:flutter/material.dart';

class EmptyView extends StatelessWidget {
  const EmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          // Image.network('https://img.freepik.com/premium-vector/note-icon-vector-design-template-white-background_731715-1443.jpg', height: 120),
          SizedBox(height: 8),
          Text('No notes yet'),
        ],
      ),
    );
  }
}
