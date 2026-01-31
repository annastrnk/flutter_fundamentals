import 'package:flutter/material.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

// Todo: button - delete card from library, mark as read (it should appear on the pages read)

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          const Text('Coming soon....'),
          const Text('Here will be books that user added from the catalog'),
        ],
      ));
  }
}