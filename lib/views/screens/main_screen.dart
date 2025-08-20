import 'package:flutter/material.dart';
import 'nav_screens/cart_screen.dart';
import 'nav_screens/favourite_screen.dart';
import 'nav_screens/home_screen.dart';
import 'nav_screens/user_screen.dart';
import 'nav_screens/store_screen.dart';

class MainScreen extends StatefulWidget {
  int _pageIndex = 0;
  final List<Widget> pages = [
    
    HomeScreen(), 
    FavouriteScreen(), 
    StoresScreen(), 
    CartScreen(), 
    UserScreen()
  ];

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value){
          setState(() {
            widget._pageIndex = value;
          });
        },
        currentIndex: widget._pageIndex,
        type: BottomNavigationBarType.fixed,
        items: [BottomNavigationBarItem(icon: Image.asset('assets/icons/home.png',width: 25,), label: 'home'),
        BottomNavigationBarItem(icon: Image.asset('assets/icons/love.png',width: 25,), label: 'favourite'),
        BottomNavigationBarItem(icon: Image.asset('assets/icons/mart.png',width: 25,), label: 'stores'),
        BottomNavigationBarItem(icon: Image.asset('assets/icons/cart.png',width: 25), label: 'cart'),
        BottomNavigationBarItem(icon: Image.asset('assets/icons/user.png',width: 25,), label: 'profile'),
      ]
      ),
      body: widget.pages[widget._pageIndex],
    );
  }
}