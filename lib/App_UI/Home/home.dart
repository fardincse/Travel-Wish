import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'Explore/expolre.dart';
import 'WishList/wishlist.dart';
import 'package:travel_wish/App_UI/Profile/profile.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  final List<Widget> _pages = [Expolre(), Wishlist()];

  int _currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121C21),
      appBar: _currentIndex == 0 ? AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
                onPressed: () {},
                icon: Icon(Icons.tune, size: 25.sp, color: Colors.white),
              ),
        title: Text(
          'Travelwish',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        actions: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.search, size: 25.sp, color: Colors.white),
                ),
                SizedBox(width: 20),
              ]
      ) : null,
      body: _currentIndex < 2 ? _pages[_currentIndex] : Container(),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color(0xFF292E38),
        selectedItemColor: Color(0xFFffffff),
        unselectedItemColor: Color(0xFF9EA6BA),
        currentIndex: _currentIndex,
        onTap: (index) async{
          if (index < 2) {
            setState(() {
              _currentIndex = index;
            });
          } else {
            Navigator.push(context, MaterialPageRoute(builder: (context) => Profile()));
          }
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.explore, size: 25.sp),
            label: 'Explore',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              _currentIndex == 1
                  ? Icons.favorite
                  : Icons.favorite_border,
              size: 25.sp,
            ),
            label: 'Wsihlist',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person, size: 25.sp),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
