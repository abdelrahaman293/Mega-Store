import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:men_store/core/theme/app_colors.dart';
import 'package:men_store/features/account/views/account_view.dart';
import 'package:men_store/features/account/views/address_view.dart';
import 'package:men_store/features/cart/views/cart_view.dart';

import 'package:men_store/features/home/views/home_view.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int _currentIndex = 0;

  final List<Widget> _pages =  [
    HomeView(),
    CartView(),
AccountView()  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(
              color: Color(0xFFE6E6E6),
            ),
          ),
        ),
        child: SafeArea(
          child: BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            elevation: 0,
            selectedItemColor: AppColors.primaryBlue,
            unselectedItemColor: AppColors.textSecondary,
            selectedFontSize: 12,
            unselectedFontSize: 12,
            selectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.w600,
            ),
            items:  [
              BottomNavigationBarItem(
                icon:   Icon(CupertinoIcons.home)
,
            activeIcon: Icon(CupertinoIcons.house_fill),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.cart)
                ,
                activeIcon: Icon(CupertinoIcons.cart_fill)
                ,
                label: 'Cart',
              ),
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.person_circle),
                activeIcon: Icon(CupertinoIcons.person_alt_circle_fill),
                label: 'Account',
              ),
            ],
          ),
        ),
      ),
    );
  }
}