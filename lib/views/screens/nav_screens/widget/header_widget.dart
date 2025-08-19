import 'package:flutter/material.dart';

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height * 0.2,
      child: Stack(
        children: [
          Image.asset(
            'assets/icons/searchBanner.jpeg',
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height * 0.2,
            fit: BoxFit.cover,
          ),
          Positioned(
            bottom: 10,
            left: 20,
            child: SizedBox(
              width: 250,
              height: 50,
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search...',
                  fillColor: Colors.white,
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  prefixIcon: Icon(Icons.search),
                  suffixIcon: Image.asset('assets/icons/cam.png')
                ),
              ),
            ),
          ),
          Positioned(
            top: 70,
            left: 300,
            child : Row(
              children: [
              InkWell(onTap: () {
                //FUNCTIONALITY OF BELL ICON
              },
               child: Image.asset('assets/icons/notification.png' ,width: 35, height: 35)),
            ],
            )
          )
        ],
      ),
    );
  }
}
