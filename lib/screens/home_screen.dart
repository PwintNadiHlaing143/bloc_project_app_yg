import 'package:bloc_eg/model/product_model.dart';
import 'package:bloc_eg/model/user_model.dart';
import 'package:bloc_eg/responsitory/api_service.dart';

import 'package:bloc_eg/screens/product_screen.dart';
import 'package:bloc_eg/screens/search_screen.dart';
import 'package:bloc_eg/util/share_data.dart';
import 'package:bloc_eg/viewmodel/product_bloc/product_bloc.dart';
import 'package:bloc_eg/viewmodel/product_bloc/product_event.dart';
import 'package:bloc_eg/viewmodel/product_bloc/product_state.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  final ApiService apiService = ApiService();
  static const Color _primaryPink = Color(0xFFE91E63);
  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProductBloc(apiService)..add(FetchProducts()),
      child: HomeScreenList(),
    );
  }
}

class HomeScreenList extends StatefulWidget {
  HomeScreenList({super.key});

  @override
  State<HomeScreenList> createState() => _HomeScreenList();
}

class _HomeScreenList extends State<HomeScreenList> {
  int _page = 0;
  final GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();

  final List<Widget> _screens = [
    ProductScreen(),
    SearchScreen(),
    Center(child: Text('Cart Screen')),
    Center(child: Text('Notifications Screen')),
  ];

  Color _primaryPink = Color(0xFFE91E63);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_page],
      bottomNavigationBar: CurvedNavigationBar(
        key: _bottomNavigationKey,
        index: _page,
        items: [
          Icon(Icons.home, size: 30, color: Colors.grey),
          Icon(Icons.search, size: 30, color: Colors.grey),
          Icon(Icons.shopping_basket, size: 30, color: Colors.grey),
          Icon(Icons.notifications, size: 30, color: Colors.grey),
        ],
        color: Colors.white,
        buttonBackgroundColor: _primaryPink,
        backgroundColor: Colors.transparent,
        animationCurve: Curves.easeInOut,
        animationDuration: Duration(milliseconds: 300),
        onTap: (index) {
          setState(() {
            _page = index;
          });
        },
        letIndexChange: (index) => true,
      ),
    );
  }
}
