import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/models/book.dart';

class BookDetailsPage extends StatelessWidget {
  const BookDetailsPage({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffE8E8E8),
      appBar: AppBar(
        backgroundColor: Color(0xffE8E8E8),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Hero(
              tag: 'book_icon_${book.title}',
              child: Image.asset(
                book.imageUrl,
                fit: BoxFit.contain,
                width: double.infinity,
                height: 400,
              ),
            ),
            Padding(
              padding: const EdgeInsetsGeometry.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                Text(book.author, style: TextStyle(fontSize: 20,fontWeight: FontWeight.w600, color: Color(0xff355834)),),
                const SizedBox(height: 10,),
                Text(book.descriptionOrDefault, style: TextStyle(fontSize: 16, color: Color.fromARGB(255, 105, 108, 105)),),
                const SizedBox(height: 10,),
                Text('Tags:${book.tags.join(', ')}')
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
