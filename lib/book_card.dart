import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/book_details_page.dart';
import 'package:flutter_fundamentals/models/book.dart';

class BookCard extends StatelessWidget {
  final Book book;

  const BookCard({super.key, required this.book});

// Todo : button - add card to library

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shadowColor: const Color(0xff355834),
      color: Color.fromARGB(255, 210, 210, 210), 
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell( 
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) =>BookDetailsPage(book: book)));
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                ),
                child: Hero(
                  tag: 'book_icon_${book.title}',
                  child: Image.asset(
                book.imageUrl,
                fit: BoxFit.contain,
                width: double.infinity,
              ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    book.title,
                    style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xff355834),),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    book.author,
                    style: TextStyle(color:  Color(0xff626F61), fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}