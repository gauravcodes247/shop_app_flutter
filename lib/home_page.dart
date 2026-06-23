import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shop_app/cart_page.dart';


import 'package:shop_app/product_list.dart';
//import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentPage = 0;
  List<Widget> pages = [
    ProductList(), CartPage()

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:IndexedStack(
        index: currentPage,
        children: pages),
      bottomNavigationBar: BottomNavigationBar(
        // selectedfontSize: 0,
        unselectedFontSize: 0,
    
        showSelectedLabels: false,
        onTap: (value) {
          setState(() {
            currentPage = value;
          });
        },
        currentIndex: currentPage,
        items: const [
          BottomNavigationBarItem(
            
            icon: FaIcon(FontAwesomeIcons.house),
            label: ' ',
          ),
          BottomNavigationBarItem(
            icon: FaIcon(FontAwesomeIcons.cartArrowDown),
            label: ' ',
          ),
        ],
      ),
    );
  }
}
