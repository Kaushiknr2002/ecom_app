import 'package:ecom_app/views/home/homepage.dart';
import 'package:ecom_app/views/product/productpage.dart';
import 'package:flutter/material.dart';

class Bottom extends StatefulWidget {
  const Bottom({super.key});

  @override
  State<Bottom> createState() => _BottomState();
}

class _BottomState extends State<Bottom> {
  int selectorindex = 0;
  void onTap(int index) {
    setState(() {
      selectorindex = index;
      
    });
    
    
  }

  List<Widget> pages = [Homepage(),Productpage()];
  @override
  Widget build(BuildContext context) {
   
    return Scaffold(
      
      body: pages[selectorindex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.compass_calibration),
            label: 'Explore',
          ),
        ],
        currentIndex: selectorindex,
        onTap: onTap,
      ),
    );
  }
}
