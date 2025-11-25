import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:travel_wish/App_UI/Descreption/descreption.dart';
import 'package:travel_wish/App_UI/Home/home.dart';
import 'package:travel_wish/Provider/DetailsProvider/details_provider.dart';
import 'package:travel_wish/Provider/WishlistProvider/wishlist_provider.dart';
import 'package:travel_wish/App_UI/Home/Explore/filter_button.dart';

class Wishlist extends StatelessWidget {
  const Wishlist({super.key});

  @override
  Widget build(BuildContext context) {
    final wishlist = context.watch<WishlistProvider>().wishList;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30.h),
            Text(
              'Wishlist',
              style: TextStyle(
                fontSize: 28.sp,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 20.h),
            wishlist.isNotEmpty
                ? ListView.builder(
                    shrinkWrap: true,
                    primary: false,
                    itemCount: wishlist.length,
                    itemBuilder: (context, index) {
                      final item = wishlist[index];
                      return GestureDetector(
                        onTap: () {
                          context.read<TravelProvider>().addDetails(item);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Descreption(),
                            ),
                          );
                        },
                        child: Container(
                          height: 80.h,
                          margin: EdgeInsets.symmetric(vertical: 6.h),
                          child: Row(
                            children: [
                              Expanded(
                                flex: 1,
                                child: Container(
                                  height: double.infinity,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8.r),
                                    image: DecorationImage(
                                      image: AssetImage(item.imagePath),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 5.w),
                              Expanded(
                                flex: 2,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      item.country,
                                      style: TextStyle(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.white,
                                      ),
                                      maxLines: 1,
                                    ),
                                    Text(
                                      item.place,
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        color: Color(0xFF91ADC9),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 5.w),
                              FilterButton(
                                buttonName: 'Plan Trip',
                                onPressed: () {},
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        height: 201.h,
                        width: 358.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.r),
                          image: DecorationImage(
                            image: AssetImage('assets/images/image16.png'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      SizedBox(height: 20.h),
                      Text(
                        'Your wishlist is empty\n',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'Start exploring destinations to save them here!\n\n',
                        style: TextStyle(fontSize: 14.sp, color: Colors.white),
                      ),
                      FilterButton(
                        buttonName: 'Browse Destinations',
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => Home()),
                          );
                        },
                      ),
                    ],
                  ),
          ],
        ),
      ),
    );
  }
}
