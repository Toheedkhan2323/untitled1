import 'package:flutter/material.dart';

class Mybutton extends StatelessWidget {
  final String title;
  final Color color;
  final VoidCallback onpress;
  const Mybutton({super.key,required this.color,required this.title,required this.onpress});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: InkWell(onTap: onpress,
          child: Container(
            height: 70,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color

            ),
            child: Center(child: Text(title,style: TextStyle(
              color: Colors.white,fontSize: 20,
            ),)),
          ),
        ),
      ),
    );
  }
}
