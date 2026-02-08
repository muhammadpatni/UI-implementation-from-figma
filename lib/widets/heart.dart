import 'package:flutter/material.dart';

class Heart extends StatefulWidget {
  const Heart({super.key});

  @override
  State<Heart> createState() => _HeartState();
}

class _HeartState extends State<Heart> {
  bool selected = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selected = !selected;
        });
      },
      child: CircleAvatar(
        backgroundColor: Color.fromRGBO(50, 132, 173, 1),
        radius: 19,
        child: Center(
          child: Icon(
            selected ? Icons.favorite : Icons.favorite_border,
            color: Colors.white,
            size: 32,
          ),
        ),
      ),
    );
  }
}
