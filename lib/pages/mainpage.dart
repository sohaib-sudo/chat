import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class Mainpage extends StatelessWidget {
  const Mainpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Column(
          
        ),

        actions: [
          Container(
            margin: const EdgeInsets.all(8),
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: const Color.fromARGB(255, 192, 189, 189)
            ),
            child: SvgPicture.asset("assests/icons/edit-4-svgrepo-com.svg", fit: BoxFit.cover)
          )
          Container(
            margin: const EdgeInsets.all(8),
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: const Color.fromARGB(255, 192, 189, 189)
            ),
            child: SvgPicture.asset("assests/icons/camera-svgrepo-com.svg", fit: BoxFit.cover)
          )
        ],
      ),
    );
  }
}