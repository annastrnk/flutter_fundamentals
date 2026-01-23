import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Icon(Icons.add),
            Expanded(child: Image.asset('assets/images/logo.png', height: 50)),
            const Icon(Icons.favorite_border_rounded),
          ],
        ),
      ),
    );

    // return SafeArea(
    //     child: Row(
    //       mainAxisAlignment: MainAxisAlignment.spaceAround,
    //       crossAxisAlignment: CrossAxisAlignment.center,
    //       children: [
    //         Icon(Icons.add,),
    //         Image.asset('assets/images/logo.png', height: 50,),
    //         Icon(Icons.favorite_border_rounded),
    //       ],
    //     ),
    //   );
  }
}
