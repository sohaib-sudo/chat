import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class Mainpage extends StatelessWidget {
  const Mainpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Container(
          margin: const EdgeInsets.all(8),
          height: 40,
          width: 40,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: const Color.fromARGB(255, 192, 189, 189),
          ),
          child: SvgPicture.asset(
            "assets/icons/user-svgrepo-com.svg",
            fit: BoxFit.cover,
          ),
        ),

        actions: [chatword(), SizedBox(width: 190), exit(), camera()],
      ),
      body: Stack(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [SizedBox(height: 30), search()],
          ),
          Positioned(
            top: 130,
            left: 10,
            child: Container(height: 100, width: 100, color: Colors.red),
          ),
        ],
      ),
    );
  }

  Container chatword() {
    return Container(
      child: Text(
        "Chats",
        style: TextStyle(
          fontSize: 20,
          fontFamily: "round",
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  GestureDetector exit() {
    return GestureDetector(
      onTap: () {
        // Handle the tap event here
      },
      child: Container(
        margin: const EdgeInsets.all(11),
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: const Color.fromARGB(255, 192, 189, 189),
        ),
        child: SvgPicture.asset(
          "assets/icons/edit-4-svgrepo-com.svg",
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  GestureDetector camera() {
    return GestureDetector(
      onTap: () {
        // Handle the tap event here
      },
      child: Container(
        margin: const EdgeInsets.all(8),
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: const Color.fromARGB(255, 192, 189, 189),
        ),
        child: SvgPicture.asset(
          "assets/icons/camera-svgrepo-com.svg",
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Container search() {
    return Container(
      margin: EdgeInsets.all(9),
      height: 100,
      width: 500,

      child: TextField(
        style: const TextStyle(fontFamily: "round"),
        decoration: InputDecoration(
          hintText: "Search",
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
        ),
      ),
    );
  }
}
